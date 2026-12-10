import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/ink_colors.dart';
import '../../../../core/utils/date_format.dart';
import '../../../../core/widgets/ink_sheet.dart';
import '../../../folders/domain/entities/folder_tree.dart';
import '../../../folders/presentation/cubit/folders_cubit.dart';

Future<int?> showNoteColorSheet(BuildContext context, {required int selected}) {
  final brightness = Theme.of(context).brightness;
  return showInkSheet<int>(
    context: context,
    title: 'Note colour',
    builder: (ctx) {
      final ink = ctx.ink;
      return Padding(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
        child: GridView.count(
          crossAxisCount: 5,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 14,
          childAspectRatio: 0.82,
          children: [
            for (var i = 0; i < AppPalette.noteColors.length; i++)
              Semantics(
                button: true,
                selected: i == selected,
                label: AppPalette.noteColors[i].name,
                excludeSemantics: true,
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () => Navigator.pop(ctx, i),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 52,
                        height: 52,
                        decoration: BoxDecoration(
                          color: AppPalette.noteColor(i, brightness),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: i == selected ? ink.accent : ink.line,
                            width: i == selected ? 3 : 1,
                          ),
                        ),
                        child: i == selected ? Icon(Icons.check_rounded, size: 20, color: ink.ink) : null,
                      ),
                      const SizedBox(height: 6),
                      Text(AppPalette.noteColors[i].name, style: TextStyle(fontSize: 11, color: ink.inkMuted)),
                    ],
                  ),
                ),
              ),
          ],
        ),
      );
    },
  );
}

/// Returns `null` when dismissed, `(at: null)` to remove the reminder.
Future<({DateTime? at})?> showReminderSheet(BuildContext context, {DateTime? current}) {
  final now = DateTime.now();
  final laterToday = DateTime(now.year, now.month, now.day, 18);
  final tomorrow = DateTime(now.year, now.month, now.day + 1, 9);
  final nextMonday = DateTime(now.year, now.month, now.day + (8 - now.weekday), 9);

  return showInkSheet<({DateTime? at})>(
    context: context,
    title: 'Remind me',
    builder: (ctx) {
      Widget option(IconData icon, String label, DateTime at) => SheetAction(
            icon: icon,
            label: label,
            detail: reminderLabel(at),
            onTap: () => Navigator.pop(ctx, (at: at)),
          );

      return Column(
        children: [
          if (laterToday.isAfter(now)) option(Icons.wb_twilight_rounded, 'Later today', laterToday),
          option(Icons.wb_sunny_outlined, 'Tomorrow morning', tomorrow),
          option(Icons.date_range_outlined, 'Next week', nextMonday),
          SheetAction(
            icon: Icons.edit_calendar_outlined,
            label: 'Pick date & time',
            onTap: () async {
              final base = current != null && current.isAfter(now) ? current : now;
              final date = await showDatePicker(
                context: ctx,
                initialDate: base,
                firstDate: DateTime(now.year, now.month, now.day),
                lastDate: DateTime(now.year + 10),
              );
              if (date == null || !ctx.mounted) return;
              final time = await showTimePicker(
                context: ctx,
                initialTime: TimeOfDay.fromDateTime(base.add(const Duration(hours: 1))),
              );
              if (time == null || !ctx.mounted) return;
              Navigator.pop(ctx, (at: DateTime(date.year, date.month, date.day, time.hour, time.minute)));
            },
          ),
          if (current != null)
            SheetAction(
              icon: Icons.alarm_off_rounded,
              label: 'Remove reminder',
              destructive: true,
              onTap: () => Navigator.pop(ctx, (at: null)),
            ),
        ],
      );
    },
  );
}

/// Returns `null` when dismissed, `(id: null)` for "No folder".
Future<({String? id})?> showFolderPicker(BuildContext context, {String? current}) {
  final folders = context.read<FoldersCubit>().state.folders;
  final tree = folders.flattened();
  return showInkSheet<({String? id})>(
    context: context,
    title: 'Move to folder',
    maxHeightFactor: 0.75,
    builder: (ctx) {
      final ink = ctx.ink;
      Widget? check(bool on) => on ? Icon(Icons.check_rounded, size: 20, color: ink.accent) : null;
      return Column(
        children: [
          SheetAction(
            icon: Icons.inbox_outlined,
            label: 'No folder',
            trailing: check(current == null),
            onTap: () => Navigator.pop(ctx, (id: null)),
          ),
          for (final (folder, depth) in tree)
            SheetAction(
              icon: Icons.folder_outlined,
              iconColor: AppPalette.folderColor(folder.colorIndex),
              label: folder.name,
              indent: depth * 28.0,
              trailing: current == folder.id
                  ? check(true)
                  : folder.isLocked
                      ? Icon(Icons.lock_outline_rounded, size: 16, color: ink.inkMuted)
                      : null,
              onTap: () => Navigator.pop(ctx, (id: folder.id)),
            ),
          if (tree.isEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
              child: Text(
                'No folders yet — create one from the Folders tab.',
                style: TextStyle(color: ink.inkMuted),
              ),
            ),
        ],
      );
    },
  );
}
