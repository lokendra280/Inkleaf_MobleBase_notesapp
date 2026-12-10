import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/ink_colors.dart';
import '../../../../core/widgets/common.dart';
import '../../../notes/domain/entities/note.dart';
import '../../../../l10n/l10n.dart';

/// One note drawn as a square paper sticky: note colour, a strip of tape, a
/// slight tilt and a curled corner. [lifted] is the "picked up" look while it
/// is being dragged.
class StickyNote extends StatelessWidget {
  const StickyNote({super.key, required this.note, required this.locked, required this.size, this.lifted = false});

  final Note note;
  final bool locked;
  final double size;
  final bool lifted;

  /// A small, stable tilt per note (−2.4° to +2.4°) so the board looks hand
  /// placed. Derived from the id's characters rather than [String.hashCode],
  /// which isn't guaranteed to be the same between app launches.
  static double tiltOf(String id) {
    final sum = id.codeUnits.fold<int>(0, (a, b) => a + b);
    return ((sum % 7) - 3) * 0.8 * math.pi / 180;
  }

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final paper = AppPalette.noteColor(note.colorIndex, Theme.of(context).brightness);
    const curl = Radius.circular(22);

    return AnimatedRotation(
      turns: lifted ? 0 : tiltOf(note.id) / (2 * math.pi),
      duration: const Duration(milliseconds: 160),
      child: AnimatedScale(
        scale: lifted ? 1.05 : 1,
        duration: const Duration(milliseconds: 160),
        curve: Curves.easeOutCubic,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: paper,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(4),
              topRight: Radius.circular(4),
              bottomLeft: Radius.circular(4),
              bottomRight: curl,
            ),
            border: note.colorIndex == 0 ? Border.all(color: ink.line) : null,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: lifted ? 0.22 : (context.isDark ? 0.4 : 0.12)),
                blurRadius: lifted ? 22 : 10,
                offset: Offset(0, lifted ? 12 : 4),
              ),
            ],
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned.fill(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(14, 20, 14, 14),
                  child: _StickyContent(note: note, locked: locked),
                ),
              ),
              Positioned(top: -7, left: size / 2 - 26, child: const _Tape()),
            ],
          ),
        ),
      ),
    );
  }
}

class _Tape extends StatelessWidget {
  const _Tape();

  @override
  Widget build(BuildContext context) => Transform.rotate(
        angle: -0.07,
        child: Container(
          width: 52,
          height: 16,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: context.isDark ? 0.16 : 0.6),
            borderRadius: BorderRadius.circular(2),
            border: Border.all(color: Colors.black.withValues(alpha: 0.04)),
          ),
        ),
      );
}

class _StickyContent extends StatelessWidget {
  const _StickyContent({required this.note, required this.locked});

  final Note note;
  final bool locked;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final title = note.title.trim();
    final body = TextStyle(fontSize: 13, height: 1.35, color: ink.inkBody);

    final Widget content;
    if (locked) {
      content = Row(children: [
        AppIcon(AppIcons.lock, size: 14, color: ink.inkBody),
        const SizedBox(width: 6),
        Text(context.l10n.locked, style: body),
      ]);
    } else if (note.type == NoteType.checklist && note.checklist.isNotEmpty) {
      content = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final item in note.checklist.take(5))
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Row(children: [
                Icon(
                  item.done ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded,
                  size: 14,
                  color: item.done ? ink.accent : ink.inkMuted,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    item.text,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: body.copyWith(
                      fontSize: 12.5,
                      decoration: item.done ? TextDecoration.lineThrough : null,
                      color: item.done ? ink.inkMuted : ink.inkBody,
                    ),
                  ),
                ),
              ]),
            ),
        ],
      );
    } else {
      final text = note.previewText.trim();
      content = Text(
        text.isEmpty && title.isEmpty ? context.l10n.emptyNote : text,
        overflow: TextOverflow.fade,
        style: text.isEmpty ? body.copyWith(color: ink.inkMuted) : body,
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (title.isNotEmpty) ...[
          Text(
            title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: AppTheme.serif(size: 15, color: ink.ink, height: 1.2),
          ),
          const SizedBox(height: 6),
        ],
        // A sticky shows as much as fits; the rest is clipped, never overflowed.
        Expanded(
          child: SingleChildScrollView(physics: const NeverScrollableScrollPhysics(), child: content),
        ),
      ],
    );
  }
}
