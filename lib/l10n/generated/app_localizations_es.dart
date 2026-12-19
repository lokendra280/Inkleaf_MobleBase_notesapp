// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get cancel => 'Cancelar';

  @override
  String get delete => 'Eliminar';

  @override
  String get save => 'Guardar';

  @override
  String get create => 'Crear';

  @override
  String get remove => 'Quitar';

  @override
  String get done => 'Listo';

  @override
  String get skip => 'Omitir';

  @override
  String get later => 'Más tarde';

  @override
  String get update => 'Actualizar';

  @override
  String get restore => 'Restaurar';

  @override
  String get share => 'Compartir';

  @override
  String get undo => 'Deshacer';

  @override
  String get redo => 'Rehacer';

  @override
  String get clear => 'Borrar';

  @override
  String get close => 'Cerrar';

  @override
  String get next => 'Siguiente';

  @override
  String get view => 'Ver';

  @override
  String get search => 'Buscar';

  @override
  String get untitledNote => 'Nota sin título';

  @override
  String get locked => 'Bloqueada';

  @override
  String get lockedState => 'bloqueada';

  @override
  String get reminder => 'Recordatorio';

  @override
  String get note => 'Nota';

  @override
  String get checklist => 'Lista';

  @override
  String get sketch => 'Dibujo';

  @override
  String get trash => 'Papelera';

  @override
  String colourNumber(String number) {
    return 'Color $number';
  }

  @override
  String noteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notas',
      one: '1 nota',
    );
    return '$_temp0';
  }

  @override
  String folderCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count carpetas',
      one: '1 carpeta',
    );
    return '$_temp0';
  }

  @override
  String sectionWithCount(String count, String label) {
    return '$label · $count';
  }

  @override
  String get yesterday => 'Ayer';

  @override
  String get today => 'Hoy';

  @override
  String todayAt(String time) {
    return 'Hoy · $time';
  }

  @override
  String tomorrowAt(String time) {
    return 'Mañana · $time';
  }

  @override
  String dateAt(String date, String time) {
    return '$date · $time';
  }

  @override
  String get greetingLate => 'Trasnochando';

  @override
  String get greetingMorning => 'Buenos días';

  @override
  String get greetingAfternoon => 'Buenas tardes';

  @override
  String get greetingEvening => 'Buenas noches';

  @override
  String get tabNotes => 'Notas';

  @override
  String get tabCalendar => 'Calendario';

  @override
  String get tabFolders => 'Carpetas';

  @override
  String get tabSettings => 'Ajustes';

  @override
  String get write => 'Escribir';

  @override
  String get notesErrorTitle => 'No se pudieron abrir tus notas';

  @override
  String get notesErrorMessage => 'Desliza hacia abajo para reintentar.';

  @override
  String get homeEmptyTitle => 'Una página en blanco';

  @override
  String get homeEmptyMessage =>
      'Toca Escribir para crear una nota, una lista o un dibujo rápido.';

  @override
  String get folderFilterEmptyTitle => 'Aún no hay nada';

  @override
  String get folderFilterEmptyMessage =>
      'Las notas que muevas a esta carpeta aparecerán aquí.';

  @override
  String get pinned => 'Fijadas';

  @override
  String get allNotes => 'Todas las notas';

  @override
  String get everythingElse => 'Todo lo demás';

  @override
  String get all => 'Todas';

  @override
  String get showAsList => 'Ver como lista';

  @override
  String get showAsGrid => 'Ver como cuadrícula';

  @override
  String sortTooltip(String label) {
    return 'Ordenar · $label';
  }

  @override
  String dueToday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count para hoy',
      one: '1 para hoy',
    );
    return '$_temp0';
  }

  @override
  String get plan => 'Planear';

  @override
  String get calendarEmptyTitle => 'Un día tranquilo';

  @override
  String get calendarEmptyMessage =>
      'Aún no hay notas ni recordatorios. Toca Planear para añadir uno.';

  @override
  String get previousMonth => 'Mes anterior';

  @override
  String get nextMonth => 'Mes siguiente';

  @override
  String itemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos',
      one: '1 elemento',
    );
    return '$_temp0';
  }

  @override
  String get written => 'Escrita';

  @override
  String get newFolder => 'Nueva carpeta';

  @override
  String get editFolder => 'Editar carpeta';

  @override
  String get folderNameHint => 'Nombre de la carpeta';

  @override
  String get newSubfolder => 'Nueva subcarpeta';

  @override
  String get folderOptions => 'Opciones de carpeta';

  @override
  String get newNoteHere => 'Nueva nota aquí';

  @override
  String get unfiled => 'Sin carpeta';

  @override
  String get yourFolders => 'Tus carpetas';

  @override
  String get noFoldersTitle => 'Aún no hay carpetas';

  @override
  String get noFoldersMessage =>
      'Las carpetas guardan notas y otras carpetas. Bloquea una para ocultar todo su contenido.';

  @override
  String folderEmptyMessage(String name) {
    return 'Aún no hay nada en $name.\nToca el lápiz para escribir la primera nota.';
  }

  @override
  String get unfiledEmptyTitle => 'Todo en orden';

  @override
  String get unfiledEmptyMessage => 'Cada nota está en una carpeta.';

  @override
  String get renameAndColour => 'Renombrar y color';

  @override
  String get lockFolder => 'Bloquear carpeta';

  @override
  String get unlockFolder => 'Desbloquear carpeta';

  @override
  String get lockFolderDetail => 'Oculta todo su contenido';

  @override
  String get deleteFolder => 'Eliminar carpeta';

  @override
  String deleteFolderTitle(String name) {
    return '¿Eliminar «$name»?';
  }

  @override
  String get deleteFolderMessage =>
      'Se elimina la carpeta. Sus notas y subcarpetas se conservan y suben un nivel.';

  @override
  String get newNote => 'Nueva nota';

  @override
  String editedAt(String date) {
    return 'Editada $date';
  }

  @override
  String get titleHint => 'Título';

  @override
  String get startWriting => 'Empieza a escribir…';

  @override
  String get noteLockedSnack => 'Nota bloqueada';

  @override
  String get noteUnlockedSnack => 'Nota desbloqueada';

  @override
  String get nothingToShare => 'Aún no hay nada que compartir';

  @override
  String couldNotSave(String error) {
    return 'No se pudo guardar: $error';
  }

  @override
  String get pin => 'Fijar';

  @override
  String get unpin => 'Dejar de fijar';

  @override
  String get pinToTop => 'Fijar arriba';

  @override
  String get noteColour => 'Color de la nota';

  @override
  String get moreOptions => 'Más opciones';

  @override
  String get lockNote => 'Bloquear nota';

  @override
  String get unlockNote => 'Desbloquear nota';

  @override
  String get moveToFolder => 'Mover a carpeta';

  @override
  String get addPhoto => 'Añadir foto';

  @override
  String get takePhoto => 'Hacer foto';

  @override
  String get addSketch => 'Añadir dibujo';

  @override
  String get attachAudio => 'Adjuntar audio';

  @override
  String get attachFile => 'Adjuntar archivo';

  @override
  String get exportPdf => 'Exportar como PDF';

  @override
  String get moveToTrash => 'Mover a la papelera';

  @override
  String get movedToTrash => 'Movida a la papelera';

  @override
  String get addToStickyBoard => 'Añadir al tablero de notas adhesivas';

  @override
  String get removeFromStickyBoard => 'Quitar del tablero de notas adhesivas';

  @override
  String get addedToStickyBoard => 'Añadida al tablero';

  @override
  String get hasReminder => 'tiene recordatorio';

  @override
  String moreItems(String count) {
    return '+$count más';
  }

  @override
  String percentDone(String percent) {
    return '$percent % hecho';
  }

  @override
  String checklistProgress(String done, String total) {
    return '$done de $total';
  }

  @override
  String get addItem => 'Añadir elemento';

  @override
  String completedCount(String count) {
    return 'Completados · $count';
  }

  @override
  String get listItemHint => 'Elemento de la lista';

  @override
  String get removeItem => 'Quitar elemento';

  @override
  String get bold => 'Negrita';

  @override
  String get italic => 'Cursiva';

  @override
  String get underline => 'Subrayado';

  @override
  String get bulletedList => 'Lista con viñetas';

  @override
  String get textSize => 'Tamaño del texto';

  @override
  String get textStyleTitle => 'Título';

  @override
  String get textStyleHeading => 'Encabezado';

  @override
  String get textStyleBody => 'Texto normal';

  @override
  String get textColour => 'Color del texto';

  @override
  String get defaultColour => 'Predeterminado';

  @override
  String get removeAttachmentTitle => '¿Quitar el adjunto?';

  @override
  String get removeAttachmentMessage => 'Este adjunto se quitará de la nota.';

  @override
  String get sketchAttachment => 'Dibujo adjunto';

  @override
  String get imageAttachment => 'Imagen adjunta';

  @override
  String get longPressToRemove => 'Mantén pulsado para quitar';

  @override
  String get startSomethingNew => 'Empieza algo nuevo';

  @override
  String get remindMe => 'Recuérdamelo';

  @override
  String get laterToday => 'Hoy más tarde';

  @override
  String get tomorrowMorning => 'Mañana por la mañana';

  @override
  String get nextWeek => 'La próxima semana';

  @override
  String get pickDateTime => 'Elegir fecha y hora';

  @override
  String get removeReminder => 'Quitar recordatorio';

  @override
  String get noFolder => 'Sin carpeta';

  @override
  String get noFoldersHint =>
      'Aún no hay carpetas: crea una desde la pestaña Carpetas.';

  @override
  String get sortNotesBy => 'Ordenar notas por';

  @override
  String get sortUpdated => 'Última edición';

  @override
  String get sortCreated => 'Fecha de creación';

  @override
  String get sortTitle => 'Título A–Z';

  @override
  String get sortColour => 'Color';

  @override
  String get startDrawing => 'Empezar a dibujar';

  @override
  String get useThisPage => 'Usar esta página';

  @override
  String get pageBackground => 'Fondo de página';

  @override
  String get eraser => 'Goma';

  @override
  String get inkColour => 'Color de tinta';

  @override
  String strokeWidth(String width) {
    return '$width px';
  }

  @override
  String get choosePage => 'Elige una página';

  @override
  String get portrait => 'Vertical';

  @override
  String get landscape => 'Horizontal';

  @override
  String get clearToRotate => 'Borra el lienzo para girar la página';

  @override
  String backgroundPageLabel(String name) {
    return 'Página $name';
  }

  @override
  String get emptyTrash => 'Vaciar papelera';

  @override
  String get emptyTrashTitle => '¿Vaciar la papelera?';

  @override
  String get emptyTrashMessage =>
      'Todas las notas de la papelera y sus adjuntos se eliminarán para siempre.';

  @override
  String get emptyAction => 'Vaciar';

  @override
  String get noteRestored => 'Nota restaurada';

  @override
  String get deleteForever => 'Eliminar para siempre';

  @override
  String get trashEmptyTitle => 'La papelera está vacía';

  @override
  String get trashEmptyMessage =>
      'Las notas que elimines llegan aquí para que puedas restaurarlas.';

  @override
  String get searchHint => 'Buscar notas, listas, títulos…';

  @override
  String get findAnythingTitle => 'Encuentra lo que sea';

  @override
  String get findAnythingMessage =>
      'La búsqueda incluye títulos y texto. Las notas bloqueadas solo coinciden por título.';

  @override
  String get nothingFound => 'Sin resultados';

  @override
  String noMatches(String query) {
    return 'Ninguna nota coincide con «$query».';
  }

  @override
  String resultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count resultados',
      one: '1 resultado',
    );
    return '$_temp0';
  }

  @override
  String get lockedTitleOnly =>
      'Las notas bloqueadas solo coinciden por título.';

  @override
  String get enterPin => 'Introduce tu PIN';

  @override
  String get confirmPin => 'Confirma tu PIN';

  @override
  String get createPin => 'Crea un PIN de 4 dígitos';

  @override
  String get chooseNewPin => 'Elige un PIN nuevo';

  @override
  String get notesProtected => 'Tus notas están protegidas';

  @override
  String get typeItAgain => 'Escríbelo otra vez para confirmar';

  @override
  String get pinUsage => 'Se usa para notas y carpetas bloqueadas';

  @override
  String get wrongPin => 'PIN incorrecto. Inténtalo de nuevo.';

  @override
  String get pinMismatch => 'Los PIN no coinciden. Empieza de nuevo.';

  @override
  String pinDigitsEntered(String filled, String total) {
    return '$filled de $total dígitos introducidos';
  }

  @override
  String get unlockWithBiometrics => 'Desbloquear con biometría';

  @override
  String get biometricReason => 'Desbloquea tus notas de Inkleaf';

  @override
  String get appearance => 'Apariencia';

  @override
  String get language => 'Idioma';

  @override
  String get systemDefault => 'Idioma del sistema';

  @override
  String get themeAuto => 'Auto';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Oscuro';

  @override
  String accentLabel(String name) {
    return 'Acento $name';
  }

  @override
  String get gridLayout => 'Vista en cuadrícula';

  @override
  String get gridLayoutSubtitle => 'Tarjetas en mosaico en lugar de una lista';

  @override
  String get privacy => 'Privacidad';

  @override
  String get setUpPin => 'Configurar PIN';

  @override
  String get changePin => 'Cambiar PIN';

  @override
  String get pinSubtitle => 'Protege notas y carpetas bloqueadas';

  @override
  String get biometricsSubtitle => 'Huella o rostro, con el PIN como respaldo';

  @override
  String get biometricsUnavailable => 'No disponible en este dispositivo';

  @override
  String get lockOnStart => 'Bloquear al abrir';

  @override
  String get lockOnStartSubtitle => 'Pide tu PIN cada vez que se abre Inkleaf';

  @override
  String get backup => 'Copia de seguridad';

  @override
  String get exportBackup => 'Exportar copia';

  @override
  String get exportBackupSubtitle => 'Guarda notas y carpetas en un archivo';

  @override
  String get importBackup => 'Importar copia';

  @override
  String get importBackupSubtitle => 'Restaura desde una copia de Inkleaf';

  @override
  String get backupShareSubject => 'Copia de seguridad de Inkleaf';

  @override
  String get backupShareText =>
      'Copia de seguridad de Inkleaf: guarda este archivo en un lugar seguro.';

  @override
  String backupFailed(String error) {
    return 'Error al crear la copia: $error';
  }

  @override
  String get importFailed =>
      'Error al importar. Elige un archivo de copia de Inkleaf.';

  @override
  String importedNotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notas importadas',
      one: '1 nota importada',
    );
    return '$_temp0';
  }

  @override
  String get pinSaved => 'PIN guardado';

  @override
  String get about => 'Acerca de';

  @override
  String versionInfo(String version) {
    return 'Versión $version · Tus notas se quedan en este dispositivo';
  }

  @override
  String get checkForUpdates => 'Buscar actualizaciones';

  @override
  String get latestVersion => 'Tienes la última versión';

  @override
  String get updateCheckFailed =>
      'No se pudo buscar actualizaciones. Inténtalo más tarde.';

  @override
  String get updateDownloading => 'Descargando actualización…';

  @override
  String get updateReady => 'Hay una nueva versión de Inkleaf lista';

  @override
  String get restart => 'Reiniciar';

  @override
  String get updateAvailable => 'Actualización disponible';

  @override
  String updateOnStore(String version) {
    return 'Inkleaf $version está en la App Store.';
  }

  @override
  String get whatsNew => 'Novedades';

  @override
  String get stickyBoard => 'Tablero de notas';

  @override
  String get newSticky => 'Nueva nota adhesiva';

  @override
  String get stickyEmptyTitle => 'Aún no hay nada pegado';

  @override
  String get stickyEmptyMessage =>
      'Añade una nota adhesiva aquí o elige «Añadir al tablero de notas adhesivas» en el menú de cualquier nota.';

  @override
  String stickySemantics(String title) {
    return 'Nota adhesiva: $title';
  }

  @override
  String get stickyHint =>
      'Arrastra para mover. Mantén pulsado para ver opciones.';

  @override
  String get emptyNote => 'Nota vacía';

  @override
  String get reminderChannelName => 'Recordatorios de notas';

  @override
  String get reminderChannelDescription =>
      'Recordatorios que pones en notas y listas';

  @override
  String get reminderFallbackTitle => 'Recordatorio de Inkleaf';

  @override
  String get reminderLockedBody => 'Tienes una nota bloqueada esperándote.';

  @override
  String get reminderEmptyBody => 'Toca para abrir tu nota';

  @override
  String get tagline => 'Notas que crecen contigo';

  @override
  String get getStarted => 'Empezar';

  @override
  String pageOf(String current, String total) {
    return 'Página $current de $total';
  }

  @override
  String get onbCaptureEyebrow => 'Captura';

  @override
  String get onbCaptureTitle => 'Cada idea,\nbien guardada';

  @override
  String get onbCaptureBody =>
      'Escribe notas con formato, marca listas y dibuja en páginas como de papel. Todo se guarda al momento.';

  @override
  String get onbOrganiseEyebrow => 'Organiza';

  @override
  String get onbOrganiseTitle => 'Un lugar\npara todo';

  @override
  String get onbOrganiseBody =>
      'Ordena las notas en carpetas, dales color y fija lo importante en tu tablero.';

  @override
  String get onbRemindEyebrow => 'Recuerda';

  @override
  String get onbRemindTitle => 'Que no se te\nescape nada';

  @override
  String get onbRemindBody =>
      'Añade un recordatorio a cualquier nota y mira tus días de un vistazo en el calendario.';

  @override
  String get onbPrivateEyebrow => 'Privado';

  @override
  String get onbPrivateTitle => 'Tuyo y\nsolo tuyo';

  @override
  String get onbPrivateBody =>
      'Bloquea Inkleaf con un PIN o tu huella. Tus notas se quedan en este dispositivo.';

  @override
  String get sampleGroceries => 'Compras';

  @override
  String get sampleMorningPages => 'Diario';

  @override
  String get sampleCallBakery => 'Llamar a la\npanadería';

  @override
  String get sampleBigIdea => 'Gran idea\npara mayo';

  @override
  String get sampleWork => 'Trabajo';

  @override
  String get sampleIdeas => 'Ideas';

  @override
  String get sampleTravel => 'Viajes';

  @override
  String get sampleCallMom => 'Llamar a mamá';

  @override
  String get onDevice => 'En el dispositivo';

  @override
  String get colorPaper => 'Papel';

  @override
  String get colorSage => 'Salvia';

  @override
  String get colorPeach => 'Melocotón';

  @override
  String get colorLavender => 'Lavanda';

  @override
  String get colorSky => 'Cielo';

  @override
  String get colorButter => 'Mantequilla';

  @override
  String get colorRose => 'Rosa';

  @override
  String get colorMint => 'Menta';

  @override
  String get colorSand => 'Arena';

  @override
  String get colorLagoon => 'Laguna';

  @override
  String get colorEmber => 'Brasa';

  @override
  String get colorPlum => 'Ciruela';

  @override
  String get colorFern => 'Helecho';

  @override
  String get colorHarbor => 'Puerto';

  @override
  String get colorGold => 'Oro';

  @override
  String get colorIndigo => 'Índigo';

  @override
  String get colorBlue => 'Azul';

  @override
  String get colorViolet => 'Violeta';

  @override
  String get colorCyan => 'Cian';

  @override
  String get colorEmerald => 'Esmeralda';

  @override
  String get tplCategorySimple => 'Básicas';

  @override
  String get tplCategoryPlanner => 'Agenda';

  @override
  String get tplCategoryCreative => 'Creativas';

  @override
  String get tplCategoryStudy => 'Estudio';

  @override
  String get tplCategoryWork => 'Trabajo';

  @override
  String get tplBlank => 'En blanco';

  @override
  String get tplLined => 'Rayada';

  @override
  String get tplGrid => 'Cuadrícula';

  @override
  String get tplDots => 'Puntos';

  @override
  String get tplGraph => 'Milimetrada';

  @override
  String get tplIsometric => 'Isométrica';

  @override
  String get tplTodo => 'Pendientes';

  @override
  String get tplDaily => 'Diaria';

  @override
  String get tplWeekly => 'Semanal';

  @override
  String get tplMonthly => 'Mensual';

  @override
  String get tplHabits => 'Hábitos';

  @override
  String get tplGoals => 'Objetivos';

  @override
  String get tplStoryboard => 'Guion gráfico';

  @override
  String get tplComic => 'Cómic';

  @override
  String get tplMoodboard => 'Tablero de inspiración';

  @override
  String get tplRadarWeb => 'Telaraña';

  @override
  String get tplMandala => 'Mandala';

  @override
  String get tplPerspective => 'Perspectiva';

  @override
  String get tplCornell => 'Notas Cornell';

  @override
  String get tplHandwriting => 'Caligrafía';

  @override
  String get tplAxes => 'Ejes';

  @override
  String get tplMindMap => 'Mapa mental';

  @override
  String get tplMusicStaff => 'Pentagrama';

  @override
  String get tplVocabulary => 'Vocabulario';

  @override
  String get tplMeeting => 'Reunión';

  @override
  String get tplKanban => 'Kanban';

  @override
  String get tplPriorityMatrix => 'Matriz de prioridades';

  @override
  String get tplSwot => 'DAFO';

  @override
  String get tplTimeline => 'Cronología';

  @override
  String get tplWireframe => 'Wireframe';

  @override
  String get pgTodo => 'PENDIENTE';

  @override
  String get pgToday => 'HOY';

  @override
  String get pgNotes => 'NOTAS';

  @override
  String get pgMonth => 'MES';

  @override
  String get pgHabits => 'HÁBITOS';

  @override
  String get pgTopic => 'TEMA';

  @override
  String get pgCues => 'CLAVES';

  @override
  String get pgSummary => 'RESUMEN';

  @override
  String get pgWord => 'PALABRA';

  @override
  String get pgMeaning => 'SIGNIFICADO';

  @override
  String get pgDate => 'FECHA';

  @override
  String get pgAttendees => 'ASISTENTES';

  @override
  String get pgAgenda => 'ORDEN DEL DÍA';

  @override
  String get pgActionItems => 'TAREAS';

  @override
  String get pgDoing => 'EN CURSO';

  @override
  String get pgDone => 'HECHO';

  @override
  String get pgDoNow => 'HACER YA';

  @override
  String get pgPlan => 'PLANIFICAR';

  @override
  String get pgDelegate => 'DELEGAR';

  @override
  String get pgDrop => 'DESCARTAR';

  @override
  String get pgUrgent => 'URGENTE';

  @override
  String get pgNotUrgent => 'NO URGENTE';

  @override
  String get pgImportant => 'IMPORTANTE';

  @override
  String get pgNotImportant => 'NO IMPORTANTE';

  @override
  String get pgStrengths => 'Fortalezas';

  @override
  String get pgWeaknesses => 'Debilidades';

  @override
  String get pgOpportunities => 'Oportunidades';

  @override
  String get pgThreats => 'Amenazas';

  @override
  String pgWeek(String number) {
    return 'S$number';
  }

  @override
  String get account => 'Cuenta';

  @override
  String get accountTitle => 'Tu cuenta';

  @override
  String get accountOptional =>
      'Opcional: Inkleaf funciona por completo sin iniciar sesión.';

  @override
  String get continueWithGoogle => 'Continuar con Google';

  @override
  String get signOut => 'Cerrar sesión';

  @override
  String get signOutTitle => '¿Cerrar sesión?';

  @override
  String get signOutMessage => 'Tus notas se quedan en este dispositivo.';

  @override
  String get signedOutSnack => 'Sesión cerrada';

  @override
  String signedInAs(String name) {
    return 'Sesión iniciada como $name';
  }

  @override
  String get signedInWithGoogle => 'Cuenta de Google';

  @override
  String get signInFailed => 'No se pudo iniciar sesión. Inténtalo de nuevo.';

  @override
  String get signInNetworkError =>
      'Sin conexión. Revisa tu internet e inténtalo de nuevo.';

  @override
  String get tabToday => 'Hoy';

  @override
  String get dailyBrief => 'Resumen del día';

  @override
  String get todosHeading => 'Pendientes';

  @override
  String get upNext => 'A continuación';

  @override
  String get ringDone => 'hecho';

  @override
  String briefStartWith(String task) {
    return 'Empieza por «$task».';
  }

  @override
  String inMinutes(int count) {
    return 'en $count min';
  }

  @override
  String inHours(int count) {
    return 'en $count h';
  }

  @override
  String greetingWithName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String get profile => 'Perfil';

  @override
  String tasksProgress(int done, int total) {
    return '$done de $total pendientes hechos';
  }

  @override
  String get tabTasks => 'Tareas';

  @override
  String get tabPlan => 'Plan';

  @override
  String get quickTask => 'Tarea';

  @override
  String get quickVoice => 'Voz';

  @override
  String get seeAll => 'Ver todo';

  @override
  String get filterUpcoming => 'Próximas';

  @override
  String get filterDone => 'Hechas';

  @override
  String get groupOverdue => 'Vencidas';

  @override
  String get groupTomorrow => 'Mañana';

  @override
  String get groupLater => 'Más adelante';

  @override
  String get groupNoDate => 'Sin fecha';

  @override
  String get tasksEmptyTitle => 'Nada pendiente';

  @override
  String get tasksEmptyMessage =>
      'Aquí aparecen los elementos de tus listas. Toca + para crear una.';

  @override
  String get voiceNoteTitle => 'Nota de voz';

  @override
  String get planDay => 'Día';

  @override
  String get planWeek => 'Semana';

  @override
  String get planMonth => 'Mes';

  @override
  String unscheduledCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tareas sin programar',
      one: '1 tarea sin programar',
    );
    return '$_temp0';
  }

  @override
  String get unscheduledHint =>
      'Ponle un recordatorio a su lista para verla aquí';

  @override
  String get viewTasks => 'Ver';

  @override
  String get newPlan => 'Nuevo plan';

  @override
  String get planDayEmpty =>
      'Nada planeado. Toca la línea de tiempo para añadir algo.';

  @override
  String get focusTitle => 'Enfoque';

  @override
  String get focusModeFocus => 'Enfoque';

  @override
  String get focusModeShort => 'Corto';

  @override
  String get focusModeLong => 'Largo';

  @override
  String focusSession(int current, int total) {
    return 'Sesión $current de $total';
  }

  @override
  String get focusNoTask => 'Sin tarea';

  @override
  String get focusPickTask => 'Elige una tarea';

  @override
  String get focusStart => 'Empezar';

  @override
  String get focusPause => 'Pausar';

  @override
  String get focusRestart => 'Reiniciar';

  @override
  String get focusSkip => 'Saltar al siguiente';

  @override
  String get focusSettings => 'Ajustes del temporizador';

  @override
  String focusMinutes(int count) {
    return '$count min';
  }

  @override
  String get focusAlert => 'Avisar al terminar';

  @override
  String get focusAlertHint => 'Una notificación cuando acabe el tiempo';

  @override
  String get focusAutoStart => 'Iniciar el siguiente';

  @override
  String get focusAutoStartHint => 'Descansos y sesiones seguidos';

  @override
  String get focusDoneFocus => 'Buen trabajo. Toca descansar.';

  @override
  String get focusDoneBreak => 'Fin del descanso. A seguir.';

  @override
  String get focusLengths => 'Duración de las sesiones';

  @override
  String get focusOpen => 'Temporizador de enfoque';
}
