import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/ink_colors.dart';
import '../../../../core/widgets/common.dart';
import '../../../notes/domain/entities/note.dart';
import '../../../notes/presentation/cubit/notes_cubit.dart';
import '../../../notes/presentation/pages/trash_page.dart';
import '../../../security/presentation/widgets/lock_gate.dart';
import '../../domain/entities/folder.dart';
import '../../domain/entities/folder_tree.dart';
import '../cubit/folders_cubit.dart';
import '../widgets/folder_dialogs.dart';
import '../widgets/folder_tile.dart';
import 'folder_detail_page.dart';
import 'unfiled_page.dart';

Future<void> openFolder(BuildContext context, Folder folder) async {
  if (folder.isLocked && !await LockGate.unlock(context)) return;
  if (!context.mounted) return;
  await Navigator.of(context).push(
    MaterialPageRoute<void>(builder: (_) => FolderDetailPage(folderId: folder.id)),
  );
}

/// Two-column grid of folder tiles, shared by the Folders tab and folder detail.
class FolderGridSliver extends StatelessWidget {
  const FolderGridSliver({super.key, required this.folders, required this.allFolders, required this.notes});

  final List<Folder> folders;
  final List<Folder> allFolders;
  final List<Note> notes;

  @override
  Widget build(BuildContext context) {
    final counts = <String?, int>{};
    for (final n in notes) {
      counts[n.folderId] = (counts[n.folderId] ?? 0) + 1;
    }
    final columns = MediaQuery.sizeOf(context).width > 700 ? 3 : 2;
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      sliver: SliverGrid(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: columns,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          mainAxisExtent: 132,
        ),
        delegate: SliverChildBuilderDelegate(
          (context, i) {
            final f = folders[i];
            return FolderTile(
              key: ValueKey(f.id),
              folder: f,
              noteCount: counts[f.id] ?? 0,
              subfolderCount: allFolders.childrenOf(f.id).length,
              onTap: () => openFolder(context, f),
              onLongPress: () => showFolderActions(context, f),
            );
          },
          childCount: folders.length,
        ),
      ),
    );
  }
}

class FoldersPage extends StatelessWidget {
  const FoldersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final all = context.select((FoldersCubit c) => c.state.folders);
    final notes = context.select((NotesCubit c) => c.state.notes);
    final trashed = context.select((NotesCubit c) => c.state.trashed.length);
    final top = all.childrenOf(null);
    final unfiled = notes.where((n) => n.folderId == null).length;

    return SafeArea(
      bottom: false,
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: ScreenHeader(
              title: 'Folders',
              actions: [
                RoundIconButton(
                  icon: Icons.create_new_folder_outlined,
                  tooltip: 'New folder',
                  onPressed: () => createFolder(context),
                ),
              ],
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: Row(
                children: [
                  _QuickCard(
                    icon: Icons.inbox_outlined,
                    label: 'Unfiled',
                    count: unfiled,
                    onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const UnfiledPage())),
                  ),
                  const SizedBox(width: 10),
                  _QuickCard(
                    icon: Icons.delete_outline_rounded,
                    label: 'Trash',
                    count: trashed,
                    onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const TrashPage())),
                  ),
                ],
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SectionLabel('Your folders')),
          if (top.isEmpty)
            SliverToBoxAdapter(
              child: Column(
                children: [
                  const EmptyState(
                    icon: Icons.folder_open_rounded,
                    title: 'No folders yet',
                    message: 'Folders can hold notes and other folders. Lock one to hide everything inside.',
                  ),
                  FilledButton.icon(
                    onPressed: () => createFolder(context),
                    icon: const Icon(Icons.add_rounded, size: 18),
                    label: const Text('New folder'),
                  ),
                ],
              ),
            )
          else
            FolderGridSliver(folders: top, allFolders: all, notes: notes),
          const SliverToBoxAdapter(child: SizedBox(height: 140)),
        ],
      ),
    );
  }
}

class _QuickCard extends StatelessWidget {
  const _QuickCard({required this.icon, required this.label, required this.count, required this.onTap});

  final IconData icon;
  final String label;
  final int count;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    return Expanded(
      child: Semantics(
        button: true,
        label: '$label, $count',
        excludeSemantics: true,
        child: Material(
          color: ink.muted,
          borderRadius: BorderRadius.circular(16),
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              child: Row(
                children: [
                  Icon(icon, size: 20, color: ink.accent),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(label, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: ink.ink)),
                  ),
                  Text('$count', style: TextStyle(fontSize: 13, color: ink.inkMuted)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
