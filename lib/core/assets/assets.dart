import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Every bundled asset, grouped by type. Paths must match the folders listed
/// under `flutter: assets:` in pubspec.yaml.
///
/// Reference assets only through these constants; never write a path string
/// in a widget.
abstract final class AppAssets {
  /// Parses every SVG icon into the shared picture cache so the first screen
  /// that shows one doesn't flash an empty box while it loads.
  static void precache() {
    for (final path in AppIcons.all) {
      final loader = SvgAssetLoader(path);
      svg.cache.putIfAbsent(loader.cacheKey(null), () => loader.loadBytes(null));
    }
  }
}

/// Single-colour SVG icons in `assets/icons/`. Draw them with `AppIcon`,
/// which tints them to the surrounding icon colour like a Material [Icon].
abstract final class AppIcons {
  static const _dir = 'assets/icons';

  // Navigation
  static const home = '$_dir/home.svg';
  static const tasks = '$_dir/tasks.svg';
  static const notes = '$_dir/notes.svg';
  static const calendar = '$_dir/calendar.svg';
  static const folders = '$_dir/folders.svg';
  static const settings = '$_dir/settings.svg';

  // Actions
  static const search = '$_dir/search.svg';
  static const sort = '$_dir/sort.svg';
  static const grid = '$_dir/grid.svg';
  static const more = '$_dir/more.svg';
  static const close = '$_dir/close.svg';
  static const trash = '$_dir/trash.svg';
  static const moveToFolder = '$_dir/move_to_folder.svg';

  // Note properties
  static const pin = '$_dir/pin.svg';
  static const reminder = '$_dir/clock.svg';
  static const lock = '$_dir/lock.svg';
  static const fingerprint = '$_dir/fingerprint.svg';

  // Attachments
  static const attach = '$_dir/attach.svg';
  static const audio = '$_dir/audio.svg';
  static const camera = '$_dir/camera.svg';

  // Sketch
  static const pageBackground = '$_dir/dot_grid.svg';

  // Backup & updates
  static const export = '$_dir/export.svg';
  static const import = '$_dir/import.svg';
  static const update = '$_dir/update.svg';

  static const all = [
    home,
    tasks,
    notes,
    calendar,
    folders,
    settings,
    search,
    sort,
    grid,
    more,
    close,
    trash,
    moveToFolder,
    pin,
    reminder,
    lock,
    fingerprint,
    attach,
    audio,
    camera,
    pageBackground,
    export,
    import,
    update,
  ];
}

