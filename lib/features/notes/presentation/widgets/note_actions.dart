import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/theme/app_palette.dart';
import '../../../../core/widgets/common.dart';
import '../../../../core/widgets/ink_sheet.dart';
import '../../../folders/domain/entities/folder_tree.dart';
import '../../../folders/presentation/cubit/folders_cubit.dart';
import '../../../security/presentation/widgets/lock_gate.dart';
import '../../../sticky/presentation/cubit/sticky_board_cubit.dart';
import '../../../sticky/presentation/pages/sticky_board_page.dart';
import '../../domain/entities/note.dart';
import '../cubit/notes_cubit.dart';
import '../pages/note_editor_page.dart';
import 'note_card.dart';
import 'note_sheets.dart';
import '../../../../l10n/l10n.dart';

/// Opens a note, asking for the PIN first if it is locked.
Future<void> openNote(BuildContext context, Note note, {required bool locked}) async {
  if (locked && !await LockGate.unlock(context)) return;
  if (!context.mounted) return;
  await NoteEditorPage.open(context, note: note);
}

/// Long-press sheet: colour, pin, move, share, trash.
Future<void> showNoteActions(BuildContext context, Note note, {required bool locked}) {
  final notes = context.read<NotesCubit>();
  final board = context.read<StickyBoardCubit>();
  final onBoard = board.state.contains(note.id);
  final brightness = Theme.of(context).brightness;
  final title = note.title.trim().isEmpty ? context.l10n.untitledNote : note.title.trim();

  return showInkSheet<void>(
    context: context,
    title: title,
    builder: (ctx) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 10),
          child: ColorSwatchRow(
            size: 30,
            spacing: 8,
            colors: [for (var i = 0; i < AppPalette.noteColors.length; i++) AppPalette.noteColor(i, brightness)],
            labels: [for (var i = 0; i < AppPalette.noteColors.length; i++) context.l10n.noteColorName(i)],
            selected: note.colorIndex,
            onSelected: (i) {
              Navigator.pop(ctx);
              notes.update(note.copyWith(colorIndex: i));
            },
          ),
        ),
        SheetAction(
          icon: const AppIcon(AppIcons.pin),
          label: note.isPinned ? context.l10n.unpin : context.l10n.pinToTop,
          onTap: () {
            Navigator.pop(ctx);
            notes.update(note.copyWith(isPinned: !note.isPinned));
          },
        ),
        SheetAction(
          icon: const Icon(Icons.sticky_note_2_outlined),
          label: onBoard ? context.l10n.removeFromStickyBoard : context.l10n.addToStickyBoard,
          onTap: () {
            Navigator.pop(ctx);
            board.toggle(note.id);
            if (!onBoard) {
              showSnack(context, context.l10n.addedToStickyBoard,
                  actionLabel: context.l10n.view, onAction: () => StickyBoardPage.open(context));
            }
          },
        ),
        SheetAction(
          icon: const AppIcon(AppIcons.moveToFolder),
          label: context.l10n.moveToFolder,
          onTap: () async {
            Navigator.pop(ctx);
            final choice = await showFolderPicker(context, current: note.folderId);
            if (choice != null) notes.update(note.copyWith(folderId: () => choice.id));
          },
        ),
        // Locked notes can't be shared without unlocking them first.
        if (!locked)
          SheetAction(
            icon: const Icon(Icons.ios_share_rounded),
            label: context.l10n.share,
            onTap: () {
              Navigator.pop(ctx);
              final text = [note.title.trim(), note.previewText.trim()].where((s) => s.isNotEmpty).join('\n\n');
              if (text.isEmpty) {
                showSnack(context, context.l10n.nothingToShare);
                return;
              }
              SharePlus.instance.share(ShareParams(text: text, subject: note.title.trim()));
            },
          ),
        SheetAction(
          icon: const AppIcon(AppIcons.trash),
          label: context.l10n.moveToTrash,
          destructive: true,
          onTap: () {
            Navigator.pop(ctx);
            notes.trash(note);
            showSnack(context, context.l10n.movedToTrash, actionLabel: context.l10n.undo, onAction: () => notes.restore(note));
          },
        ),
      ],
    ),
  );
}

/// Masonry grid or list of notes, as a sliver.
class NotesSliver extends StatelessWidget {
  const NotesSliver({
    super.key,
    required this.notes,
    required this.isGrid,
    this.lockedFolderIds = const {},
    this.showFolder = true,
  });

  final List<Note> notes;
  final bool isGrid;
  final Set<String> lockedFolderIds;
  final bool showFolder;

  @override
  Widget build(BuildContext context) {
    final folders = context.select((FoldersCubit c) => c.state.folders);

    Widget card(Note note) {
      final locked = note.isLocked || lockedFolderIds.contains(note.folderId);
      return NoteCard(
        key: ValueKey(note.id),
        note: note,
        locked: locked,
        folderName: showFolder ? folders.byId(note.folderId)?.name : null,
        onTap: () => openNote(context, note, locked: locked),
        onLongPress: () => showNoteActions(context, note, locked: locked),
      );
    }

    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      sliver: isGrid
          ? SliverMasonryGrid.count(
              crossAxisCount: MediaQuery.sizeOf(context).width > 700 ? 3 : 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childCount: notes.length,
              itemBuilder: (_, i) => card(notes[i]),
            )
          : SliverList.separated(
              itemCount: notes.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (_, i) => card(notes[i]),
            ),
    );
  }
}
