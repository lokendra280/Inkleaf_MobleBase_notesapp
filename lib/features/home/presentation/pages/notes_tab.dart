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
            SliverToBoxAdapter(child: _Header(summary: sections.summary, isGrid: isGrid, sort: sort)),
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
                    icon: Icons.cloud_off_outlined,
                    title: "Couldn't open your notes",
                    message: notesState.error ?? 'Pull down to try again.',
                  ),
                ),
              )
            else if (sections.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: Padding(
                  padding: _clearOfNav,
                  child: EmptyState(
                    icon: Icons.eco_outlined,
                    title: sections.activeFolderId == null ? 'A fresh page' : 'Nothing here yet',
                    message: sections.activeFolderId == null
                        ? 'Tap Write to capture a note, a checklist or a quick sketch.'
                        : 'Notes you move into this folder will show up here.',
                  ),
                ),
              )
            else ...[
              if (sections.pinned.isNotEmpty) ...[
                const SliverToBoxAdapter(child: SectionLabel('Pinned')),
                NotesSliver(notes: sections.pinned, isGrid: isGrid, lockedFolderIds: sections.lockedFolderIds),
              ],
              if (sections.others.isNotEmpty) ...[
                SliverToBoxAdapter(
                  child: SectionLabel(sections.pinned.isEmpty ? 'All notes' : 'Everything else'),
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
                  greeting().toUpperCase(),
                  style: TextStyle(fontSize: 11, letterSpacing: 1.6, fontWeight: FontWeight.w700, color: ink.accent),
                ),
                Semantics(
                  header: true,
                  child: Text('Inkleaf', style: AppTheme.serif(size: 34, color: ink.ink, height: 1.1)),
                ),
                const SizedBox(height: 2),
                Text(summary, style: TextStyle(fontSize: 13, color: ink.inkMuted)),
              ],
            ),
          ),
          RoundIconButton(
            icon: Icons.search_rounded,
            tooltip: 'Search',
            onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const SearchPage())),
          ),
          const SizedBox(width: 8),
          RoundIconButton(
            icon: isGrid ? Icons.view_agenda_outlined : Icons.grid_view_rounded,
            tooltip: isGrid ? 'Show as list' : 'Show as grid',
            onPressed: settings.toggleGrid,
          ),
          const SizedBox(width: 8),
          RoundIconButton(
            icon: Icons.swap_vert_rounded,
            tooltip: 'Sort · ${sort.label}',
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
    return SizedBox(
      height: 52,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
        children: [
          _Pill(label: 'All', selected: selected == null, onTap: () => notes.filterByFolder(null)),
          for (final f in folders)
            _Pill(
              label: f.name,
              dot: AppPalette.folderColor(f.colorIndex),
              locked: f.isLocked,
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
        ],
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({required this.label, required this.selected, required this.onTap, this.dot, this.locked = false});

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final Color? dot;
  final bool locked;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final fg = selected ? ink.onAccent : ink.ink;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: Semantics(
        selected: selected,
        button: true,
        child: Material(
          color: selected ? ink.accent : ink.muted,
          borderRadius: BorderRadius.circular(18),
          child: InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (dot != null) ...[
                    Container(width: 8, height: 8, decoration: BoxDecoration(color: dot, shape: BoxShape.circle)),
                    const SizedBox(width: 6),
                  ],
                  Text(label, style: TextStyle(fontSize: 13, color: fg, fontWeight: FontWeight.w700)),
                  if (locked) ...[
                    const SizedBox(width: 6),
                    Icon(Icons.lock_outline_rounded, size: 12, color: fg),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
