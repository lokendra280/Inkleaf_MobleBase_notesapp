import 'dart:io';

import 'package:flutter/material.dart';

import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/ink_colors.dart';
import '../../../../core/utils/date_format.dart';
import '../../domain/entities/note.dart';
import '../../../../core/widgets/common.dart';
import '../../../../l10n/l10n.dart';

class NoteCard extends StatelessWidget {
  const NoteCard({
    super.key,
    required this.note,
    required this.locked,
    required this.onTap,
    this.onLongPress,
    this.folderName,
  });

  final Note note;

  /// True when the note itself or one of its folders is locked.
  final bool locked;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;
  final String? folderName;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final bg = AppPalette.noteColor(note.colorIndex, Theme.of(context).brightness);
    final images = note.visualAttachments;
    final title = note.title.trim();

    return Semantics(
      button: true,
      label: [
        title.isEmpty ? context.l10n.untitledNote : title,
        if (locked) 'locked',
        if (note.isPinned) 'pinned',
        if (note.hasActiveReminder) context.l10n.hasReminder,
      ].join(', '),
      child: InkSurface(
        color: bg,
        radius: 20,
        border: note.colorIndex == 0 ? BorderSide(color: ink.line) : null,
        onTap: onTap,
        onLongPress: onLongPress,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (!locked && images.isNotEmpty)
              Image.file(
                File(images.first.path),
                height: 120,
                fit: BoxFit.cover,
                cacheHeight: 360,
                errorBuilder: (_, __, ___) => const SizedBox.shrink(),
              ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (title.isNotEmpty) ...[
                    ExcludeSemantics(
                      child: Text(
                        title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTheme.serif(size: 16, color: ink.ink, height: 1.25),
                      ),
                    ),
                    const SizedBox(height: 7),
                  ],
                  if (locked)
                    const _LockedBody()
                  else if (note.type == NoteType.checklist)
                    _ChecklistPreview(note: note)
                  else if (note.plainText.trim().isNotEmpty)
                    Text(
                      note.plainText.trim(),
                      maxLines: 7,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 13, height: 1.45, color: ink.inkBody),
                    ),
                  const SizedBox(height: 8),
                  _Meta(note: note, folderName: folderName),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LockedBody extends StatelessWidget {
  const _LockedBody();

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    return CustomPaint(
      painter: _DashedBorderPainter(color: ink.inkMuted, radius: 10),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        child: Row(
          children: [
            AppIcon(AppIcons.lock, size: 14, color: ink.inkBody),
            const SizedBox(width: 6),
            Text(context.l10n.locked, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: ink.inkBody)),
          ],
        ),
      ),
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  _DashedBorderPainter({required this.color, required this.radius});
  final Color color;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;
    final path = Path()..addRRect(RRect.fromRectAndRadius(Offset.zero & size, Radius.circular(radius)).deflate(0.75));
    for (final metric in path.computeMetrics()) {
      var d = 0.0;
      while (d < metric.length) {
        canvas.drawPath(metric.extractPath(d, d + 4), paint);
        d += 7;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedBorderPainter old) => old.color != color;
}

class _ChecklistPreview extends StatelessWidget {
  const _ChecklistPreview({required this.note});
  final Note note;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final items = note.checklist.where((i) => i.text.trim().isNotEmpty).toList();
    final done = items.where((i) => i.done).length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final item in items.take(5))
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 3),
            child: Row(
              children: [
                _CheckDot(done: item.done),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    item.text,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: item.done ? ink.inkMuted : ink.ink,
                      decoration: item.done ? TextDecoration.lineThrough : null,
                    ),
                  ),
                ),
              ],
            ),
          ),
        if (items.length > 5)
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Text(context.l10n.moreItems('${items.length - 5}'), style: TextStyle(fontSize: 12, color: ink.inkMuted)),
          ),
        if (items.isNotEmpty) ...[
          const SizedBox(height: 7),
          ProgressLine(value: done / items.length),
        ],
      ],
    );
  }
}

class _CheckDot extends StatelessWidget {
  const _CheckDot({required this.done});
  final bool done;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    return SizedBox.square(
      dimension: 16,
      child: done
          ? Container(
              decoration: BoxDecoration(color: AppPalette.cyan, borderRadius: BorderRadius.circular(5)),
              child: const Icon(Icons.check_rounded, size: 12, color: Colors.white),
            )
          : Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                border: Border.all(color: ink.accent.withValues(alpha: 0.45), width: 2),
              ),
            ),
    );
  }
}

/// 4 px rounded progress bar in the accent colour.
class ProgressLine extends StatelessWidget {
  const ProgressLine({super.key, required this.value});
  final double value;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    return Semantics(
      value: context.l10n.percentDone('${(value * 100).round()}'),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(2),
        child: LinearProgressIndicator(
          value: value,
          minHeight: 4,
          color: ink.accent,
          backgroundColor: context.isDark ? ink.line : ink.accent.withValues(alpha: 0.15),
        ),
      ),
    );
  }
}

class _Meta extends StatelessWidget {
  const _Meta({required this.note, this.folderName});
  final Note note;
  final String? folderName;

  @override
  Widget build(BuildContext context) {
    final color = context.ink.inkMuted;
    final date = friendlyDate(context.l10n, note.updatedAt);
    final label = folderName == null ? date : '$date · $folderName';
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: color),
            overflow: TextOverflow.ellipsis,
          ),
        ),
        if (note.attachments.isNotEmpty) AppIcon(AppIcons.attach, size: 13, color: color),
        if (note.hasActiveReminder) ...[
          const SizedBox(width: 4),
          AppIcon(AppIcons.reminder, size: 13, color: color),
        ],
        if (note.isPinned) ...[
          const SizedBox(width: 4),
          AppIcon(AppIcons.pin, size: 13, color: color),
        ],
      ],
    );
  }
}
