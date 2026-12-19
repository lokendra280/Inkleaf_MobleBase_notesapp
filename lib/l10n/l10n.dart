import 'package:flutter/widgets.dart';

import '../features/notes/domain/entities/note_sort.dart';
import 'generated/app_localizations.dart';

export 'generated/app_localizations.dart';

/// A language the app ships translations for, named in its own language.
class AppLanguage {
  const AppLanguage(this.code, this.nativeName);

  final String code;
  final String nativeName;
}

abstract final class L10n {
  /// Listed in the language picker; codes match `lib/l10n/app_<code>.arb`.
  static const languages = <AppLanguage>[
    AppLanguage('en', 'English'),
    AppLanguage('es', 'Español'),
    AppLanguage('fr', 'Français'),
    AppLanguage('de', 'Deutsch'),
    AppLanguage('pt', 'Português'),
    AppLanguage('hi', 'हिन्दी'),
  ];

  static AppLanguage? byCode(String code) {
    for (final l in languages) {
      if (l.code == code) return l;
    }
    return null;
  }

  /// Strings for code that runs without a [BuildContext] (notifications, the
  /// biometric prompt, PDF export). Kept in step with the app's locale by
  /// `InkleafApp`; English until the first frame.
  static AppLocalizations current = lookupAppLocalizations(const Locale('en'));
}

extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}

/// Names for things stored by index or id, so the stored data stays
/// language-neutral.
extension AppLocalizationsNames on AppLocalizations {
  String sortLabel(NoteSort sort) => switch (sort) {
        NoteSort.updated => sortUpdated,
        NoteSort.created => sortCreated,
        NoteSort.title => sortTitle,
        NoteSort.color => sortColour,
      };

  /// Matches the order of `AppPalette.noteColors`.
  String noteColorName(int index) => switch (index) {
        0 => colorPaper,
        1 => colorSage,
        2 => colorPeach,
        3 => colorLavender,
        4 => colorSky,
        5 => colorButter,
        6 => colorRose,
        7 => colorMint,
        8 => colorSand,
        _ => colourNumber('${index + 1}'),
      };

  /// Matches the order of `AppPalette.accents`.
  String accentName(int index) => switch (index) {
        0 => colorIndigo,
        1 => colorBlue,
        2 => colorViolet,
        3 => colorCyan,
        4 => colorEmerald,
        _ => colourNumber('${index + 1}'),
      };

  /// Format bar text colours, keyed by their English name.
  String textColorName(String key) => switch (key) {
        'Ember' => colorEmber,
        'Rose' => colorRose,
        'Gold' => colorGold,
        'Fern' => colorFern,
        'Sky' => colorSky,
        'Plum' => colorPlum,
        _ => key,
      };

  /// Name of a sketch page template, by its stored id.
  String templateName(String id) => switch (id) {
        'blank' => tplBlank,
        'lined' => tplLined,
        'grid' => tplGrid,
        'dots' => tplDots,
        'graph' => tplGraph,
        'iso' => tplIsometric,
        'todo' => tplTodo,
        'daily' => tplDaily,
        'weekly' => tplWeekly,
        'monthly' => tplMonthly,
        'habits' => tplHabits,
        'goals' => tplGoals,
        'storyboard' => tplStoryboard,
        'comic' => tplComic,
        'moodboard' => tplMoodboard,
        'web' => tplRadarWeb,
        'mandala' => tplMandala,
        'perspective' => tplPerspective,
        'cornell' => tplCornell,
        'handwriting' => tplHandwriting,
        'axes' => tplAxes,
        'mindmap' => tplMindMap,
        'staff' => tplMusicStaff,
        'vocab' => tplVocabulary,
        'meeting' => tplMeeting,
        'kanban' => tplKanban,
        'matrix' => tplPriorityMatrix,
        'swot' => tplSwot,
        'timeline' => tplTimeline,
        'wireframe' => tplWireframe,
        _ => id,
      };
}
