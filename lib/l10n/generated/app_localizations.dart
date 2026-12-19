import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('hi'),
    Locale('pt')
  ];

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @create.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get create;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @later.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get later;

  /// No description provided for @update.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get update;

  /// No description provided for @restore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get restore;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @redo.
  ///
  /// In en, this message translates to:
  /// **'Redo'**
  String get redo;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @view.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get view;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @untitledNote.
  ///
  /// In en, this message translates to:
  /// **'Untitled note'**
  String get untitledNote;

  /// No description provided for @locked.
  ///
  /// In en, this message translates to:
  /// **'Locked'**
  String get locked;

  /// No description provided for @lockedState.
  ///
  /// In en, this message translates to:
  /// **'locked'**
  String get lockedState;

  /// No description provided for @reminder.
  ///
  /// In en, this message translates to:
  /// **'Reminder'**
  String get reminder;

  /// No description provided for @note.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get note;

  /// No description provided for @checklist.
  ///
  /// In en, this message translates to:
  /// **'Checklist'**
  String get checklist;

  /// No description provided for @sketch.
  ///
  /// In en, this message translates to:
  /// **'Sketch'**
  String get sketch;

  /// No description provided for @trash.
  ///
  /// In en, this message translates to:
  /// **'Trash'**
  String get trash;

  /// No description provided for @colourNumber.
  ///
  /// In en, this message translates to:
  /// **'Colour {number}'**
  String colourNumber(String number);

  /// No description provided for @noteCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 note} other{{count} notes}}'**
  String noteCount(int count);

  /// No description provided for @folderCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 folder} other{{count} folders}}'**
  String folderCount(int count);

  /// No description provided for @sectionWithCount.
  ///
  /// In en, this message translates to:
  /// **'{label} · {count}'**
  String sectionWithCount(String count, String label);

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @todayAt.
  ///
  /// In en, this message translates to:
  /// **'Today · {time}'**
  String todayAt(String time);

  /// No description provided for @tomorrowAt.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow · {time}'**
  String tomorrowAt(String time);

  /// No description provided for @dateAt.
  ///
  /// In en, this message translates to:
  /// **'{date} · {time}'**
  String dateAt(String date, String time);

  /// No description provided for @greetingLate.
  ///
  /// In en, this message translates to:
  /// **'Up late'**
  String get greetingLate;

  /// No description provided for @greetingMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get greetingMorning;

  /// No description provided for @greetingAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get greetingAfternoon;

  /// No description provided for @greetingEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get greetingEvening;

  /// No description provided for @tabNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get tabNotes;

  /// No description provided for @tabCalendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get tabCalendar;

  /// No description provided for @tabFolders.
  ///
  /// In en, this message translates to:
  /// **'Folders'**
  String get tabFolders;

  /// No description provided for @tabSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get tabSettings;

  /// No description provided for @write.
  ///
  /// In en, this message translates to:
  /// **'Write'**
  String get write;

  /// No description provided for @notesErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open your notes'**
  String get notesErrorTitle;

  /// No description provided for @notesErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'Pull down to try again.'**
  String get notesErrorMessage;

  /// No description provided for @homeEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'A fresh page'**
  String get homeEmptyTitle;

  /// No description provided for @homeEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Tap Write to capture a note, a checklist or a quick sketch.'**
  String get homeEmptyMessage;

  /// No description provided for @folderFilterEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet'**
  String get folderFilterEmptyTitle;

  /// No description provided for @folderFilterEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Notes you move into this folder will show up here.'**
  String get folderFilterEmptyMessage;

  /// No description provided for @pinned.
  ///
  /// In en, this message translates to:
  /// **'Pinned'**
  String get pinned;

  /// No description provided for @allNotes.
  ///
  /// In en, this message translates to:
  /// **'All notes'**
  String get allNotes;

  /// No description provided for @everythingElse.
  ///
  /// In en, this message translates to:
  /// **'Everything else'**
  String get everythingElse;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @showAsList.
  ///
  /// In en, this message translates to:
  /// **'Show as list'**
  String get showAsList;

  /// No description provided for @showAsGrid.
  ///
  /// In en, this message translates to:
  /// **'Show as grid'**
  String get showAsGrid;

  /// No description provided for @sortTooltip.
  ///
  /// In en, this message translates to:
  /// **'Sort · {label}'**
  String sortTooltip(String label);

  /// No description provided for @dueToday.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 due today} other{{count} due today}}'**
  String dueToday(int count);

  /// No description provided for @plan.
  ///
  /// In en, this message translates to:
  /// **'Plan'**
  String get plan;

  /// No description provided for @calendarEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'A quiet day'**
  String get calendarEmptyTitle;

  /// No description provided for @calendarEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'No notes or reminders here yet. Tap Plan to add one.'**
  String get calendarEmptyMessage;

  /// No description provided for @previousMonth.
  ///
  /// In en, this message translates to:
  /// **'Previous month'**
  String get previousMonth;

  /// No description provided for @nextMonth.
  ///
  /// In en, this message translates to:
  /// **'Next month'**
  String get nextMonth;

  /// No description provided for @itemCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item} other{{count} items}}'**
  String itemCount(int count);

  /// No description provided for @written.
  ///
  /// In en, this message translates to:
  /// **'Written'**
  String get written;

  /// No description provided for @newFolder.
  ///
  /// In en, this message translates to:
  /// **'New folder'**
  String get newFolder;

  /// No description provided for @editFolder.
  ///
  /// In en, this message translates to:
  /// **'Edit folder'**
  String get editFolder;

  /// No description provided for @folderNameHint.
  ///
  /// In en, this message translates to:
  /// **'Folder name'**
  String get folderNameHint;

  /// No description provided for @newSubfolder.
  ///
  /// In en, this message translates to:
  /// **'New sub-folder'**
  String get newSubfolder;

  /// No description provided for @folderOptions.
  ///
  /// In en, this message translates to:
  /// **'Folder options'**
  String get folderOptions;

  /// No description provided for @newNoteHere.
  ///
  /// In en, this message translates to:
  /// **'New note here'**
  String get newNoteHere;

  /// No description provided for @unfiled.
  ///
  /// In en, this message translates to:
  /// **'Unfiled'**
  String get unfiled;

  /// No description provided for @yourFolders.
  ///
  /// In en, this message translates to:
  /// **'Your folders'**
  String get yourFolders;

  /// No description provided for @noFoldersTitle.
  ///
  /// In en, this message translates to:
  /// **'No folders yet'**
  String get noFoldersTitle;

  /// No description provided for @noFoldersMessage.
  ///
  /// In en, this message translates to:
  /// **'Folders can hold notes and other folders. Lock one to hide everything inside.'**
  String get noFoldersMessage;

  /// No description provided for @folderEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Nothing in {name} yet.\nTap the pen to write the first note.'**
  String folderEmptyMessage(String name);

  /// No description provided for @unfiledEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'All tidy'**
  String get unfiledEmptyTitle;

  /// No description provided for @unfiledEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Every note is in a folder.'**
  String get unfiledEmptyMessage;

  /// No description provided for @renameAndColour.
  ///
  /// In en, this message translates to:
  /// **'Rename & colour'**
  String get renameAndColour;

  /// No description provided for @lockFolder.
  ///
  /// In en, this message translates to:
  /// **'Lock folder'**
  String get lockFolder;

  /// No description provided for @unlockFolder.
  ///
  /// In en, this message translates to:
  /// **'Unlock folder'**
  String get unlockFolder;

  /// No description provided for @lockFolderDetail.
  ///
  /// In en, this message translates to:
  /// **'Hides everything inside'**
  String get lockFolderDetail;

  /// No description provided for @deleteFolder.
  ///
  /// In en, this message translates to:
  /// **'Delete folder'**
  String get deleteFolder;

  /// No description provided for @deleteFolderTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete “{name}”?'**
  String deleteFolderTitle(String name);

  /// No description provided for @deleteFolderMessage.
  ///
  /// In en, this message translates to:
  /// **'The folder is removed. Its notes and sub-folders are kept and move up one level.'**
  String get deleteFolderMessage;

  /// No description provided for @newNote.
  ///
  /// In en, this message translates to:
  /// **'New note'**
  String get newNote;

  /// No description provided for @editedAt.
  ///
  /// In en, this message translates to:
  /// **'Edited {date}'**
  String editedAt(String date);

  /// No description provided for @titleHint.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get titleHint;

  /// No description provided for @startWriting.
  ///
  /// In en, this message translates to:
  /// **'Start writing…'**
  String get startWriting;

  /// No description provided for @noteLockedSnack.
  ///
  /// In en, this message translates to:
  /// **'Note locked'**
  String get noteLockedSnack;

  /// No description provided for @noteUnlockedSnack.
  ///
  /// In en, this message translates to:
  /// **'Note unlocked'**
  String get noteUnlockedSnack;

  /// No description provided for @nothingToShare.
  ///
  /// In en, this message translates to:
  /// **'Nothing to share yet'**
  String get nothingToShare;

  /// No description provided for @couldNotSave.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save: {error}'**
  String couldNotSave(String error);

  /// No description provided for @pin.
  ///
  /// In en, this message translates to:
  /// **'Pin'**
  String get pin;

  /// No description provided for @unpin.
  ///
  /// In en, this message translates to:
  /// **'Unpin'**
  String get unpin;

  /// No description provided for @pinToTop.
  ///
  /// In en, this message translates to:
  /// **'Pin to top'**
  String get pinToTop;

  /// No description provided for @noteColour.
  ///
  /// In en, this message translates to:
  /// **'Note colour'**
  String get noteColour;

  /// No description provided for @moreOptions.
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get moreOptions;

  /// No description provided for @lockNote.
  ///
  /// In en, this message translates to:
  /// **'Lock note'**
  String get lockNote;

  /// No description provided for @unlockNote.
  ///
  /// In en, this message translates to:
  /// **'Unlock note'**
  String get unlockNote;

  /// No description provided for @moveToFolder.
  ///
  /// In en, this message translates to:
  /// **'Move to folder'**
  String get moveToFolder;

  /// No description provided for @addPhoto.
  ///
  /// In en, this message translates to:
  /// **'Add photo'**
  String get addPhoto;

  /// No description provided for @takePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take photo'**
  String get takePhoto;

  /// No description provided for @addSketch.
  ///
  /// In en, this message translates to:
  /// **'Add sketch'**
  String get addSketch;

  /// No description provided for @attachAudio.
  ///
  /// In en, this message translates to:
  /// **'Attach audio'**
  String get attachAudio;

  /// No description provided for @attachFile.
  ///
  /// In en, this message translates to:
  /// **'Attach file'**
  String get attachFile;

  /// No description provided for @exportPdf.
  ///
  /// In en, this message translates to:
  /// **'Export as PDF'**
  String get exportPdf;

  /// No description provided for @moveToTrash.
  ///
  /// In en, this message translates to:
  /// **'Move to trash'**
  String get moveToTrash;

  /// No description provided for @movedToTrash.
  ///
  /// In en, this message translates to:
  /// **'Moved to trash'**
  String get movedToTrash;

  /// No description provided for @addToStickyBoard.
  ///
  /// In en, this message translates to:
  /// **'Add to sticky board'**
  String get addToStickyBoard;

  /// No description provided for @removeFromStickyBoard.
  ///
  /// In en, this message translates to:
  /// **'Remove from sticky board'**
  String get removeFromStickyBoard;

  /// No description provided for @addedToStickyBoard.
  ///
  /// In en, this message translates to:
  /// **'Added to sticky board'**
  String get addedToStickyBoard;

  /// No description provided for @hasReminder.
  ///
  /// In en, this message translates to:
  /// **'has reminder'**
  String get hasReminder;

  /// No description provided for @moreItems.
  ///
  /// In en, this message translates to:
  /// **'+{count} more'**
  String moreItems(String count);

  /// No description provided for @percentDone.
  ///
  /// In en, this message translates to:
  /// **'{percent}% done'**
  String percentDone(String percent);

  /// No description provided for @checklistProgress.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total}'**
  String checklistProgress(String done, String total);

  /// No description provided for @addItem.
  ///
  /// In en, this message translates to:
  /// **'Add item'**
  String get addItem;

  /// No description provided for @completedCount.
  ///
  /// In en, this message translates to:
  /// **'Completed · {count}'**
  String completedCount(String count);

  /// No description provided for @listItemHint.
  ///
  /// In en, this message translates to:
  /// **'List item'**
  String get listItemHint;

  /// No description provided for @removeItem.
  ///
  /// In en, this message translates to:
  /// **'Remove item'**
  String get removeItem;

  /// No description provided for @bold.
  ///
  /// In en, this message translates to:
  /// **'Bold'**
  String get bold;

  /// No description provided for @italic.
  ///
  /// In en, this message translates to:
  /// **'Italic'**
  String get italic;

  /// No description provided for @underline.
  ///
  /// In en, this message translates to:
  /// **'Underline'**
  String get underline;

  /// No description provided for @bulletedList.
  ///
  /// In en, this message translates to:
  /// **'Bulleted list'**
  String get bulletedList;

  /// No description provided for @textSize.
  ///
  /// In en, this message translates to:
  /// **'Text size'**
  String get textSize;

  /// No description provided for @textStyleTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get textStyleTitle;

  /// No description provided for @textStyleHeading.
  ///
  /// In en, this message translates to:
  /// **'Heading'**
  String get textStyleHeading;

  /// No description provided for @textStyleBody.
  ///
  /// In en, this message translates to:
  /// **'Body text'**
  String get textStyleBody;

  /// No description provided for @textColour.
  ///
  /// In en, this message translates to:
  /// **'Text colour'**
  String get textColour;

  /// No description provided for @defaultColour.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get defaultColour;

  /// No description provided for @removeAttachmentTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove attachment?'**
  String get removeAttachmentTitle;

  /// No description provided for @removeAttachmentMessage.
  ///
  /// In en, this message translates to:
  /// **'This attachment will be removed from the note.'**
  String get removeAttachmentMessage;

  /// No description provided for @sketchAttachment.
  ///
  /// In en, this message translates to:
  /// **'Sketch attachment'**
  String get sketchAttachment;

  /// No description provided for @imageAttachment.
  ///
  /// In en, this message translates to:
  /// **'Image attachment'**
  String get imageAttachment;

  /// No description provided for @longPressToRemove.
  ///
  /// In en, this message translates to:
  /// **'Long-press to remove'**
  String get longPressToRemove;

  /// No description provided for @startSomethingNew.
  ///
  /// In en, this message translates to:
  /// **'Start something new'**
  String get startSomethingNew;

  /// No description provided for @remindMe.
  ///
  /// In en, this message translates to:
  /// **'Remind me'**
  String get remindMe;

  /// No description provided for @laterToday.
  ///
  /// In en, this message translates to:
  /// **'Later today'**
  String get laterToday;

  /// No description provided for @tomorrowMorning.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow morning'**
  String get tomorrowMorning;

  /// No description provided for @nextWeek.
  ///
  /// In en, this message translates to:
  /// **'Next week'**
  String get nextWeek;

  /// No description provided for @pickDateTime.
  ///
  /// In en, this message translates to:
  /// **'Pick date & time'**
  String get pickDateTime;

  /// No description provided for @removeReminder.
  ///
  /// In en, this message translates to:
  /// **'Remove reminder'**
  String get removeReminder;

  /// No description provided for @noFolder.
  ///
  /// In en, this message translates to:
  /// **'No folder'**
  String get noFolder;

  /// No description provided for @noFoldersHint.
  ///
  /// In en, this message translates to:
  /// **'No folders yet — create one from the Folders tab.'**
  String get noFoldersHint;

  /// No description provided for @sortNotesBy.
  ///
  /// In en, this message translates to:
  /// **'Sort notes by'**
  String get sortNotesBy;

  /// No description provided for @sortUpdated.
  ///
  /// In en, this message translates to:
  /// **'Last edited'**
  String get sortUpdated;

  /// No description provided for @sortCreated.
  ///
  /// In en, this message translates to:
  /// **'Date created'**
  String get sortCreated;

  /// No description provided for @sortTitle.
  ///
  /// In en, this message translates to:
  /// **'Title A–Z'**
  String get sortTitle;

  /// No description provided for @sortColour.
  ///
  /// In en, this message translates to:
  /// **'Colour'**
  String get sortColour;

  /// No description provided for @startDrawing.
  ///
  /// In en, this message translates to:
  /// **'Start drawing'**
  String get startDrawing;

  /// No description provided for @useThisPage.
  ///
  /// In en, this message translates to:
  /// **'Use this page'**
  String get useThisPage;

  /// No description provided for @pageBackground.
  ///
  /// In en, this message translates to:
  /// **'Page background'**
  String get pageBackground;

  /// No description provided for @eraser.
  ///
  /// In en, this message translates to:
  /// **'Eraser'**
  String get eraser;

  /// No description provided for @inkColour.
  ///
  /// In en, this message translates to:
  /// **'Ink colour'**
  String get inkColour;

  /// No description provided for @strokeWidth.
  ///
  /// In en, this message translates to:
  /// **'{width} px'**
  String strokeWidth(String width);

  /// No description provided for @choosePage.
  ///
  /// In en, this message translates to:
  /// **'Choose a page'**
  String get choosePage;

  /// No description provided for @portrait.
  ///
  /// In en, this message translates to:
  /// **'Portrait'**
  String get portrait;

  /// No description provided for @landscape.
  ///
  /// In en, this message translates to:
  /// **'Landscape'**
  String get landscape;

  /// No description provided for @clearToRotate.
  ///
  /// In en, this message translates to:
  /// **'Clear the canvas to rotate the page'**
  String get clearToRotate;

  /// No description provided for @backgroundPageLabel.
  ///
  /// In en, this message translates to:
  /// **'{name} page'**
  String backgroundPageLabel(String name);

  /// No description provided for @emptyTrash.
  ///
  /// In en, this message translates to:
  /// **'Empty trash'**
  String get emptyTrash;

  /// No description provided for @emptyTrashTitle.
  ///
  /// In en, this message translates to:
  /// **'Empty trash?'**
  String get emptyTrashTitle;

  /// No description provided for @emptyTrashMessage.
  ///
  /// In en, this message translates to:
  /// **'All notes in the trash and their attachments will be deleted for good.'**
  String get emptyTrashMessage;

  /// No description provided for @emptyAction.
  ///
  /// In en, this message translates to:
  /// **'Empty'**
  String get emptyAction;

  /// No description provided for @noteRestored.
  ///
  /// In en, this message translates to:
  /// **'Note restored'**
  String get noteRestored;

  /// No description provided for @deleteForever.
  ///
  /// In en, this message translates to:
  /// **'Delete forever'**
  String get deleteForever;

  /// No description provided for @trashEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Trash is empty'**
  String get trashEmptyTitle;

  /// No description provided for @trashEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Notes you delete land here so you can restore them.'**
  String get trashEmptyMessage;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search notes, lists, titles…'**
  String get searchHint;

  /// No description provided for @findAnythingTitle.
  ///
  /// In en, this message translates to:
  /// **'Find anything'**
  String get findAnythingTitle;

  /// No description provided for @findAnythingMessage.
  ///
  /// In en, this message translates to:
  /// **'Search matches titles and text. Locked notes only match by title.'**
  String get findAnythingMessage;

  /// No description provided for @nothingFound.
  ///
  /// In en, this message translates to:
  /// **'Nothing found'**
  String get nothingFound;

  /// No description provided for @noMatches.
  ///
  /// In en, this message translates to:
  /// **'No notes match “{query}”.'**
  String noMatches(String query);

  /// No description provided for @resultCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 result} other{{count} results}}'**
  String resultCount(int count);

  /// No description provided for @lockedTitleOnly.
  ///
  /// In en, this message translates to:
  /// **'Locked notes only match by title.'**
  String get lockedTitleOnly;

  /// No description provided for @enterPin.
  ///
  /// In en, this message translates to:
  /// **'Enter your PIN'**
  String get enterPin;

  /// No description provided for @confirmPin.
  ///
  /// In en, this message translates to:
  /// **'Confirm your PIN'**
  String get confirmPin;

  /// No description provided for @createPin.
  ///
  /// In en, this message translates to:
  /// **'Create a 4-digit PIN'**
  String get createPin;

  /// No description provided for @chooseNewPin.
  ///
  /// In en, this message translates to:
  /// **'Choose a new PIN'**
  String get chooseNewPin;

  /// No description provided for @notesProtected.
  ///
  /// In en, this message translates to:
  /// **'Your notes are protected'**
  String get notesProtected;

  /// No description provided for @typeItAgain.
  ///
  /// In en, this message translates to:
  /// **'Type it once more to be sure'**
  String get typeItAgain;

  /// No description provided for @pinUsage.
  ///
  /// In en, this message translates to:
  /// **'Used for locked notes and folders'**
  String get pinUsage;

  /// No description provided for @wrongPin.
  ///
  /// In en, this message translates to:
  /// **'Wrong PIN. Try again.'**
  String get wrongPin;

  /// No description provided for @pinMismatch.
  ///
  /// In en, this message translates to:
  /// **'PINs didn\'t match. Start again.'**
  String get pinMismatch;

  /// No description provided for @pinDigitsEntered.
  ///
  /// In en, this message translates to:
  /// **'{filled} of {total} digits entered'**
  String pinDigitsEntered(String filled, String total);

  /// No description provided for @unlockWithBiometrics.
  ///
  /// In en, this message translates to:
  /// **'Unlock with biometrics'**
  String get unlockWithBiometrics;

  /// No description provided for @biometricReason.
  ///
  /// In en, this message translates to:
  /// **'Unlock your Inkleaf notes'**
  String get biometricReason;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @systemDefault.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get systemDefault;

  /// No description provided for @themeAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get themeAuto;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @accentLabel.
  ///
  /// In en, this message translates to:
  /// **'{name} accent'**
  String accentLabel(String name);

  /// No description provided for @gridLayout.
  ///
  /// In en, this message translates to:
  /// **'Grid layout'**
  String get gridLayout;

  /// No description provided for @gridLayoutSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Masonry cards instead of a list'**
  String get gridLayoutSubtitle;

  /// No description provided for @privacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get privacy;

  /// No description provided for @setUpPin.
  ///
  /// In en, this message translates to:
  /// **'Set up PIN'**
  String get setUpPin;

  /// No description provided for @changePin.
  ///
  /// In en, this message translates to:
  /// **'Change PIN'**
  String get changePin;

  /// No description provided for @pinSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Protects locked notes and folders'**
  String get pinSubtitle;

  /// No description provided for @biometricsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Fingerprint or face, PIN as backup'**
  String get biometricsSubtitle;

  /// No description provided for @biometricsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Not available on this device'**
  String get biometricsUnavailable;

  /// No description provided for @lockOnStart.
  ///
  /// In en, this message translates to:
  /// **'Lock app on start'**
  String get lockOnStart;

  /// No description provided for @lockOnStartSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Ask for your PIN every time Inkleaf opens'**
  String get lockOnStartSubtitle;

  /// No description provided for @backup.
  ///
  /// In en, this message translates to:
  /// **'Backup'**
  String get backup;

  /// No description provided for @exportBackup.
  ///
  /// In en, this message translates to:
  /// **'Export backup'**
  String get exportBackup;

  /// No description provided for @exportBackupSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Save notes and folders as a file'**
  String get exportBackupSubtitle;

  /// No description provided for @importBackup.
  ///
  /// In en, this message translates to:
  /// **'Import backup'**
  String get importBackup;

  /// No description provided for @importBackupSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Restore from an Inkleaf backup'**
  String get importBackupSubtitle;

  /// No description provided for @backupShareSubject.
  ///
  /// In en, this message translates to:
  /// **'Inkleaf backup'**
  String get backupShareSubject;

  /// No description provided for @backupShareText.
  ///
  /// In en, this message translates to:
  /// **'Inkleaf backup — keep this file somewhere safe.'**
  String get backupShareText;

  /// No description provided for @backupFailed.
  ///
  /// In en, this message translates to:
  /// **'Backup failed: {error}'**
  String backupFailed(String error);

  /// No description provided for @importFailed.
  ///
  /// In en, this message translates to:
  /// **'Import failed. Choose an Inkleaf backup file.'**
  String get importFailed;

  /// No description provided for @importedNotes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Imported 1 note} other{Imported {count} notes}}'**
  String importedNotes(int count);

  /// No description provided for @pinSaved.
  ///
  /// In en, this message translates to:
  /// **'PIN saved'**
  String get pinSaved;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @versionInfo.
  ///
  /// In en, this message translates to:
  /// **'Version {version} · Your notes stay on this device'**
  String versionInfo(String version);

  /// No description provided for @checkForUpdates.
  ///
  /// In en, this message translates to:
  /// **'Check for updates'**
  String get checkForUpdates;

  /// No description provided for @latestVersion.
  ///
  /// In en, this message translates to:
  /// **'You\'re on the latest version'**
  String get latestVersion;

  /// No description provided for @updateCheckFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t check for updates. Try again later.'**
  String get updateCheckFailed;

  /// No description provided for @updateDownloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading update…'**
  String get updateDownloading;

  /// No description provided for @updateReady.
  ///
  /// In en, this message translates to:
  /// **'A new version of Inkleaf is ready'**
  String get updateReady;

  /// No description provided for @restart.
  ///
  /// In en, this message translates to:
  /// **'Restart'**
  String get restart;

  /// No description provided for @updateAvailable.
  ///
  /// In en, this message translates to:
  /// **'Update available'**
  String get updateAvailable;

  /// No description provided for @updateOnStore.
  ///
  /// In en, this message translates to:
  /// **'Inkleaf {version} is on the App Store.'**
  String updateOnStore(String version);

  /// No description provided for @whatsNew.
  ///
  /// In en, this message translates to:
  /// **'What\'s new'**
  String get whatsNew;

  /// No description provided for @stickyBoard.
  ///
  /// In en, this message translates to:
  /// **'Sticky board'**
  String get stickyBoard;

  /// No description provided for @newSticky.
  ///
  /// In en, this message translates to:
  /// **'New sticky'**
  String get newSticky;

  /// No description provided for @stickyEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing stuck yet'**
  String get stickyEmptyTitle;

  /// No description provided for @stickyEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Add a sticky here, or pick “Add to sticky board” from any note\'s menu.'**
  String get stickyEmptyMessage;

  /// No description provided for @stickySemantics.
  ///
  /// In en, this message translates to:
  /// **'Sticky: {title}'**
  String stickySemantics(String title);

  /// No description provided for @stickyHint.
  ///
  /// In en, this message translates to:
  /// **'Drag to move. Long-press for options.'**
  String get stickyHint;

  /// No description provided for @emptyNote.
  ///
  /// In en, this message translates to:
  /// **'Empty note'**
  String get emptyNote;

  /// No description provided for @reminderChannelName.
  ///
  /// In en, this message translates to:
  /// **'Note reminders'**
  String get reminderChannelName;

  /// No description provided for @reminderChannelDescription.
  ///
  /// In en, this message translates to:
  /// **'Reminders you set on notes and checklists'**
  String get reminderChannelDescription;

  /// No description provided for @reminderFallbackTitle.
  ///
  /// In en, this message translates to:
  /// **'Inkleaf reminder'**
  String get reminderFallbackTitle;

  /// No description provided for @reminderLockedBody.
  ///
  /// In en, this message translates to:
  /// **'You have a locked note waiting.'**
  String get reminderLockedBody;

  /// No description provided for @reminderEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Tap to open your note'**
  String get reminderEmptyBody;

  /// No description provided for @tagline.
  ///
  /// In en, this message translates to:
  /// **'Notes that grow with you'**
  String get tagline;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get getStarted;

  /// No description provided for @pageOf.
  ///
  /// In en, this message translates to:
  /// **'Page {current} of {total}'**
  String pageOf(String current, String total);

  /// No description provided for @onbCaptureEyebrow.
  ///
  /// In en, this message translates to:
  /// **'Capture'**
  String get onbCaptureEyebrow;

  /// No description provided for @onbCaptureTitle.
  ///
  /// In en, this message translates to:
  /// **'Every thought,\nbeautifully kept'**
  String get onbCaptureTitle;

  /// No description provided for @onbCaptureBody.
  ///
  /// In en, this message translates to:
  /// **'Write rich notes, tick off checklists and sketch on paper-like pages. Everything saves as you go.'**
  String get onbCaptureBody;

  /// No description provided for @onbOrganiseEyebrow.
  ///
  /// In en, this message translates to:
  /// **'Organise'**
  String get onbOrganiseEyebrow;

  /// No description provided for @onbOrganiseTitle.
  ///
  /// In en, this message translates to:
  /// **'A place for\neverything'**
  String get onbOrganiseTitle;

  /// No description provided for @onbOrganiseBody.
  ///
  /// In en, this message translates to:
  /// **'Sort notes into folders, colour-code them, and pin what matters to your sticky board.'**
  String get onbOrganiseBody;

  /// No description provided for @onbRemindEyebrow.
  ///
  /// In en, this message translates to:
  /// **'Remind'**
  String get onbRemindEyebrow;

  /// No description provided for @onbRemindTitle.
  ///
  /// In en, this message translates to:
  /// **'Never miss\na moment'**
  String get onbRemindTitle;

  /// No description provided for @onbRemindBody.
  ///
  /// In en, this message translates to:
  /// **'Add a reminder to any note and see your days at a glance on the calendar.'**
  String get onbRemindBody;

  /// No description provided for @onbPrivateEyebrow.
  ///
  /// In en, this message translates to:
  /// **'Private'**
  String get onbPrivateEyebrow;

  /// No description provided for @onbPrivateTitle.
  ///
  /// In en, this message translates to:
  /// **'Yours, and\nonly yours'**
  String get onbPrivateTitle;

  /// No description provided for @onbPrivateBody.
  ///
  /// In en, this message translates to:
  /// **'Lock Inkleaf with a PIN or your fingerprint. Your notes stay on this device.'**
  String get onbPrivateBody;

  /// No description provided for @sampleGroceries.
  ///
  /// In en, this message translates to:
  /// **'Groceries'**
  String get sampleGroceries;

  /// No description provided for @sampleMorningPages.
  ///
  /// In en, this message translates to:
  /// **'Morning pages'**
  String get sampleMorningPages;

  /// No description provided for @sampleCallBakery.
  ///
  /// In en, this message translates to:
  /// **'Call the\nbakery'**
  String get sampleCallBakery;

  /// No description provided for @sampleBigIdea.
  ///
  /// In en, this message translates to:
  /// **'Big idea\nfor May'**
  String get sampleBigIdea;

  /// No description provided for @sampleWork.
  ///
  /// In en, this message translates to:
  /// **'Work'**
  String get sampleWork;

  /// No description provided for @sampleIdeas.
  ///
  /// In en, this message translates to:
  /// **'Ideas'**
  String get sampleIdeas;

  /// No description provided for @sampleTravel.
  ///
  /// In en, this message translates to:
  /// **'Travel'**
  String get sampleTravel;

  /// No description provided for @sampleCallMom.
  ///
  /// In en, this message translates to:
  /// **'Call mom'**
  String get sampleCallMom;

  /// No description provided for @onDevice.
  ///
  /// In en, this message translates to:
  /// **'On-device'**
  String get onDevice;

  /// No description provided for @colorPaper.
  ///
  /// In en, this message translates to:
  /// **'Paper'**
  String get colorPaper;

  /// No description provided for @colorSage.
  ///
  /// In en, this message translates to:
  /// **'Sage'**
  String get colorSage;

  /// No description provided for @colorPeach.
  ///
  /// In en, this message translates to:
  /// **'Peach'**
  String get colorPeach;

  /// No description provided for @colorLavender.
  ///
  /// In en, this message translates to:
  /// **'Lavender'**
  String get colorLavender;

  /// No description provided for @colorSky.
  ///
  /// In en, this message translates to:
  /// **'Sky'**
  String get colorSky;

  /// No description provided for @colorButter.
  ///
  /// In en, this message translates to:
  /// **'Butter'**
  String get colorButter;

  /// No description provided for @colorRose.
  ///
  /// In en, this message translates to:
  /// **'Rose'**
  String get colorRose;

  /// No description provided for @colorMint.
  ///
  /// In en, this message translates to:
  /// **'Mint'**
  String get colorMint;

  /// No description provided for @colorSand.
  ///
  /// In en, this message translates to:
  /// **'Sand'**
  String get colorSand;

  /// No description provided for @colorLagoon.
  ///
  /// In en, this message translates to:
  /// **'Lagoon'**
  String get colorLagoon;

  /// No description provided for @colorEmber.
  ///
  /// In en, this message translates to:
  /// **'Ember'**
  String get colorEmber;

  /// No description provided for @colorPlum.
  ///
  /// In en, this message translates to:
  /// **'Plum'**
  String get colorPlum;

  /// No description provided for @colorFern.
  ///
  /// In en, this message translates to:
  /// **'Fern'**
  String get colorFern;

  /// No description provided for @colorHarbor.
  ///
  /// In en, this message translates to:
  /// **'Harbor'**
  String get colorHarbor;

  /// No description provided for @colorGold.
  ///
  /// In en, this message translates to:
  /// **'Gold'**
  String get colorGold;

  /// No description provided for @colorIndigo.
  ///
  /// In en, this message translates to:
  /// **'Indigo'**
  String get colorIndigo;

  /// No description provided for @colorBlue.
  ///
  /// In en, this message translates to:
  /// **'Blue'**
  String get colorBlue;

  /// No description provided for @colorViolet.
  ///
  /// In en, this message translates to:
  /// **'Violet'**
  String get colorViolet;

  /// No description provided for @colorCyan.
  ///
  /// In en, this message translates to:
  /// **'Cyan'**
  String get colorCyan;

  /// No description provided for @colorEmerald.
  ///
  /// In en, this message translates to:
  /// **'Emerald'**
  String get colorEmerald;

  /// No description provided for @tplCategorySimple.
  ///
  /// In en, this message translates to:
  /// **'Simple'**
  String get tplCategorySimple;

  /// No description provided for @tplCategoryPlanner.
  ///
  /// In en, this message translates to:
  /// **'Planner'**
  String get tplCategoryPlanner;

  /// No description provided for @tplCategoryCreative.
  ///
  /// In en, this message translates to:
  /// **'Creative'**
  String get tplCategoryCreative;

  /// No description provided for @tplCategoryStudy.
  ///
  /// In en, this message translates to:
  /// **'Study'**
  String get tplCategoryStudy;

  /// No description provided for @tplCategoryWork.
  ///
  /// In en, this message translates to:
  /// **'Work'**
  String get tplCategoryWork;

  /// No description provided for @tplBlank.
  ///
  /// In en, this message translates to:
  /// **'Blank'**
  String get tplBlank;

  /// No description provided for @tplLined.
  ///
  /// In en, this message translates to:
  /// **'Lined'**
  String get tplLined;

  /// No description provided for @tplGrid.
  ///
  /// In en, this message translates to:
  /// **'Grid'**
  String get tplGrid;

  /// No description provided for @tplDots.
  ///
  /// In en, this message translates to:
  /// **'Dot grid'**
  String get tplDots;

  /// No description provided for @tplGraph.
  ///
  /// In en, this message translates to:
  /// **'Graph'**
  String get tplGraph;

  /// No description provided for @tplIsometric.
  ///
  /// In en, this message translates to:
  /// **'Isometric'**
  String get tplIsometric;

  /// No description provided for @tplTodo.
  ///
  /// In en, this message translates to:
  /// **'To-do'**
  String get tplTodo;

  /// No description provided for @tplDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get tplDaily;

  /// No description provided for @tplWeekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get tplWeekly;

  /// No description provided for @tplMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get tplMonthly;

  /// No description provided for @tplHabits.
  ///
  /// In en, this message translates to:
  /// **'Habit tracker'**
  String get tplHabits;

  /// No description provided for @tplGoals.
  ///
  /// In en, this message translates to:
  /// **'Goals'**
  String get tplGoals;

  /// No description provided for @tplStoryboard.
  ///
  /// In en, this message translates to:
  /// **'Storyboard'**
  String get tplStoryboard;

  /// No description provided for @tplComic.
  ///
  /// In en, this message translates to:
  /// **'Comic'**
  String get tplComic;

  /// No description provided for @tplMoodboard.
  ///
  /// In en, this message translates to:
  /// **'Mood board'**
  String get tplMoodboard;

  /// No description provided for @tplRadarWeb.
  ///
  /// In en, this message translates to:
  /// **'Radar web'**
  String get tplRadarWeb;

  /// No description provided for @tplMandala.
  ///
  /// In en, this message translates to:
  /// **'Mandala'**
  String get tplMandala;

  /// No description provided for @tplPerspective.
  ///
  /// In en, this message translates to:
  /// **'Perspective'**
  String get tplPerspective;

  /// No description provided for @tplCornell.
  ///
  /// In en, this message translates to:
  /// **'Cornell notes'**
  String get tplCornell;

  /// No description provided for @tplHandwriting.
  ///
  /// In en, this message translates to:
  /// **'Handwriting'**
  String get tplHandwriting;

  /// No description provided for @tplAxes.
  ///
  /// In en, this message translates to:
  /// **'Axes'**
  String get tplAxes;

  /// No description provided for @tplMindMap.
  ///
  /// In en, this message translates to:
  /// **'Mind map'**
  String get tplMindMap;

  /// No description provided for @tplMusicStaff.
  ///
  /// In en, this message translates to:
  /// **'Music staff'**
  String get tplMusicStaff;

  /// No description provided for @tplVocabulary.
  ///
  /// In en, this message translates to:
  /// **'Vocabulary'**
  String get tplVocabulary;

  /// No description provided for @tplMeeting.
  ///
  /// In en, this message translates to:
  /// **'Meeting'**
  String get tplMeeting;

  /// No description provided for @tplKanban.
  ///
  /// In en, this message translates to:
  /// **'Kanban'**
  String get tplKanban;

  /// No description provided for @tplPriorityMatrix.
  ///
  /// In en, this message translates to:
  /// **'Priority matrix'**
  String get tplPriorityMatrix;

  /// No description provided for @tplSwot.
  ///
  /// In en, this message translates to:
  /// **'SWOT'**
  String get tplSwot;

  /// No description provided for @tplTimeline.
  ///
  /// In en, this message translates to:
  /// **'Timeline'**
  String get tplTimeline;

  /// No description provided for @tplWireframe.
  ///
  /// In en, this message translates to:
  /// **'Wireframe'**
  String get tplWireframe;

  /// No description provided for @pgTodo.
  ///
  /// In en, this message translates to:
  /// **'TO DO'**
  String get pgTodo;

  /// No description provided for @pgToday.
  ///
  /// In en, this message translates to:
  /// **'TODAY'**
  String get pgToday;

  /// No description provided for @pgNotes.
  ///
  /// In en, this message translates to:
  /// **'NOTES'**
  String get pgNotes;

  /// No description provided for @pgMonth.
  ///
  /// In en, this message translates to:
  /// **'MONTH'**
  String get pgMonth;

  /// No description provided for @pgHabits.
  ///
  /// In en, this message translates to:
  /// **'HABITS'**
  String get pgHabits;

  /// No description provided for @pgTopic.
  ///
  /// In en, this message translates to:
  /// **'TOPIC'**
  String get pgTopic;

  /// No description provided for @pgCues.
  ///
  /// In en, this message translates to:
  /// **'CUES'**
  String get pgCues;

  /// No description provided for @pgSummary.
  ///
  /// In en, this message translates to:
  /// **'SUMMARY'**
  String get pgSummary;

  /// No description provided for @pgWord.
  ///
  /// In en, this message translates to:
  /// **'WORD'**
  String get pgWord;

  /// No description provided for @pgMeaning.
  ///
  /// In en, this message translates to:
  /// **'MEANING'**
  String get pgMeaning;

  /// No description provided for @pgDate.
  ///
  /// In en, this message translates to:
  /// **'DATE'**
  String get pgDate;

  /// No description provided for @pgAttendees.
  ///
  /// In en, this message translates to:
  /// **'ATTENDEES'**
  String get pgAttendees;

  /// No description provided for @pgAgenda.
  ///
  /// In en, this message translates to:
  /// **'AGENDA'**
  String get pgAgenda;

  /// No description provided for @pgActionItems.
  ///
  /// In en, this message translates to:
  /// **'ACTION ITEMS'**
  String get pgActionItems;

  /// No description provided for @pgDoing.
  ///
  /// In en, this message translates to:
  /// **'DOING'**
  String get pgDoing;

  /// No description provided for @pgDone.
  ///
  /// In en, this message translates to:
  /// **'DONE'**
  String get pgDone;

  /// No description provided for @pgDoNow.
  ///
  /// In en, this message translates to:
  /// **'DO NOW'**
  String get pgDoNow;

  /// No description provided for @pgPlan.
  ///
  /// In en, this message translates to:
  /// **'PLAN'**
  String get pgPlan;

  /// No description provided for @pgDelegate.
  ///
  /// In en, this message translates to:
  /// **'DELEGATE'**
  String get pgDelegate;

  /// No description provided for @pgDrop.
  ///
  /// In en, this message translates to:
  /// **'DROP'**
  String get pgDrop;

  /// No description provided for @pgUrgent.
  ///
  /// In en, this message translates to:
  /// **'URGENT'**
  String get pgUrgent;

  /// No description provided for @pgNotUrgent.
  ///
  /// In en, this message translates to:
  /// **'NOT URGENT'**
  String get pgNotUrgent;

  /// No description provided for @pgImportant.
  ///
  /// In en, this message translates to:
  /// **'IMPORTANT'**
  String get pgImportant;

  /// No description provided for @pgNotImportant.
  ///
  /// In en, this message translates to:
  /// **'NOT IMPORTANT'**
  String get pgNotImportant;

  /// No description provided for @pgStrengths.
  ///
  /// In en, this message translates to:
  /// **'Strengths'**
  String get pgStrengths;

  /// No description provided for @pgWeaknesses.
  ///
  /// In en, this message translates to:
  /// **'Weaknesses'**
  String get pgWeaknesses;

  /// No description provided for @pgOpportunities.
  ///
  /// In en, this message translates to:
  /// **'Opportunities'**
  String get pgOpportunities;

  /// No description provided for @pgThreats.
  ///
  /// In en, this message translates to:
  /// **'Threats'**
  String get pgThreats;

  /// No description provided for @pgWeek.
  ///
  /// In en, this message translates to:
  /// **'W{number}'**
  String pgWeek(String number);

  /// No description provided for @account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account;

  /// No description provided for @accountTitle.
  ///
  /// In en, this message translates to:
  /// **'Your account'**
  String get accountTitle;

  /// No description provided for @accountOptional.
  ///
  /// In en, this message translates to:
  /// **'Optional — Inkleaf works fully without signing in.'**
  String get accountOptional;

  /// No description provided for @continueWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get continueWithGoogle;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @signOutTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign out?'**
  String get signOutTitle;

  /// No description provided for @signOutMessage.
  ///
  /// In en, this message translates to:
  /// **'Your notes stay on this device.'**
  String get signOutMessage;

  /// No description provided for @signedOutSnack.
  ///
  /// In en, this message translates to:
  /// **'Signed out'**
  String get signedOutSnack;

  /// No description provided for @signedInAs.
  ///
  /// In en, this message translates to:
  /// **'Signed in as {name}'**
  String signedInAs(String name);

  /// No description provided for @signedInWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Google account'**
  String get signedInWithGoogle;

  /// No description provided for @signInFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t sign in. Try again.'**
  String get signInFailed;

  /// No description provided for @signInNetworkError.
  ///
  /// In en, this message translates to:
  /// **'No connection. Check your internet and try again.'**
  String get signInNetworkError;

  /// No description provided for @tabToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get tabToday;

  /// No description provided for @dailyBrief.
  ///
  /// In en, this message translates to:
  /// **'Daily brief'**
  String get dailyBrief;

  /// No description provided for @todosHeading.
  ///
  /// In en, this message translates to:
  /// **'To-dos'**
  String get todosHeading;

  /// No description provided for @upNext.
  ///
  /// In en, this message translates to:
  /// **'Up next'**
  String get upNext;

  /// No description provided for @ringDone.
  ///
  /// In en, this message translates to:
  /// **'done'**
  String get ringDone;

  /// No description provided for @briefStartWith.
  ///
  /// In en, this message translates to:
  /// **'Start with “{task}”.'**
  String briefStartWith(String task);

  /// No description provided for @inMinutes.
  ///
  /// In en, this message translates to:
  /// **'in {count} min'**
  String inMinutes(int count);

  /// No description provided for @inHours.
  ///
  /// In en, this message translates to:
  /// **'in {count} h'**
  String inHours(int count);

  /// No description provided for @greetingWithName.
  ///
  /// In en, this message translates to:
  /// **'{greeting}, {name}'**
  String greetingWithName(String greeting, String name);

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @tasksProgress.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} to-dos done'**
  String tasksProgress(int done, int total);

  /// No description provided for @tabTasks.
  ///
  /// In en, this message translates to:
  /// **'Tasks'**
  String get tabTasks;

  /// No description provided for @tabPlan.
  ///
  /// In en, this message translates to:
  /// **'Plan'**
  String get tabPlan;

  /// No description provided for @quickTask.
  ///
  /// In en, this message translates to:
  /// **'Task'**
  String get quickTask;

  /// No description provided for @quickVoice.
  ///
  /// In en, this message translates to:
  /// **'Voice'**
  String get quickVoice;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get seeAll;

  /// No description provided for @filterUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get filterUpcoming;

  /// No description provided for @filterDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get filterDone;

  /// No description provided for @groupOverdue.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get groupOverdue;

  /// No description provided for @groupTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow'**
  String get groupTomorrow;

  /// No description provided for @groupLater.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get groupLater;

  /// No description provided for @groupNoDate.
  ///
  /// In en, this message translates to:
  /// **'No date'**
  String get groupNoDate;

  /// No description provided for @tasksEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing to do'**
  String get tasksEmptyTitle;

  /// No description provided for @tasksEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Checklist items show up here. Tap + to start a checklist.'**
  String get tasksEmptyMessage;

  /// No description provided for @voiceNoteTitle.
  ///
  /// In en, this message translates to:
  /// **'Voice note'**
  String get voiceNoteTitle;

  /// No description provided for @planDay.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get planDay;

  /// No description provided for @planWeek.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get planWeek;

  /// No description provided for @planMonth.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get planMonth;

  /// No description provided for @unscheduledCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 task not scheduled} other{{count} tasks not scheduled}}'**
  String unscheduledCount(int count);

  /// No description provided for @unscheduledHint.
  ///
  /// In en, this message translates to:
  /// **'Give their list a reminder to place them here'**
  String get unscheduledHint;

  /// No description provided for @viewTasks.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get viewTasks;

  /// No description provided for @newPlan.
  ///
  /// In en, this message translates to:
  /// **'New plan'**
  String get newPlan;

  /// No description provided for @planDayEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing planned. Tap the timeline to add something.'**
  String get planDayEmpty;

  /// No description provided for @focusTitle.
  ///
  /// In en, this message translates to:
  /// **'Focus'**
  String get focusTitle;

  /// No description provided for @focusModeFocus.
  ///
  /// In en, this message translates to:
  /// **'Focus'**
  String get focusModeFocus;

  /// No description provided for @focusModeShort.
  ///
  /// In en, this message translates to:
  /// **'Short'**
  String get focusModeShort;

  /// No description provided for @focusModeLong.
  ///
  /// In en, this message translates to:
  /// **'Long'**
  String get focusModeLong;

  /// No description provided for @focusSession.
  ///
  /// In en, this message translates to:
  /// **'Session {current} of {total}'**
  String focusSession(int current, int total);

  /// No description provided for @focusNoTask.
  ///
  /// In en, this message translates to:
  /// **'No task'**
  String get focusNoTask;

  /// No description provided for @focusPickTask.
  ///
  /// In en, this message translates to:
  /// **'Pick a task'**
  String get focusPickTask;

  /// No description provided for @focusStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get focusStart;

  /// No description provided for @focusPause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get focusPause;

  /// No description provided for @focusRestart.
  ///
  /// In en, this message translates to:
  /// **'Restart'**
  String get focusRestart;

  /// No description provided for @focusSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip to next'**
  String get focusSkip;

  /// No description provided for @focusSettings.
  ///
  /// In en, this message translates to:
  /// **'Timer settings'**
  String get focusSettings;

  /// No description provided for @focusMinutes.
  ///
  /// In en, this message translates to:
  /// **'{count} min'**
  String focusMinutes(int count);

  /// No description provided for @focusAlert.
  ///
  /// In en, this message translates to:
  /// **'Alert when done'**
  String get focusAlert;

  /// No description provided for @focusAlertHint.
  ///
  /// In en, this message translates to:
  /// **'A notification when time is up'**
  String get focusAlertHint;

  /// No description provided for @focusAutoStart.
  ///
  /// In en, this message translates to:
  /// **'Auto-start next'**
  String get focusAutoStart;

  /// No description provided for @focusAutoStartHint.
  ///
  /// In en, this message translates to:
  /// **'Breaks and sessions follow on'**
  String get focusAutoStartHint;

  /// No description provided for @focusDoneFocus.
  ///
  /// In en, this message translates to:
  /// **'Nice work. Time for a break.'**
  String get focusDoneFocus;

  /// No description provided for @focusDoneBreak.
  ///
  /// In en, this message translates to:
  /// **'Break\'s over. Back to it.'**
  String get focusDoneBreak;

  /// No description provided for @focusLengths.
  ///
  /// In en, this message translates to:
  /// **'Session lengths'**
  String get focusLengths;

  /// No description provided for @focusOpen.
  ///
  /// In en, this message translates to:
  /// **'Focus timer'**
  String get focusOpen;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
        'de',
        'en',
        'es',
        'fr',
        'hi',
        'pt'
      ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
