import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart' show DateFormat;

import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/ink_colors.dart';
import '../../../../core/utils/date_format.dart';
import '../../../../core/widgets/common.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../../../folders/domain/entities/folder.dart';
import '../../../folders/presentation/cubit/folders_cubit.dart';
import '../../../notes/domain/entities/checklist_item.dart';
import '../../../notes/domain/entities/note.dart';
import '../../../notes/presentation/cubit/notes_cubit.dart';
import '../../../notes/presentation/pages/note_editor_page.dart';
import '../../../notes/presentation/widgets/voice_note.dart';
import '../../../search/presentation/pages/search_page.dart';
import '../../../settings/presentation/cubit/settings_cubit.dart';
import '../../../tasks/presentation/widgets/task_widgets.dart';
import '../home_sections.dart';
import '../../../../l10n/l10n.dart';

/// The home tab, after the design's Today screen: greeting, daily brief,
/// quick actions (task, note, sketch, voice), to-dos and what's up next.
class TodayTab extends StatelessWidget {
  const TodayTab({super.key, this.onOpenProfile, this.onSeeAllTasks});

  /// Called by the avatar in the header.
  final VoidCallback? onOpenProfile;

  /// Called by "See all" on the to-dos card; the shell opens the Tasks tab.
  final VoidCallback? onSeeAllTasks;

  @override
  Widget build(BuildContext context) {
    final notesState = context.watch<NotesCubit>().state;
    final folders = context.select((FoldersCubit c) => c.state.folders);
    final sort = context.select((SettingsCubit c) => c.state.sort);

    final sections = HomeSections.from(
      notes: notesState.notes,
      folders: folders,
      folderFilter: null,
      sort: sort,
    );

    return SafeArea(
      bottom: false,
      child: RefreshIndicator(
        onRefresh: context.read<NotesCubit>().load,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
          // Room for the capture button and the nav bar.
          padding: const EdgeInsets.only(bottom: 140),
          children: [
            _Header(onOpenProfile: onOpenProfile),
            _BriefCard(sections: sections),
            const _QuickActions(),
            if (sections.tasks.isNotEmpty)
              _TodosCard(tasks: sections.tasks, folders: folders, onSeeAll: onSeeAllTasks),
            if (sections.upNext != null) _UpNextCard(note: sections.upNext!),
          ],
        ),
      ),
    );
  }
}

/// Date, "Good morning, Aria", search and the profile avatar.
class _Header extends StatelessWidget {
  const _Header({this.onOpenProfile});

  final VoidCallback? onOpenProfile;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final l = context.l10n;
    final user = context.select((AuthCubit c) => c.state.user);
    final today = DateFormat.MMMMEEEEd(l.localeName).format(DateTime.now());
    final firstName = user?.name?.trim().split(RegExp(r'\s+')).first;
    final title = (firstName == null || firstName.isEmpty)
        ? greeting(l)
        : l.greetingWithName(greeting(l), firstName);

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  today,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: ink.inkMuted),
                ),
                const SizedBox(height: 2),
                Semantics(
                  header: true,
                  child: Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 24,
                      height: 1.25,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.24,
                      color: ink.ink,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          RoundIconButton(
            icon: const AppIcon(AppIcons.search),
            tooltip: l.search,
            onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const SearchPage())),
          ),
          const SizedBox(width: 10),
          Semantics(
            button: true,
            label: l.profile,
            excludeSemantics: true,
            child: Tooltip(
              message: l.profile,
              child: Material(
                color: ink.accentSoft,
                shape: const CircleBorder(),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: onOpenProfile,
                  child: SizedBox.square(
                    dimension: 44,
                    child: Center(
                      child: user == null
                          ? Icon(Icons.person_outline_rounded, size: 22, color: ink.onAccentSoft)
                          : Text(
                              user.initials,
                              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: ink.onAccentSoft),
                            ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// The design's gradient "daily brief" card: today's summary, where to start,
/// and a ring for how many to-dos are done.
class _BriefCard extends StatelessWidget {
  const _BriefCard({required this.sections});
  final HomeSections sections;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final firstOpen = sections.tasks.where((t) => !t.$2.done).firstOrNull;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          gradient: AppPalette.brandGradient,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: AppPalette.brandIndigo.withValues(alpha: 0.3),
              blurRadius: 30,
              offset: const Offset(0, 14),
            ),
          ],
        ),
        child: Stack(
          children: [
            // Cyan glow in the corner, as on the design's hero cards.
            Positioned(
              right: -60,
              top: -70,
              child: Container(
                width: 180,
                height: 180,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(colors: [Color(0x733FE3F7), Color(0x003FE3F7)]),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.auto_awesome_rounded, size: 14, color: AppPalette.cyanLight),
                            const SizedBox(width: 6),
                            Flexible(
                              child: Text(
                                l.dailyBrief.toUpperCase(),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.7,
                                  color: Color(0xE6FFFFFF),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          sections.summary(l),
                          style: const TextStyle(
                            fontSize: 18,
                            height: 1.3,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                        if (firstOpen != null) ...[
                          const SizedBox(height: 8),
                          Text(
                            l.briefStartWith(firstOpen.$2.text.trim()),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 13, height: 1.35, color: Color(0xD9FFFFFF)),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  if (sections.tasksTotal > 0)
                    _ProgressRing(done: sections.tasksDone, total: sections.tasksTotal)
                  else
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.white.withValues(alpha: 0.3)),
                      ),
                      child: const AppIcon(AppIcons.notes, size: 24, color: Colors.white),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 76 px ring on the brief card: "2/5 done".
class _ProgressRing extends StatelessWidget {
  const _ProgressRing({required this.done, required this.total});

  final int done;
  final int total;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: context.l10n.tasksProgress(done, total),
      excludeSemantics: true,
      child: SizedBox.square(
        dimension: 76,
        child: CustomPaint(
          painter: _RingPainter(total == 0 ? 0 : done / total),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    '$done/$total',
                    style: const TextStyle(fontSize: 17, height: 1.1, fontWeight: FontWeight.w800, color: Colors.white),
                  ),
                ),
                Text(
                  context.l10n.ringDone,
                  style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: Color(0xD9FFFFFF)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  const _RingPainter(this.progress);
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    const stroke = 8.0;
    final arc = (Offset.zero & size).deflate(stroke / 2 + 3);
    final track = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..color = Colors.white.withValues(alpha: 0.22);
    canvas.drawOval(arc, track);
    if (progress <= 0) return;
    final value = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round
      ..color = AppPalette.cyanLight;
    canvas.drawArc(arc, -math.pi / 2, 2 * math.pi * progress.clamp(0, 1), false, value);
  }

  @override
  bool shouldRepaint(_RingPainter old) => old.progress != progress;
}

/// The design's four quick-start tiles: task, note, sketch, voice.
class _QuickActions extends StatelessWidget {
  const _QuickActions();

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: Row(
        children: [
          _QuickTile(
            icon: Icons.task_alt_rounded,
            label: l.quickTask,
            tint: const Color(0xFFE1EEFF),
            fg: AppPalette.brandBlue,
            onTap: () => NoteEditorPage.open(context, type: NoteType.checklist),
          ),
          const SizedBox(width: 10),
          _QuickTile(
            icon: Icons.notes_rounded,
            label: l.note,
            tint: const Color(0xFFECE8FF),
            fg: AppPalette.brandViolet,
            onTap: () => NoteEditorPage.open(context),
          ),
          const SizedBox(width: 10),
          _QuickTile(
            icon: Icons.draw_outlined,
            label: l.sketch,
            tint: const Color(0xFFFFE9DB),
            fg: const Color(0xFFD2621B),
            onTap: () => NoteEditorPage.open(context, startWithSketch: true),
          ),
          const SizedBox(width: 10),
          _QuickTile(
            icon: Icons.mic_none_rounded,
            label: l.quickVoice,
            tint: const Color(0xFFDAF6EF),
            fg: const Color(0xFF12A37F),
            onTap: () => startVoiceNote(context),
          ),
        ],
      ),
    );
  }
}

class _QuickTile extends StatelessWidget {
  const _QuickTile({required this.icon, required this.label, required this.tint, required this.fg, required this.onTap});

  final IconData icon;
  final String label;
  final Color tint;
  final Color fg;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final dark = context.isDark;
    return Expanded(
      child: Semantics(
        button: true,
        label: label,
        excludeSemantics: true,
        child: InkSurface(
          radius: 18,
          onTap: onTap,
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: SizedBox(
            height: 76,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: dark ? fg.withValues(alpha: 0.18) : tint,
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: Icon(icon, size: 18, color: dark ? Color.lerp(fg, Colors.white, 0.35) : fg),
                ),
                const SizedBox(height: 6),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    label,
                    maxLines: 1,
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: ink.inkBody),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Bold sentence-case heading, with an optional "See all" link.
class _Heading extends StatelessWidget {
  const _Heading(this.text, {this.onSeeAll});

  final String text;
  final VoidCallback? onSeeAll;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 24, onSeeAll == null ? 20 : 8, onSeeAll == null ? 12 : 4),
      child: Row(
        children: [
          Expanded(
            child: Semantics(
              header: true,
              child: Text(text, style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, height: 1.25, color: ink.ink)),
            ),
          ),
          if (onSeeAll != null)
            TextButton(
              onPressed: onSeeAll,
              style: TextButton.styleFrom(foregroundColor: ink.onAccentSoft, minimumSize: const Size(44, 44)),
              child: Text(context.l10n.seeAll, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
            ),
        ],
      ),
    );
  }
}

/// "To-dos" heading over a white card of checklist items.
class _TodosCard extends StatelessWidget {
  const _TodosCard({required this.tasks, required this.folders, this.onSeeAll});

  final List<(Note, ChecklistItem)> tasks;
  final List<Folder> folders;
  final VoidCallback? onSeeAll;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Heading(context.l10n.todosHeading, onSeeAll: onSeeAll),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: ink.panel,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: ink.line),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Column(
                children: [
                  for (var i = 0; i < tasks.length; i++) ...[
                    if (i > 0) Divider(height: 1, thickness: 1, indent: 16, endIndent: 16, color: ink.divider),
                    _TodoRow(note: tasks[i].$1, item: tasks[i].$2, folders: folders),
                  ],
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _TodoRow extends StatelessWidget {
  const _TodoRow({required this.note, required this.item, required this.folders});

  final Note note;
  final ChecklistItem item;
  final List<Folder> folders;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final l = context.l10n;
    final now = DateTime.now();
    final r = note.reminderAt;
    final dueToday = r != null && r.isAfter(now) && r.year == now.year && r.month == now.month && r.day == now.day;
    final folderName = folders.where((f) => f.id == note.folderId).firstOrNull?.name;

    Widget? chip;
    if (!item.done && dueToday) {
      chip = TaskChip(label: DateFormat.jm(l.localeName).format(r), tone: ChipTone.urgent);
    } else if (folderName != null) {
      chip = TaskChip(label: folderName);
    }

    return InkWell(
      onTap: () => NoteEditorPage.open(context, note: note),
      child: SizedBox(
        height: 58,
        child: Row(
          children: [
            const SizedBox(width: 6),
            TaskCheck(done: item.done, label: item.text, onTap: () => toggleTask(context, note, item)),
            Expanded(
              child: Text(
                item.text.trim(),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: item.done ? ink.inkMuted : ink.ink,
                  decoration: item.done ? TextDecoration.lineThrough : null,
                  decorationColor: ink.inkMuted,
                ),
              ),
            ),
            if (chip != null) ...[const SizedBox(width: 10), chip],
            const SizedBox(width: 16),
          ],
        ),
      ),
    );
  }
}

/// "Up next": the soonest reminder ahead, with how long until it.
class _UpNextCard extends StatelessWidget {
  const _UpNextCard({required this.note});
  final Note note;

  String _relative(AppLocalizations l, DateTime at) {
    final diff = at.difference(DateTime.now());
    if (diff.inMinutes < 60) return l.inMinutes(math.max(1, diff.inMinutes));
    if (diff.inHours < 24) return l.inHours(diff.inHours);
    return DateFormat.MMMd(l.localeName).format(at);
  }

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final l = context.l10n;
    final at = note.reminderAt!;
    final firstLine = note.previewText.trim().split('\n').first.trim();
    final title = note.title.trim().isNotEmpty
        ? note.title.trim()
        : (firstLine.isNotEmpty ? firstLine : l.untitledNote);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Heading(l.upNext),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: InkSurface(
            radius: 20,
            onTap: () => NoteEditorPage.open(context, note: note),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    width: 4,
                    decoration: BoxDecoration(
                      color: AppPalette.brandViolet,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: ink.ink),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          reminderLabel(l, at),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 13, color: ink.inkMuted),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 14),
                  Center(child: TaskChip(label: _relative(l, at), tone: ChipTone.accent, large: true)),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
