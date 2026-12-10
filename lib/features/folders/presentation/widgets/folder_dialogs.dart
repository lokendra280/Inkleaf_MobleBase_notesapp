import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/ink_colors.dart';
import '../../../../core/widgets/common.dart';
import '../../../../core/widgets/ink_sheet.dart';
import '../../../notes/presentation/cubit/notes_cubit.dart';
import '../../../security/presentation/widgets/lock_gate.dart';
import '../../domain/entities/folder.dart';
import '../cubit/folders_cubit.dart';
import '../../../../l10n/l10n.dart';

Future<({String name, int colorIndex})?> showFolderDialog(BuildContext context, {Folder? existing}) {
  final controller = TextEditingController(text: existing?.name ?? '');
  var color = existing?.colorIndex ?? 0;
  return showDialog<({String name, int colorIndex})>(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setState) => AlertDialog(
        title: Text(existing == null ? context.l10n.newFolder : context.l10n.editFolder),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: controller,
              autofocus: true,
              textCapitalization: TextCapitalization.words,
              decoration: InputDecoration(hintText: context.l10n.folderNameHint),
              onSubmitted: (_) {
                final name = controller.text.trim();
                if (name.isNotEmpty) Navigator.pop(ctx, (name: name, colorIndex: color));
              },
            ),
            const SizedBox(height: 18),
            ColorSwatchRow(
              size: 30,
              spacing: 10,
              colors: AppPalette.folderColors,
              selected: color,
              onSelected: (i) => setState(() => color = i),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(context.l10n.cancel)),
          FilledButton(
            onPressed: () {
              final name = controller.text.trim();
              if (name.isEmpty) return;
              Navigator.pop(ctx, (name: name, colorIndex: color));
            },
            child: Text(existing == null ? context.l10n.create : context.l10n.save),
          ),
        ],
      ),
    ),
  );
}

Future<void> createFolder(BuildContext context, {String? parentId}) async {
  final cubit = context.read<FoldersCubit>();
  final result = await showFolderDialog(context);
  if (result != null) {
    await cubit.create(name: result.name, colorIndex: result.colorIndex, parentId: parentId);
  }
}

/// Rename / lock / delete sheet. Returns true if the folder was deleted.
Future<bool> showFolderActions(BuildContext context, Folder folder) async {
  final folders = context.read<FoldersCubit>();
  final notes = context.read<NotesCubit>();
  final action = await showInkSheet<String>(
    context: context,
    title: folder.name,
    builder: (ctx) => Column(
      children: [
        SheetAction(
          icon: const Icon(Icons.edit_outlined),
          label: context.l10n.renameAndColour,
          onTap: () => Navigator.pop(ctx, 'edit'),
        ),
        SheetAction(
          icon: folder.isLocked ? const Icon(Icons.lock_open_rounded) : const AppIcon(AppIcons.lock),
          label: folder.isLocked ? context.l10n.unlockFolder : context.l10n.lockFolder,
          detail: folder.isLocked ? null : context.l10n.lockFolderDetail,
          onTap: () => Navigator.pop(ctx, 'lock'),
        ),
        SheetAction(
          icon: const AppIcon(AppIcons.trash),
          label: context.l10n.deleteFolder,
          destructive: true,
          onTap: () => Navigator.pop(ctx, 'delete'),
        ),
      ],
    ),
  );
  if (!context.mounted) return false;

  switch (action) {
    case 'edit':
      final result = await showFolderDialog(context, existing: folder);
      if (result != null) {
        await folders.save(folder.copyWith(name: result.name, colorIndex: result.colorIndex));
      }
    case 'lock':
      final ok = folder.isLocked ? await LockGate.unlock(context) : await LockGate.ensurePin(context);
      if (ok) await folders.save(folder.copyWith(isLocked: !folder.isLocked));
    case 'delete':
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(context.l10n.deleteFolderTitle(folder.name)),
          content: Text(context.l10n.deleteFolderMessage),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(context.l10n.cancel)),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: ctx.ink.danger, foregroundColor: ctx.ink.paper),
              onPressed: () => Navigator.pop(ctx, true),
              child: Text(context.l10n.delete),
            ),
          ],
        ),
      );
      if (confirmed == true) {
        await folders.delete(folder);
        notes.filterByFolder(null);
        await notes.load();
        return true;
      }
  }
  return false;
}
