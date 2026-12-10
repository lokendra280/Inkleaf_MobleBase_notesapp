import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../theme/ink_colors.dart';

/// Opens Inkleaf's standard bottom sheet: drag handle, serif title, content.
Future<T?> showInkSheet<T>({
  required BuildContext context,
  required String title,
  required WidgetBuilder builder,
  double maxHeightFactor = 0.85,
}) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (ctx) => ConstrainedBox(
      constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(ctx).height * maxHeightFactor),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.only(top: 10, bottom: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SheetHandle(),
              const SizedBox(height: 14),
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 12),
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTheme.serif(size: 20, color: ctx.ink.ink),
                ),
              ),
              Flexible(child: SingleChildScrollView(child: builder(ctx))),
            ],
          ),
        ),
      ),
    ),
  );
}

class SheetHandle extends StatelessWidget {
  const SheetHandle({super.key});

  @override
  Widget build(BuildContext context) => Center(
        child: Container(
          width: 36,
          height: 4,
          decoration: BoxDecoration(
            color: context.ink.inkMuted.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      );
}

/// One tappable line in a sheet: icon, label, optional trailing detail.
class SheetAction extends StatelessWidget {
  const SheetAction({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.detail,
    this.trailing,
    this.iconColor,
    this.destructive = false,
    this.indent = 0,
  });

  /// An [Icon] or `AppIcon`; sized and tinted here.
  final Widget icon;
  final String label;
  final VoidCallback onTap;
  final String? detail;
  final Widget? trailing;
  final Color? iconColor;
  final bool destructive;
  final double indent;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final fg = destructive ? ink.danger : ink.ink;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.fromLTRB(24 + indent, 12, 24, 12),
        child: Row(
          children: [
            IconTheme.merge(data: IconThemeData(size: 22, color: iconColor ?? fg), child: icon),
            const SizedBox(width: 16),
            Expanded(child: Text(label, style: TextStyle(fontSize: 15, color: fg))),
            if (detail != null) Text(detail!, style: TextStyle(fontSize: 12, color: ink.inkMuted)),
            if (trailing != null) trailing!,
          ],
        ),
      ),
    );
  }
}
