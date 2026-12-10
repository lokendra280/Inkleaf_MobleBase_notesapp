import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../assets/assets.dart';

/// Draws one of the bundled SVG icons (see `AppIcons`) the way [Icon] draws a
/// glyph: same box size, and the colour, size and opacity default to the
/// nearest [IconTheme]. That lets the two be used interchangeably anywhere a
/// widget takes an icon.
class AppIcon extends StatelessWidget {
  const AppIcon(this.asset, {super.key, this.size, this.color, this.semanticLabel});

  /// Path from `AppIcons`.
  final String asset;
  final double? size;
  final Color? color;
  final String? semanticLabel;

  /// Material glyphs fill about 20/24 of their box, while these SVGs run edge
  /// to edge. Scaling them down keeps the two families optically the same size.
  static const _opticalScale = 0.86;

  /// Drawings that already sit well inside their frame; scaling them down
  /// too would make them look undersized next to the rest.
  static const _alreadyInset = {AppIcons.folders, AppIcons.pageBackground};

  @override
  Widget build(BuildContext context) {
    final theme = IconTheme.of(context);
    final box = size ?? theme.size ?? 24;
    final base = color ?? theme.color ?? const Color(0xFF000000);
    final tint = base.withValues(alpha: base.a * (theme.opacity ?? 1));
    final glyph = _alreadyInset.contains(asset) ? box : box * _opticalScale;

    return SizedBox.square(
      dimension: box,
      child: Center(
        child: SvgPicture.asset(
          asset,
          width: glyph,
          height: glyph,
          colorFilter: ColorFilter.mode(tint, BlendMode.srcIn),
          semanticsLabel: semanticLabel,
          excludeFromSemantics: semanticLabel == null,
        ),
      ),
    );
  }
}
