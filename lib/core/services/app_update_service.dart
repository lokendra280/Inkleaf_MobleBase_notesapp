import 'dart:convert';
import 'dart:io';
import 'dart:ui' show PlatformDispatcher;

import 'package:http/http.dart' as http;
import 'package:in_app_update/in_app_update.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

/// An update that the store has for this app.
sealed class AppUpdate {
  const AppUpdate();
}

/// Android: Google Play has a newer build. Installed through the Play
/// In-App Updates API, without leaving the app.
final class PlayUpdate extends AppUpdate {
  const PlayUpdate({
    required this.priority,
    required this.immediateAllowed,
    required this.flexibleAllowed,
    required this.alreadyDownloaded,
  });

  /// 0–5, set per release with the Play Developer API (`inAppUpdatePriority`).
  final int priority;
  final bool immediateAllowed;
  final bool flexibleAllowed;

  /// A flexible update finished downloading earlier and only needs a restart.
  final bool alreadyDownloaded;

  /// Priority 4–5 releases block the app until they are installed.
  bool get isCritical => priority >= 4 && immediateAllowed;
}

/// iOS: the App Store lists a newer version. Apple offers no in-app install,
/// so the user is sent to the store page.
final class AppStoreUpdate extends AppUpdate {
  const AppStoreUpdate({required this.version, required this.storeUrl, this.releaseNotes});

  final String version;
  final Uri storeUrl;
  final String? releaseNotes;
}

/// Checks the app store for a newer version and drives the platform's update flow.
class AppUpdateService {
  AppUpdateService(this._prefs, {http.Client? client}) : _client = client ?? http.Client();

  final SharedPreferences _prefs;
  final http.Client _client;

  static const _lastCheckKey = 'update.lastCheckMs';
  static const _skippedVersionKey = 'update.skippedVersion';
  static const autoCheckInterval = Duration(hours: 24);

  PackageInfo? _info;
  Future<PackageInfo> get packageInfo async => _info ??= await PackageInfo.fromPlatform();

  /// Whether the automatic (non user-initiated) check is due.
  bool get isAutoCheckDue {
    final last = _prefs.getInt(_lastCheckKey);
    if (last == null) return true;
    return DateTime.now().difference(DateTime.fromMillisecondsSinceEpoch(last)) >= autoCheckInterval;
  }

  /// Returns the available update, or null when up to date or the store can't
  /// be reached. [manual] checks ignore a version the user chose to skip.
  Future<AppUpdate?> check({bool manual = false}) async {
    await _prefs.setInt(_lastCheckKey, DateTime.now().millisecondsSinceEpoch);
    if (Platform.isAndroid) return _checkPlay();
    if (Platform.isIOS) return _checkAppStore(manual: manual);
    return null;
  }

  // ── Android ──────────────────────────────────────────────────────

  Future<AppUpdate?> _checkPlay() async {
    // Throws when the app was not installed from Google Play
    // (debug builds, sideloaded APKs); treat that as "no update".
    final AppUpdateInfo info;
    try {
      info = await InAppUpdate.checkForUpdate();
    } catch (_) {
      return null;
    }
    final downloaded = info.installStatus == InstallStatus.downloaded;
    if (info.updateAvailability != UpdateAvailability.updateAvailable &&
        info.updateAvailability != UpdateAvailability.developerTriggeredUpdateInProgress &&
        !downloaded) {
      return null;
    }
    return PlayUpdate(
      priority: info.updatePriority,
      immediateAllowed: info.immediateUpdateAllowed,
      flexibleAllowed: info.flexibleUpdateAllowed,
      alreadyDownloaded: downloaded,
    );
  }

  Stream<InstallStatus> get playInstallStatus => InAppUpdate.installUpdateListener;

  /// Full-screen Play flow; the app restarts when it completes.
  Future<bool> performImmediateUpdate() async =>
      await InAppUpdate.performImmediateUpdate() == AppUpdateResult.success;

  /// Downloads in the background; watch [playInstallStatus] for `downloaded`.
  Future<bool> startFlexibleUpdate() async =>
      await InAppUpdate.startFlexibleUpdate() == AppUpdateResult.success;

  /// Installs a downloaded flexible update and restarts the app.
  Future<void> completeFlexibleUpdate() => InAppUpdate.completeFlexibleUpdate();

  // ── iOS ──────────────────────────────────────────────────────────

  Future<AppUpdate?> _checkAppStore({required bool manual}) async {
    final info = await packageInfo;
    final result = await _lookup(info.packageName);
    if (result == null) return null;

    final storeVersion = result['version'] as String?;
    final url = Uri.tryParse(result['trackViewUrl'] as String? ?? '');
    if (storeVersion == null || url == null) return null;
    if (compareVersions(storeVersion, info.version) <= 0) return null;
    if (!manual && _prefs.getString(_skippedVersionKey) == storeVersion) return null;

    // Don't offer a version this device can't install.
    final minOs = result['minimumOsVersion'] as String?;
    final os = RegExp(r'\d+(\.\d+)*').firstMatch(Platform.operatingSystemVersion)?.group(0);
    if (minOs != null && os != null && compareVersions(os, minOs) < 0) return null;

    return AppStoreUpdate(
      version: storeVersion,
      storeUrl: url,
      releaseNotes: (result['releaseNotes'] as String?)?.trim(),
    );
  }

  /// Looks the app up in the user's own storefront first (apps missing from
  /// the US store return nothing without a country), then the default one.
  Future<Map<String, dynamic>?> _lookup(String bundleId) async {
    final country = PlatformDispatcher.instance.locale.countryCode?.toLowerCase();
    for (final c in [if (country != null) country, null]) {
      final uri = Uri.https('itunes.apple.com', '/lookup', {
        'bundleId': bundleId,
        if (c != null) 'country': c,
        // Defeats Apple's CDN cache, which can lag a release by hours.
        '_': '${DateTime.now().millisecondsSinceEpoch}',
      });
      try {
        final res = await _client.get(uri).timeout(const Duration(seconds: 10));
        if (res.statusCode != 200) continue;
        final results = (jsonDecode(res.body) as Map<String, dynamic>)['results'] as List?;
        if (results != null && results.isNotEmpty) return results.first as Map<String, dynamic>;
      } catch (_) {
        // Offline or malformed response: try the next storefront.
      }
    }
    return null;
  }

  /// Stops the automatic prompt for [version]; a manual check still shows it.
  Future<void> skipVersion(String version) => _prefs.setString(_skippedVersionKey, version);

  Future<bool> openStore(Uri url) => launchUrl(url, mode: LaunchMode.externalApplication);
}

/// Compares dotted numeric versions ("1.10.0" > "1.9"). Non-numeric parts
/// (e.g. "-beta", "+3") are ignored.
int compareVersions(String a, String b) {
  List<int> parts(String v) =>
      v.split(RegExp('[+-]')).first.split('.').map((p) => int.tryParse(p) ?? 0).toList();
  final pa = parts(a), pb = parts(b);
  for (var i = 0; i < pa.length || i < pb.length; i++) {
    final x = i < pa.length ? pa[i] : 0;
    final y = i < pb.length ? pb[i] : 0;
    if (x != y) return x.compareTo(y);
  }
  return 0;
}
