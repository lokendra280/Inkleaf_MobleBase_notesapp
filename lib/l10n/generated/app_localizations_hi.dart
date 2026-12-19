// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get cancel => 'रद्द करें';

  @override
  String get delete => 'हटाएँ';

  @override
  String get save => 'सेव करें';

  @override
  String get create => 'बनाएँ';

  @override
  String get remove => 'हटाएँ';

  @override
  String get done => 'हो गया';

  @override
  String get skip => 'छोड़ें';

  @override
  String get later => 'बाद में';

  @override
  String get update => 'अपडेट करें';

  @override
  String get restore => 'वापस लाएँ';

  @override
  String get share => 'शेयर करें';

  @override
  String get undo => 'पहले जैसा करें';

  @override
  String get redo => 'फिर से करें';

  @override
  String get clear => 'साफ़ करें';

  @override
  String get close => 'बंद करें';

  @override
  String get next => 'आगे';

  @override
  String get view => 'देखें';

  @override
  String get search => 'खोजें';

  @override
  String get untitledNote => 'बिना शीर्षक का नोट';

  @override
  String get locked => 'लॉक है';

  @override
  String get lockedState => 'लॉक है';

  @override
  String get reminder => 'रिमाइंडर';

  @override
  String get note => 'नोट';

  @override
  String get checklist => 'चेकलिस्ट';

  @override
  String get sketch => 'स्केच';

  @override
  String get trash => 'ट्रैश';

  @override
  String colourNumber(String number) {
    return 'रंग $number';
  }

  @override
  String noteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count नोट',
      one: '1 नोट',
    );
    return '$_temp0';
  }

  @override
  String folderCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count फ़ोल्डर',
      one: '1 फ़ोल्डर',
    );
    return '$_temp0';
  }

  @override
  String sectionWithCount(String count, String label) {
    return '$label · $count';
  }

  @override
  String get yesterday => 'कल';

  @override
  String get today => 'आज';

  @override
  String todayAt(String time) {
    return 'आज · $time';
  }

  @override
  String tomorrowAt(String time) {
    return 'कल · $time';
  }

  @override
  String dateAt(String date, String time) {
    return '$date · $time';
  }

  @override
  String get greetingLate => 'देर रात तक जाग रहे हैं';

  @override
  String get greetingMorning => 'सुप्रभात';

  @override
  String get greetingAfternoon => 'नमस्कार';

  @override
  String get greetingEvening => 'शुभ संध्या';

  @override
  String get tabNotes => 'नोट्स';

  @override
  String get tabCalendar => 'कैलेंडर';

  @override
  String get tabFolders => 'फ़ोल्डर';

  @override
  String get tabSettings => 'सेटिंग्स';

  @override
  String get write => 'लिखें';

  @override
  String get notesErrorTitle => 'आपके नोट्स नहीं खुल सके';

  @override
  String get notesErrorMessage => 'फिर से कोशिश करने के लिए नीचे खींचें।';

  @override
  String get homeEmptyTitle => 'एक नया पन्ना';

  @override
  String get homeEmptyMessage =>
      'नोट, चेकलिस्ट या झटपट स्केच के लिए लिखें पर टैप करें।';

  @override
  String get folderFilterEmptyTitle => 'यहाँ अभी कुछ नहीं है';

  @override
  String get folderFilterEmptyMessage =>
      'इस फ़ोल्डर में ले जाए गए नोट्स यहाँ दिखेंगे।';

  @override
  String get pinned => 'पिन किए गए';

  @override
  String get allNotes => 'सभी नोट्स';

  @override
  String get everythingElse => 'बाकी सब';

  @override
  String get all => 'सभी';

  @override
  String get showAsList => 'सूची में दिखाएँ';

  @override
  String get showAsGrid => 'ग्रिड में दिखाएँ';

  @override
  String sortTooltip(String label) {
    return 'क्रम · $label';
  }

  @override
  String dueToday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आज के लिए',
      one: '1 आज के लिए',
    );
    return '$_temp0';
  }

  @override
  String get plan => 'योजना बनाएँ';

  @override
  String get calendarEmptyTitle => 'एक शांत दिन';

  @override
  String get calendarEmptyMessage =>
      'यहाँ अभी कोई नोट या रिमाइंडर नहीं है। जोड़ने के लिए योजना बनाएँ पर टैप करें।';

  @override
  String get previousMonth => 'पिछला महीना';

  @override
  String get nextMonth => 'अगला महीना';

  @override
  String itemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आइटम',
      one: '1 आइटम',
    );
    return '$_temp0';
  }

  @override
  String get written => 'लिखा गया';

  @override
  String get newFolder => 'नया फ़ोल्डर';

  @override
  String get editFolder => 'फ़ोल्डर बदलें';

  @override
  String get folderNameHint => 'फ़ोल्डर का नाम';

  @override
  String get newSubfolder => 'नया सब-फ़ोल्डर';

  @override
  String get folderOptions => 'फ़ोल्डर विकल्प';

  @override
  String get newNoteHere => 'यहाँ नया नोट';

  @override
  String get unfiled => 'बिना फ़ोल्डर';

  @override
  String get yourFolders => 'आपके फ़ोल्डर';

  @override
  String get noFoldersTitle => 'अभी कोई फ़ोल्डर नहीं';

  @override
  String get noFoldersMessage =>
      'फ़ोल्डर में नोट्स और दूसरे फ़ोल्डर रखे जा सकते हैं। अंदर की हर चीज़ छिपाने के लिए किसी फ़ोल्डर को लॉक करें।';

  @override
  String folderEmptyMessage(String name) {
    return '$name में अभी कुछ नहीं है।\nपहला नोट लिखने के लिए पेन पर टैप करें।';
  }

  @override
  String get unfiledEmptyTitle => 'सब व्यवस्थित है';

  @override
  String get unfiledEmptyMessage => 'हर नोट किसी फ़ोल्डर में है।';

  @override
  String get renameAndColour => 'नाम और रंग बदलें';

  @override
  String get lockFolder => 'फ़ोल्डर लॉक करें';

  @override
  String get unlockFolder => 'फ़ोल्डर अनलॉक करें';

  @override
  String get lockFolderDetail => 'अंदर की हर चीज़ छिपाता है';

  @override
  String get deleteFolder => 'फ़ोल्डर हटाएँ';

  @override
  String deleteFolderTitle(String name) {
    return '“$name” हटाएँ?';
  }

  @override
  String get deleteFolderMessage =>
      'फ़ोल्डर हट जाएगा। इसके नोट्स और सब-फ़ोल्डर बने रहेंगे और एक स्तर ऊपर चले जाएँगे।';

  @override
  String get newNote => 'नया नोट';

  @override
  String editedAt(String date) {
    return 'बदला गया $date';
  }

  @override
  String get titleHint => 'शीर्षक';

  @override
  String get startWriting => 'लिखना शुरू करें…';

  @override
  String get noteLockedSnack => 'नोट लॉक हो गया';

  @override
  String get noteUnlockedSnack => 'नोट अनलॉक हो गया';

  @override
  String get nothingToShare => 'अभी शेयर करने को कुछ नहीं है';

  @override
  String couldNotSave(String error) {
    return 'सेव नहीं हो सका: $error';
  }

  @override
  String get pin => 'पिन करें';

  @override
  String get unpin => 'पिन हटाएँ';

  @override
  String get pinToTop => 'सबसे ऊपर पिन करें';

  @override
  String get noteColour => 'नोट का रंग';

  @override
  String get moreOptions => 'और विकल्प';

  @override
  String get lockNote => 'नोट लॉक करें';

  @override
  String get unlockNote => 'नोट अनलॉक करें';

  @override
  String get moveToFolder => 'फ़ोल्डर में ले जाएँ';

  @override
  String get addPhoto => 'फ़ोटो जोड़ें';

  @override
  String get takePhoto => 'फ़ोटो लें';

  @override
  String get addSketch => 'स्केच जोड़ें';

  @override
  String get attachAudio => 'ऑडियो जोड़ें';

  @override
  String get attachFile => 'फ़ाइल जोड़ें';

  @override
  String get exportPdf => 'PDF के रूप में एक्सपोर्ट करें';

  @override
  String get moveToTrash => 'ट्रैश में डालें';

  @override
  String get movedToTrash => 'ट्रैश में डाला गया';

  @override
  String get addToStickyBoard => 'स्टिकी बोर्ड पर लगाएँ';

  @override
  String get removeFromStickyBoard => 'स्टिकी बोर्ड से हटाएँ';

  @override
  String get addedToStickyBoard => 'स्टिकी बोर्ड पर लगाया गया';

  @override
  String get hasReminder => 'रिमाइंडर है';

  @override
  String moreItems(String count) {
    return '+$count और';
  }

  @override
  String percentDone(String percent) {
    return '$percent% पूरा';
  }

  @override
  String checklistProgress(String done, String total) {
    return '$total में से $done';
  }

  @override
  String get addItem => 'आइटम जोड़ें';

  @override
  String completedCount(String count) {
    return 'पूरे हुए · $count';
  }

  @override
  String get listItemHint => 'सूची आइटम';

  @override
  String get removeItem => 'आइटम हटाएँ';

  @override
  String get bold => 'बोल्ड';

  @override
  String get italic => 'इटैलिक';

  @override
  String get underline => 'रेखांकित';

  @override
  String get bulletedList => 'बुलेट सूची';

  @override
  String get textSize => 'टेक्स्ट का आकार';

  @override
  String get textStyleTitle => 'शीर्षक';

  @override
  String get textStyleHeading => 'उप-शीर्षक';

  @override
  String get textStyleBody => 'सामान्य टेक्स्ट';

  @override
  String get textColour => 'टेक्स्ट का रंग';

  @override
  String get defaultColour => 'डिफ़ॉल्ट';

  @override
  String get removeAttachmentTitle => 'अटैचमेंट हटाएँ?';

  @override
  String get removeAttachmentMessage => 'यह अटैचमेंट नोट से हटा दिया जाएगा।';

  @override
  String get sketchAttachment => 'स्केच अटैचमेंट';

  @override
  String get imageAttachment => 'इमेज अटैचमेंट';

  @override
  String get longPressToRemove => 'हटाने के लिए देर तक दबाएँ';

  @override
  String get startSomethingNew => 'कुछ नया शुरू करें';

  @override
  String get remindMe => 'मुझे याद दिलाएँ';

  @override
  String get laterToday => 'आज बाद में';

  @override
  String get tomorrowMorning => 'कल सुबह';

  @override
  String get nextWeek => 'अगले हफ़्ते';

  @override
  String get pickDateTime => 'तारीख और समय चुनें';

  @override
  String get removeReminder => 'रिमाइंडर हटाएँ';

  @override
  String get noFolder => 'कोई फ़ोल्डर नहीं';

  @override
  String get noFoldersHint => 'अभी कोई फ़ोल्डर नहीं — फ़ोल्डर टैब से एक बनाएँ।';

  @override
  String get sortNotesBy => 'नोट्स का क्रम';

  @override
  String get sortUpdated => 'आख़िरी बदलाव';

  @override
  String get sortCreated => 'बनाने की तारीख';

  @override
  String get sortTitle => 'शीर्षक A–Z';

  @override
  String get sortColour => 'रंग';

  @override
  String get startDrawing => 'ड्रॉ करना शुरू करें';

  @override
  String get useThisPage => 'यह पेज इस्तेमाल करें';

  @override
  String get pageBackground => 'पेज बैकग्राउंड';

  @override
  String get eraser => 'इरेज़र';

  @override
  String get inkColour => 'स्याही का रंग';

  @override
  String strokeWidth(String width) {
    return '$width px';
  }

  @override
  String get choosePage => 'पेज चुनें';

  @override
  String get portrait => 'पोर्ट्रेट';

  @override
  String get landscape => 'लैंडस्केप';

  @override
  String get clearToRotate => 'पेज घुमाने के लिए कैनवस साफ़ करें';

  @override
  String backgroundPageLabel(String name) {
    return '$name पेज';
  }

  @override
  String get emptyTrash => 'ट्रैश खाली करें';

  @override
  String get emptyTrashTitle => 'ट्रैश खाली करें?';

  @override
  String get emptyTrashMessage =>
      'ट्रैश के सभी नोट्स और उनके अटैचमेंट हमेशा के लिए हट जाएँगे।';

  @override
  String get emptyAction => 'खाली करें';

  @override
  String get noteRestored => 'नोट वापस आ गया';

  @override
  String get deleteForever => 'हमेशा के लिए हटाएँ';

  @override
  String get trashEmptyTitle => 'ट्रैश खाली है';

  @override
  String get trashEmptyMessage =>
      'आप जो नोट्स हटाते हैं वे यहाँ आते हैं, ताकि आप उन्हें वापस ला सकें।';

  @override
  String get searchHint => 'नोट्स, सूचियाँ, शीर्षक खोजें…';

  @override
  String get findAnythingTitle => 'कुछ भी खोजें';

  @override
  String get findAnythingMessage =>
      'खोज शीर्षक और टेक्स्ट में होती है। लॉक नोट्स सिर्फ़ शीर्षक से मिलते हैं।';

  @override
  String get nothingFound => 'कुछ नहीं मिला';

  @override
  String noMatches(String query) {
    return '“$query” से कोई नोट मेल नहीं खाता।';
  }

  @override
  String resultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count नतीजे',
      one: '1 नतीजा',
    );
    return '$_temp0';
  }

  @override
  String get lockedTitleOnly => 'लॉक नोट्स सिर्फ़ शीर्षक से मिलते हैं।';

  @override
  String get enterPin => 'अपना PIN डालें';

  @override
  String get confirmPin => 'अपने PIN की पुष्टि करें';

  @override
  String get createPin => '4 अंकों का PIN बनाएँ';

  @override
  String get chooseNewPin => 'नया PIN चुनें';

  @override
  String get notesProtected => 'आपके नोट्स सुरक्षित हैं';

  @override
  String get typeItAgain => 'पक्का करने के लिए एक बार फिर डालें';

  @override
  String get pinUsage => 'लॉक नोट्स और फ़ोल्डर के लिए';

  @override
  String get wrongPin => 'गलत PIN। फिर से कोशिश करें।';

  @override
  String get pinMismatch => 'PIN मेल नहीं खाए। फिर से शुरू करें।';

  @override
  String pinDigitsEntered(String filled, String total) {
    return '$total में से $filled अंक डाले गए';
  }

  @override
  String get unlockWithBiometrics => 'बायोमेट्रिक से अनलॉक करें';

  @override
  String get biometricReason => 'अपने Inkleaf नोट्स अनलॉक करें';

  @override
  String get appearance => 'रूप-रंग';

  @override
  String get language => 'भाषा';

  @override
  String get systemDefault => 'सिस्टम की भाषा';

  @override
  String get themeAuto => 'ऑटो';

  @override
  String get themeLight => 'लाइट';

  @override
  String get themeDark => 'डार्क';

  @override
  String accentLabel(String name) {
    return '$name एक्सेंट';
  }

  @override
  String get gridLayout => 'ग्रिड लेआउट';

  @override
  String get gridLayoutSubtitle => 'सूची की जगह कार्ड';

  @override
  String get privacy => 'निजता';

  @override
  String get setUpPin => 'PIN सेट करें';

  @override
  String get changePin => 'PIN बदलें';

  @override
  String get pinSubtitle => 'लॉक नोट्स और फ़ोल्डर को सुरक्षित रखता है';

  @override
  String get biometricsSubtitle => 'फ़िंगरप्रिंट या चेहरा, बैकअप में PIN';

  @override
  String get biometricsUnavailable => 'इस डिवाइस पर उपलब्ध नहीं';

  @override
  String get lockOnStart => 'खुलते ही लॉक करें';

  @override
  String get lockOnStartSubtitle => 'Inkleaf खुलने पर हर बार PIN पूछें';

  @override
  String get backup => 'बैकअप';

  @override
  String get exportBackup => 'बैकअप एक्सपोर्ट करें';

  @override
  String get exportBackupSubtitle => 'नोट्स और फ़ोल्डर फ़ाइल में सेव करें';

  @override
  String get importBackup => 'बैकअप इम्पोर्ट करें';

  @override
  String get importBackupSubtitle => 'Inkleaf बैकअप से वापस लाएँ';

  @override
  String get backupShareSubject => 'Inkleaf बैकअप';

  @override
  String get backupShareText =>
      'Inkleaf बैकअप — इस फ़ाइल को सुरक्षित जगह रखें।';

  @override
  String backupFailed(String error) {
    return 'बैकअप नहीं हो सका: $error';
  }

  @override
  String get importFailed => 'इम्पोर्ट नहीं हो सका। Inkleaf बैकअप फ़ाइल चुनें।';

  @override
  String importedNotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count नोट इम्पोर्ट हुए',
      one: '1 नोट इम्पोर्ट हुआ',
    );
    return '$_temp0';
  }

  @override
  String get pinSaved => 'PIN सेव हो गया';

  @override
  String get about => 'जानकारी';

  @override
  String versionInfo(String version) {
    return 'वर्शन $version · आपके नोट्स इसी डिवाइस पर रहते हैं';
  }

  @override
  String get checkForUpdates => 'अपडेट देखें';

  @override
  String get latestVersion => 'आपके पास नया वर्शन है';

  @override
  String get updateCheckFailed => 'अपडेट नहीं देखे जा सके। बाद में कोशिश करें।';

  @override
  String get updateDownloading => 'अपडेट डाउनलोड हो रहा है…';

  @override
  String get updateReady => 'Inkleaf का नया वर्शन तैयार है';

  @override
  String get restart => 'रीस्टार्ट करें';

  @override
  String get updateAvailable => 'अपडेट उपलब्ध है';

  @override
  String updateOnStore(String version) {
    return 'Inkleaf $version App Store पर है।';
  }

  @override
  String get whatsNew => 'नया क्या है';

  @override
  String get stickyBoard => 'स्टिकी बोर्ड';

  @override
  String get newSticky => 'नया स्टिकी';

  @override
  String get stickyEmptyTitle => 'अभी कुछ नहीं लगा';

  @override
  String get stickyEmptyMessage =>
      'यहाँ स्टिकी जोड़ें, या किसी भी नोट के मेन्यू से “स्टिकी बोर्ड पर लगाएँ” चुनें।';

  @override
  String stickySemantics(String title) {
    return 'स्टिकी: $title';
  }

  @override
  String get stickyHint =>
      'हिलाने के लिए खींचें। विकल्पों के लिए देर तक दबाएँ।';

  @override
  String get emptyNote => 'खाली नोट';

  @override
  String get reminderChannelName => 'नोट रिमाइंडर';

  @override
  String get reminderChannelDescription =>
      'नोट्स और चेकलिस्ट पर लगाए गए रिमाइंडर';

  @override
  String get reminderFallbackTitle => 'Inkleaf रिमाइंडर';

  @override
  String get reminderLockedBody => 'एक लॉक नोट आपका इंतज़ार कर रहा है।';

  @override
  String get reminderEmptyBody => 'अपना नोट खोलने के लिए टैप करें';

  @override
  String get tagline => 'नोट्स जो आपके साथ बढ़ें';

  @override
  String get getStarted => 'शुरू करें';

  @override
  String pageOf(String current, String total) {
    return '$total में से पेज $current';
  }

  @override
  String get onbCaptureEyebrow => 'लिखें';

  @override
  String get onbCaptureTitle => 'हर विचार,\nसहेजकर रखें';

  @override
  String get onbCaptureBody =>
      'फ़ॉर्मेट किए नोट्स लिखें, चेकलिस्ट पूरी करें और कागज़ जैसे पन्नों पर स्केच बनाएँ। सब कुछ साथ-साथ सेव होता है।';

  @override
  String get onbOrganiseEyebrow => 'व्यवस्थित करें';

  @override
  String get onbOrganiseTitle => 'हर चीज़ की\nअपनी जगह';

  @override
  String get onbOrganiseBody =>
      'नोट्स को फ़ोल्डर में रखें, रंग दें, और ज़रूरी चीज़ें स्टिकी बोर्ड पर लगाएँ।';

  @override
  String get onbRemindEyebrow => 'याद रखें';

  @override
  String get onbRemindTitle => 'कोई पल\nन छूटे';

  @override
  String get onbRemindBody =>
      'किसी भी नोट पर रिमाइंडर लगाएँ और कैलेंडर में अपने दिन एक नज़र में देखें।';

  @override
  String get onbPrivateEyebrow => 'निजी';

  @override
  String get onbPrivateTitle => 'आपका, और\nसिर्फ़ आपका';

  @override
  String get onbPrivateBody =>
      'Inkleaf को PIN या फ़िंगरप्रिंट से लॉक करें। आपके नोट्स इसी डिवाइस पर रहते हैं।';

  @override
  String get sampleGroceries => 'किराना';

  @override
  String get sampleMorningPages => 'सुबह के पन्ने';

  @override
  String get sampleCallBakery => 'बेकरी को\nफ़ोन करें';

  @override
  String get sampleBigIdea => 'मई के लिए\nबड़ा आइडिया';

  @override
  String get sampleWork => 'काम';

  @override
  String get sampleIdeas => 'आइडिया';

  @override
  String get sampleTravel => 'यात्रा';

  @override
  String get sampleCallMom => 'माँ को फ़ोन करें';

  @override
  String get onDevice => 'डिवाइस पर';

  @override
  String get colorPaper => 'कागज़';

  @override
  String get colorSage => 'सेज';

  @override
  String get colorPeach => 'आड़ू';

  @override
  String get colorLavender => 'लैवेंडर';

  @override
  String get colorSky => 'आसमानी';

  @override
  String get colorButter => 'मक्खन';

  @override
  String get colorRose => 'गुलाबी';

  @override
  String get colorMint => 'पुदीना';

  @override
  String get colorSand => 'रेत';

  @override
  String get colorLagoon => 'लैगून';

  @override
  String get colorEmber => 'अंगार';

  @override
  String get colorPlum => 'जामुनी';

  @override
  String get colorFern => 'फ़र्न';

  @override
  String get colorHarbor => 'बंदरगाह';

  @override
  String get colorGold => 'सुनहरा';

  @override
  String get colorIndigo => 'इंडिगो';

  @override
  String get colorBlue => 'नीला';

  @override
  String get colorViolet => 'बैंगनी';

  @override
  String get colorCyan => 'सियान';

  @override
  String get colorEmerald => 'पन्ना';

  @override
  String get tplCategorySimple => 'सामान्य';

  @override
  String get tplCategoryPlanner => 'प्लानर';

  @override
  String get tplCategoryCreative => 'रचनात्मक';

  @override
  String get tplCategoryStudy => 'पढ़ाई';

  @override
  String get tplCategoryWork => 'काम';

  @override
  String get tplBlank => 'खाली';

  @override
  String get tplLined => 'लाइनदार';

  @override
  String get tplGrid => 'ग्रिड';

  @override
  String get tplDots => 'डॉट ग्रिड';

  @override
  String get tplGraph => 'ग्राफ़';

  @override
  String get tplIsometric => 'आइसोमेट्रिक';

  @override
  String get tplTodo => 'करने के काम';

  @override
  String get tplDaily => 'दैनिक';

  @override
  String get tplWeekly => 'साप्ताहिक';

  @override
  String get tplMonthly => 'मासिक';

  @override
  String get tplHabits => 'आदत ट्रैकर';

  @override
  String get tplGoals => 'लक्ष्य';

  @override
  String get tplStoryboard => 'स्टोरीबोर्ड';

  @override
  String get tplComic => 'कॉमिक';

  @override
  String get tplMoodboard => 'मूड बोर्ड';

  @override
  String get tplRadarWeb => 'रडार जाल';

  @override
  String get tplMandala => 'मंडल';

  @override
  String get tplPerspective => 'परिप्रेक्ष्य';

  @override
  String get tplCornell => 'कॉर्नेल नोट्स';

  @override
  String get tplHandwriting => 'लिखावट';

  @override
  String get tplAxes => 'अक्ष';

  @override
  String get tplMindMap => 'माइंड मैप';

  @override
  String get tplMusicStaff => 'संगीत स्टाफ़';

  @override
  String get tplVocabulary => 'शब्दावली';

  @override
  String get tplMeeting => 'मीटिंग';

  @override
  String get tplKanban => 'कानबान';

  @override
  String get tplPriorityMatrix => 'प्राथमिकता मैट्रिक्स';

  @override
  String get tplSwot => 'SWOT';

  @override
  String get tplTimeline => 'टाइमलाइन';

  @override
  String get tplWireframe => 'वायरफ़्रेम';

  @override
  String get pgTodo => 'करने के काम';

  @override
  String get pgToday => 'आज';

  @override
  String get pgNotes => 'नोट्स';

  @override
  String get pgMonth => 'महीना';

  @override
  String get pgHabits => 'आदतें';

  @override
  String get pgTopic => 'विषय';

  @override
  String get pgCues => 'संकेत';

  @override
  String get pgSummary => 'सारांश';

  @override
  String get pgWord => 'शब्द';

  @override
  String get pgMeaning => 'अर्थ';

  @override
  String get pgDate => 'तारीख';

  @override
  String get pgAttendees => 'उपस्थित लोग';

  @override
  String get pgAgenda => 'एजेंडा';

  @override
  String get pgActionItems => 'काम';

  @override
  String get pgDoing => 'चल रहा है';

  @override
  String get pgDone => 'हो गया';

  @override
  String get pgDoNow => 'अभी करें';

  @override
  String get pgPlan => 'योजना';

  @override
  String get pgDelegate => 'सौंपें';

  @override
  String get pgDrop => 'छोड़ें';

  @override
  String get pgUrgent => 'ज़रूरी';

  @override
  String get pgNotUrgent => 'ज़रूरी नहीं';

  @override
  String get pgImportant => 'महत्वपूर्ण';

  @override
  String get pgNotImportant => 'महत्वपूर्ण नहीं';

  @override
  String get pgStrengths => 'ताकतें';

  @override
  String get pgWeaknesses => 'कमज़ोरियाँ';

  @override
  String get pgOpportunities => 'अवसर';

  @override
  String get pgThreats => 'खतरे';

  @override
  String pgWeek(String number) {
    return 'स$number';
  }

  @override
  String get account => 'खाता';

  @override
  String get accountTitle => 'आपका खाता';

  @override
  String get accountOptional =>
      'वैकल्पिक — Inkleaf बिना साइन इन किए भी पूरी तरह काम करता है।';

  @override
  String get continueWithGoogle => 'Google से जारी रखें';

  @override
  String get signOut => 'साइन आउट करें';

  @override
  String get signOutTitle => 'साइन आउट करें?';

  @override
  String get signOutMessage => 'आपके नोट्स इसी डिवाइस पर रहेंगे।';

  @override
  String get signedOutSnack => 'साइन आउट हो गया';

  @override
  String signedInAs(String name) {
    return '$name के रूप में साइन इन';
  }

  @override
  String get signedInWithGoogle => 'Google खाता';

  @override
  String get signInFailed => 'साइन इन नहीं हो सका। फिर से कोशिश करें।';

  @override
  String get signInNetworkError =>
      'कनेक्शन नहीं है। इंटरनेट जाँचें और फिर कोशिश करें।';

  @override
  String get tabToday => 'आज';

  @override
  String get dailyBrief => 'आज का सार';

  @override
  String get todosHeading => 'करने के काम';

  @override
  String get upNext => 'आगे';

  @override
  String get ringDone => 'पूरे';

  @override
  String briefStartWith(String task) {
    return '“$task” से शुरू करें।';
  }

  @override
  String inMinutes(int count) {
    return '$count मिनट में';
  }

  @override
  String inHours(int count) {
    return '$count घंटे में';
  }

  @override
  String greetingWithName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String get profile => 'प्रोफ़ाइल';

  @override
  String tasksProgress(int done, int total) {
    return '$total में से $done काम पूरे';
  }

  @override
  String get tabTasks => 'काम';

  @override
  String get tabPlan => 'योजना';

  @override
  String get quickTask => 'काम';

  @override
  String get quickVoice => 'आवाज़';

  @override
  String get seeAll => 'सब देखें';

  @override
  String get filterUpcoming => 'आने वाले';

  @override
  String get filterDone => 'पूरे';

  @override
  String get groupOverdue => 'समय निकल गया';

  @override
  String get groupTomorrow => 'कल';

  @override
  String get groupLater => 'बाद में';

  @override
  String get groupNoDate => 'बिना तारीख';

  @override
  String get tasksEmptyTitle => 'कुछ बाकी नहीं';

  @override
  String get tasksEmptyMessage =>
      'चेकलिस्ट के आइटम यहाँ दिखते हैं। नई चेकलिस्ट के लिए + दबाएँ।';

  @override
  String get voiceNoteTitle => 'आवाज़ नोट';

  @override
  String get planDay => 'दिन';

  @override
  String get planWeek => 'हफ़्ता';

  @override
  String get planMonth => 'महीना';

  @override
  String unscheduledCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count काम तय नहीं',
      one: '1 काम तय नहीं',
    );
    return '$_temp0';
  }

  @override
  String get unscheduledHint =>
      'यहाँ दिखाने के लिए उनकी सूची पर रिमाइंडर लगाएँ';

  @override
  String get viewTasks => 'देखें';

  @override
  String get newPlan => 'नई योजना';

  @override
  String get planDayEmpty => 'कुछ तय नहीं। जोड़ने के लिए टाइमलाइन पर टैप करें।';

  @override
  String get focusTitle => 'फ़ोकस';

  @override
  String get focusModeFocus => 'फ़ोकस';

  @override
  String get focusModeShort => 'छोटा';

  @override
  String get focusModeLong => 'लंबा';

  @override
  String focusSession(int current, int total) {
    return 'सत्र $current / $total';
  }

  @override
  String get focusNoTask => 'कोई काम नहीं';

  @override
  String get focusPickTask => 'काम चुनें';

  @override
  String get focusStart => 'शुरू करें';

  @override
  String get focusPause => 'रोकें';

  @override
  String get focusRestart => 'फिर से शुरू';

  @override
  String get focusSkip => 'अगले पर जाएँ';

  @override
  String get focusSettings => 'टाइमर सेटिंग्स';

  @override
  String focusMinutes(int count) {
    return '$count मिनट';
  }

  @override
  String get focusAlert => 'खत्म होने पर बताएँ';

  @override
  String get focusAlertHint => 'समय पूरा होने पर सूचना';

  @override
  String get focusAutoStart => 'अगला अपने आप';

  @override
  String get focusAutoStartHint => 'ब्रेक और सत्र लगातार चलें';

  @override
  String get focusDoneFocus => 'बढ़िया। अब ब्रेक लें।';

  @override
  String get focusDoneBreak => 'ब्रेक खत्म। फिर से काम पर।';

  @override
  String get focusLengths => 'सत्र की लंबाई';

  @override
  String get focusOpen => 'फ़ोकस टाइमर';
}
