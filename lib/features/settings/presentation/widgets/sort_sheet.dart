import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/ink_colors.dart';
import '../../../../core/widgets/ink_sheet.dart';
import '../../../notes/domain/entities/note_sort.dart';
import '../cubit/settings_cubit.dart';
import '../../../../l10n/l10n.dart';

/// Lets the user pick how notes are ordered. Shared with Settings.
Future<void> showSortSheet(BuildContext context) {
  final settings = context.read<SettingsCubit>();
  final current = settings.state.sort;
  const icons = {
    NoteSort.updated: Icons.history_rounded,
    NoteSort.created: Icons.event_note_outlined,
    NoteSort.title: Icons.sort_by_alpha_rounded,
    NoteSort.color: Icons.palette_outlined,
  };
  return showInkSheet<void>(
    context: context,
    title: context.l10n.sortNotesBy,
    builder: (ctx) => Column(
      children: [
        for (final s in NoteSort.values)
          SheetAction(
            icon: Icon(icons[s]),
            label: context.l10n.sortLabel(s),
            trailing: s == current ? Icon(Icons.check_rounded, color: ctx.ink.accent, size: 20) : null,
            onTap: () {
              Navigator.pop(ctx);
              settings.setSort(s);
            },
          ),
      ],
    ),
  );
}
