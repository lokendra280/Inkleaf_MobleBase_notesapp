import 'package:flutter/material.dart';

import '../../../../core/theme/ink_colors.dart';
import '../../../calendar/presentation/pages/calendar_page.dart';
import '../../../folders/presentation/pages/folders_page.dart';
import '../../../notes/presentation/widgets/composer_sheet.dart';
import '../../../settings/presentation/pages/settings_page.dart';
import 'notes_tab.dart';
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
        (AppIcons.notes, l.tabNotes),
        (AppIcons.calendar, l.tabCalendar),
        (AppIcons.folders, l.tabFolders),
        (AppIcons.settings, l.tabSettings),
      ];

  @override
  Widget build(BuildContext context) {
    return PopScope(
      // Back from another tab returns to Notes before leaving the app.
      canPop: _index == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) setState(() => _index = 0);
      },
      child: Scaffold(
        extendBody: true,
        body: IndexedStack(
          index: _index,
          children: const [NotesTab(), CalendarPage(), FoldersPage(), SettingsPage()],
        ),
        floatingActionButton: AnimatedScale(
          scale: _index == 0 ? 1 : 0,
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOutBack,
          child: _WriteButton(onPressed: () => showComposerSheet(context)),
        ),
        bottomNavigationBar: _FloatingNavBar(
          index: _index,
          tabs: _tabs(context.l10n),
          onChanged: (i) => setState(() => _index = i),
        ),
      ),
    );
  }
}

class _WriteButton extends StatelessWidget {
  const _WriteButton({required this.onPressed});
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(color: ink.accent.withValues(alpha: 0.3), blurRadius: 20, offset: const Offset(0, 8)),
        ],
      ),
      child: FloatingActionButton.extended(
        heroTag: 'write',
        onPressed: onPressed,
        icon: const AppIcon(AppIcons.notes, size: 20),
        label: Text(context.l10n.write),
      ),
    );
  }
}

/// Ink-dark floating pill navigation — Inkleaf's signature element.
class _FloatingNavBar extends StatelessWidget {
  const _FloatingNavBar({required this.index, required this.tabs, required this.onChanged});

  final int index;
  final List<(String, String)> tabs;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    // The design floats the bar 16px above the screen edge. A home/gesture
    // indicator (iPhone ~34pt, Android gesture nav ~24dp) is thin enough to
    // sit beneath that gap, so only clear the inset when it's a tall
    // three-button navigation bar.
    final inset = MediaQuery.viewPaddingOf(context).bottom;
    final bottom = inset > 40 ? inset + 8 : 16.0;
    return Padding(
      padding: EdgeInsets.only(bottom: bottom),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Container(
          height: 64,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
            color: ink.navBar,
            borderRadius: BorderRadius.circular(32),
            boxShadow: [
              BoxShadow(color: Colors.black.withValues(alpha: 0.22), blurRadius: 28, offset: const Offset(0, 10)),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              // Flexible, with most of the room going to the selected tab, so a
              // long translated label ("Einstellungen") fits, and on a very
              // narrow screen shortens with an ellipsis instead of overflowing.
              for (var i = 0; i < tabs.length; i++)
                Flexible(
                  flex: i == index ? 3 : 1,
                  child: _NavItem(
                    icon: tabs[i].$1,
                    label: tabs[i].$2,
                    selected: i == index,
                    onTap: () => onChanged(i),
                  ),
                ),
            ],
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
    return Semantics(
      selected: selected,
      label: label,
      button: true,
      excludeSemantics: true,
      child: Tooltip(
        message: selected ? '' : label,
        child: InkWell(
          borderRadius: BorderRadius.circular(22),
          onTap: onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 240),
            curve: Curves.easeOutCubic,
            padding: EdgeInsets.symmetric(horizontal: selected ? 16 : 12, vertical: 10),
            decoration: BoxDecoration(
              color: selected ? ink.navActive : Colors.transparent,
              borderRadius: BorderRadius.circular(22),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppIcon(icon, size: selected ? 20 : 22, color: selected ? ink.onNavActive : ink.navIdle),
                Flexible(
                  child: AnimatedSize(
                    duration: const Duration(milliseconds: 240),
                    curve: Curves.easeOutCubic,
                    child: selected
                        ? Padding(
                            padding: const EdgeInsets.only(left: 8),
                            child: Text(
                              label,
                              maxLines: 1,
                              softWrap: false,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: ink.onNavActive),
                            ),
                          )
                        : const SizedBox.shrink(),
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
