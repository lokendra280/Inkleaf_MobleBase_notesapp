import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/ink_colors.dart';
import '../../../notes/domain/entities/checklist_item.dart';
import '../../../notes/domain/entities/note.dart';
import '../../../notes/presentation/cubit/notes_cubit.dart';

/// Ticks or unticks one checklist item and saves its note.
void toggleTask(BuildContext context, Note note, ChecklistItem item) {
  final checklist = [
    for (final i in note.checklist) i.id == item.id ? i.copyWith(done: !i.done) : i,
  ];
  context.read<NotesCubit>().update(note.copyWith(checklist: checklist, updatedAt: DateTime.now()));
}

/// The design's rounded checkbox in a 44 px touch target: cyan when done,
/// a soft accent ring when open.
class TaskCheck extends StatelessWidget {
  const TaskCheck({super.key, required this.done, required this.label, required this.onTap, this.size = 24});

  final bool done;

  /// The item's text, read out by screen readers.
  final String label;
  final VoidCallback onTap;
  final double size;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    return Semantics(
      checked: done,
      label: label,
      button: true,
      excludeSemantics: true,
      child: InkResponse(
        onTap: onTap,
        radius: 22,
        child: SizedBox.square(
          dimension: 44,
          child: Center(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 160),
              width: size,
              height: size,
              decoration: BoxDecoration(
                color: done ? AppPalette.cyan : Colors.transparent,
                borderRadius: BorderRadius.circular(size / 3),
                border: done ? null : Border.all(color: ink.accent.withValues(alpha: 0.35), width: 2),
              ),
              child: done ? Icon(Icons.check_rounded, size: size * 0.66, color: Colors.white) : null,
            ),
          ),
        ),
      ),
    );
  }
}

/// How urgent a due chip looks.
enum ChipTone { urgent, soon, neutral, done, accent }

/// Small rounded label: due times, folder names, "in 25 min".
class TaskChip extends StatelessWidget {
  const TaskChip({super.key, required this.label, this.tone = ChipTone.neutral, this.large = false});

  final String label;
  final ChipTone tone;

  /// 13 px with more padding, as on the Up next card.
  final bool large;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final dark = context.isDark;
    final (bg, fg) = switch (tone) {
      ChipTone.urgent => (ink.danger.withValues(alpha: dark ? 0.2 : 0.1), ink.danger),
      ChipTone.soon => dark
          ? (const Color(0x33E8A10C), const Color(0xFFFFD27A))
          : (const Color(0xFFFFF3D6), const Color(0xFF8A5A00)),
      ChipTone.done => dark
          ? (const Color(0x3312A37F), const Color(0xFF7FE0C4))
          : (const Color(0xFFDDF5EE), const Color(0xFF0B7258)),
      ChipTone.accent => (ink.accentSoft, ink.onAccentSoft),
      ChipTone.neutral => (ink.divider, ink.inkMuted),
    };
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 120),
      child: Container(
        padding: large ? const EdgeInsets.symmetric(horizontal: 12, vertical: 6) : const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
        decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(large ? 10 : 8)),
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(fontSize: large ? 13 : 12, fontWeight: FontWeight.w700, color: fg),
        ),
      ),
    );
  }
}
