// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get cancel => 'Annuler';

  @override
  String get delete => 'Supprimer';

  @override
  String get save => 'Enregistrer';

  @override
  String get create => 'Créer';

  @override
  String get remove => 'Retirer';

  @override
  String get done => 'Terminé';

  @override
  String get skip => 'Passer';

  @override
  String get later => 'Plus tard';

  @override
  String get update => 'Mettre à jour';

  @override
  String get restore => 'Restaurer';

  @override
  String get share => 'Partager';

  @override
  String get undo => 'Annuler';

  @override
  String get redo => 'Rétablir';

  @override
  String get clear => 'Effacer';

  @override
  String get close => 'Fermer';

  @override
  String get next => 'Suivant';

  @override
  String get view => 'Voir';

  @override
  String get search => 'Rechercher';

  @override
  String get untitledNote => 'Note sans titre';

  @override
  String get locked => 'Verrouillée';

  @override
  String get lockedState => 'verrouillée';

  @override
  String get reminder => 'Rappel';

  @override
  String get note => 'Note';

  @override
  String get checklist => 'Liste';

  @override
  String get sketch => 'Croquis';

  @override
  String get trash => 'Corbeille';

  @override
  String colourNumber(String number) {
    return 'Couleur $number';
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
      other: '$count dossiers',
      one: '1 dossier',
    );
    return '$_temp0';
  }

  @override
  String sectionWithCount(String count, String label) {
    return '$label · $count';
  }

  @override
  String get yesterday => 'Hier';

  @override
  String get today => 'Aujourd\'hui';

  @override
  String todayAt(String time) {
    return 'Aujourd\'hui · $time';
  }

  @override
  String tomorrowAt(String time) {
    return 'Demain · $time';
  }

  @override
  String dateAt(String date, String time) {
    return '$date · $time';
  }

  @override
  String get greetingLate => 'Couche-tard';

  @override
  String get greetingMorning => 'Bonjour';

  @override
  String get greetingAfternoon => 'Bon après-midi';

  @override
  String get greetingEvening => 'Bonsoir';

  @override
  String get tabNotes => 'Notes';

  @override
  String get tabCalendar => 'Calendrier';

  @override
  String get tabFolders => 'Dossiers';

  @override
  String get tabSettings => 'Réglages';

  @override
  String get write => 'Écrire';

  @override
  String get notesErrorTitle => 'Impossible d\'ouvrir vos notes';

  @override
  String get notesErrorMessage => 'Tirez vers le bas pour réessayer.';

  @override
  String get homeEmptyTitle => 'Une page blanche';

  @override
  String get homeEmptyMessage =>
      'Touchez Écrire pour créer une note, une liste ou un croquis rapide.';

  @override
  String get folderFilterEmptyTitle => 'Rien pour l\'instant';

  @override
  String get folderFilterEmptyMessage =>
      'Les notes que vous déplacez dans ce dossier apparaîtront ici.';

  @override
  String get pinned => 'Épinglées';

  @override
  String get allNotes => 'Toutes les notes';

  @override
  String get everythingElse => 'Tout le reste';

  @override
  String get all => 'Toutes';

  @override
  String get showAsList => 'Afficher en liste';

  @override
  String get showAsGrid => 'Afficher en grille';

  @override
  String sortTooltip(String label) {
    return 'Trier · $label';
  }

  @override
  String dueToday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pour aujourd\'hui',
      one: '1 pour aujourd\'hui',
    );
    return '$_temp0';
  }

  @override
  String get plan => 'Planifier';

  @override
  String get calendarEmptyTitle => 'Une journée calme';

  @override
  String get calendarEmptyMessage =>
      'Aucune note ni aucun rappel pour l\'instant. Touchez Planifier pour en ajouter.';

  @override
  String get previousMonth => 'Mois précédent';

  @override
  String get nextMonth => 'Mois suivant';

  @override
  String itemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments',
      one: '1 élément',
    );
    return '$_temp0';
  }

  @override
  String get written => 'Écrite';

  @override
  String get newFolder => 'Nouveau dossier';

  @override
  String get editFolder => 'Modifier le dossier';

  @override
  String get folderNameHint => 'Nom du dossier';

  @override
  String get newSubfolder => 'Nouveau sous-dossier';

  @override
  String get folderOptions => 'Options du dossier';

  @override
  String get newNoteHere => 'Nouvelle note ici';

  @override
  String get unfiled => 'Non classées';

  @override
  String get yourFolders => 'Vos dossiers';

  @override
  String get noFoldersTitle => 'Aucun dossier';

  @override
  String get noFoldersMessage =>
      'Les dossiers contiennent des notes et d\'autres dossiers. Verrouillez-en un pour masquer tout son contenu.';

  @override
  String folderEmptyMessage(String name) {
    return 'Rien dans $name pour l\'instant.\nTouchez le stylo pour écrire la première note.';
  }

  @override
  String get unfiledEmptyTitle => 'Tout est rangé';

  @override
  String get unfiledEmptyMessage => 'Chaque note est dans un dossier.';

  @override
  String get renameAndColour => 'Renommer et couleur';

  @override
  String get lockFolder => 'Verrouiller le dossier';

  @override
  String get unlockFolder => 'Déverrouiller le dossier';

  @override
  String get lockFolderDetail => 'Masque tout son contenu';

  @override
  String get deleteFolder => 'Supprimer le dossier';

  @override
  String deleteFolderTitle(String name) {
    return 'Supprimer « $name » ?';
  }

  @override
  String get deleteFolderMessage =>
      'Le dossier est supprimé. Ses notes et sous-dossiers sont conservés et remontent d\'un niveau.';

  @override
  String get newNote => 'Nouvelle note';

  @override
  String editedAt(String date) {
    return 'Modifiée $date';
  }

  @override
  String get titleHint => 'Titre';

  @override
  String get startWriting => 'Commencez à écrire…';

  @override
  String get noteLockedSnack => 'Note verrouillée';

  @override
  String get noteUnlockedSnack => 'Note déverrouillée';

  @override
  String get nothingToShare => 'Rien à partager pour l\'instant';

  @override
  String couldNotSave(String error) {
    return 'Enregistrement impossible : $error';
  }

  @override
  String get pin => 'Épingler';

  @override
  String get unpin => 'Désépingler';

  @override
  String get pinToTop => 'Épingler en haut';

  @override
  String get noteColour => 'Couleur de la note';

  @override
  String get moreOptions => 'Plus d\'options';

  @override
  String get lockNote => 'Verrouiller la note';

  @override
  String get unlockNote => 'Déverrouiller la note';

  @override
  String get moveToFolder => 'Déplacer vers un dossier';

  @override
  String get addPhoto => 'Ajouter une photo';

  @override
  String get takePhoto => 'Prendre une photo';

  @override
  String get addSketch => 'Ajouter un croquis';

  @override
  String get attachAudio => 'Joindre un audio';

  @override
  String get attachFile => 'Joindre un fichier';

  @override
  String get exportPdf => 'Exporter en PDF';

  @override
  String get moveToTrash => 'Mettre à la corbeille';

  @override
  String get movedToTrash => 'Mise à la corbeille';

  @override
  String get addToStickyBoard => 'Ajouter au tableau de post-it';

  @override
  String get removeFromStickyBoard => 'Retirer du tableau de post-it';

  @override
  String get addedToStickyBoard => 'Ajoutée au tableau';

  @override
  String get hasReminder => 'avec rappel';

  @override
  String moreItems(String count) {
    return '+$count de plus';
  }

  @override
  String percentDone(String percent) {
    return '$percent % fait';
  }

  @override
  String checklistProgress(String done, String total) {
    return '$done sur $total';
  }

  @override
  String get addItem => 'Ajouter un élément';

  @override
  String completedCount(String count) {
    return 'Terminés · $count';
  }

  @override
  String get listItemHint => 'Élément de liste';

  @override
  String get removeItem => 'Retirer l\'élément';

  @override
  String get bold => 'Gras';

  @override
  String get italic => 'Italique';

  @override
  String get underline => 'Souligné';

  @override
  String get bulletedList => 'Liste à puces';

  @override
  String get textSize => 'Taille du texte';

  @override
  String get textStyleTitle => 'Titre';

  @override
  String get textStyleHeading => 'Intertitre';

  @override
  String get textStyleBody => 'Texte normal';

  @override
  String get textColour => 'Couleur du texte';

  @override
  String get defaultColour => 'Par défaut';

  @override
  String get removeAttachmentTitle => 'Retirer la pièce jointe ?';

  @override
  String get removeAttachmentMessage =>
      'Cette pièce jointe sera retirée de la note.';

  @override
  String get sketchAttachment => 'Croquis joint';

  @override
  String get imageAttachment => 'Image jointe';

  @override
  String get longPressToRemove => 'Appui long pour retirer';

  @override
  String get startSomethingNew => 'Commencer quelque chose';

  @override
  String get remindMe => 'Me rappeler';

  @override
  String get laterToday => 'Plus tard aujourd\'hui';

  @override
  String get tomorrowMorning => 'Demain matin';

  @override
  String get nextWeek => 'La semaine prochaine';

  @override
  String get pickDateTime => 'Choisir la date et l\'heure';

  @override
  String get removeReminder => 'Supprimer le rappel';

  @override
  String get noFolder => 'Aucun dossier';

  @override
  String get noFoldersHint =>
      'Aucun dossier pour l\'instant — créez-en un depuis l\'onglet Dossiers.';

  @override
  String get sortNotesBy => 'Trier les notes par';

  @override
  String get sortUpdated => 'Dernière modification';

  @override
  String get sortCreated => 'Date de création';

  @override
  String get sortTitle => 'Titre A–Z';

  @override
  String get sortColour => 'Couleur';

  @override
  String get startDrawing => 'Commencer à dessiner';

  @override
  String get useThisPage => 'Utiliser cette page';

  @override
  String get pageBackground => 'Fond de page';

  @override
  String get eraser => 'Gomme';

  @override
  String get inkColour => 'Couleur de l\'encre';

  @override
  String strokeWidth(String width) {
    return '$width px';
  }

  @override
  String get choosePage => 'Choisir une page';

  @override
  String get portrait => 'Portrait';

  @override
  String get landscape => 'Paysage';

  @override
  String get clearToRotate => 'Effacez la toile pour faire pivoter la page';

  @override
  String backgroundPageLabel(String name) {
    return 'Page $name';
  }

  @override
  String get emptyTrash => 'Vider la corbeille';

  @override
  String get emptyTrashTitle => 'Vider la corbeille ?';

  @override
  String get emptyTrashMessage =>
      'Toutes les notes de la corbeille et leurs pièces jointes seront définitivement supprimées.';

  @override
  String get emptyAction => 'Vider';

  @override
  String get noteRestored => 'Note restaurée';

  @override
  String get deleteForever => 'Supprimer définitivement';

  @override
  String get trashEmptyTitle => 'La corbeille est vide';

  @override
  String get trashEmptyMessage =>
      'Les notes supprimées arrivent ici pour que vous puissiez les restaurer.';

  @override
  String get searchHint => 'Rechercher notes, listes, titres…';

  @override
  String get findAnythingTitle => 'Retrouvez tout';

  @override
  String get findAnythingMessage =>
      'La recherche porte sur les titres et le texte. Les notes verrouillées ne sont trouvées que par leur titre.';

  @override
  String get nothingFound => 'Aucun résultat';

  @override
  String noMatches(String query) {
    return 'Aucune note ne correspond à « $query ».';
  }

  @override
  String resultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count résultats',
      one: '1 résultat',
    );
    return '$_temp0';
  }

  @override
  String get lockedTitleOnly =>
      'Les notes verrouillées ne sont trouvées que par leur titre.';

  @override
  String get enterPin => 'Saisissez votre code';

  @override
  String get confirmPin => 'Confirmez votre code';

  @override
  String get createPin => 'Créez un code à 4 chiffres';

  @override
  String get chooseNewPin => 'Choisissez un nouveau code';

  @override
  String get notesProtected => 'Vos notes sont protégées';

  @override
  String get typeItAgain => 'Saisissez-le encore une fois';

  @override
  String get pinUsage => 'Sert aux notes et dossiers verrouillés';

  @override
  String get wrongPin => 'Code incorrect. Réessayez.';

  @override
  String get pinMismatch => 'Les codes ne correspondent pas. Recommencez.';

  @override
  String pinDigitsEntered(String filled, String total) {
    return '$filled chiffres saisis sur $total';
  }

  @override
  String get unlockWithBiometrics => 'Déverrouiller par biométrie';

  @override
  String get biometricReason => 'Déverrouillez vos notes Inkleaf';

  @override
  String get appearance => 'Apparence';

  @override
  String get language => 'Langue';

  @override
  String get systemDefault => 'Langue du système';

  @override
  String get themeAuto => 'Auto';

  @override
  String get themeLight => 'Clair';

  @override
  String get themeDark => 'Sombre';

  @override
  String accentLabel(String name) {
    return 'Accent $name';
  }

  @override
  String get gridLayout => 'Affichage en grille';

  @override
  String get gridLayoutSubtitle => 'Cartes en mosaïque au lieu d\'une liste';

  @override
  String get privacy => 'Confidentialité';

  @override
  String get setUpPin => 'Créer un code';

  @override
  String get changePin => 'Changer le code';

  @override
  String get pinSubtitle => 'Protège les notes et dossiers verrouillés';

  @override
  String get biometricsSubtitle => 'Empreinte ou visage, code en secours';

  @override
  String get biometricsUnavailable => 'Indisponible sur cet appareil';

  @override
  String get lockOnStart => 'Verrouiller à l\'ouverture';

  @override
  String get lockOnStartSubtitle =>
      'Demande votre code à chaque ouverture d\'Inkleaf';

  @override
  String get backup => 'Sauvegarde';

  @override
  String get exportBackup => 'Exporter une sauvegarde';

  @override
  String get exportBackupSubtitle =>
      'Enregistre notes et dossiers dans un fichier';

  @override
  String get importBackup => 'Importer une sauvegarde';

  @override
  String get importBackupSubtitle => 'Restaure depuis une sauvegarde Inkleaf';

  @override
  String get backupShareSubject => 'Sauvegarde Inkleaf';

  @override
  String get backupShareText =>
      'Sauvegarde Inkleaf — conservez ce fichier en lieu sûr.';

  @override
  String backupFailed(String error) {
    return 'Échec de la sauvegarde : $error';
  }

  @override
  String get importFailed =>
      'Échec de l\'import. Choisissez un fichier de sauvegarde Inkleaf.';

  @override
  String importedNotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notes importées',
      one: '1 note importée',
    );
    return '$_temp0';
  }

  @override
  String get pinSaved => 'Code enregistré';

  @override
  String get about => 'À propos';

  @override
  String versionInfo(String version) {
    return 'Version $version · Vos notes restent sur cet appareil';
  }

  @override
  String get checkForUpdates => 'Rechercher des mises à jour';

  @override
  String get latestVersion => 'Vous avez la dernière version';

  @override
  String get updateCheckFailed =>
      'Recherche de mises à jour impossible. Réessayez plus tard.';

  @override
  String get updateDownloading => 'Téléchargement de la mise à jour…';

  @override
  String get updateReady => 'Une nouvelle version d\'Inkleaf est prête';

  @override
  String get restart => 'Redémarrer';

  @override
  String get updateAvailable => 'Mise à jour disponible';

  @override
  String updateOnStore(String version) {
    return 'Inkleaf $version est disponible sur l\'App Store.';
  }

  @override
  String get whatsNew => 'Nouveautés';

  @override
  String get stickyBoard => 'Tableau de post-it';

  @override
  String get newSticky => 'Nouveau post-it';

  @override
  String get stickyEmptyTitle => 'Rien d\'épinglé';

  @override
  String get stickyEmptyMessage =>
      'Ajoutez un post-it ici, ou choisissez « Ajouter au tableau de post-it » dans le menu d\'une note.';

  @override
  String stickySemantics(String title) {
    return 'Post-it : $title';
  }

  @override
  String get stickyHint =>
      'Faites glisser pour déplacer. Appui long pour les options.';

  @override
  String get emptyNote => 'Note vide';

  @override
  String get reminderChannelName => 'Rappels de notes';

  @override
  String get reminderChannelDescription =>
      'Les rappels définis sur vos notes et listes';

  @override
  String get reminderFallbackTitle => 'Rappel Inkleaf';

  @override
  String get reminderLockedBody => 'Une note verrouillée vous attend.';

  @override
  String get reminderEmptyBody => 'Touchez pour ouvrir votre note';

  @override
  String get tagline => 'Des notes qui grandissent avec vous';

  @override
  String get getStarted => 'Commencer';

  @override
  String pageOf(String current, String total) {
    return 'Page $current sur $total';
  }

  @override
  String get onbCaptureEyebrow => 'Noter';

  @override
  String get onbCaptureTitle => 'Chaque idée,\nbien gardée';

  @override
  String get onbCaptureBody =>
      'Écrivez des notes mises en forme, cochez des listes et dessinez sur des pages comme du papier. Tout s\'enregistre au fil de l\'eau.';

  @override
  String get onbOrganiseEyebrow => 'Organiser';

  @override
  String get onbOrganiseTitle => 'Une place\npour chaque chose';

  @override
  String get onbOrganiseBody =>
      'Classez vos notes en dossiers, donnez-leur des couleurs et épinglez l\'essentiel sur votre tableau.';

  @override
  String get onbRemindEyebrow => 'Rappeler';

  @override
  String get onbRemindTitle => 'Ne manquez\nplus rien';

  @override
  String get onbRemindBody =>
      'Ajoutez un rappel à n\'importe quelle note et voyez vos journées d\'un coup d\'œil dans le calendrier.';

  @override
  String get onbPrivateEyebrow => 'Privé';

  @override
  String get onbPrivateTitle => 'À vous,\net rien qu\'à vous';

  @override
  String get onbPrivateBody =>
      'Verrouillez Inkleaf avec un code ou votre empreinte. Vos notes restent sur cet appareil.';

  @override
  String get sampleGroceries => 'Courses';

  @override
  String get sampleMorningPages => 'Journal';

  @override
  String get sampleCallBakery => 'Appeler la\nboulangerie';

  @override
  String get sampleBigIdea => 'Grande idée\npour mai';

  @override
  String get sampleWork => 'Travail';

  @override
  String get sampleIdeas => 'Idées';

  @override
  String get sampleTravel => 'Voyages';

  @override
  String get sampleCallMom => 'Appeler maman';

  @override
  String get onDevice => 'Sur l\'appareil';

  @override
  String get colorPaper => 'Papier';

  @override
  String get colorSage => 'Sauge';

  @override
  String get colorPeach => 'Pêche';

  @override
  String get colorLavender => 'Lavande';

  @override
  String get colorSky => 'Ciel';

  @override
  String get colorButter => 'Beurre';

  @override
  String get colorRose => 'Rose';

  @override
  String get colorMint => 'Menthe';

  @override
  String get colorSand => 'Sable';

  @override
  String get colorLagoon => 'Lagon';

  @override
  String get colorEmber => 'Braise';

  @override
  String get colorPlum => 'Prune';

  @override
  String get colorFern => 'Fougère';

  @override
  String get colorHarbor => 'Port';

  @override
  String get colorGold => 'Or';

  @override
  String get colorIndigo => 'Indigo';

  @override
  String get colorBlue => 'Bleu';

  @override
  String get colorViolet => 'Violet';

  @override
  String get colorCyan => 'Cyan';

  @override
  String get colorEmerald => 'Émeraude';

  @override
  String get tplCategorySimple => 'Simples';

  @override
  String get tplCategoryPlanner => 'Agenda';

  @override
  String get tplCategoryCreative => 'Créatif';

  @override
  String get tplCategoryStudy => 'Études';

  @override
  String get tplCategoryWork => 'Travail';

  @override
  String get tplBlank => 'Vierge';

  @override
  String get tplLined => 'Lignée';

  @override
  String get tplGrid => 'Quadrillée';

  @override
  String get tplDots => 'Pointillée';

  @override
  String get tplGraph => 'Millimétrée';

  @override
  String get tplIsometric => 'Isométrique';

  @override
  String get tplTodo => 'À faire';

  @override
  String get tplDaily => 'Journalier';

  @override
  String get tplWeekly => 'Hebdomadaire';

  @override
  String get tplMonthly => 'Mensuel';

  @override
  String get tplHabits => 'Suivi d\'habitudes';

  @override
  String get tplGoals => 'Objectifs';

  @override
  String get tplStoryboard => 'Storyboard';

  @override
  String get tplComic => 'BD';

  @override
  String get tplMoodboard => 'Planche d\'ambiance';

  @override
  String get tplRadarWeb => 'Toile radar';

  @override
  String get tplMandala => 'Mandala';

  @override
  String get tplPerspective => 'Perspective';

  @override
  String get tplCornell => 'Notes Cornell';

  @override
  String get tplHandwriting => 'Écriture';

  @override
  String get tplAxes => 'Axes';

  @override
  String get tplMindMap => 'Carte mentale';

  @override
  String get tplMusicStaff => 'Portée musicale';

  @override
  String get tplVocabulary => 'Vocabulaire';

  @override
  String get tplMeeting => 'Réunion';

  @override
  String get tplKanban => 'Kanban';

  @override
  String get tplPriorityMatrix => 'Matrice des priorités';

  @override
  String get tplSwot => 'FFOM';

  @override
  String get tplTimeline => 'Chronologie';

  @override
  String get tplWireframe => 'Maquette';

  @override
  String get pgTodo => 'À FAIRE';

  @override
  String get pgToday => 'AUJOURD\'HUI';

  @override
  String get pgNotes => 'NOTES';

  @override
  String get pgMonth => 'MOIS';

  @override
  String get pgHabits => 'HABITUDES';

  @override
  String get pgTopic => 'SUJET';

  @override
  String get pgCues => 'MOTS-CLÉS';

  @override
  String get pgSummary => 'RÉSUMÉ';

  @override
  String get pgWord => 'MOT';

  @override
  String get pgMeaning => 'SENS';

  @override
  String get pgDate => 'DATE';

  @override
  String get pgAttendees => 'PARTICIPANTS';

  @override
  String get pgAgenda => 'ORDRE DU JOUR';

  @override
  String get pgActionItems => 'ACTIONS';

  @override
  String get pgDoing => 'EN COURS';

  @override
  String get pgDone => 'FAIT';

  @override
  String get pgDoNow => 'FAIRE';

  @override
  String get pgPlan => 'PLANIFIER';

  @override
  String get pgDelegate => 'DÉLÉGUER';

  @override
  String get pgDrop => 'ABANDONNER';

  @override
  String get pgUrgent => 'URGENT';

  @override
  String get pgNotUrgent => 'NON URGENT';

  @override
  String get pgImportant => 'IMPORTANT';

  @override
  String get pgNotImportant => 'PAS IMPORTANT';

  @override
  String get pgStrengths => 'Forces';

  @override
  String get pgWeaknesses => 'Faiblesses';

  @override
  String get pgOpportunities => 'Opportunités';

  @override
  String get pgThreats => 'Menaces';

  @override
  String pgWeek(String number) {
    return 'S$number';
  }

  @override
  String get account => 'Compte';

  @override
  String get accountTitle => 'Votre compte';

  @override
  String get accountOptional =>
      'Facultatif — Inkleaf fonctionne entièrement sans connexion.';

  @override
  String get continueWithGoogle => 'Continuer avec Google';

  @override
  String get signOut => 'Se déconnecter';

  @override
  String get signOutTitle => 'Se déconnecter ?';

  @override
  String get signOutMessage => 'Vos notes restent sur cet appareil.';

  @override
  String get signedOutSnack => 'Déconnecté';

  @override
  String signedInAs(String name) {
    return 'Connecté en tant que $name';
  }

  @override
  String get signedInWithGoogle => 'Compte Google';

  @override
  String get signInFailed => 'Connexion impossible. Réessayez.';

  @override
  String get signInNetworkError =>
      'Pas de connexion. Vérifiez votre accès Internet et réessayez.';

  @override
  String get tabToday => 'Aujourd’hui';

  @override
  String get dailyBrief => 'Résumé du jour';

  @override
  String get todosHeading => 'À faire';

  @override
  String get upNext => 'À venir';

  @override
  String get ringDone => 'fait';

  @override
  String briefStartWith(String task) {
    return 'Commencez par « $task ».';
  }

  @override
  String inMinutes(int count) {
    return 'dans $count min';
  }

  @override
  String inHours(int count) {
    return 'dans $count h';
  }

  @override
  String greetingWithName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String get profile => 'Profil';

  @override
  String tasksProgress(int done, int total) {
    return '$done sur $total tâches faites';
  }

  @override
  String get tabTasks => 'Tâches';

  @override
  String get tabPlan => 'Plan';

  @override
  String get quickTask => 'Tâche';

  @override
  String get quickVoice => 'Voix';

  @override
  String get seeAll => 'Tout voir';

  @override
  String get filterUpcoming => 'À venir';

  @override
  String get filterDone => 'Faites';

  @override
  String get groupOverdue => 'En retard';

  @override
  String get groupTomorrow => 'Demain';

  @override
  String get groupLater => 'Plus tard';

  @override
  String get groupNoDate => 'Sans date';

  @override
  String get tasksEmptyTitle => 'Rien à faire';

  @override
  String get tasksEmptyMessage =>
      'Les éléments de vos listes apparaissent ici. Touchez + pour en créer une.';

  @override
  String get voiceNoteTitle => 'Note vocale';

  @override
  String get planDay => 'Jour';

  @override
  String get planWeek => 'Semaine';

  @override
  String get planMonth => 'Mois';

  @override
  String unscheduledCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tâches non planifiées',
      one: '1 tâche non planifiée',
    );
    return '$_temp0';
  }

  @override
  String get unscheduledHint =>
      'Ajoutez un rappel à leur liste pour les placer ici';

  @override
  String get viewTasks => 'Voir';

  @override
  String get newPlan => 'Nouveau plan';

  @override
  String get planDayEmpty =>
      'Rien de prévu. Touchez la frise pour ajouter quelque chose.';

  @override
  String get focusTitle => 'Concentration';

  @override
  String get focusModeFocus => 'Focus';

  @override
  String get focusModeShort => 'Courte';

  @override
  String get focusModeLong => 'Longue';

  @override
  String focusSession(int current, int total) {
    return 'Session $current sur $total';
  }

  @override
  String get focusNoTask => 'Aucune tâche';

  @override
  String get focusPickTask => 'Choisir une tâche';

  @override
  String get focusStart => 'Démarrer';

  @override
  String get focusPause => 'Pause';

  @override
  String get focusRestart => 'Recommencer';

  @override
  String get focusSkip => 'Passer au suivant';

  @override
  String get focusSettings => 'Réglages du minuteur';

  @override
  String focusMinutes(int count) {
    return '$count min';
  }

  @override
  String get focusAlert => 'Alerte à la fin';

  @override
  String get focusAlertHint => 'Une notification quand le temps est écoulé';

  @override
  String get focusAutoStart => 'Enchaîner';

  @override
  String get focusAutoStartHint => 'Pauses et sessions s’enchaînent';

  @override
  String get focusDoneFocus => 'Bien joué. Place à la pause.';

  @override
  String get focusDoneBreak => 'Pause terminée. On s’y remet.';

  @override
  String get focusLengths => 'Durée des sessions';

  @override
  String get focusOpen => 'Minuteur de concentration';
}
