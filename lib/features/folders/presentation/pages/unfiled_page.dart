import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/ink_colors.dart';
import '../../../../core/widgets/common.dart';
import '../../../notes/presentation/cubit/notes_cubit.dart';
import '../../../notes/presentation/widgets/note_actions.dart';
import '../../../settings/presentation/cubit/settings_cubit.dart';

/// Notes that don't belong to any folder.
class UnfiledPage extends StatelessWidget {
  const UnfiledPage({super.key});

  @override
  Widget build(BuildContext context) {
    final all = context.select((NotesCubit c) => c.state.notes);
    final sort = context.select((SettingsCubit c) => c.state.sort);
    final isGrid = context.select((SettingsCubit c) => c.state.isGridView);
    final notes = sort.apply(all.where((n) => n.folderId == null));

    return Scaffold(
      appBar: AppBar(
        leading: const InkBackButton(),
        title: Text('Unfiled', style: AppTheme.serif(size: 20, color: context.ink.ink)),
      ),
      body: notes.isEmpty
          ? const Center(
              child: EmptyState(
                icon: Icons.inbox_outlined,
                title: 'All tidy',
                message: 'Every note is in a folder.',
              ),
            )
          : CustomScrollView(
              slivers: [
                SliverToBoxAdapter(child: SectionLabel('Notes · ${notes.length}')),
                NotesSliver(notes: notes, isGrid: isGrid, showFolder: false),
                const SliverToBoxAdapter(child: SizedBox(height: 32)),
              ],
            ),
    );
  }
}
