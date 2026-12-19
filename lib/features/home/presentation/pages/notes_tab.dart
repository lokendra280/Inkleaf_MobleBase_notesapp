import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_palette.dart';
import '../../../../core/utils/view_status.dart';
import '../../../../core/widgets/common.dart';
import '../../../folders/domain/entities/folder.dart';
import '../../../folders/presentation/cubit/folders_cubit.dart';
import '../../../folders/presentation/pages/folders_page.dart';
import '../../../notes/presentation/cubit/notes_cubit.dart';
import '../../../notes/presentation/widgets/note_actions.dart';
import '../../../search/presentation/pages/search_page.dart';
import '../../../security/presentation/widgets/lock_gate.dart';
import '../../../settings/presentation/cubit/settings_cubit.dart';
import '../../../settings/presentation/widgets/sort_sheet.dart';
import '../home_sections.dart';
import '../../../../l10n/l10n.dart';

/// Keeps centred states (empty, loading, error) clear of the floating nav bar
/// and Write button, which the page body extends behind.
const _clearOfNav = EdgeInsets.only(bottom: 150);

/// The Notes tab: every note, filterable by folder, as a grid or a list.
class NotesTab extends StatelessWidget {
  const NotesTab({super.key});

  @override
  Widget build(BuildContext context) {
    final notesState = context.watch<NotesCubit>().state;
    final folders = context.select((FoldersCubit c) => c.state.folders);
    final sort = context.select((SettingsCubit c) => c.state.sort);
    final isGrid = context.select((SettingsCubit c) => c.state.isGridView);
    final l = context.l10n;

    final sections = HomeSections.from(
      notes: notesState.notes,
      folders: folders,
      folderFilter: notesState.folderFilter,
      sort: sort,
    );

    return SafeArea(
      bottom: false,
      child: RefreshIndicator(
        onRefresh: context.read<NotesCubit>().load,
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
          slivers: [
            SliverToBoxAdapter(
              child: ScreenHeader(
                title: l.tabNotes,
                actions: [
                  RoundIconButton(
                    icon: const AppIcon(AppIcons.search),
                    tooltip: l.search,
                    onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const SearchPage())),
                  ),
                  const SizedBox(width: 8),
                  RoundIconButton(
                    icon: const AppIcon(AppIcons.folders),
                    tooltip: l.tabFolders,
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const Scaffold(body: FoldersPage())),
                    ),
                  ),
                  const SizedBox(width: 8),
                  RoundIconButton(
                    icon: isGrid ? const Icon(Icons.view_agenda_outlined) : const AppIcon(AppIcons.grid),
                    tooltip: isGrid ? l.showAsList : l.showAsGrid,
                    onPressed: context.read<SettingsCubit>().toggleGrid,
                  ),
                  const SizedBox(width: 8),
                  RoundIconButton(
                    icon: const AppIcon(AppIcons.sort),
                    tooltip: l.sortTooltip(l.sortLabel(sort)),
                    onPressed: () => showSortSheet(context),
                  ),
                ],
              ),
            ),
            SliverToBoxAdapter(
              child: _FolderChips(folders: sections.topFolders, selected: sections.activeFolderId),
            ),
            if (notesState.status == ViewStatus.loading && notesState.notes.isEmpty)
              const SliverFillRemaining(
                hasScrollBody: false,
                child: Padding(padding: _clearOfNav, child: Center(child: CircularProgressIndicator())),
              )
            else if (notesState.status == ViewStatus.failure && notesState.notes.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: Padding(
                  padding: _clearOfNav,
                  child: EmptyState(
                    icon: const Icon(Icons.cloud_off_outlined),
                    title: l.notesErrorTitle,
                    message: l.notesErrorMessage,
                  ),
                ),
              )
            else if (sections.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: Padding(
                  padding: _clearOfNav,
                  child: EmptyState(
                    icon: const Icon(Icons.eco_outlined),
                    title: sections.activeFolderId == null ? l.homeEmptyTitle : l.folderFilterEmptyTitle,
                    message: sections.activeFolderId == null ? l.homeEmptyMessage : l.folderFilterEmptyMessage,
                  ),
                ),
              )
            else ...[
              if (sections.pinned.isNotEmpty) ...[
                SliverToBoxAdapter(child: SectionLabel(l.pinned)),
                NotesSliver(notes: sections.pinned, isGrid: isGrid, lockedFolderIds: sections.lockedFolderIds),
              ],
              if (sections.others.isNotEmpty) ...[
                SliverToBoxAdapter(
                  child: SectionLabel(sections.pinned.isEmpty ? l.allNotes : l.everythingElse),
                ),
                NotesSliver(notes: sections.others, isGrid: isGrid, lockedFolderIds: sections.lockedFolderIds),
              ],
              // Room for the capture button and the nav bar.
              const SliverToBoxAdapter(child: SizedBox(height: 168)),
            ],
          ],
        ),
      ),
    );
  }
}

class _FolderChips extends StatelessWidget {
  const _FolderChips({required this.folders, required this.selected});

  final List<Folder> folders;
  final String? selected;

  @override
  Widget build(BuildContext context) {
    if (folders.isEmpty) return const SizedBox(height: 4);
    final notes = context.read<NotesCubit>();
    final pills = [
      InkPill(label: context.l10n.all, selected: selected == null, onTap: () => notes.filterByFolder(null)),
      for (final f in folders)
        InkPill(
          label: f.name,
          dot: AppPalette.folderColor(f.colorIndex),
          trailingIcon: f.isLocked ? const AppIcon(AppIcons.lock) : null,
          selected: selected == f.id,
          onTap: () async {
            if (selected == f.id) {
              notes.filterByFolder(null);
              return;
            }
            if (f.isLocked && !await LockGate.unlock(context)) return;
            notes.filterByFolder(f.id);
          },
        ),
    ];
    return SizedBox(
      height: 52,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
        itemCount: pills.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (_, i) => pills[i],
      ),
    );
  }
}
