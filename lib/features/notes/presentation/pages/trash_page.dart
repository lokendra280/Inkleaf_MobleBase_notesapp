import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/ink_colors.dart';
import '../../../../core/widgets/common.dart';
import '../../../../core/widgets/ink_sheet.dart';
import '../../domain/entities/note.dart';
import '../cubit/notes_cubit.dart';
import '../widgets/note_card.dart';

class TrashPage extends StatelessWidget {
  const TrashPage({super.key});

  Future<void> _confirmEmpty(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Empty trash?'),
        content: const Text('All notes in the trash and their attachments will be deleted for good.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: ctx.ink.danger, foregroundColor: ctx.ink.paper),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Empty'),
          ),
        ],
      ),
    );
    if (ok == true && context.mounted) await context.read<NotesCubit>().emptyTrash();
  }

  void _showOptions(BuildContext context, Note note) {
    final cubit = context.read<NotesCubit>();
    showInkSheet<void>(
      context: context,
      title: note.title.trim().isEmpty ? 'Untitled note' : note.title.trim(),
      builder: (ctx) => Column(
        children: [
          SheetAction(
            icon: Icons.restore_rounded,
            label: 'Restore',
            onTap: () {
              Navigator.pop(ctx);
              cubit.restore(note);
              showSnack(context, 'Note restored');
            },
          ),
          SheetAction(
            icon: Icons.delete_forever_outlined,
            label: 'Delete forever',
            destructive: true,
            onTap: () {
              Navigator.pop(ctx);
              cubit.deleteForever(note);
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NotesCubit, NotesState>(
      builder: (context, state) => Scaffold(
        appBar: AppBar(
          leading: const InkBackButton(),
          title: Text('Trash', style: AppTheme.serif(size: 20, color: context.ink.ink)),
          actions: [
            if (state.trashed.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: TextButton(onPressed: () => _confirmEmpty(context), child: const Text('Empty trash')),
              ),
          ],
        ),
        body: state.trashed.isEmpty
            ? const Center(
                child: EmptyState(
                icon: Icons.delete_outline_rounded,
                title: 'Trash is empty',
                message: 'Notes you delete land here so you can restore them.',
                ),
              )
            : ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: state.trashed.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, i) {
                  final note = state.trashed[i];
                  return NoteCard(
                    key: ValueKey(note.id),
                    note: note,
                    locked: note.isLocked,
                    onTap: () => _showOptions(context, note),
                  );
                },
              ),
      ),
    );
  }
}
