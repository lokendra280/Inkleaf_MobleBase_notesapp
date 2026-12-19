import 'package:flutter/material.dart';

import '../theme/app_palette.dart';
import '../theme/app_theme.dart';
import '../theme/ink_colors.dart';
import 'ink_surface.dart';
import '../../l10n/l10n.dart';

// One import gives screens the assets and every shared building block.
export '../assets/assets.dart';
export 'app_icon.dart';
export 'ink_surface.dart';

/// Large ExtraBold page title used by the top-level tabs.
class ScreenHeader extends StatelessWidget {
  const ScreenHeader({super.key, required this.title, this.actions = const []});

  final String title;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
        child: Row(
          children: [
            // Pages pushed on top (Settings, Folders) get a way back; tabs don't.
            if (ModalRoute.of(context)?.canPop ?? false) ...[
              const InkBackButton(),
              const SizedBox(width: 4),
            ],
            Expanded(
              child: Semantics(
                header: true,
                child: Text(title, style: AppTheme.serif(size: 28, color: context.ink.ink)),
              ),
            ),
            ...actions,
          ],
        ),
      );
}

/// The design's primary button: the brand gradient with a soft indigo glow.
///
/// A [FilledButton] on top of the gradient, so focus, ripple, disabled state
/// and semantics all behave like every other button in the app.
class BrandButton extends StatelessWidget {
  const BrandButton({
    super.key,
    required this.onPressed,
    required this.child,
    this.height = 52,
    this.expand = false,
  });

  final VoidCallback? onPressed;
  final Widget child;
  final double height;

  /// Fill the available width.
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(16);
    final enabled = onPressed != null;
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: enabled ? AppPalette.brandGradient : null,
        color: enabled ? null : context.ink.muted,
        borderRadius: radius,
        boxShadow: enabled
            ? [
                BoxShadow(
                  color: AppPalette.brandIndigo.withValues(alpha: 0.32),
                  blurRadius: 22,
                  offset: const Offset(0, 9),
                ),
              ]
            : null,
      ),
      child: FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.white,
          disabledBackgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          minimumSize: Size(expand ? double.infinity : 0, height),
          padding: const EdgeInsets.symmetric(horizontal: 24),
          shape: RoundedRectangleBorder(borderRadius: radius),
          textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(fontSize: 16, fontWeight: FontWeight.w700),
        ),
        child: child,
      ),
    );
  }
}

/// Decoration for text typed straight onto the page (note title, checklist
/// rows): no fill, padding or outline in any state.
///
/// `InputDecoration.collapsed` alone isn't enough, because it only sets the
/// default border and the theme's rounded `focusedBorder` still appears on focus.
InputDecoration bareInputDecoration({String? hintText, TextStyle? hintStyle}) => InputDecoration(
      isCollapsed: true,
      hintText: hintText,
      hintStyle: hintStyle,
      filled: false,
      contentPadding: EdgeInsets.zero,
      border: InputBorder.none,
      enabledBorder: InputBorder.none,
      focusedBorder: InputBorder.none,
      disabledBorder: InputBorder.none,
      errorBorder: InputBorder.none,
      focusedErrorBorder: InputBorder.none,
    );

class EmptyState extends StatelessWidget {
  const EmptyState({super.key, required this.icon, required this.title, required this.message});

  /// An [Icon] or `AppIcon`; sized and tinted here.
  final Widget icon;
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
            decoration: BoxDecoration(
              gradient: AppPalette.brandGradient,
              borderRadius: BorderRadius.circular(28),
              boxShadow: [
                BoxShadow(
                  color: AppPalette.brandIndigo.withValues(alpha: 0.28),
                  blurRadius: 24,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: IconTheme.merge(data: const IconThemeData(size: 38, color: Colors.white), child: icon),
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
              fontSize: 12,
              letterSpacing: 1,
              fontWeight: FontWeight.w800,
              color: context.ink.inkMuted,
            ),
          ),
        ),
      );
}

/// 44 px rounded-square button holding one icon: header actions and sketch
/// tools. White with a hairline on the page, like the design's icon buttons.
///
/// [selected] gives it the soft-accent fill and accent ring used for the
/// active tool.
class RoundIconButton extends StatelessWidget {
  const RoundIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    required this.tooltip,
    this.size = 44,
    this.selected,
  });

  /// An [Icon], `AppIcon` or any small widget (e.g. a colour dot).
  final Widget icon;
  final VoidCallback? onPressed;
  final String tooltip;
  final double size;

  /// Null for a plain action button; true/false for a toggleable tool.
  final bool? selected;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final on = selected ?? false;
    final radius = BorderRadius.circular(size * 0.32);
    return Semantics(
      button: true,
      selected: selected,
      child: Tooltip(
        message: tooltip,
        child: SizedBox(
          width: size,
          height: size,
          child: Material(
            color: on ? ink.accentSoft : ink.panel,
            shape: RoundedRectangleBorder(
              borderRadius: radius,
              side: BorderSide(color: on ? ink.accent : ink.line, width: on ? 2 : 1),
            ),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: onPressed,
              child: Center(
                child: IconTheme.merge(
                  data: IconThemeData(size: 20, color: on ? ink.onAccentSoft : ink.inkBody),
                  child: icon,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Plain 40 px icon button for top bars.
class BarIconButton extends StatelessWidget {
  const BarIconButton({super.key, required this.icon, required this.tooltip, required this.onPressed, this.color});

  /// An [Icon] or `AppIcon`; colour comes from [color] and the enabled state.
  final Widget icon;
  final String tooltip;
  final VoidCallback? onPressed;
  final Color? color;

  @override
  Widget build(BuildContext context) => IconButton(
        tooltip: tooltip,
        onPressed: onPressed,
        iconSize: 22,
        icon: icon,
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
        icon: const Icon(Icons.chevron_left_rounded),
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
    final knob = value ? ink.onAccent : (context.isDark ? const Color(0xFF6B7192) : Colors.white);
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
            decoration: BoxDecoration(
              color: value ? null : track,
              gradient: value ? AppPalette.brandGradient : null,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                color: value ? Colors.white : knob,
                shape: BoxShape.circle,
                boxShadow: const [BoxShadow(color: Color(0x290F1222), blurRadius: 4, offset: Offset(0, 1))],
              ),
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

  /// An [Icon] or `AppIcon`; sized and tinted here.
  final Widget icon;
  final String label;
  final VoidCallback? onTap;
  final Color? background;
  final Color? foreground;
  final bool strike;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final fg = foreground ?? ink.inkBody;
    return InkSurface(
      color: background ?? ink.chipOnNote,
      radius: 10,
      onTap: onTap,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        IconTheme.merge(data: IconThemeData(size: 14, color: fg), child: icon),
        const SizedBox(width: 6),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: fg,
            decoration: strike ? TextDecoration.lineThrough : null,
          ),
        ),
      ]),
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
            label: labels?[i] ?? context.l10n.colourNumber('${i + 1}'),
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

  /// An [Icon] or `AppIcon`; sized and tinted here.
  final Widget icon;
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
            IconTheme.merge(data: IconThemeData(size: 22, color: color ?? ink.inkBody), child: icon),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: color ?? ink.ink)),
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
