import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/ink_colors.dart';
import '../../../../core/utils/date_format.dart';
import '../../../../core/utils/view_status.dart';
import '../../../../core/widgets/common.dart';
import '../../../folders/domain/entities/folder.dart';
import '../../../folders/presentation/cubit/folders_cubit.dart';
import '../../../notes/domain/entities/note_sort.dart';
import '../../../notes/presentation/cubit/notes_cubit.dart';
import '../../../notes/presentation/widgets/note_actions.dart';
import '../../../search/presentation/pages/search_page.dart';
import '../../../security/presentation/widgets/lock_gate.dart';
import '../../../settings/presentation/cubit/settings_cubit.dart';
import '../../../settings/presentation/widgets/sort_sheet.dart';
import '../home_sections.dart';
import '../../../sticky/presentation/pages/sticky_board_page.dart';
import '../../../../l10n/l10n.dart';

/// Keeps centred states (empty, loading, error) clear of the floating nav bar
/// and Write button, which the page body extends behind.
const _clearOfNav = EdgeInsets.only(bottom: 150);

class NotesTab extends StatelessWidget {
  const NotesTab({super.key});

  @override
  Widget build(BuildContext context) {
    final notesState = context.watch<NotesCubit>().state;
    final folders = context.select((FoldersCubit c) => c.state.folders);
    final sort = context.select((SettingsCubit c) => c.state.sort);
    final isGrid = context.select((SettingsCubit c) => c.state.isGridView);

    final sections = HomeSections.from(
      notes: notesState.notes,
      folders: folders,
      folderFilter: notesState.folderFilter,
      sort: sort,
    );
    final hasNotes = !sections.isEmpty;

    return SafeArea(
      bottom: false,
      child: RefreshIndicator(
        onRefresh: context.read<NotesCubit>().load,
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
          slivers: [
            SliverToBoxAdapter(child: _Header(summary: sections.summary(context.l10n), isGrid: isGrid, sort: sort)),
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
                    title: context.l10n.notesErrorTitle,
                    message: context.l10n.notesErrorMessage,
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
                    title: sections.activeFolderId == null
                        ? context.l10n.homeEmptyTitle
                        : context.l10n.folderFilterEmptyTitle,
                    message: sections.activeFolderId == null
                        ? context.l10n.homeEmptyMessage
                        : context.l10n.folderFilterEmptyMessage,
                  ),
                ),
              )
            else ...[
              if (sections.pinned.isNotEmpty) ...[
                SliverToBoxAdapter(child: SectionLabel(context.l10n.pinned)),
                NotesSliver(notes: sections.pinned, isGrid: isGrid, lockedFolderIds: sections.lockedFolderIds),
              ],
              if (sections.others.isNotEmpty) ...[
                SliverToBoxAdapter(
                  child: SectionLabel(sections.pinned.isEmpty ? context.l10n.allNotes : context.l10n.everythingElse),
                ),
                NotesSliver(notes: sections.others, isGrid: isGrid, lockedFolderIds: sections.lockedFolderIds),
              ],
            ],
            // Room for the Write button and the floating nav bar.
            if (hasNotes) const SliverToBoxAdapter(child: SizedBox(height: 168)),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.summary, required this.isGrid, required this.sort});

  final String summary;
  final bool isGrid;
  final NoteSort sort;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final settings = context.read<SettingsCubit>();

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 16, 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  greeting(context.l10n).toUpperCase(),
                  style: TextStyle(fontSize: 11, letterSpacing: 1.6, fontWeight: FontWeight.w700, color: ink.accent),
                ),
                Semantics(
                  header: true,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text('Inkleaf', style: AppTheme.serif(size: 34, color: ink.ink, height: 1.1)),
                  ),
                ),
                const SizedBox(height: 2),
                Text(summary, style: TextStyle(fontSize: 13, color: ink.inkMuted)),
              ],
            ),
          ),
          RoundIconButton(
            icon: const Icon(Icons.sticky_note_2_outlined),
            tooltip: context.l10n.stickyBoard,
            onPressed: () => StickyBoardPage.open(context),
          ),
          const SizedBox(width: 8),
          RoundIconButton(
            icon: const AppIcon(AppIcons.search),
            tooltip: context.l10n.search,
            onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const SearchPage())),
          ),
          const SizedBox(width: 8),
          RoundIconButton(
            icon: isGrid ? const Icon(Icons.view_agenda_outlined) : const AppIcon(AppIcons.grid),
            tooltip: isGrid ? context.l10n.showAsList : context.l10n.showAsGrid,
            onPressed: settings.toggleGrid,
          ),
          const SizedBox(width: 8),
          RoundIconButton(
            icon: const AppIcon(AppIcons.sort),
            tooltip: context.l10n.sortTooltip(context.l10n.sortLabel(sort)),
            onPressed: () => showSortSheet(context),
          ),
        ],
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
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
        itemCount: pills.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (_, i) => pills[i],
      ),
    );
  }
}
