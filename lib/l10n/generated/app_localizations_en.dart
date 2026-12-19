// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get save => 'Save';

  @override
  String get create => 'Create';

  @override
  String get remove => 'Remove';

  @override
  String get done => 'Done';

  @override
  String get skip => 'Skip';

  @override
  String get later => 'Later';

  @override
  String get update => 'Update';

  @override
  String get restore => 'Restore';

  @override
  String get share => 'Share';

  @override
  String get undo => 'Undo';

  @override
  String get redo => 'Redo';

  @override
  String get clear => 'Clear';

  @override
  String get close => 'Close';

  @override
  String get next => 'Next';

  @override
  String get view => 'View';

  @override
  String get search => 'Search';

  @override
  String get untitledNote => 'Untitled note';

  @override
  String get locked => 'Locked';

  @override
  String get lockedState => 'locked';

  @override
  String get reminder => 'Reminder';

  @override
  String get note => 'Note';

  @override
  String get checklist => 'Checklist';

  @override
  String get sketch => 'Sketch';

  @override
  String get trash => 'Trash';

  @override
  String colourNumber(String number) {
    return 'Colour $number';
  }

  @override
  String noteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notes',
      one: '1 note',
    );
    return '$_temp0';
  }

  @override
  String folderCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count folders',
      one: '1 folder',
    );
    return '$_temp0';
  }

  @override
  String sectionWithCount(String count, String label) {
    return '$label · $count';
  }

  @override
  String get yesterday => 'Yesterday';

  @override
  String get today => 'Today';

  @override
  String todayAt(String time) {
    return 'Today · $time';
  }

  @override
  String tomorrowAt(String time) {
    return 'Tomorrow · $time';
  }

  @override
  String dateAt(String date, String time) {
    return '$date · $time';
  }

  @override
  String get greetingLate => 'Up late';

  @override
  String get greetingMorning => 'Good morning';

  @override
  String get greetingAfternoon => 'Good afternoon';

  @override
  String get greetingEvening => 'Good evening';

  @override
  String get tabNotes => 'Notes';

  @override
  String get tabCalendar => 'Calendar';

  @override
  String get tabFolders => 'Folders';

  @override
  String get tabSettings => 'Settings';

  @override
  String get write => 'Write';

  @override
  String get notesErrorTitle => 'Couldn\'t open your notes';

  @override
  String get notesErrorMessage => 'Pull down to try again.';

  @override
  String get homeEmptyTitle => 'A fresh page';

  @override
  String get homeEmptyMessage =>
      'Tap Write to capture a note, a checklist or a quick sketch.';

  @override
  String get folderFilterEmptyTitle => 'Nothing here yet';

  @override
  String get folderFilterEmptyMessage =>
      'Notes you move into this folder will show up here.';

  @override
  String get pinned => 'Pinned';

  @override
  String get allNotes => 'All notes';

  @override
  String get everythingElse => 'Everything else';

  @override
  String get all => 'All';

  @override
  String get showAsList => 'Show as list';

  @override
  String get showAsGrid => 'Show as grid';

  @override
  String sortTooltip(String label) {
    return 'Sort · $label';
  }

  @override
  String dueToday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count due today',
      one: '1 due today',
    );
    return '$_temp0';
  }

  @override
  String get plan => 'Plan';

  @override
  String get calendarEmptyTitle => 'A quiet day';

  @override
  String get calendarEmptyMessage =>
      'No notes or reminders here yet. Tap Plan to add one.';

  @override
  String get previousMonth => 'Previous month';

  @override
  String get nextMonth => 'Next month';

  @override
  String itemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String get written => 'Written';

  @override
  String get newFolder => 'New folder';

  @override
  String get editFolder => 'Edit folder';

  @override
  String get folderNameHint => 'Folder name';

  @override
  String get newSubfolder => 'New sub-folder';

  @override
  String get folderOptions => 'Folder options';

  @override
  String get newNoteHere => 'New note here';

  @override
  String get unfiled => 'Unfiled';

  @override
  String get yourFolders => 'Your folders';

  @override
  String get noFoldersTitle => 'No folders yet';

  @override
  String get noFoldersMessage =>
      'Folders can hold notes and other folders. Lock one to hide everything inside.';

  @override
  String folderEmptyMessage(String name) {
    return 'Nothing in $name yet.\nTap the pen to write the first note.';
  }

  @override
  String get unfiledEmptyTitle => 'All tidy';

  @override
  String get unfiledEmptyMessage => 'Every note is in a folder.';

  @override
  String get renameAndColour => 'Rename & colour';

  @override
  String get lockFolder => 'Lock folder';

  @override
  String get unlockFolder => 'Unlock folder';

  @override
  String get lockFolderDetail => 'Hides everything inside';

  @override
  String get deleteFolder => 'Delete folder';

  @override
  String deleteFolderTitle(String name) {
    return 'Delete “$name”?';
  }

  @override
  String get deleteFolderMessage =>
      'The folder is removed. Its notes and sub-folders are kept and move up one level.';

  @override
  String get newNote => 'New note';

  @override
  String editedAt(String date) {
    return 'Edited $date';
  }

  @override
  String get titleHint => 'Title';

  @override
  String get startWriting => 'Start writing…';

  @override
  String get noteLockedSnack => 'Note locked';

  @override
  String get noteUnlockedSnack => 'Note unlocked';

  @override
  String get nothingToShare => 'Nothing to share yet';

  @override
  String couldNotSave(String error) {
    return 'Couldn\'t save: $error';
  }

  @override
  String get pin => 'Pin';

  @override
  String get unpin => 'Unpin';

  @override
  String get pinToTop => 'Pin to top';

  @override
  String get noteColour => 'Note colour';

  @override
  String get moreOptions => 'More options';

  @override
  String get lockNote => 'Lock note';

  @override
  String get unlockNote => 'Unlock note';

  @override
  String get moveToFolder => 'Move to folder';

  @override
  String get addPhoto => 'Add photo';

  @override
  String get takePhoto => 'Take photo';

  @override
  String get addSketch => 'Add sketch';

  @override
  String get attachAudio => 'Attach audio';

  @override
  String get attachFile => 'Attach file';

  @override
  String get exportPdf => 'Export as PDF';

  @override
  String get moveToTrash => 'Move to trash';

  @override
  String get movedToTrash => 'Moved to trash';

  @override
  String get addToStickyBoard => 'Add to sticky board';

  @override
  String get removeFromStickyBoard => 'Remove from sticky board';

  @override
  String get addedToStickyBoard => 'Added to sticky board';

  @override
  String get hasReminder => 'has reminder';

  @override
  String moreItems(String count) {
    return '+$count more';
  }

  @override
  String percentDone(String percent) {
    return '$percent% done';
  }

  @override
  String checklistProgress(String done, String total) {
    return '$done of $total';
  }

  @override
  String get addItem => 'Add item';

  @override
  String completedCount(String count) {
    return 'Completed · $count';
  }

  @override
  String get listItemHint => 'List item';

  @override
  String get removeItem => 'Remove item';

  @override
  String get bold => 'Bold';

  @override
  String get italic => 'Italic';

  @override
  String get underline => 'Underline';

  @override
  String get bulletedList => 'Bulleted list';

  @override
  String get textSize => 'Text size';

  @override
  String get textStyleTitle => 'Title';

  @override
  String get textStyleHeading => 'Heading';

  @override
  String get textStyleBody => 'Body text';

  @override
  String get textColour => 'Text colour';

  @override
  String get defaultColour => 'Default';

  @override
  String get removeAttachmentTitle => 'Remove attachment?';

  @override
  String get removeAttachmentMessage =>
      'This attachment will be removed from the note.';

  @override
  String get sketchAttachment => 'Sketch attachment';

  @override
  String get imageAttachment => 'Image attachment';

  @override
  String get longPressToRemove => 'Long-press to remove';

  @override
  String get startSomethingNew => 'Start something new';

  @override
  String get remindMe => 'Remind me';

  @override
  String get laterToday => 'Later today';

  @override
  String get tomorrowMorning => 'Tomorrow morning';

  @override
  String get nextWeek => 'Next week';

  @override
  String get pickDateTime => 'Pick date & time';

  @override
  String get removeReminder => 'Remove reminder';

  @override
  String get noFolder => 'No folder';

  @override
  String get noFoldersHint =>
      'No folders yet — create one from the Folders tab.';

  @override
  String get sortNotesBy => 'Sort notes by';

  @override
  String get sortUpdated => 'Last edited';

  @override
  String get sortCreated => 'Date created';

  @override
  String get sortTitle => 'Title A–Z';

  @override
  String get sortColour => 'Colour';

  @override
  String get startDrawing => 'Start drawing';

  @override
  String get useThisPage => 'Use this page';

  @override
  String get pageBackground => 'Page background';

  @override
  String get eraser => 'Eraser';

  @override
  String get inkColour => 'Ink colour';

  @override
  String strokeWidth(String width) {
    return '$width px';
  }

  @override
  String get choosePage => 'Choose a page';

  @override
  String get portrait => 'Portrait';

  @override
  String get landscape => 'Landscape';

  @override
  String get clearToRotate => 'Clear the canvas to rotate the page';

  @override
  String backgroundPageLabel(String name) {
    return '$name page';
  }

  @override
  String get emptyTrash => 'Empty trash';

  @override
  String get emptyTrashTitle => 'Empty trash?';

  @override
  String get emptyTrashMessage =>
      'All notes in the trash and their attachments will be deleted for good.';

  @override
  String get emptyAction => 'Empty';

  @override
  String get noteRestored => 'Note restored';

  @override
  String get deleteForever => 'Delete forever';

  @override
  String get trashEmptyTitle => 'Trash is empty';

  @override
  String get trashEmptyMessage =>
      'Notes you delete land here so you can restore them.';

  @override
  String get searchHint => 'Search notes, lists, titles…';

  @override
  String get findAnythingTitle => 'Find anything';

  @override
  String get findAnythingMessage =>
      'Search matches titles and text. Locked notes only match by title.';

  @override
  String get nothingFound => 'Nothing found';

  @override
  String noMatches(String query) {
    return 'No notes match “$query”.';
  }

  @override
  String resultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count results',
      one: '1 result',
    );
    return '$_temp0';
  }

  @override
  String get lockedTitleOnly => 'Locked notes only match by title.';

  @override
  String get enterPin => 'Enter your PIN';

  @override
  String get confirmPin => 'Confirm your PIN';

  @override
  String get createPin => 'Create a 4-digit PIN';

  @override
  String get chooseNewPin => 'Choose a new PIN';

  @override
  String get notesProtected => 'Your notes are protected';

  @override
  String get typeItAgain => 'Type it once more to be sure';

  @override
  String get pinUsage => 'Used for locked notes and folders';

  @override
  String get wrongPin => 'Wrong PIN. Try again.';

  @override
  String get pinMismatch => 'PINs didn\'t match. Start again.';

  @override
  String pinDigitsEntered(String filled, String total) {
    return '$filled of $total digits entered';
  }

  @override
  String get unlockWithBiometrics => 'Unlock with biometrics';

  @override
  String get biometricReason => 'Unlock your Inkleaf notes';

  @override
  String get appearance => 'Appearance';

  @override
  String get language => 'Language';

  @override
  String get systemDefault => 'System default';

  @override
  String get themeAuto => 'Auto';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String accentLabel(String name) {
    return '$name accent';
  }

  @override
  String get gridLayout => 'Grid layout';

  @override
  String get gridLayoutSubtitle => 'Masonry cards instead of a list';

  @override
  String get privacy => 'Privacy';

  @override
  String get setUpPin => 'Set up PIN';

  @override
  String get changePin => 'Change PIN';

  @override
  String get pinSubtitle => 'Protects locked notes and folders';

  @override
  String get biometricsSubtitle => 'Fingerprint or face, PIN as backup';

  @override
  String get biometricsUnavailable => 'Not available on this device';

  @override
  String get lockOnStart => 'Lock app on start';

  @override
  String get lockOnStartSubtitle => 'Ask for your PIN every time Inkleaf opens';

  @override
  String get backup => 'Backup';

  @override
  String get exportBackup => 'Export backup';

  @override
  String get exportBackupSubtitle => 'Save notes and folders as a file';

  @override
  String get importBackup => 'Import backup';

  @override
  String get importBackupSubtitle => 'Restore from an Inkleaf backup';

  @override
  String get backupShareSubject => 'Inkleaf backup';

  @override
  String get backupShareText =>
      'Inkleaf backup — keep this file somewhere safe.';

  @override
  String backupFailed(String error) {
    return 'Backup failed: $error';
  }

  @override
  String get importFailed => 'Import failed. Choose an Inkleaf backup file.';

  @override
  String importedNotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Imported $count notes',
      one: 'Imported 1 note',
    );
    return '$_temp0';
  }

  @override
  String get pinSaved => 'PIN saved';

  @override
  String get about => 'About';

  @override
  String versionInfo(String version) {
    return 'Version $version · Your notes stay on this device';
  }

  @override
  String get checkForUpdates => 'Check for updates';

  @override
  String get latestVersion => 'You\'re on the latest version';

  @override
  String get updateCheckFailed =>
      'Couldn\'t check for updates. Try again later.';

  @override
  String get updateDownloading => 'Downloading update…';

  @override
  String get updateReady => 'A new version of Inkleaf is ready';

  @override
  String get restart => 'Restart';

  @override
  String get updateAvailable => 'Update available';

  @override
  String updateOnStore(String version) {
    return 'Inkleaf $version is on the App Store.';
  }

  @override
  String get whatsNew => 'What\'s new';

  @override
  String get stickyBoard => 'Sticky board';

  @override
  String get newSticky => 'New sticky';

  @override
  String get stickyEmptyTitle => 'Nothing stuck yet';

  @override
  String get stickyEmptyMessage =>
      'Add a sticky here, or pick “Add to sticky board” from any note\'s menu.';

  @override
  String stickySemantics(String title) {
    return 'Sticky: $title';
  }

  @override
  String get stickyHint => 'Drag to move. Long-press for options.';

  @override
  String get emptyNote => 'Empty note';

  @override
  String get reminderChannelName => 'Note reminders';

  @override
  String get reminderChannelDescription =>
      'Reminders you set on notes and checklists';

  @override
  String get reminderFallbackTitle => 'Inkleaf reminder';

  @override
  String get reminderLockedBody => 'You have a locked note waiting.';

  @override
  String get reminderEmptyBody => 'Tap to open your note';

  @override
  String get tagline => 'Notes that grow with you';

  @override
  String get getStarted => 'Get started';

  @override
  String pageOf(String current, String total) {
    return 'Page $current of $total';
  }

  @override
  String get onbCaptureEyebrow => 'Capture';

  @override
  String get onbCaptureTitle => 'Every thought,\nbeautifully kept';

  @override
  String get onbCaptureBody =>
      'Write rich notes, tick off checklists and sketch on paper-like pages. Everything saves as you go.';

  @override
  String get onbOrganiseEyebrow => 'Organise';

  @override
  String get onbOrganiseTitle => 'A place for\neverything';

  @override
  String get onbOrganiseBody =>
      'Sort notes into folders, colour-code them, and pin what matters to your sticky board.';

  @override
  String get onbRemindEyebrow => 'Remind';

  @override
  String get onbRemindTitle => 'Never miss\na moment';

  @override
  String get onbRemindBody =>
      'Add a reminder to any note and see your days at a glance on the calendar.';

  @override
  String get onbPrivateEyebrow => 'Private';

  @override
  String get onbPrivateTitle => 'Yours, and\nonly yours';

  @override
  String get onbPrivateBody =>
      'Lock Inkleaf with a PIN or your fingerprint. Your notes stay on this device.';

  @override
  String get sampleGroceries => 'Groceries';

  @override
  String get sampleMorningPages => 'Morning pages';

  @override
  String get sampleCallBakery => 'Call the\nbakery';

  @override
  String get sampleBigIdea => 'Big idea\nfor May';

  @override
  String get sampleWork => 'Work';

  @override
  String get sampleIdeas => 'Ideas';

  @override
  String get sampleTravel => 'Travel';

  @override
  String get sampleCallMom => 'Call mom';

  @override
  String get onDevice => 'On-device';

  @override
  String get colorPaper => 'Paper';

  @override
  String get colorSage => 'Sage';

  @override
  String get colorPeach => 'Peach';

  @override
  String get colorLavender => 'Lavender';

  @override
  String get colorSky => 'Sky';

  @override
  String get colorButter => 'Butter';

  @override
  String get colorRose => 'Rose';

  @override
  String get colorMint => 'Mint';

  @override
  String get colorSand => 'Sand';

  @override
  String get colorLagoon => 'Lagoon';

  @override
  String get colorEmber => 'Ember';

  @override
  String get colorPlum => 'Plum';

  @override
  String get colorFern => 'Fern';

  @override
  String get colorHarbor => 'Harbor';

  @override
  String get colorGold => 'Gold';

  @override
  String get colorIndigo => 'Indigo';

  @override
  String get colorBlue => 'Blue';

  @override
  String get colorViolet => 'Violet';

  @override
  String get colorCyan => 'Cyan';

  @override
  String get colorEmerald => 'Emerald';

  @override
  String get tplCategorySimple => 'Simple';

  @override
  String get tplCategoryPlanner => 'Planner';

  @override
  String get tplCategoryCreative => 'Creative';

  @override
  String get tplCategoryStudy => 'Study';

  @override
  String get tplCategoryWork => 'Work';

  @override
  String get tplBlank => 'Blank';

  @override
  String get tplLined => 'Lined';

  @override
  String get tplGrid => 'Grid';

  @override
  String get tplDots => 'Dot grid';

  @override
  String get tplGraph => 'Graph';

  @override
  String get tplIsometric => 'Isometric';

  @override
  String get tplTodo => 'To-do';

  @override
  String get tplDaily => 'Daily';

  @override
  String get tplWeekly => 'Weekly';

  @override
  String get tplMonthly => 'Monthly';

  @override
  String get tplHabits => 'Habit tracker';

  @override
  String get tplGoals => 'Goals';

  @override
  String get tplStoryboard => 'Storyboard';

  @override
  String get tplComic => 'Comic';

  @override
  String get tplMoodboard => 'Mood board';

  @override
  String get tplRadarWeb => 'Radar web';

  @override
  String get tplMandala => 'Mandala';

  @override
  String get tplPerspective => 'Perspective';

  @override
  String get tplCornell => 'Cornell notes';

  @override
  String get tplHandwriting => 'Handwriting';

  @override
  String get tplAxes => 'Axes';

  @override
  String get tplMindMap => 'Mind map';

  @override
  String get tplMusicStaff => 'Music staff';

  @override
  String get tplVocabulary => 'Vocabulary';

  @override
  String get tplMeeting => 'Meeting';

  @override
  String get tplKanban => 'Kanban';

  @override
  String get tplPriorityMatrix => 'Priority matrix';

  @override
  String get tplSwot => 'SWOT';

  @override
  String get tplTimeline => 'Timeline';

  @override
  String get tplWireframe => 'Wireframe';

  @override
  String get pgTodo => 'TO DO';

  @override
  String get pgToday => 'TODAY';

  @override
  String get pgNotes => 'NOTES';

  @override
  String get pgMonth => 'MONTH';

  @override
  String get pgHabits => 'HABITS';

  @override
  String get pgTopic => 'TOPIC';

  @override
  String get pgCues => 'CUES';

  @override
  String get pgSummary => 'SUMMARY';

  @override
  String get pgWord => 'WORD';

  @override
  String get pgMeaning => 'MEANING';

  @override
  String get pgDate => 'DATE';

  @override
  String get pgAttendees => 'ATTENDEES';

  @override
  String get pgAgenda => 'AGENDA';

  @override
  String get pgActionItems => 'ACTION ITEMS';

  @override
  String get pgDoing => 'DOING';

  @override
  String get pgDone => 'DONE';

  @override
  String get pgDoNow => 'DO NOW';

  @override
  String get pgPlan => 'PLAN';

  @override
  String get pgDelegate => 'DELEGATE';

  @override
  String get pgDrop => 'DROP';

  @override
  String get pgUrgent => 'URGENT';

  @override
  String get pgNotUrgent => 'NOT URGENT';

  @override
  String get pgImportant => 'IMPORTANT';

  @override
  String get pgNotImportant => 'NOT IMPORTANT';

  @override
  String get pgStrengths => 'Strengths';

  @override
  String get pgWeaknesses => 'Weaknesses';

  @override
  String get pgOpportunities => 'Opportunities';

  @override
  String get pgThreats => 'Threats';

  @override
  String pgWeek(String number) {
    return 'W$number';
  }

  @override
  String get account => 'Account';

  @override
  String get accountTitle => 'Your account';

  @override
  String get accountOptional =>
      'Optional — Inkleaf works fully without signing in.';

  @override
  String get continueWithGoogle => 'Continue with Google';

  @override
  String get signOut => 'Sign out';

  @override
  String get signOutTitle => 'Sign out?';

  @override
  String get signOutMessage => 'Your notes stay on this device.';

  @override
  String get signedOutSnack => 'Signed out';

  @override
  String signedInAs(String name) {
    return 'Signed in as $name';
  }

  @override
  String get signedInWithGoogle => 'Google account';

  @override
  String get signInFailed => 'Couldn\'t sign in. Try again.';

  @override
  String get signInNetworkError =>
      'No connection. Check your internet and try again.';

  @override
  String get tabToday => 'Today';

  @override
  String get dailyBrief => 'Daily brief';

  @override
  String get todosHeading => 'To-dos';

  @override
  String get upNext => 'Up next';

  @override
  String get ringDone => 'done';

  @override
  String briefStartWith(String task) {
    return 'Start with “$task”.';
  }

  @override
  String inMinutes(int count) {
    return 'in $count min';
  }

  @override
  String inHours(int count) {
    return 'in $count h';
  }

  @override
  String greetingWithName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String get profile => 'Profile';

  @override
  String tasksProgress(int done, int total) {
    return '$done of $total to-dos done';
  }

  @override
  String get tabTasks => 'Tasks';

  @override
  String get tabPlan => 'Plan';

  @override
  String get quickTask => 'Task';

  @override
  String get quickVoice => 'Voice';

  @override
  String get seeAll => 'See all';

  @override
  String get filterUpcoming => 'Upcoming';

  @override
  String get filterDone => 'Done';

  @override
  String get groupOverdue => 'Overdue';

  @override
  String get groupTomorrow => 'Tomorrow';

  @override
  String get groupLater => 'Later';

  @override
  String get groupNoDate => 'No date';

  @override
  String get tasksEmptyTitle => 'Nothing to do';

  @override
  String get tasksEmptyMessage =>
      'Checklist items show up here. Tap + to start a checklist.';

  @override
  String get voiceNoteTitle => 'Voice note';

  @override
  String get planDay => 'Day';

  @override
  String get planWeek => 'Week';

  @override
  String get planMonth => 'Month';

  @override
  String unscheduledCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tasks not scheduled',
      one: '1 task not scheduled',
    );
    return '$_temp0';
  }

  @override
  String get unscheduledHint => 'Give their list a reminder to place them here';

  @override
  String get viewTasks => 'View';

  @override
  String get newPlan => 'New plan';

  @override
  String get planDayEmpty =>
      'Nothing planned. Tap the timeline to add something.';

  @override
  String get focusTitle => 'Focus';

  @override
  String get focusModeFocus => 'Focus';

  @override
  String get focusModeShort => 'Short';

  @override
  String get focusModeLong => 'Long';

  @override
  String focusSession(int current, int total) {
    return 'Session $current of $total';
  }

  @override
  String get focusNoTask => 'No task';

  @override
  String get focusPickTask => 'Pick a task';

  @override
  String get focusStart => 'Start';

  @override
  String get focusPause => 'Pause';

  @override
  String get focusRestart => 'Restart';

  @override
  String get focusSkip => 'Skip to next';

  @override
  String get focusSettings => 'Timer settings';

  @override
  String focusMinutes(int count) {
    return '$count min';
  }

  @override
  String get focusAlert => 'Alert when done';

  @override
  String get focusAlertHint => 'A notification when time is up';

  @override
  String get focusAutoStart => 'Auto-start next';

  @override
  String get focusAutoStartHint => 'Breaks and sessions follow on';

  @override
  String get focusDoneFocus => 'Nice work. Time for a break.';

  @override
  String get focusDoneBreak => 'Break\'s over. Back to it.';

  @override
  String get focusLengths => 'Session lengths';

  @override
  String get focusOpen => 'Focus timer';
}
