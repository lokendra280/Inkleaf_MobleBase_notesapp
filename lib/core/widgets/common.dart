import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../theme/ink_colors.dart';

/// Large serif page title used by the top-level tabs.
class ScreenHeader extends StatelessWidget {
  const ScreenHeader({super.key, required this.title, this.actions = const []});

  final String title;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 16, 8),
        child: Row(
          children: [
            Expanded(
              child: Semantics(
                header: true,
                child: Text(title, style: AppTheme.serif(size: 32, color: context.ink.ink)),
              ),
            ),
            ...actions,
          ],
        ),
      );
}

class EmptyState extends StatelessWidget {
  const EmptyState({super.key, required this.icon, required this.title, required this.message});

  final IconData icon;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 84,
            height: 84,
            decoration: BoxDecoration(color: ink.accentSoft, borderRadius: BorderRadius.circular(28)),
            child: Icon(icon, size: 38, color: ink.onAccentSoft),
          ),
          const SizedBox(height: 20),
          Text(title, style: AppTheme.serif(size: 20, color: ink.ink), textAlign: TextAlign.center),
          const SizedBox(height: 8),
          Text(
            message,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, height: 1.45, color: ink.inkMuted),
          ),
        ],
      ),
    );
  }
}

class SectionLabel extends StatelessWidget {
  const SectionLabel(this.text, {super.key, this.padding = const EdgeInsets.fromLTRB(20, 16, 20, 8)});

  final String text;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) => Padding(
        padding: padding,
        child: Semantics(
          header: true,
          child: Text(
            text.toUpperCase(),
            style: TextStyle(
              fontSize: 11,
              letterSpacing: 1.4,
              fontWeight: FontWeight.w700,
              color: context.ink.inkMuted,
            ),
          ),
        ),
      );
}

/// 40 px filled circle holding a single icon (header actions).
class RoundIconButton extends StatelessWidget {
  const RoundIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    required this.tooltip,
    this.size = 40,
  });

  final IconData icon;
  final VoidCallback? onPressed;
  final String tooltip;
  final double size;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    return Tooltip(
      message: tooltip,
      child: Material(
        color: ink.muted,
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onPressed,
          child: SizedBox.square(dimension: size, child: Icon(icon, size: 20, color: ink.ink)),
        ),
      ),
    );
  }
}

/// Plain 40 px icon button for top bars.
class BarIconButton extends StatelessWidget {
  const BarIconButton({super.key, required this.icon, required this.tooltip, required this.onPressed, this.color});

  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;
  final Color? color;

  @override
  Widget build(BuildContext context) => IconButton(
        tooltip: tooltip,
        onPressed: onPressed,
        icon: Icon(icon, size: 22),
        color: color ?? context.ink.ink,
        disabledColor: context.ink.inkMuted.withValues(alpha: 0.5),
        constraints: const BoxConstraints.tightFor(width: 44, height: 44),
        padding: EdgeInsets.zero,
      );
}

class InkBackButton extends StatelessWidget {
  const InkBackButton({super.key, this.onPressed});

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => BarIconButton(
        icon: Icons.chevron_left_rounded,
        tooltip: MaterialLocalizations.of(context).backButtonTooltip,
        onPressed: onPressed ?? () => Navigator.of(context).maybePop(),
      );
}

/// Compact pill switch from the design (46 × 28).
class InkSwitch extends StatelessWidget {
  const InkSwitch({super.key, required this.value, required this.onChanged});

  final bool value;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final enabled = onChanged != null;
    final track = value ? ink.accent : (context.isDark ? ink.line : ink.line);
    final knob = value ? ink.onAccent : (context.isDark ? const Color(0xFF5A5F66) : Colors.white);
    return Semantics(
      toggled: value,
      enabled: enabled,
      child: GestureDetector(
        onTap: enabled ? () => onChanged!(!value) : null,
        child: Opacity(
          opacity: enabled ? 1 : 0.45,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            curve: Curves.easeOutCubic,
            width: 46,
            height: 28,
            padding: const EdgeInsets.all(3),
            alignment: value ? Alignment.centerRight : Alignment.centerLeft,
            decoration: BoxDecoration(color: track, borderRadius: BorderRadius.circular(14)),
            child: Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(color: knob, shape: BoxShape.circle),
            ),
          ),
        ),
      ),
    );
  }
}

/// Small rounded chip used for folder / reminder / lock metadata.
class MetaChip extends StatelessWidget {
  const MetaChip({
    super.key,
    required this.icon,
    required this.label,
    this.onTap,
    this.background,
    this.foreground,
    this.strike = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  final Color? background;
  final Color? foreground;
  final bool strike;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final fg = foreground ?? ink.inkBody;
    return Material(
      color: background ?? ink.chipOnNote,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Icon(icon, size: 14, color: fg),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: fg,
                decoration: strike ? TextDecoration.lineThrough : null,
              ),
            ),
          ]),
        ),
      ),
    );
  }
}

/// A row of tappable colour circles.
class ColorSwatchRow extends StatelessWidget {
  const ColorSwatchRow({
    super.key,
    required this.colors,
    required this.selected,
    required this.onSelected,
    this.size = 40,
    this.spacing = 12,
    this.labels,
  });

  final List<Color> colors;
  final int selected;
  final ValueChanged<int> onSelected;
  final double size;
  final double spacing;
  final List<String>? labels;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    return Wrap(
      spacing: spacing,
      runSpacing: spacing,
      children: [
        for (var i = 0; i < colors.length; i++)
          Semantics(
            button: true,
            selected: i == selected,
            label: labels?[i] ?? 'Colour ${i + 1}',
            child: GestureDetector(
              onTap: () => onSelected(i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                width: size,
                height: size,
                decoration: BoxDecoration(
                  color: colors[i],
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: i == selected ? ink.accent : ink.line,
                    width: i == selected ? 3 : 1,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// Settings-style row: leading icon, title + optional subtitle, trailing widget.
class InkListRow extends StatelessWidget {
  const InkListRow({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.color,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Row(
          children: [
            Icon(icon, size: 22, color: color ?? ink.inkBody),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(fontSize: 15, color: color ?? ink.ink)),
                  if (subtitle != null) ...[
                    const SizedBox(height: 2),
                    Text(subtitle!, style: TextStyle(fontSize: 12, color: ink.inkMuted)),
                  ],
                ],
              ),
            ),
            if (trailing != null) ...[const SizedBox(width: 12), trailing!],
          ],
        ),
      ),
    );
  }
}

void showSnack(BuildContext context, String message, {String? actionLabel, VoidCallback? onAction}) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(
      content: Text(message),
      action: actionLabel == null ? null : SnackBarAction(label: actionLabel, onPressed: onAction ?? () {}),
    ));
}
