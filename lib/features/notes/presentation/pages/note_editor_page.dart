import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:printing/printing.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/services/export_service.dart';
import '../../../../core/services/file_storage.dart';
import '../../../../core/services/notification_service.dart';
import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/ink_colors.dart';
import '../../../../core/utils/date_format.dart';
import '../../../../core/utils/id.dart';
import '../../../../core/widgets/common.dart';
import '../../../folders/domain/entities/folder_tree.dart';
import '../../../folders/presentation/cubit/folders_cubit.dart';
import '../../../security/presentation/widgets/lock_gate.dart';
import '../../domain/entities/attachment.dart';
import '../../domain/entities/note.dart';
import '../../domain/usecases/note_usecases.dart';
import '../cubit/note_editor_cubit.dart';
import '../cubit/notes_cubit.dart';
import '../widgets/attachment_strip.dart';
import '../widgets/checklist_editor.dart';
import '../widgets/format_bar.dart';
import '../widgets/note_sheets.dart';
import 'sketch_page.dart';

class NoteEditorPage extends StatelessWidget {
  const NoteEditorPage({super.key, this.startWithSketch = false});

  final bool startWithSketch;

  /// Opens an existing [note] or creates a new one, then refreshes the library.
  static Future<void> open(
    BuildContext context, {
    Note? note,
    NoteType type = NoteType.text,
    String? folderId,
    DateTime? reminderAt,
    bool startWithSketch = false,
  }) async {
    final initial = note ??
        Note.create(id: newId(), type: type, folderId: folderId, reminderAt: reminderAt);
    final notesCubit = context.read<NotesCubit>();
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => BlocProvider(
          create: (_) => NoteEditorCubit(
            initial: initial,
            isNew: note == null,
            saveNote: sl<SaveNote>(),
            moveToTrash: sl<MoveNoteToTrash>(),
          ),
          child: NoteEditorPage(startWithSketch: startWithSketch),
        ),
      ),
    );
    await notesCubit.load();
  }

  @override
  Widget build(BuildContext context) => _EditorView(startWithSketch: startWithSketch);
}

enum _MenuAction { lock, folder, gallery, camera, file, audio, sketch, share, pdf, delete }

class _EditorView extends StatefulWidget {
  const _EditorView({required this.startWithSketch});
  final bool startWithSketch;

  @override
  State<_EditorView> createState() => _EditorViewState();
}

class _EditorViewState extends State<_EditorView> {
  late final QuillController _quill;
  late final TextEditingController _title;
  bool _discarded = false;

  NoteEditorCubit get _cubit => context.read<NoteEditorCubit>();

  @override
  void initState() {
    super.initState();
    final note = _cubit.state.note;
    _title = TextEditingController(text: note.title);
    _quill = QuillController(
      document: _documentFrom(note.content, note.plainText),
      selection: const TextSelection.collapsed(offset: 0),
    );
    if (widget.startWithSketch) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _addSketch());
    }
  }

  @override
  void dispose() {
    _quill.dispose();
    _title.dispose();
    super.dispose();
  }

  Document _documentFrom(String content, String fallback) {
    if (content.isEmpty) {
      return fallback.isEmpty ? Document() : (Document()..insert(0, fallback));
    }
    try {
      return Document.fromJson(jsonDecode(content) as List);
    } catch (_) {
      return Document()..insert(0, fallback);
    }
  }

  Future<void> _persist() async {
    if (_discarded) return;
    final isText = _cubit.state.note.type == NoteType.text;
    await _cubit.save(
      title: _title.text,
      content: isText ? jsonEncode(_quill.document.toDelta().toJson()) : null,
      plainText: isText ? _quill.document.toPlainText().trim() : null,
    );
  }

  // ── Actions ─────────────────────────────────────────────────────

  Future<void> _pickReminder() async {
    final choice = await showReminderSheet(context, current: _cubit.state.note.reminderAt);
    if (choice == null) return;
    if (choice.at != null) await sl<NotificationService>().requestPermissions();
    _cubit.edit((n) => n.copyWith(reminderAt: () => choice.at));
  }

  Future<void> _pickColor() async {
    final i = await showNoteColorSheet(context, selected: _cubit.state.note.colorIndex);
    if (i != null) _cubit.edit((n) => n.copyWith(colorIndex: i));
  }

  Future<void> _addAttachment(String sourcePath, AttachmentKind kind) async {
    final stored = await sl<FileStorage>().importFile(sourcePath);
    _cubit.edit((n) => n.copyWith(attachments: [
          ...n.attachments,
          Attachment(id: newId(), path: stored, kind: kind, name: p.basename(sourcePath)),
        ]));
  }

  Future<void> _addSketch() async {
    final path = await Navigator.of(context).push<String>(
      MaterialPageRoute(fullscreenDialog: true, builder: (_) => const SketchPage()),
    );
    if (path == null) return;
    _cubit.edit((n) => n.copyWith(attachments: [
          ...n.attachments,
          Attachment(id: newId(), path: path, kind: AttachmentKind.drawing, name: 'Sketch'),
        ]));
  }

  Future<void> _onMenu(_MenuAction action) async {
    final note = _cubit.state.note;
    switch (action) {
      case _MenuAction.lock:
        if (!note.isLocked && !await LockGate.ensurePin(context)) return;
        _cubit.edit((n) => n.copyWith(isLocked: !n.isLocked));
        if (mounted) showSnack(context, note.isLocked ? 'Note unlocked' : 'Note locked');
      case _MenuAction.folder:
        final choice = await showFolderPicker(context, current: note.folderId);
        if (choice != null) _cubit.edit((n) => n.copyWith(folderId: () => choice.id));
      case _MenuAction.gallery:
      case _MenuAction.camera:
        final img = await ImagePicker().pickImage(
          source: action == _MenuAction.camera ? ImageSource.camera : ImageSource.gallery,
          imageQuality: 85,
          maxWidth: 2400,
        );
        if (img != null) await _addAttachment(img.path, AttachmentKind.image);
      case _MenuAction.file:
      case _MenuAction.audio:
        final res = await FilePicker.pickFiles(
          type: action == _MenuAction.audio ? FileType.audio : FileType.any,
        );
        final path = res?.single.path;
        if (path != null) {
          await _addAttachment(path, action == _MenuAction.audio ? AttachmentKind.audio : AttachmentKind.file);
        }
      case _MenuAction.sketch:
        await _addSketch();
      case _MenuAction.share:
        await _persist();
        final shared = _cubit.state.note;
        final body = shared.type == NoteType.text ? _quill.document.toPlainText().trim() : shared.previewText;
        final text = [shared.title.trim(), body].where((s) => s.isNotEmpty).join('\n\n');
        final files = shared.visualAttachments.map((a) => XFile(a.path)).toList();
        if (text.isEmpty && files.isEmpty) {
          if (mounted) showSnack(context, 'Nothing to share yet');
          return;
        }
        await SharePlus.instance.share(ShareParams(
          subject: shared.title.trim().isEmpty ? null : shared.title.trim(),
          text: text.isEmpty ? null : text,
          files: files.isEmpty ? null : files,
        ));
      case _MenuAction.pdf:
        await _persist();
        final exported = _cubit.state.note;
        final bytes = await sl<ExportService>().noteToPdf(exported);
        final name = exported.title.trim().isEmpty ? 'note' : exported.title.trim().replaceAll(RegExp(r'[^\w\- ]'), '');
        await Printing.sharePdf(bytes: bytes, filename: '$name.pdf');
      case _MenuAction.delete:
        await _cubit.moveToTrash();
        _discarded = true;
        if (mounted) Navigator.of(context).pop();
    }
  }

  // ── UI ──────────────────────────────────────────────────────────

  DefaultStyles _editorStyles(BuildContext context) {
    final ink = context.ink;
    final body = (Theme.of(context).textTheme.bodyMedium ?? const TextStyle())
        .copyWith(fontSize: 15, height: 1.6, color: ink.ink);
    return DefaultStyles(
      paragraph: DefaultTextBlockStyle(body, HorizontalSpacing.zero, const VerticalSpacing(0, 10), VerticalSpacing.zero, null),
      h1: DefaultTextBlockStyle(
        AppTheme.serif(size: 24, color: ink.ink, height: 1.25),
        HorizontalSpacing.zero,
        const VerticalSpacing(8, 6),
        VerticalSpacing.zero,
        null,
      ),
      h2: DefaultTextBlockStyle(
        AppTheme.serif(size: 19, color: ink.ink, height: 1.3),
        HorizontalSpacing.zero,
        const VerticalSpacing(6, 4),
        VerticalSpacing.zero,
        null,
      ),
      placeHolder: DefaultTextBlockStyle(
        body.copyWith(color: ink.inkMuted),
        HorizontalSpacing.zero,
        VerticalSpacing.zero,
        VerticalSpacing.zero,
        null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<NoteEditorCubit, NoteEditorState>(
      listenWhen: (a, b) => b.error != null && a.error != b.error,
      listener: (context, state) => showSnack(context, "Couldn't save: ${state.error}"),
      builder: (context, state) {
        final note = state.note;
        final ink = context.ink;
        final bg = AppPalette.noteColor(note.colorIndex, Theme.of(context).brightness);
        final folders = context.select((FoldersCubit c) => c.state.folders);
        final folderPath = note.folderId == null ? null : folders.pathOf(note.folderId!);
        final caption = Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
          child: Text(
            state.isNew ? 'New note' : 'Edited ${friendlyDate(note.updatedAt)}',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 11, color: ink.inkMuted),
          ),
        );

        final header = Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
              child: TextField(
                controller: _title,
                maxLines: null,
                textCapitalization: TextCapitalization.sentences,
                textInputAction: TextInputAction.next,
                style: AppTheme.serif(size: 28, color: ink.ink, height: 1.15),
                decoration: InputDecoration.collapsed(
                  hintText: 'Title',
                  filled: false,
                  hintStyle: AppTheme.serif(size: 28, color: ink.inkMuted.withValues(alpha: 0.6), height: 1.15),
                ),
              ),
            ),
            _MetaChips(
              note: note,
              folderPath: folderPath,
              onReminderTap: _pickReminder,
              onFolderTap: () => _onMenu(_MenuAction.folder),
            ),
            if (note.attachments.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: AttachmentStrip(
                  attachments: note.attachments,
                  onRemove: (a) => _cubit.edit((n) => n.copyWith(
                        attachments: n.attachments.where((x) => x.id != a.id).toList(),
                      )),
                ),
              ),
          ],
        );

        return PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, _) async {
            if (didPop) return;
            await _persist();
            if (context.mounted) Navigator.of(context).pop();
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            color: bg,
            child: Scaffold(
              backgroundColor: Colors.transparent,
              appBar: AppBar(
                backgroundColor: Colors.transparent,
                leading: const InkBackButton(),
                actions: [
                  BarIconButton(
                    tooltip: note.isPinned ? 'Unpin' : 'Pin',
                    icon: note.isPinned ? Icons.push_pin_rounded : Icons.push_pin_outlined,
                    onPressed: () => _cubit.edit((n) => n.copyWith(isPinned: !n.isPinned)),
                  ),
                  BarIconButton(
                    tooltip: 'Reminder',
                    icon: note.hasActiveReminder ? Icons.alarm_on_rounded : Icons.alarm_outlined,
                    onPressed: _pickReminder,
                  ),
                  BarIconButton(tooltip: 'Note colour', icon: Icons.palette_outlined, onPressed: _pickColor),
                  _MoreMenu(note: note, onSelected: _onMenu),
                  const SizedBox(width: 4),
                ],
              ),
              body: note.type == NoteType.text
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        header,
                        Expanded(
                          child: QuillEditor.basic(
                            controller: _quill,
                            config: QuillEditorConfig(
                              placeholder: 'Start writing…',
                              padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                              customStyles: _editorStyles(context),
                            ),
                          ),
                        ),
                        FormatBar(controller: _quill, trailing: caption),
                      ],
                    )
                  : SafeArea(
                      top: false,
                      child: Column(
                        children: [
                          Expanded(
                            child: ChecklistEditor(
                              header: header,
                              items: note.checklist,
                              onChanged: (items) => _cubit.edit((n) => n.copyWith(checklist: items)),
                            ),
                          ),
                          caption,
                        ],
                      ),
                    ),
            ),
          ),
        );
      },
    );
  }
}

class _MoreMenu extends StatelessWidget {
  const _MoreMenu({required this.note, required this.onSelected});
  final Note note;
  final ValueChanged<_MenuAction> onSelected;

  PopupMenuItem<_MenuAction> _item(BuildContext context, _MenuAction value, IconData icon, String label,
          {bool destructive = false}) {
    final color = destructive ? context.ink.danger : context.ink.ink;
    return PopupMenuItem(
      value: value,
      child: Row(children: [
        Icon(icon, size: 20, color: color),
        const SizedBox(width: 14),
        Text(label, style: TextStyle(color: color)),
      ]),
    );
  }

  @override
  Widget build(BuildContext context) => PopupMenuButton<_MenuAction>(
        tooltip: 'More options',
        icon: Icon(Icons.more_vert_rounded, color: context.ink.ink),
        onSelected: onSelected,
        itemBuilder: (context) => [
          _item(context, _MenuAction.lock, note.isLocked ? Icons.lock_open_rounded : Icons.lock_outline_rounded,
              note.isLocked ? 'Unlock note' : 'Lock note'),
          _item(context, _MenuAction.folder, Icons.drive_file_move_outline, 'Move to folder'),
          const PopupMenuDivider(),
          _item(context, _MenuAction.gallery, Icons.photo_outlined, 'Add photo'),
          _item(context, _MenuAction.camera, Icons.photo_camera_outlined, 'Take photo'),
          _item(context, _MenuAction.sketch, Icons.draw_outlined, 'Add sketch'),
          _item(context, _MenuAction.audio, Icons.music_note_outlined, 'Attach audio'),
          _item(context, _MenuAction.file, Icons.attach_file_rounded, 'Attach file'),
          const PopupMenuDivider(),
          _item(context, _MenuAction.share, Icons.ios_share_rounded, 'Share'),
          _item(context, _MenuAction.pdf, Icons.picture_as_pdf_outlined, 'Export as PDF'),
          _item(context, _MenuAction.delete, Icons.delete_outline_rounded, 'Move to trash', destructive: true),
        ],
      );
}

class _MetaChips extends StatelessWidget {
  const _MetaChips({
    required this.note,
    required this.folderPath,
    required this.onReminderTap,
    required this.onFolderTap,
  });

  final Note note;
  final String? folderPath;
  final VoidCallback onReminderTap;
  final VoidCallback onFolderTap;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final reminder = note.reminderAt;
    final dueToday = note.hasActiveReminder && DateUtils.isSameDay(reminder, DateTime.now());

    final chips = <Widget>[
      if (folderPath != null)
        MetaChip(icon: Icons.folder_outlined, label: folderPath!, onTap: onFolderTap),
      if (reminder != null)
        MetaChip(
          icon: note.hasActiveReminder ? Icons.alarm_rounded : Icons.alarm_off_rounded,
          label: reminderLabel(reminder),
          onTap: onReminderTap,
          strike: !note.hasActiveReminder,
          // Due today: highlight in the reminder colour.
          background: dueToday ? ink.reminder : null,
          foreground: dueToday ? (context.isDark ? const Color(0xFF2A1405) : Colors.white) : null,
        ),
      if (note.isLocked) const MetaChip(icon: Icons.lock_outline_rounded, label: 'Locked'),
    ];
    if (chips.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
      child: Wrap(spacing: 8, runSpacing: 8, children: chips),
    );
  }
}
