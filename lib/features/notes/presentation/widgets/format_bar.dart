import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/ink_colors.dart';
import '../../../../l10n/l10n.dart';

/// Text colours offered by the toolbar. Mid-tones, so they stay readable
/// on every note colour in both light and dark mode.
const _textColors = <(String, Color)>[
  ('Ember', Color(0xFFE36414)),
  ('Rose', Color(0xFFD1495B)),
  ('Gold', Color(0xFFC99A2E)),
  ('Fern', Color(0xFF3E9A6E)),
  ('Sky', Color(0xFF4F86B8)),
  ('Plum', Color(0xFF8E6CC3)),
];

enum _TextSize { body, heading, title }

/// Inkleaf's compact rich-text toolbar: B · I · U · Aa · colour · bullets ·
/// checklist · undo. Rebuilds from the [QuillController] it listens to.
class FormatBar extends StatelessWidget {
  const FormatBar({super.key, required this.controller, this.trailing});

  final QuillController controller;

  /// Optional caption under the buttons ("Edited 9:12 AM").
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: ink.paper,
        border: Border(top: BorderSide(color: ink.line)),
      ),
      child: SafeArea(
        top: false,
        child: ListenableBuilder(
          listenable: controller,
          builder: (context, _) {
            final attrs = controller.getSelectionStyle().attributes;
            bool has(Attribute a) => attrs[a.key]?.value == a.value;
            final list = attrs[Attribute.list.key]?.value;
            final header = attrs[Attribute.header.key]?.value as int?;
            final colorHex = attrs[Attribute.color.key]?.value as String?;

            void toggle(Attribute a, bool active) =>
                controller.formatSelection(active ? Attribute.clone(a, null) : a);

            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 8, 12, 2),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _FormatButton(
                        label: context.l10n.bold,
                        active: has(Attribute.bold),
                        onTap: () => toggle(Attribute.bold, has(Attribute.bold)),
                        child: const Text('B', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
                      ),
                      _FormatButton(
                        label: context.l10n.italic,
                        active: has(Attribute.italic),
                        onTap: () => toggle(Attribute.italic, has(Attribute.italic)),
                        child: Text('I', style: AppTheme.serif(size: 17).copyWith(fontStyle: FontStyle.italic)),
                      ),
                      _FormatButton(
                        label: context.l10n.underline,
                        active: has(Attribute.underline),
                        onTap: () => toggle(Attribute.underline, has(Attribute.underline)),
                        child: const Text('U', style: TextStyle(fontSize: 16, decoration: TextDecoration.underline)),
                      ),
                      _SizeButton(
                        current: switch (header) { 1 => _TextSize.title, 2 => _TextSize.heading, _ => _TextSize.body },
                        onSelected: (s) => controller.formatSelection(switch (s) {
                          _TextSize.title => Attribute.h1,
                          _TextSize.heading => Attribute.h2,
                          _TextSize.body => Attribute.header,
                        }),
                      ),
                      _ColorButton(
                        current: _parseHex(colorHex),
                        onSelected: (c) => controller.formatSelection(ColorAttribute(c == null ? null : _toHex(c))),
                      ),
                      _FormatButton(
                        label: context.l10n.bulletedList,
                        active: list == Attribute.ul.value,
                        onTap: () => toggle(Attribute.ul, list == Attribute.ul.value),
                        child: const Icon(Icons.format_list_bulleted_rounded, size: 20),
                      ),
                      _FormatButton(
                        label: context.l10n.checklist,
                        active: list == 'unchecked' || list == 'checked',
                        onTap: () => toggle(Attribute.unchecked, list == 'unchecked' || list == 'checked'),
                        child: const Icon(Icons.check_box_outlined, size: 20),
                      ),
                      _FormatButton(
                        label: context.l10n.undo,
                        enabled: controller.hasUndo,
                        onTap: controller.hasUndo ? controller.undo : null,
                        child: const Icon(Icons.undo_rounded, size: 20),
                      ),
                    ],
                  ),
                ),
                if (trailing != null) trailing!,
              ],
            );
          },
        ),
      ),
    );
  }

  static String _toHex(Color c) => '#${(c.toARGB32() & 0xFFFFFF).toRadixString(16).padLeft(6, '0').toUpperCase()}';

  static Color? _parseHex(String? hex) {
    if (hex == null || !hex.startsWith('#') || hex.length != 7) return null;
    final v = int.tryParse(hex.substring(1), radix: 16);
    return v == null ? null : Color(0xFF000000 | v);
  }
}

class _FormatButton extends StatelessWidget {
  const _FormatButton({
    required this.label,
    required this.child,
    this.onTap,
    this.active = false,
    this.enabled = true,
  });

  final String label;
  final Widget child;

  /// Null when a parent (e.g. a popup menu) handles the tap.
  final VoidCallback? onTap;
  final bool active;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final fg = !enabled ? ink.inkMuted.withValues(alpha: 0.5) : (active ? ink.onAccentSoft : ink.ink);
    return Tooltip(
      message: label,
      child: Semantics(
        button: true,
        toggled: active,
        enabled: enabled,
        label: label,
        excludeSemantics: true,
        child: Material(
          color: active ? ink.accentSoft : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          child: InkWell(
            borderRadius: BorderRadius.circular(10),
            canRequestFocus: false,
            onTap: onTap,
            child: SizedBox.square(
              dimension: 38,
              child: Center(
                child: IconTheme.merge(
                  data: IconThemeData(color: fg),
                  child: DefaultTextStyle.merge(style: TextStyle(color: fg), child: child),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SizeButton extends StatelessWidget {
  const _SizeButton({required this.current, required this.onSelected});

  final _TextSize current;
  final ValueChanged<_TextSize> onSelected;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    return PopupMenuButton<_TextSize>(
      tooltip: context.l10n.textSize,
      initialValue: current,
      onSelected: onSelected,
      position: PopupMenuPosition.over,
      itemBuilder: (_) => [
        PopupMenuItem(value: _TextSize.title, child: Text(context.l10n.textStyleTitle, style: AppTheme.serif(size: 22, color: ink.ink))),
        PopupMenuItem(value: _TextSize.heading, child: Text(context.l10n.textStyleHeading, style: AppTheme.serif(size: 18, color: ink.ink))),
        PopupMenuItem(value: _TextSize.body, child: Text(context.l10n.textStyleBody, style: TextStyle(fontSize: 15, color: ink.ink))),
      ],
      child: _FormatButton(
        label: context.l10n.textSize,
        active: current != _TextSize.body,
        child: const Text('Aa', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
      ),
    );
  }
}

class _ColorButton extends StatelessWidget {
  const _ColorButton({required this.current, required this.onSelected});

  final Color? current;

  /// `null` resets to the default text colour.
  final ValueChanged<Color?> onSelected;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    Widget dot(Color c, {double size = 18}) =>
        Container(width: size, height: size, decoration: BoxDecoration(color: c, shape: BoxShape.circle));

    return PopupMenuButton<int>(
      tooltip: context.l10n.textColour,
      position: PopupMenuPosition.over,
      onSelected: (i) => onSelected(i < 0 ? null : _textColors[i].$2),
      itemBuilder: (_) => [
        PopupMenuItem(
          value: -1,
          child: Row(children: [
            Container(
              width: 18,
              height: 18,
              decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: ink.inkMuted, width: 2)),
            ),
            const SizedBox(width: 12),
            Text(context.l10n.defaultColour),
          ]),
        ),
        for (var i = 0; i < _textColors.length; i++)
          PopupMenuItem(
            value: i,
            child: Row(children: [dot(_textColors[i].$2), const SizedBox(width: 12), Text(context.l10n.textColorName(_textColors[i].$1))]),
          ),
      ],
      child: _FormatButton(
        label: context.l10n.textColour,
        child: dot(current ?? _textColors.first.$2),
      ),
    );
  }
}
