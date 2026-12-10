import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/ink_colors.dart';
import '../../../../core/widgets/common.dart';
import '../../../../core/widgets/ink_sheet.dart';
import '../../domain/entities/note.dart';
import '../cubit/notes_cubit.dart';
import '../widgets/note_card.dart';
import '../../../../l10n/l10n.dart';

class TrashPage extends StatelessWidget {
  const TrashPage({super.key});

  Future<void> _confirmEmpty(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(context.l10n.emptyTrashTitle),
        content: Text(context.l10n.emptyTrashMessage),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(context.l10n.cancel)),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: ctx.ink.danger, foregroundColor: ctx.ink.paper),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(context.l10n.emptyAction),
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
      title: note.title.trim().isEmpty ? context.l10n.untitledNote : note.title.trim(),
      builder: (ctx) => Column(
        children: [
          SheetAction(
            icon: const Icon(Icons.restore_rounded),
            label: context.l10n.restore,
            onTap: () {
              Navigator.pop(ctx);
              cubit.restore(note);
              showSnack(context, context.l10n.noteRestored);
            },
          ),
          SheetAction(
            icon: const Icon(Icons.delete_forever_outlined),
            label: context.l10n.deleteForever,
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
          title: Text(context.l10n.trash, style: AppTheme.serif(size: 20, color: context.ink.ink)),
          actions: [
            if (state.trashed.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: TextButton(onPressed: () => _confirmEmpty(context), child: Text(context.l10n.emptyTrash)),
              ),
          ],
        ),
        body: state.trashed.isEmpty
            ? Center(
                child: EmptyState(
                icon: const AppIcon(AppIcons.trash),
                title: context.l10n.trashEmptyTitle,
                message: context.l10n.trashEmptyMessage,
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
