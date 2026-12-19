import 'package:flutter/material.dart';

import '../theme/ink_colors.dart';

/// A tappable, rounded, filled block: the base of every chip, tile and card
/// in Inkleaf. Ripples are clipped to the same shape as the fill.
class InkSurface extends StatelessWidget {
  const InkSurface({
    super.key,
    required this.child,
    this.color,
    this.radius = 16,
    this.padding = EdgeInsets.zero,
    this.onTap,
    this.onLongPress,
    this.border,
  });

  final Widget child;

  /// Defaults to the raised panel colour (white in light mode) with a hairline.
  final Color? color;
  final double radius;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final BorderSide? border;

  @override
  Widget build(BuildContext context) {
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radius),
      side: border ?? (color == null ? BorderSide(color: context.ink.line) : BorderSide.none),
    );
    return Material(
      color: color ?? context.ink.panel,
      shape: shape,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        customBorder: shape,
        onTap: onTap,
        onLongPress: onLongPress,
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}

/// A 36px selectable pill: the folder filter on Home and the category tabs in
/// the sketch background picker.
class InkPill extends StatelessWidget {
  const InkPill({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.dot,
    this.trailingIcon,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  /// Optional colour marker before the label.
  final Color? dot;

  /// Optional small icon after the label, e.g. a lock.
  final Widget? trailingIcon;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final fg = selected ? ink.onAccent : ink.ink;
    return Semantics(
      selected: selected,
      button: true,
      child: SizedBox(
        height: 34,
        child: InkSurface(
          color: selected ? ink.accent : ink.panel,
          border: selected ? BorderSide.none : BorderSide(color: ink.line),
          radius: 18,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          onTap: onTap,
          child: IconTheme.merge(
            data: IconThemeData(size: 12, color: fg),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (dot != null) ...[
                  Container(width: 8, height: 8, decoration: BoxDecoration(color: dot, shape: BoxShape.circle)),
                  const SizedBox(width: 6),
                ],
                Text(label, style: TextStyle(fontSize: 13, color: fg, fontWeight: FontWeight.w700)),
                if (trailingIcon != null) ...[const SizedBox(width: 6), trailingIcon!],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
