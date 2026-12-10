import 'dart:io';

import 'package:flutter/material.dart';
import 'package:open_filex/open_filex.dart';

import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/ink_colors.dart';
import '../../domain/entities/attachment.dart';

class AttachmentStrip extends StatelessWidget {
  const AttachmentStrip({super.key, required this.attachments, required this.onRemove});

  final List<Attachment> attachments;
  final ValueChanged<Attachment> onRemove;

  Future<void> _confirmRemove(BuildContext context, Attachment a) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Remove attachment?'),
        content: Text(a.name.isEmpty ? 'This attachment will be removed from the note.' : a.name),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: ctx.ink.danger, foregroundColor: ctx.ink.paper),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Remove'),
          ),
        ],
      ),
    );
    if (ok == true) onRemove(a);
  }

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final brightness = Theme.of(context).brightness;
    return SizedBox(
      height: 102,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: attachments.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, i) {
          final a = attachments[i];
          if (a.isVisual) {
            return Semantics(
              button: true,
              label: a.kind == AttachmentKind.drawing ? 'Sketch attachment' : 'Image attachment',
              hint: 'Long-press to remove',
              child: GestureDetector(
                onTap: () =>
                    Navigator.of(context).push(MaterialPageRoute(builder: (_) => _ImageViewer(path: a.path))),
                onLongPress: () => _confirmRemove(context, a),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.file(
                    File(a.path),
                    width: 150,
                    height: 102,
                    fit: BoxFit.cover,
                    cacheWidth: 450,
                    errorBuilder: (_, __, ___) => Container(
                      width: 150,
                      color: ink.muted,
                      child: Icon(Icons.broken_image_outlined, color: ink.inkMuted),
                    ),
                  ),
                ),
              ),
            );
          }
          final isAudio = a.kind == AttachmentKind.audio;
          final tint = AppPalette.noteColor(isAudio ? 6 : 8, brightness);
          return Material(
            color: tint,
            borderRadius: BorderRadius.circular(14),
            child: InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: () => OpenFilex.open(a.path),
              onLongPress: () => _confirmRemove(context, a),
              child: Container(
                width: 102,
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Icon(isAudio ? Icons.music_note_outlined : Icons.insert_drive_file_outlined,
                        size: 20, color: ink.ink),
                    const SizedBox(height: 6),
                    Text(
                      a.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: ink.ink),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _ImageViewer extends StatelessWidget {
  const _ImageViewer({required this.path});
  final String path;

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(backgroundColor: Colors.black, foregroundColor: Colors.white),
        body: Center(child: InteractiveViewer(maxScale: 5, child: Image.file(File(path)))),
      );
}
