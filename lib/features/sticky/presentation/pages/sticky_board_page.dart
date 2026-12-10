import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/ink_colors.dart';
import '../../../../core/utils/id.dart';
import '../../../../core/utils/view_status.dart';
import '../../../../core/widgets/common.dart';
import '../../../folders/domain/entities/folder_tree.dart';
import '../../../folders/presentation/cubit/folders_cubit.dart';
import '../../../notes/domain/entities/note.dart';
import '../../../notes/presentation/cubit/notes_cubit.dart';
import '../../../notes/presentation/pages/note_editor_page.dart';
import '../../../notes/presentation/widgets/note_actions.dart';
import '../cubit/sticky_board_cubit.dart';
import '../widgets/sticky_note.dart';
import '../../../../l10n/l10n.dart';

/// A board of notes laid out like sticky notes: drag to arrange, tap to open,
/// long-press for the usual note actions.
class StickyBoardPage extends StatefulWidget {
  const StickyBoardPage({super.key});

  static Future<void> open(BuildContext context) =>
      Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const StickyBoardPage()));

  /// New stickies start out yellow, like the paper kind.
  static const stickyColorIndex = 5; // Butter

  @override
  State<StickyBoardPage> createState() => _StickyBoardPageState();
}

class _StickyBoardPageState extends State<StickyBoardPage> {
  @override
  void initState() {
    super.initState();
    _forgetMissing();
  }

  /// Drops placements whose note is gone for good. Only trusted once the
  /// library has loaded, otherwise every sticky would look missing.
  void _forgetMissing() {
    final notes = context.read<NotesCubit>().state;
    if (notes.status != ViewStatus.ready) return;
    context.read<StickyBoardCubit>().forgetMissing({
      for (final n in notes.notes) n.id,
      for (final n in notes.trashed) n.id,
    });
  }

  Future<void> _newSticky() async {
    final board = context.read<StickyBoardCubit>();
    final draft = Note.create(id: newId(), colorIndex: StickyBoardPage.stickyColorIndex);
    board.stick(draft.id);
    await NoteEditorPage.open(context, draft: draft);
    if (!mounted) return;
    // A blank new note isn't saved; don't leave an empty spot for it.
    final saved = context.read<NotesCubit>().state.notes.any((n) => n.id == draft.id);
    if (!saved) board.unstick(draft.id);
  }

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final notes = context.select((NotesCubit c) => c.state.notes);
    final lockedFolders = context.select((FoldersCubit c) => c.state.folders.lockedIds());
    final board = context.watch<StickyBoardCubit>().state;

    final byId = {for (final n in notes) n.id: n};
    final stuck = [
      for (final p in board.placements)
        if (byId[p.noteId] case final note?) (placement: p, note: note),
    ];

    return Scaffold(
      appBar: AppBar(
        leading: const InkBackButton(),
        titleSpacing: 0,
        title: Text(context.l10n.stickyBoard, style: AppTheme.serif(size: 20, color: ink.ink)),
      ),
      floatingActionButton: stuck.isEmpty
          ? null
          : FloatingActionButton.extended(
              heroTag: 'new-sticky',
              onPressed: _newSticky,
              icon: const Icon(Icons.add_rounded),
              label: Text(context.l10n.newSticky),
            ),
      body: SafeArea(
        top: false,
        child: stuck.isEmpty
            ? Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    EmptyState(
                      icon: const Icon(Icons.sticky_note_2_outlined),
                      title: context.l10n.stickyEmptyTitle,
                      message: context.l10n.stickyEmptyMessage,
                    ),
                    FilledButton.icon(
                      onPressed: _newSticky,
                      icon: const Icon(Icons.add_rounded, size: 18),
                      label: Text(context.l10n.newSticky),
                    ),
                    const SizedBox(height: 48),
                  ],
                ),
              )
            : LayoutBuilder(
                builder: (context, constraints) {
                  // Leave the bottom strip free for the New sticky button.
                  final area = Size(constraints.maxWidth - 32, constraints.maxHeight - 104);
                  final side = math.min(180.0, math.max(136.0, area.width / 2.25));
                  final room = Size(math.max(1, area.width - side), math.max(1, area.height - side));

                  return CustomPaint(
                    painter: _DotGridPainter(ink.line),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          for (final (:placement, :note) in stuck)
                            _DraggableSticky(
                              key: ValueKey(note.id),
                              note: note,
                              locked: note.isLocked || lockedFolders.contains(note.folderId),
                              side: side,
                              left: placement.x * room.width,
                              top: placement.y * room.height,
                              room: room,
                              lifted: board.draggingId == note.id,
                            ),
                        ],
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}

class _DraggableSticky extends StatelessWidget {
  const _DraggableSticky({
    super.key,
    required this.note,
    required this.locked,
    required this.side,
    required this.left,
    required this.top,
    required this.room,
    required this.lifted,
  });

  final Note note;
  final bool locked;
  final double side;
  final double left;
  final double top;

  /// Free space the sticky's corner can move in, to turn pixels into fractions.
  final Size room;
  final bool lifted;

  @override
  Widget build(BuildContext context) {
    final board = context.read<StickyBoardCubit>();
    final title = note.title.trim().isEmpty ? context.l10n.untitledNote : note.title.trim();

    return Positioned(
      left: left,
      top: top,
      child: Semantics(
        button: true,
        label: [context.l10n.stickySemantics(title), if (locked) context.l10n.lockedState].join(', '),
        hint: context.l10n.stickyHint,
        child: GestureDetector(
          onTap: () => openNote(context, note, locked: locked),
          onLongPress: () => showNoteActions(context, note, locked: locked),
          onPanStart: (_) => board.startDrag(note.id),
          onPanUpdate: (d) => board.drag(Offset(d.delta.dx / room.width, d.delta.dy / room.height)),
          onPanEnd: (_) => board.endDrag(),
          onPanCancel: board.endDrag,
          child: StickyNote(note: note, locked: locked, size: side, lifted: lifted),
        ),
      ),
    );
  }
}

/// Faint dots behind the stickies, like a pin board.
class _DotGridPainter extends CustomPainter {
  const _DotGridPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    const gap = 22.0;
    for (var y = gap / 2; y < size.height; y += gap) {
      for (var x = gap / 2; x < size.width; x += gap) {
        canvas.drawCircle(Offset(x, y), 1.1, paint);
      }
    }
  }

  @override
  bool shouldRepaint(_DotGridPainter old) => old.color != color;
}
