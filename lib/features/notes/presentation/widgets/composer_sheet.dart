import 'package:flutter/material.dart';

import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/ink_colors.dart';
import '../../../../core/widgets/common.dart';
import '../../../../core/widgets/ink_sheet.dart';
import '../../domain/entities/note.dart';
import '../pages/note_editor_page.dart';
import 'voice_note.dart';
import '../../../../l10n/l10n.dart';

/// "Start something new" — note, checklist, sketch or voice.
Future<void> showComposerSheet(BuildContext context, {String? folderId}) {
  final brightness = Theme.of(context).brightness;
  Color tint(int i) => AppPalette.noteColor(i, brightness);

  return showInkSheet<void>(
    context: context,
    title: context.l10n.startSomethingNew,
    builder: (ctx) => Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
      child: Row(
        children: [
          _ComposerTile(
            icon: const Icon(Icons.notes_rounded),
            label: context.l10n.note,
            color: tint(4),
            onTap: () {
              Navigator.pop(ctx);
              NoteEditorPage.open(context, folderId: folderId);
            },
          ),
          const SizedBox(width: 10),
          _ComposerTile(
            icon: const Icon(Icons.check_box_outlined),
            label: context.l10n.checklist,
            color: tint(1),
            onTap: () {
              Navigator.pop(ctx);
              NoteEditorPage.open(context, type: NoteType.checklist, folderId: folderId);
            },
          ),
          const SizedBox(width: 10),
          _ComposerTile(
            icon: const Icon(Icons.draw_outlined),
            label: context.l10n.sketch,
            color: tint(2),
            onTap: () {
              Navigator.pop(ctx);
              NoteEditorPage.open(context, startWithSketch: true, folderId: folderId);
            },
          ),
          const SizedBox(width: 10),
          _ComposerTile(
            icon: const Icon(Icons.mic_none_rounded),
            label: context.l10n.quickVoice,
            color: tint(7),
            onTap: () {
              Navigator.pop(ctx);
              startVoiceNote(context, folderId: folderId);
            },
          ),
        ],
      ),
    ),
  );
}

class _ComposerTile extends StatelessWidget {
  const _ComposerTile({required this.icon, required this.label, required this.color, required this.onTap});

  final Widget icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final fg = context.ink.ink;
    return Expanded(
      child: InkSurface(
        color: color,
        radius: 20,
        onTap: onTap,
        padding: const EdgeInsets.symmetric(vertical: 18),
        child: Column(
          children: [
            IconTheme.merge(data: IconThemeData(size: 26, color: fg), child: icon),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(label, maxLines: 1, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: fg)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
