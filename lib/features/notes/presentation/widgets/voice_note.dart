import 'package:file_picker/file_picker.dart';
import 'package:flutter/widgets.dart';
import 'package:path/path.dart' as p;

import '../../../../core/di/injection.dart';
import '../../../../core/services/file_storage.dart';
import '../../../../core/utils/id.dart';
import '../../domain/entities/attachment.dart';
import '../../domain/entities/note.dart';
import '../pages/note_editor_page.dart';
import '../../../../l10n/l10n.dart';

/// Starts a "Voice note": a new note holding one audio clip.
///
/// For now the clip is picked from the device's audio files; recording in the
/// app needs a recorder plugin and microphone permission.
Future<void> startVoiceNote(BuildContext context, {String? folderId}) async {
  final title = context.l10n.voiceNoteTitle;
  final res = await FilePicker.pickFiles(type: FileType.audio);
  final path = res.firstOrNull?.path; // Empty when the picker is closed.
  if (path == null || !context.mounted) return;
  final stored = await sl<FileStorage>().importFile(path);
  if (!context.mounted) return;
  final draft = Note.create(id: newId(), folderId: folderId).copyWith(
    title: title,
    attachments: [Attachment(id: newId(), path: stored, kind: AttachmentKind.audio, name: p.basename(path))],
  );
  await NoteEditorPage.open(context, draft: draft);
}
