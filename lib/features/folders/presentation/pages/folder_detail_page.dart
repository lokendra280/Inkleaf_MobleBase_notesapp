import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/ink_colors.dart';
import '../../../../core/widgets/common.dart';
import '../../../notes/presentation/cubit/notes_cubit.dart';
import '../../../notes/presentation/widgets/composer_sheet.dart';
import '../../../notes/presentation/widgets/note_actions.dart';
import '../../../settings/presentation/cubit/settings_cubit.dart';
import '../../domain/entities/folder_tree.dart';
import '../cubit/folders_cubit.dart';
import '../widgets/folder_dialogs.dart';
import 'folders_page.dart';
import '../../../../l10n/l10n.dart';

class FolderDetailPage extends StatelessWidget {
  const FolderDetailPage({super.key, required this.folderId});

  final String folderId;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final all = context.select((FoldersCubit c) => c.state.folders);
    final folder = all.byId(folderId);
    if (folder == null) return const Scaffold(body: SizedBox.shrink());

    final allNotes = context.select((NotesCubit c) => c.state.notes);
    final sort = context.select((SettingsCubit c) => c.state.sort);
    final isGrid = context.select((SettingsCubit c) => c.state.isGridView);
    final inFolder = sort.apply(allNotes.where((n) => n.folderId == folder.id));
    final notes = [...inFolder.where((n) => n.isPinned), ...inFolder.where((n) => !n.isPinned)];
    final subfolders = all.childrenOf(folder.id);

    // Inside an unlocked folder, only individually locked children stay locked.
    final lockedChildren = {
      for (final f in subfolders.where((f) => f.isLocked)) ...{f.id, ...all.descendantsOf(f.id)},
    };

    return Scaffold(
      appBar: AppBar(
        leading: const InkBackButton(),
        titleSpacing: 0,
        title: Row(
          children: [
            Icon(Icons.folder_outlined, size: 22, color: AppPalette.folderColor(folder.colorIndex)),
            const SizedBox(width: 10),
            Flexible(
              child: Text(
                folder.name,
                overflow: TextOverflow.ellipsis,
                style: AppTheme.serif(size: 20, color: ink.ink),
              ),
            ),
          ],
        ),
        actions: [
          BarIconButton(
            tooltip: context.l10n.newSubfolder,
            icon: const Icon(Icons.create_new_folder_outlined),
            onPressed: () => createFolder(context, parentId: folder.id),
          ),
          BarIconButton(
            tooltip: context.l10n.folderOptions,
            icon: const AppIcon(AppIcons.more),
            onPressed: () async {
              final deleted = await showFolderActions(context, folder);
              if (deleted && context.mounted) Navigator.of(context).pop();
            },
          ),
          const SizedBox(width: 6),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: context.l10n.newNoteHere,
        heroTag: 'folder-new-note',
        onPressed: () => showComposerSheet(context, folderId: folder.id),
        child: const AppIcon(AppIcons.notes),
      ),
      body: CustomScrollView(
        slivers: [
          if (folder.parentId != null)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(56, 0, 20, 0),
                child: Text(all.pathOf(folder.id), style: TextStyle(fontSize: 12, color: ink.inkMuted)),
              ),
            ),
          if (subfolders.isNotEmpty) ...[
            SliverToBoxAdapter(child: SectionLabel(context.l10n.tabFolders)),
            FolderGridSliver(folders: subfolders, allFolders: all, notes: allNotes),
          ],
          SliverToBoxAdapter(child: SectionLabel(context.l10n.sectionWithCount(context.l10n.tabNotes, '${notes.length}'))),
          if (notes.isEmpty)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(32, 24, 32, 32),
                child: Text(
                  context.l10n.folderEmptyMessage(folder.name),
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14, height: 1.5, color: ink.inkMuted),
                ),
              ),
            )
          else
            NotesSliver(notes: notes, isGrid: isGrid, lockedFolderIds: lockedChildren, showFolder: false),
          const SliverToBoxAdapter(child: SizedBox(height: 104)),
        ],
      ),
    );
  }
}
