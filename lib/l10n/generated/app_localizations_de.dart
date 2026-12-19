// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get cancel => 'Abbrechen';

  @override
  String get delete => 'Löschen';

  @override
  String get save => 'Speichern';

  @override
  String get create => 'Erstellen';

  @override
  String get remove => 'Entfernen';

  @override
  String get done => 'Fertig';

  @override
  String get skip => 'Überspringen';

  @override
  String get later => 'Später';

  @override
  String get update => 'Aktualisieren';

  @override
  String get restore => 'Wiederherstellen';

  @override
  String get share => 'Teilen';

  @override
  String get undo => 'Rückgängig';

  @override
  String get redo => 'Wiederholen';

  @override
  String get clear => 'Leeren';

  @override
  String get close => 'Schließen';

  @override
  String get next => 'Weiter';

  @override
  String get view => 'Ansehen';

  @override
  String get search => 'Suchen';

  @override
  String get untitledNote => 'Unbenannte Notiz';

  @override
  String get locked => 'Gesperrt';

  @override
  String get lockedState => 'gesperrt';

  @override
  String get reminder => 'Erinnerung';

  @override
  String get note => 'Notiz';

  @override
  String get checklist => 'Checkliste';

  @override
  String get sketch => 'Skizze';

  @override
  String get trash => 'Papierkorb';

  @override
  String colourNumber(String number) {
    return 'Farbe $number';
  }

  @override
  String noteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Notizen',
      one: '1 Notiz',
    );
    return '$_temp0';
  }

  @override
  String folderCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Ordner',
      one: '1 Ordner',
    );
    return '$_temp0';
  }

  @override
  String sectionWithCount(String count, String label) {
    return '$label · $count';
  }

  @override
  String get yesterday => 'Gestern';

  @override
  String get today => 'Heute';

  @override
  String todayAt(String time) {
    return 'Heute · $time';
  }

  @override
  String tomorrowAt(String time) {
    return 'Morgen · $time';
  }

  @override
  String dateAt(String date, String time) {
    return '$date · $time';
  }

  @override
  String get greetingLate => 'Noch wach';

  @override
  String get greetingMorning => 'Guten Morgen';

  @override
  String get greetingAfternoon => 'Guten Tag';

  @override
  String get greetingEvening => 'Guten Abend';

  @override
  String get tabNotes => 'Notizen';

  @override
  String get tabCalendar => 'Kalender';

  @override
  String get tabFolders => 'Ordner';

  @override
  String get tabSettings => 'Einstellungen';

  @override
  String get write => 'Schreiben';

  @override
  String get notesErrorTitle => 'Deine Notizen konnten nicht geöffnet werden';

  @override
  String get notesErrorMessage => 'Zum Wiederholen nach unten ziehen.';

  @override
  String get homeEmptyTitle => 'Ein frisches Blatt';

  @override
  String get homeEmptyMessage =>
      'Tippe auf Schreiben für eine Notiz, eine Checkliste oder eine schnelle Skizze.';

  @override
  String get folderFilterEmptyTitle => 'Noch nichts hier';

  @override
  String get folderFilterEmptyMessage =>
      'Notizen, die du in diesen Ordner verschiebst, erscheinen hier.';

  @override
  String get pinned => 'Angeheftet';

  @override
  String get allNotes => 'Alle Notizen';

  @override
  String get everythingElse => 'Alles andere';

  @override
  String get all => 'Alle';

  @override
  String get showAsList => 'Als Liste anzeigen';

  @override
  String get showAsGrid => 'Als Raster anzeigen';

  @override
  String sortTooltip(String label) {
    return 'Sortieren · $label';
  }

  @override
  String dueToday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count heute fällig',
      one: '1 heute fällig',
    );
    return '$_temp0';
  }

  @override
  String get plan => 'Planen';

  @override
  String get calendarEmptyTitle => 'Ein ruhiger Tag';

  @override
  String get calendarEmptyMessage =>
      'Noch keine Notizen oder Erinnerungen. Tippe auf Planen, um etwas hinzuzufügen.';

  @override
  String get previousMonth => 'Vorheriger Monat';

  @override
  String get nextMonth => 'Nächster Monat';

  @override
  String itemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge',
      one: '1 Eintrag',
    );
    return '$_temp0';
  }

  @override
  String get written => 'Geschrieben';

  @override
  String get newFolder => 'Neuer Ordner';

  @override
  String get editFolder => 'Ordner bearbeiten';

  @override
  String get folderNameHint => 'Ordnername';

  @override
  String get newSubfolder => 'Neuer Unterordner';

  @override
  String get folderOptions => 'Ordneroptionen';

  @override
  String get newNoteHere => 'Neue Notiz hier';

  @override
  String get unfiled => 'Ohne Ordner';

  @override
  String get yourFolders => 'Deine Ordner';

  @override
  String get noFoldersTitle => 'Noch keine Ordner';

  @override
  String get noFoldersMessage =>
      'Ordner enthalten Notizen und weitere Ordner. Sperre einen, um alles darin zu verbergen.';

  @override
  String folderEmptyMessage(String name) {
    return 'In $name ist noch nichts.\nTippe auf den Stift, um die erste Notiz zu schreiben.';
  }

  @override
  String get unfiledEmptyTitle => 'Alles aufgeräumt';

  @override
  String get unfiledEmptyMessage => 'Jede Notiz liegt in einem Ordner.';

  @override
  String get renameAndColour => 'Umbenennen & Farbe';

  @override
  String get lockFolder => 'Ordner sperren';

  @override
  String get unlockFolder => 'Ordner entsperren';

  @override
  String get lockFolderDetail => 'Verbirgt alles darin';

  @override
  String get deleteFolder => 'Ordner löschen';

  @override
  String deleteFolderTitle(String name) {
    return '„$name“ löschen?';
  }

  @override
  String get deleteFolderMessage =>
      'Der Ordner wird entfernt. Seine Notizen und Unterordner bleiben erhalten und rücken eine Ebene nach oben.';

  @override
  String get newNote => 'Neue Notiz';

  @override
  String editedAt(String date) {
    return 'Bearbeitet $date';
  }

  @override
  String get titleHint => 'Titel';

  @override
  String get startWriting => 'Losschreiben…';

  @override
  String get noteLockedSnack => 'Notiz gesperrt';

  @override
  String get noteUnlockedSnack => 'Notiz entsperrt';

  @override
  String get nothingToShare => 'Noch nichts zum Teilen';

  @override
  String couldNotSave(String error) {
    return 'Speichern fehlgeschlagen: $error';
  }

  @override
  String get pin => 'Anheften';

  @override
  String get unpin => 'Lösen';

  @override
  String get pinToTop => 'Oben anheften';

  @override
  String get noteColour => 'Notizfarbe';

  @override
  String get moreOptions => 'Weitere Optionen';

  @override
  String get lockNote => 'Notiz sperren';

  @override
  String get unlockNote => 'Notiz entsperren';

  @override
  String get moveToFolder => 'In Ordner verschieben';

  @override
  String get addPhoto => 'Foto hinzufügen';

  @override
  String get takePhoto => 'Foto aufnehmen';

  @override
  String get addSketch => 'Skizze hinzufügen';

  @override
  String get attachAudio => 'Audio anhängen';

  @override
  String get attachFile => 'Datei anhängen';

  @override
  String get exportPdf => 'Als PDF exportieren';

  @override
  String get moveToTrash => 'In den Papierkorb';

  @override
  String get movedToTrash => 'In den Papierkorb verschoben';

  @override
  String get addToStickyBoard => 'Zur Pinnwand hinzufügen';

  @override
  String get removeFromStickyBoard => 'Von der Pinnwand entfernen';

  @override
  String get addedToStickyBoard => 'Zur Pinnwand hinzugefügt';

  @override
  String get hasReminder => 'mit Erinnerung';

  @override
  String moreItems(String count) {
    return '+$count weitere';
  }

  @override
  String percentDone(String percent) {
    return '$percent % erledigt';
  }

  @override
  String checklistProgress(String done, String total) {
    return '$done von $total';
  }

  @override
  String get addItem => 'Eintrag hinzufügen';

  @override
  String completedCount(String count) {
    return 'Erledigt · $count';
  }

  @override
  String get listItemHint => 'Listeneintrag';

  @override
  String get removeItem => 'Eintrag entfernen';

  @override
  String get bold => 'Fett';

  @override
  String get italic => 'Kursiv';

  @override
  String get underline => 'Unterstrichen';

  @override
  String get bulletedList => 'Aufzählung';

  @override
  String get textSize => 'Textgröße';

  @override
  String get textStyleTitle => 'Titel';

  @override
  String get textStyleHeading => 'Überschrift';

  @override
  String get textStyleBody => 'Fließtext';

  @override
  String get textColour => 'Textfarbe';

  @override
  String get defaultColour => 'Standard';

  @override
  String get removeAttachmentTitle => 'Anhang entfernen?';

  @override
  String get removeAttachmentMessage =>
      'Dieser Anhang wird aus der Notiz entfernt.';

  @override
  String get sketchAttachment => 'Skizzen-Anhang';

  @override
  String get imageAttachment => 'Bild-Anhang';

  @override
  String get longPressToRemove => 'Lange drücken zum Entfernen';

  @override
  String get startSomethingNew => 'Etwas Neues beginnen';

  @override
  String get remindMe => 'Erinnere mich';

  @override
  String get laterToday => 'Später heute';

  @override
  String get tomorrowMorning => 'Morgen früh';

  @override
  String get nextWeek => 'Nächste Woche';

  @override
  String get pickDateTime => 'Datum & Uhrzeit wählen';

  @override
  String get removeReminder => 'Erinnerung entfernen';

  @override
  String get noFolder => 'Kein Ordner';

  @override
  String get noFoldersHint =>
      'Noch keine Ordner — erstelle einen im Tab Ordner.';

  @override
  String get sortNotesBy => 'Notizen sortieren nach';

  @override
  String get sortUpdated => 'Zuletzt bearbeitet';

  @override
  String get sortCreated => 'Erstellungsdatum';

  @override
  String get sortTitle => 'Titel A–Z';

  @override
  String get sortColour => 'Farbe';

  @override
  String get startDrawing => 'Loszeichnen';

  @override
  String get useThisPage => 'Diese Seite verwenden';

  @override
  String get pageBackground => 'Seitenhintergrund';

  @override
  String get eraser => 'Radierer';

  @override
  String get inkColour => 'Tintenfarbe';

  @override
  String strokeWidth(String width) {
    return '$width px';
  }

  @override
  String get choosePage => 'Seite wählen';

  @override
  String get portrait => 'Hochformat';

  @override
  String get landscape => 'Querformat';

  @override
  String get clearToRotate => 'Leere die Leinwand, um die Seite zu drehen';

  @override
  String backgroundPageLabel(String name) {
    return 'Seite $name';
  }

  @override
  String get emptyTrash => 'Papierkorb leeren';

  @override
  String get emptyTrashTitle => 'Papierkorb leeren?';

  @override
  String get emptyTrashMessage =>
      'Alle Notizen im Papierkorb und ihre Anhänge werden endgültig gelöscht.';

  @override
  String get emptyAction => 'Leeren';

  @override
  String get noteRestored => 'Notiz wiederhergestellt';

  @override
  String get deleteForever => 'Endgültig löschen';

  @override
  String get trashEmptyTitle => 'Der Papierkorb ist leer';

  @override
  String get trashEmptyMessage =>
      'Gelöschte Notizen landen hier, damit du sie wiederherstellen kannst.';

  @override
  String get searchHint => 'Notizen, Listen, Titel suchen…';

  @override
  String get findAnythingTitle => 'Alles finden';

  @override
  String get findAnythingMessage =>
      'Die Suche umfasst Titel und Text. Gesperrte Notizen werden nur über den Titel gefunden.';

  @override
  String get nothingFound => 'Nichts gefunden';

  @override
  String noMatches(String query) {
    return 'Keine Notiz passt zu „$query“.';
  }

  @override
  String resultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Ergebnisse',
      one: '1 Ergebnis',
    );
    return '$_temp0';
  }

  @override
  String get lockedTitleOnly =>
      'Gesperrte Notizen werden nur über den Titel gefunden.';

  @override
  String get enterPin => 'PIN eingeben';

  @override
  String get confirmPin => 'PIN bestätigen';

  @override
  String get createPin => 'Erstelle eine 4-stellige PIN';

  @override
  String get chooseNewPin => 'Neue PIN wählen';

  @override
  String get notesProtected => 'Deine Notizen sind geschützt';

  @override
  String get typeItAgain => 'Zur Sicherheit noch einmal eingeben';

  @override
  String get pinUsage => 'Für gesperrte Notizen und Ordner';

  @override
  String get wrongPin => 'Falsche PIN. Versuche es erneut.';

  @override
  String get pinMismatch => 'Die PINs stimmen nicht überein. Beginne von vorn.';

  @override
  String pinDigitsEntered(String filled, String total) {
    return '$filled von $total Ziffern eingegeben';
  }

  @override
  String get unlockWithBiometrics => 'Mit Biometrie entsperren';

  @override
  String get biometricReason => 'Entsperre deine Inkleaf-Notizen';

  @override
  String get appearance => 'Darstellung';

  @override
  String get language => 'Sprache';

  @override
  String get systemDefault => 'Systemsprache';

  @override
  String get themeAuto => 'Auto';

  @override
  String get themeLight => 'Hell';

  @override
  String get themeDark => 'Dunkel';

  @override
  String accentLabel(String name) {
    return 'Akzent $name';
  }

  @override
  String get gridLayout => 'Rasteransicht';

  @override
  String get gridLayoutSubtitle => 'Kacheln statt einer Liste';

  @override
  String get privacy => 'Datenschutz';

  @override
  String get setUpPin => 'PIN einrichten';

  @override
  String get changePin => 'PIN ändern';

  @override
  String get pinSubtitle => 'Schützt gesperrte Notizen und Ordner';

  @override
  String get biometricsSubtitle => 'Fingerabdruck oder Gesicht, PIN als Ersatz';

  @override
  String get biometricsUnavailable => 'Auf diesem Gerät nicht verfügbar';

  @override
  String get lockOnStart => 'Beim Start sperren';

  @override
  String get lockOnStartSubtitle =>
      'Bei jedem Öffnen von Inkleaf nach der PIN fragen';

  @override
  String get backup => 'Sicherung';

  @override
  String get exportBackup => 'Sicherung exportieren';

  @override
  String get exportBackupSubtitle => 'Notizen und Ordner als Datei speichern';

  @override
  String get importBackup => 'Sicherung importieren';

  @override
  String get importBackupSubtitle =>
      'Aus einer Inkleaf-Sicherung wiederherstellen';

  @override
  String get backupShareSubject => 'Inkleaf-Sicherung';

  @override
  String get backupShareText =>
      'Inkleaf-Sicherung — bewahre diese Datei sicher auf.';

  @override
  String backupFailed(String error) {
    return 'Sicherung fehlgeschlagen: $error';
  }

  @override
  String get importFailed =>
      'Import fehlgeschlagen. Wähle eine Inkleaf-Sicherungsdatei.';

  @override
  String importedNotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Notizen importiert',
      one: '1 Notiz importiert',
    );
    return '$_temp0';
  }

  @override
  String get pinSaved => 'PIN gespeichert';

  @override
  String get about => 'Über';

  @override
  String versionInfo(String version) {
    return 'Version $version · Deine Notizen bleiben auf diesem Gerät';
  }

  @override
  String get checkForUpdates => 'Nach Updates suchen';

  @override
  String get latestVersion => 'Du hast die neueste Version';

  @override
  String get updateCheckFailed =>
      'Updatesuche fehlgeschlagen. Versuche es später erneut.';

  @override
  String get updateDownloading => 'Update wird heruntergeladen…';

  @override
  String get updateReady => 'Eine neue Version von Inkleaf ist bereit';

  @override
  String get restart => 'Neu starten';

  @override
  String get updateAvailable => 'Update verfügbar';

  @override
  String updateOnStore(String version) {
    return 'Inkleaf $version ist im App Store.';
  }

  @override
  String get whatsNew => 'Neuigkeiten';

  @override
  String get stickyBoard => 'Pinnwand';

  @override
  String get newSticky => 'Neuer Haftzettel';

  @override
  String get stickyEmptyTitle => 'Noch nichts angepinnt';

  @override
  String get stickyEmptyMessage =>
      'Füge hier einen Haftzettel hinzu oder wähle „Zur Pinnwand hinzufügen“ im Menü einer Notiz.';

  @override
  String stickySemantics(String title) {
    return 'Haftzettel: $title';
  }

  @override
  String get stickyHint =>
      'Zum Verschieben ziehen. Lange drücken für Optionen.';

  @override
  String get emptyNote => 'Leere Notiz';

  @override
  String get reminderChannelName => 'Notiz-Erinnerungen';

  @override
  String get reminderChannelDescription =>
      'Erinnerungen, die du für Notizen und Checklisten festlegst';

  @override
  String get reminderFallbackTitle => 'Inkleaf-Erinnerung';

  @override
  String get reminderLockedBody => 'Eine gesperrte Notiz wartet auf dich.';

  @override
  String get reminderEmptyBody => 'Tippe, um deine Notiz zu öffnen';

  @override
  String get tagline => 'Notizen, die mit dir wachsen';

  @override
  String get getStarted => 'Los geht\'s';

  @override
  String pageOf(String current, String total) {
    return 'Seite $current von $total';
  }

  @override
  String get onbCaptureEyebrow => 'Festhalten';

  @override
  String get onbCaptureTitle => 'Jeder Gedanke,\nschön bewahrt';

  @override
  String get onbCaptureBody =>
      'Schreibe formatierte Notizen, hake Checklisten ab und skizziere auf papierähnlichen Seiten. Alles wird laufend gespeichert.';

  @override
  String get onbOrganiseEyebrow => 'Ordnen';

  @override
  String get onbOrganiseTitle => 'Ein Platz\nfür alles';

  @override
  String get onbOrganiseBody =>
      'Sortiere Notizen in Ordner, gib ihnen Farben und pinne Wichtiges an deine Pinnwand.';

  @override
  String get onbRemindEyebrow => 'Erinnern';

  @override
  String get onbRemindTitle => 'Nichts mehr\nverpassen';

  @override
  String get onbRemindBody =>
      'Füge jeder Notiz eine Erinnerung hinzu und sieh deine Tage auf einen Blick im Kalender.';

  @override
  String get onbPrivateEyebrow => 'Privat';

  @override
  String get onbPrivateTitle => 'Deins, und\nnur deins';

  @override
  String get onbPrivateBody =>
      'Sperre Inkleaf mit einer PIN oder deinem Fingerabdruck. Deine Notizen bleiben auf diesem Gerät.';

  @override
  String get sampleGroceries => 'Einkaufen';

  @override
  String get sampleMorningPages => 'Morgenseiten';

  @override
  String get sampleCallBakery => 'Bäckerei\nanrufen';

  @override
  String get sampleBigIdea => 'Große Idee\nfür Mai';

  @override
  String get sampleWork => 'Arbeit';

  @override
  String get sampleIdeas => 'Ideen';

  @override
  String get sampleTravel => 'Reisen';

  @override
  String get sampleCallMom => 'Mama anrufen';

  @override
  String get onDevice => 'Auf dem Gerät';

  @override
  String get colorPaper => 'Papier';

  @override
  String get colorSage => 'Salbei';

  @override
  String get colorPeach => 'Pfirsich';

  @override
  String get colorLavender => 'Lavendel';

  @override
  String get colorSky => 'Himmel';

  @override
  String get colorButter => 'Butter';

  @override
  String get colorRose => 'Rosé';

  @override
  String get colorMint => 'Minze';

  @override
  String get colorSand => 'Sand';

  @override
  String get colorLagoon => 'Lagune';

  @override
  String get colorEmber => 'Glut';

  @override
  String get colorPlum => 'Pflaume';

  @override
  String get colorFern => 'Farn';

  @override
  String get colorHarbor => 'Hafen';

  @override
  String get colorGold => 'Gold';

  @override
  String get colorIndigo => 'Indigo';

  @override
  String get colorBlue => 'Blau';

  @override
  String get colorViolet => 'Violett';

  @override
  String get colorCyan => 'Cyan';

  @override
  String get colorEmerald => 'Smaragd';

  @override
  String get tplCategorySimple => 'Einfach';

  @override
  String get tplCategoryPlanner => 'Planer';

  @override
  String get tplCategoryCreative => 'Kreativ';

  @override
  String get tplCategoryStudy => 'Lernen';

  @override
  String get tplCategoryWork => 'Arbeit';

  @override
  String get tplBlank => 'Leer';

  @override
  String get tplLined => 'Liniert';

  @override
  String get tplGrid => 'Kariert';

  @override
  String get tplDots => 'Gepunktet';

  @override
  String get tplGraph => 'Millimeter';

  @override
  String get tplIsometric => 'Isometrisch';

  @override
  String get tplTodo => 'To-do';

  @override
  String get tplDaily => 'Tag';

  @override
  String get tplWeekly => 'Woche';

  @override
  String get tplMonthly => 'Monat';

  @override
  String get tplHabits => 'Gewohnheiten';

  @override
  String get tplGoals => 'Ziele';

  @override
  String get tplStoryboard => 'Storyboard';

  @override
  String get tplComic => 'Comic';

  @override
  String get tplMoodboard => 'Moodboard';

  @override
  String get tplRadarWeb => 'Netzdiagramm';

  @override
  String get tplMandala => 'Mandala';

  @override
  String get tplPerspective => 'Perspektive';

  @override
  String get tplCornell => 'Cornell-Notizen';

  @override
  String get tplHandwriting => 'Schreibschrift';

  @override
  String get tplAxes => 'Achsen';

  @override
  String get tplMindMap => 'Mindmap';

  @override
  String get tplMusicStaff => 'Notenlinien';

  @override
  String get tplVocabulary => 'Vokabeln';

  @override
  String get tplMeeting => 'Besprechung';

  @override
  String get tplKanban => 'Kanban';

  @override
  String get tplPriorityMatrix => 'Prioritätenmatrix';

  @override
  String get tplSwot => 'SWOT';

  @override
  String get tplTimeline => 'Zeitstrahl';

  @override
  String get tplWireframe => 'Wireframe';

  @override
  String get pgTodo => 'TO-DO';

  @override
  String get pgToday => 'HEUTE';

  @override
  String get pgNotes => 'NOTIZEN';

  @override
  String get pgMonth => 'MONAT';

  @override
  String get pgHabits => 'GEWOHNHEITEN';

  @override
  String get pgTopic => 'THEMA';

  @override
  String get pgCues => 'STICHWORTE';

  @override
  String get pgSummary => 'ZUSAMMENFASSUNG';

  @override
  String get pgWord => 'WORT';

  @override
  String get pgMeaning => 'BEDEUTUNG';

  @override
  String get pgDate => 'DATUM';

  @override
  String get pgAttendees => 'TEILNEHMER';

  @override
  String get pgAgenda => 'TAGESORDNUNG';

  @override
  String get pgActionItems => 'AUFGABEN';

  @override
  String get pgDoing => 'IN ARBEIT';

  @override
  String get pgDone => 'ERLEDIGT';

  @override
  String get pgDoNow => 'SOFORT';

  @override
  String get pgPlan => 'PLANEN';

  @override
  String get pgDelegate => 'DELEGIEREN';

  @override
  String get pgDrop => 'STREICHEN';

  @override
  String get pgUrgent => 'DRINGEND';

  @override
  String get pgNotUrgent => 'NICHT DRINGEND';

  @override
  String get pgImportant => 'WICHTIG';

  @override
  String get pgNotImportant => 'UNWICHTIG';

  @override
  String get pgStrengths => 'Stärken';

  @override
  String get pgWeaknesses => 'Schwächen';

  @override
  String get pgOpportunities => 'Chancen';

  @override
  String get pgThreats => 'Risiken';

  @override
  String pgWeek(String number) {
    return 'W$number';
  }

  @override
  String get account => 'Konto';

  @override
  String get accountTitle => 'Dein Konto';

  @override
  String get accountOptional =>
      'Optional — Inkleaf funktioniert auch ohne Anmeldung vollständig.';

  @override
  String get continueWithGoogle => 'Weiter mit Google';

  @override
  String get signOut => 'Abmelden';

  @override
  String get signOutTitle => 'Abmelden?';

  @override
  String get signOutMessage => 'Deine Notizen bleiben auf diesem Gerät.';

  @override
  String get signedOutSnack => 'Abgemeldet';

  @override
  String signedInAs(String name) {
    return 'Angemeldet als $name';
  }

  @override
  String get signedInWithGoogle => 'Google-Konto';

  @override
  String get signInFailed => 'Anmeldung fehlgeschlagen. Versuche es erneut.';

  @override
  String get signInNetworkError =>
      'Keine Verbindung. Prüfe dein Internet und versuche es erneut.';

  @override
  String get tabToday => 'Heute';

  @override
  String get dailyBrief => 'Tagesüberblick';

  @override
  String get todosHeading => 'Aufgaben';

  @override
  String get upNext => 'Als Nächstes';

  @override
  String get ringDone => 'erledigt';

  @override
  String briefStartWith(String task) {
    return 'Fang mit „$task“ an.';
  }

  @override
  String inMinutes(int count) {
    return 'in $count Min.';
  }

  @override
  String inHours(int count) {
    return 'in $count Std.';
  }

  @override
  String greetingWithName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String get profile => 'Profil';

  @override
  String tasksProgress(int done, int total) {
    return '$done von $total Aufgaben erledigt';
  }

  @override
  String get tabTasks => 'Aufgaben';

  @override
  String get tabPlan => 'Plan';

  @override
  String get quickTask => 'Aufgabe';

  @override
  String get quickVoice => 'Sprache';

  @override
  String get seeAll => 'Alle';

  @override
  String get filterUpcoming => 'Demnächst';

  @override
  String get filterDone => 'Erledigt';

  @override
  String get groupOverdue => 'Überfällig';

  @override
  String get groupTomorrow => 'Morgen';

  @override
  String get groupLater => 'Später';

  @override
  String get groupNoDate => 'Ohne Datum';

  @override
  String get tasksEmptyTitle => 'Nichts zu tun';

  @override
  String get tasksEmptyMessage =>
      'Hier erscheinen die Punkte deiner Checklisten. Tippe auf +, um eine anzulegen.';

  @override
  String get voiceNoteTitle => 'Sprachnotiz';

  @override
  String get planDay => 'Tag';

  @override
  String get planWeek => 'Woche';

  @override
  String get planMonth => 'Monat';

  @override
  String unscheduledCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aufgaben nicht eingeplant',
      one: '1 Aufgabe nicht eingeplant',
    );
    return '$_temp0';
  }

  @override
  String get unscheduledHint =>
      'Gib ihrer Liste eine Erinnerung, um sie hier zu sehen';

  @override
  String get viewTasks => 'Ansehen';

  @override
  String get newPlan => 'Neuer Plan';

  @override
  String get planDayEmpty =>
      'Nichts geplant. Tippe auf die Zeitleiste, um etwas hinzuzufügen.';

  @override
  String get focusTitle => 'Fokus';

  @override
  String get focusModeFocus => 'Fokus';

  @override
  String get focusModeShort => 'Kurz';

  @override
  String get focusModeLong => 'Lang';

  @override
  String focusSession(int current, int total) {
    return 'Runde $current von $total';
  }

  @override
  String get focusNoTask => 'Keine Aufgabe';

  @override
  String get focusPickTask => 'Aufgabe wählen';

  @override
  String get focusStart => 'Start';

  @override
  String get focusPause => 'Pause';

  @override
  String get focusRestart => 'Neu starten';

  @override
  String get focusSkip => 'Weiter zum Nächsten';

  @override
  String get focusSettings => 'Timer-Einstellungen';

  @override
  String focusMinutes(int count) {
    return '$count Min.';
  }

  @override
  String get focusAlert => 'Am Ende erinnern';

  @override
  String get focusAlertHint => 'Eine Mitteilung, wenn die Zeit um ist';

  @override
  String get focusAutoStart => 'Automatisch weiter';

  @override
  String get focusAutoStartHint => 'Pausen und Runden folgen aufeinander';

  @override
  String get focusDoneFocus => 'Gut gemacht. Zeit für eine Pause.';

  @override
  String get focusDoneBreak => 'Pause vorbei. Weiter geht’s.';

  @override
  String get focusLengths => 'Rundenlängen';

  @override
  String get focusOpen => 'Fokus-Timer';
}
