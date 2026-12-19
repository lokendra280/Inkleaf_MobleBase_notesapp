import 'package:flutter/material.dart';

import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/ink_colors.dart';
import '../../../calendar/presentation/pages/calendar_page.dart';
import '../../../notes/presentation/widgets/composer_sheet.dart';
import '../../../settings/presentation/pages/settings_page.dart';
import '../../../tasks/presentation/pages/tasks_tab.dart';
import 'notes_tab.dart';
import 'today_tab.dart';
import '../../../../core/widgets/common.dart';
import '../../../../l10n/l10n.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  // Which tab is visible is pure view state, so it stays local.
  int _index = 0;

  static List<(String, String)> _tabs(AppLocalizations l) => [
        (AppIcons.home, l.tabToday),
        (AppIcons.tasks, l.tabTasks),
        (AppIcons.notes, l.tabNotes),
        (AppIcons.calendar, l.tabPlan),
      ];

  @override
  Widget build(BuildContext context) {
    return PopScope(
      // Back from another tab returns to Today before leaving the app.
      canPop: _index == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) setState(() => _index = 0);
      },
      child: Scaffold(
        extendBody: true,
        body: IndexedStack(
          index: _index,
          children: [
            TodayTab(
              onOpenProfile: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const Scaffold(body: SettingsPage())),
              ),
              onSeeAllTasks: () => setState(() => _index = 1),
            ),
            const TasksTab(),
            const NotesTab(),
            CalendarPage(onOpenTasks: () => setState(() => _index = 1)),
          ],
        ),
        bottomNavigationBar: _TabBar(
          index: _index,
          tabs: _tabs(context.l10n),
          onChanged: (i) => setState(() => _index = i),
          onCapture: () => showComposerSheet(context),
        ),
      ),
    );
  }
}

/// The design's tab bar: a light bar with a hairline on top, icon-over-label
/// tabs, and the gradient capture button raised in the middle.
class _TabBar extends StatelessWidget {
  const _TabBar({required this.index, required this.tabs, required this.onChanged, required this.onCapture});

  final int index;
  final List<(String, String)> tabs;
  final ValueChanged<int> onChanged;
  final VoidCallback onCapture;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final half = tabs.length ~/ 2;
    Widget tab(int i) => Expanded(
          child: _NavItem(
            icon: tabs[i].$1,
            label: tabs[i].$2,
            selected: i == index,
            onTap: () => onChanged(i),
          ),
        );
    return DecoratedBox(
      decoration: BoxDecoration(
        color: ink.navBar,
        border: Border(top: BorderSide(color: ink.line)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(width: 8),
              for (var i = 0; i < half; i++) tab(i),
              _CaptureButton(onPressed: onCapture),
              for (var i = half; i < tabs.length; i++) tab(i),
              const SizedBox(width: 8),
            ],
          ),
        ),
      ),
    );
  }
}

/// Gradient "+" in the middle of the tab bar; lifted half out of the bar.
class _CaptureButton extends StatelessWidget {
  const _CaptureButton({required this.onPressed});
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final label = context.l10n.write;
    return SizedBox(
      width: 72,
      child: OverflowBox(
        maxHeight: 96,
        alignment: Alignment.center,
        child: Transform.translate(
          offset: const Offset(0, -14),
          child: Semantics(
            button: true,
            label: label,
            excludeSemantics: true,
            child: Tooltip(
              message: label,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: AppPalette.brandGradient,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: AppPalette.brandIndigo.withValues(alpha: 0.4),
                      blurRadius: 24,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Material(
                  type: MaterialType.transparency,
                  child: InkWell(
                    key: const ValueKey('capture'),
                    borderRadius: BorderRadius.circular(20),
                    onTap: onPressed,
                    child: const SizedBox.square(
                      dimension: 56,
                      child: Icon(Icons.add_rounded, size: 30, color: Colors.white),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({required this.icon, required this.label, required this.selected, required this.onTap});

  /// Path from `AppIcons`.
  final String icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final color = selected ? ink.onNavActive : ink.navIdle;
    return Semantics(
      selected: selected,
      label: label,
      button: true,
      excludeSemantics: true,
      child: Tooltip(
        message: label,
        child: InkResponse(
          onTap: onTap,
          radius: 32,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AppIcon(icon, size: 24, color: color),
              const SizedBox(height: 4),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    label,
                    maxLines: 1,
                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: color),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
