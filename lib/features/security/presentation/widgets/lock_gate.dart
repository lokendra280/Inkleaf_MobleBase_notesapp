import 'package:flutter/material.dart';

import '../../../../core/di/injection.dart';
import '../../domain/usecases/security_usecases.dart';
import '../pages/pin_page.dart';
import '../../../../l10n/l10n.dart';

/// Entry point for anything that needs the user to prove who they are.
abstract final class LockGate {
  /// Asks for the PIN (or biometrics). Returns true when unlocked.
  static Future<bool> unlock(BuildContext context) async {
    if (!sl<HasPin>()()) return ensurePin(context);
    final ok = await Navigator.of(context).push<bool>(
      MaterialPageRoute(fullscreenDialog: true, builder: (_) => const PinPage(mode: PinMode.verify)),
    );
    return ok ?? false;
  }

  /// Makes sure a PIN exists, asking the user to create one if needed.
  static Future<bool> ensurePin(BuildContext context) async {
    if (sl<HasPin>()()) return true;
    final ok = await Navigator.of(context).push<bool>(
      MaterialPageRoute(fullscreenDialog: true, builder: (_) => const PinPage(mode: PinMode.create)),
    );
    return ok ?? false;
  }

  /// Change PIN: verify the old one, then create a new one.
  static Future<bool> changePin(BuildContext context) async {
    if (sl<HasPin>()()) {
      final verified = await unlock(context);
      if (!verified || !context.mounted) return false;
    }
    final ok = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (context) => PinPage(mode: PinMode.create, title: context.l10n.chooseNewPin),
      ),
    );
    return ok ?? false;
  }
}
