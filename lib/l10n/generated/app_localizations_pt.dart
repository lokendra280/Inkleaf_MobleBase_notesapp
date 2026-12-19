// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get cancel => 'Cancelar';

  @override
  String get delete => 'Excluir';

  @override
  String get save => 'Salvar';

  @override
  String get create => 'Criar';

  @override
  String get remove => 'Remover';

  @override
  String get done => 'Concluído';

  @override
  String get skip => 'Pular';

  @override
  String get later => 'Depois';

  @override
  String get update => 'Atualizar';

  @override
  String get restore => 'Restaurar';

  @override
  String get share => 'Compartilhar';

  @override
  String get undo => 'Desfazer';

  @override
  String get redo => 'Refazer';

  @override
  String get clear => 'Limpar';

  @override
  String get close => 'Fechar';

  @override
  String get next => 'Próximo';

  @override
  String get view => 'Ver';

  @override
  String get search => 'Buscar';

  @override
  String get untitledNote => 'Nota sem título';

  @override
  String get locked => 'Bloqueada';

  @override
  String get lockedState => 'bloqueada';

  @override
  String get reminder => 'Lembrete';

  @override
  String get note => 'Nota';

  @override
  String get checklist => 'Lista';

  @override
  String get sketch => 'Desenho';

  @override
  String get trash => 'Lixeira';

  @override
  String colourNumber(String number) {
    return 'Cor $number';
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
      other: '$count pastas',
      one: '1 pasta',
    );
    return '$_temp0';
  }

  @override
  String sectionWithCount(String count, String label) {
    return '$label · $count';
  }

  @override
  String get yesterday => 'Ontem';

  @override
  String get today => 'Hoje';

  @override
  String todayAt(String time) {
    return 'Hoje · $time';
  }

  @override
  String tomorrowAt(String time) {
    return 'Amanhã · $time';
  }

  @override
  String dateAt(String date, String time) {
    return '$date · $time';
  }

  @override
  String get greetingLate => 'Acordado até tarde';

  @override
  String get greetingMorning => 'Bom dia';

  @override
  String get greetingAfternoon => 'Boa tarde';

  @override
  String get greetingEvening => 'Boa noite';

  @override
  String get tabNotes => 'Notas';

  @override
  String get tabCalendar => 'Calendário';

  @override
  String get tabFolders => 'Pastas';

  @override
  String get tabSettings => 'Ajustes';

  @override
  String get write => 'Escrever';

  @override
  String get notesErrorTitle => 'Não foi possível abrir suas notas';

  @override
  String get notesErrorMessage => 'Puxe para baixo para tentar de novo.';

  @override
  String get homeEmptyTitle => 'Uma página em branco';

  @override
  String get homeEmptyMessage =>
      'Toque em Escrever para criar uma nota, uma lista ou um desenho rápido.';

  @override
  String get folderFilterEmptyTitle => 'Nada aqui ainda';

  @override
  String get folderFilterEmptyMessage =>
      'As notas que você mover para esta pasta aparecerão aqui.';

  @override
  String get pinned => 'Fixadas';

  @override
  String get allNotes => 'Todas as notas';

  @override
  String get everythingElse => 'Todo o resto';

  @override
  String get all => 'Todas';

  @override
  String get showAsList => 'Ver como lista';

  @override
  String get showAsGrid => 'Ver como grade';

  @override
  String sortTooltip(String label) {
    return 'Ordenar · $label';
  }

  @override
  String dueToday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count para hoje',
      one: '1 para hoje',
    );
    return '$_temp0';
  }

  @override
  String get plan => 'Planejar';

  @override
  String get calendarEmptyTitle => 'Um dia tranquilo';

  @override
  String get calendarEmptyMessage =>
      'Nenhuma nota ou lembrete ainda. Toque em Planejar para adicionar.';

  @override
  String get previousMonth => 'Mês anterior';

  @override
  String get nextMonth => 'Próximo mês';

  @override
  String itemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String get written => 'Escrita';

  @override
  String get newFolder => 'Nova pasta';

  @override
  String get editFolder => 'Editar pasta';

  @override
  String get folderNameHint => 'Nome da pasta';

  @override
  String get newSubfolder => 'Nova subpasta';

  @override
  String get folderOptions => 'Opções da pasta';

  @override
  String get newNoteHere => 'Nova nota aqui';

  @override
  String get unfiled => 'Sem pasta';

  @override
  String get yourFolders => 'Suas pastas';

  @override
  String get noFoldersTitle => 'Nenhuma pasta ainda';

  @override
  String get noFoldersMessage =>
      'Pastas guardam notas e outras pastas. Bloqueie uma para ocultar tudo o que há dentro.';

  @override
  String folderEmptyMessage(String name) {
    return 'Nada em $name ainda.\nToque na caneta para escrever a primeira nota.';
  }

  @override
  String get unfiledEmptyTitle => 'Tudo organizado';

  @override
  String get unfiledEmptyMessage => 'Todas as notas estão em uma pasta.';

  @override
  String get renameAndColour => 'Renomear e cor';

  @override
  String get lockFolder => 'Bloquear pasta';

  @override
  String get unlockFolder => 'Desbloquear pasta';

  @override
  String get lockFolderDetail => 'Oculta tudo o que há dentro';

  @override
  String get deleteFolder => 'Excluir pasta';

  @override
  String deleteFolderTitle(String name) {
    return 'Excluir “$name”?';
  }

  @override
  String get deleteFolderMessage =>
      'A pasta será removida. As notas e subpastas dela são mantidas e sobem um nível.';

  @override
  String get newNote => 'Nova nota';

  @override
  String editedAt(String date) {
    return 'Editada $date';
  }

  @override
  String get titleHint => 'Título';

  @override
  String get startWriting => 'Comece a escrever…';

  @override
  String get noteLockedSnack => 'Nota bloqueada';

  @override
  String get noteUnlockedSnack => 'Nota desbloqueada';

  @override
  String get nothingToShare => 'Nada para compartilhar ainda';

  @override
  String couldNotSave(String error) {
    return 'Não foi possível salvar: $error';
  }

  @override
  String get pin => 'Fixar';

  @override
  String get unpin => 'Desafixar';

  @override
  String get pinToTop => 'Fixar no topo';

  @override
  String get noteColour => 'Cor da nota';

  @override
  String get moreOptions => 'Mais opções';

  @override
  String get lockNote => 'Bloquear nota';

  @override
  String get unlockNote => 'Desbloquear nota';

  @override
  String get moveToFolder => 'Mover para pasta';

  @override
  String get addPhoto => 'Adicionar foto';

  @override
  String get takePhoto => 'Tirar foto';

  @override
  String get addSketch => 'Adicionar desenho';

  @override
  String get attachAudio => 'Anexar áudio';

  @override
  String get attachFile => 'Anexar arquivo';

  @override
  String get exportPdf => 'Exportar como PDF';

  @override
  String get moveToTrash => 'Mover para a lixeira';

  @override
  String get movedToTrash => 'Movida para a lixeira';

  @override
  String get addToStickyBoard => 'Adicionar ao mural';

  @override
  String get removeFromStickyBoard => 'Remover do mural';

  @override
  String get addedToStickyBoard => 'Adicionada ao mural';

  @override
  String get hasReminder => 'com lembrete';

  @override
  String moreItems(String count) {
    return '+$count mais';
  }

  @override
  String percentDone(String percent) {
    return '$percent% concluído';
  }

  @override
  String checklistProgress(String done, String total) {
    return '$done de $total';
  }

  @override
  String get addItem => 'Adicionar item';

  @override
  String completedCount(String count) {
    return 'Concluídos · $count';
  }

  @override
  String get listItemHint => 'Item da lista';

  @override
  String get removeItem => 'Remover item';

  @override
  String get bold => 'Negrito';

  @override
  String get italic => 'Itálico';

  @override
  String get underline => 'Sublinhado';

  @override
  String get bulletedList => 'Lista com marcadores';

  @override
  String get textSize => 'Tamanho do texto';

  @override
  String get textStyleTitle => 'Título';

  @override
  String get textStyleHeading => 'Subtítulo';

  @override
  String get textStyleBody => 'Texto normal';

  @override
  String get textColour => 'Cor do texto';

  @override
  String get defaultColour => 'Padrão';

  @override
  String get removeAttachmentTitle => 'Remover anexo?';

  @override
  String get removeAttachmentMessage => 'Este anexo será removido da nota.';

  @override
  String get sketchAttachment => 'Desenho anexado';

  @override
  String get imageAttachment => 'Imagem anexada';

  @override
  String get longPressToRemove => 'Toque e segure para remover';

  @override
  String get startSomethingNew => 'Comece algo novo';

  @override
  String get remindMe => 'Lembrar-me';

  @override
  String get laterToday => 'Mais tarde hoje';

  @override
  String get tomorrowMorning => 'Amanhã de manhã';

  @override
  String get nextWeek => 'Próxima semana';

  @override
  String get pickDateTime => 'Escolher data e hora';

  @override
  String get removeReminder => 'Remover lembrete';

  @override
  String get noFolder => 'Sem pasta';

  @override
  String get noFoldersHint => 'Nenhuma pasta ainda — crie uma na aba Pastas.';

  @override
  String get sortNotesBy => 'Ordenar notas por';

  @override
  String get sortUpdated => 'Última edição';

  @override
  String get sortCreated => 'Data de criação';

  @override
  String get sortTitle => 'Título A–Z';

  @override
  String get sortColour => 'Cor';

  @override
  String get startDrawing => 'Começar a desenhar';

  @override
  String get useThisPage => 'Usar esta página';

  @override
  String get pageBackground => 'Fundo da página';

  @override
  String get eraser => 'Borracha';

  @override
  String get inkColour => 'Cor da tinta';

  @override
  String strokeWidth(String width) {
    return '$width px';
  }

  @override
  String get choosePage => 'Escolha uma página';

  @override
  String get portrait => 'Retrato';

  @override
  String get landscape => 'Paisagem';

  @override
  String get clearToRotate => 'Limpe a tela para girar a página';

  @override
  String backgroundPageLabel(String name) {
    return 'Página $name';
  }

  @override
  String get emptyTrash => 'Esvaziar lixeira';

  @override
  String get emptyTrashTitle => 'Esvaziar a lixeira?';

  @override
  String get emptyTrashMessage =>
      'Todas as notas da lixeira e seus anexos serão excluídos para sempre.';

  @override
  String get emptyAction => 'Esvaziar';

  @override
  String get noteRestored => 'Nota restaurada';

  @override
  String get deleteForever => 'Excluir para sempre';

  @override
  String get trashEmptyTitle => 'A lixeira está vazia';

  @override
  String get trashEmptyMessage =>
      'As notas que você exclui vêm para cá, para que possa restaurá-las.';

  @override
  String get searchHint => 'Buscar notas, listas, títulos…';

  @override
  String get findAnythingTitle => 'Encontre qualquer coisa';

  @override
  String get findAnythingMessage =>
      'A busca inclui títulos e texto. Notas bloqueadas só aparecem pelo título.';

  @override
  String get nothingFound => 'Nada encontrado';

  @override
  String noMatches(String query) {
    return 'Nenhuma nota corresponde a “$query”.';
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
  String get lockedTitleOnly => 'Notas bloqueadas só aparecem pelo título.';

  @override
  String get enterPin => 'Digite seu PIN';

  @override
  String get confirmPin => 'Confirme seu PIN';

  @override
  String get createPin => 'Crie um PIN de 4 dígitos';

  @override
  String get chooseNewPin => 'Escolha um novo PIN';

  @override
  String get notesProtected => 'Suas notas estão protegidas';

  @override
  String get typeItAgain => 'Digite mais uma vez para confirmar';

  @override
  String get pinUsage => 'Usado para notas e pastas bloqueadas';

  @override
  String get wrongPin => 'PIN incorreto. Tente de novo.';

  @override
  String get pinMismatch => 'Os PINs não coincidem. Comece de novo.';

  @override
  String pinDigitsEntered(String filled, String total) {
    return '$filled de $total dígitos digitados';
  }

  @override
  String get unlockWithBiometrics => 'Desbloquear com biometria';

  @override
  String get biometricReason => 'Desbloqueie suas notas do Inkleaf';

  @override
  String get appearance => 'Aparência';

  @override
  String get language => 'Idioma';

  @override
  String get systemDefault => 'Idioma do sistema';

  @override
  String get themeAuto => 'Auto';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Escuro';

  @override
  String accentLabel(String name) {
    return 'Destaque $name';
  }

  @override
  String get gridLayout => 'Visualização em grade';

  @override
  String get gridLayoutSubtitle => 'Cartões em mosaico em vez de lista';

  @override
  String get privacy => 'Privacidade';

  @override
  String get setUpPin => 'Configurar PIN';

  @override
  String get changePin => 'Alterar PIN';

  @override
  String get pinSubtitle => 'Protege notas e pastas bloqueadas';

  @override
  String get biometricsSubtitle => 'Digital ou rosto, com o PIN como reserva';

  @override
  String get biometricsUnavailable => 'Indisponível neste dispositivo';

  @override
  String get lockOnStart => 'Bloquear ao abrir';

  @override
  String get lockOnStartSubtitle => 'Pede seu PIN sempre que o Inkleaf abrir';

  @override
  String get backup => 'Backup';

  @override
  String get exportBackup => 'Exportar backup';

  @override
  String get exportBackupSubtitle => 'Salva notas e pastas em um arquivo';

  @override
  String get importBackup => 'Importar backup';

  @override
  String get importBackupSubtitle =>
      'Restaura a partir de um backup do Inkleaf';

  @override
  String get backupShareSubject => 'Backup do Inkleaf';

  @override
  String get backupShareText =>
      'Backup do Inkleaf — guarde este arquivo em um lugar seguro.';

  @override
  String backupFailed(String error) {
    return 'Falha no backup: $error';
  }

  @override
  String get importFailed =>
      'Falha na importação. Escolha um arquivo de backup do Inkleaf.';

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
  String get pinSaved => 'PIN salvo';

  @override
  String get about => 'Sobre';

  @override
  String versionInfo(String version) {
    return 'Versão $version · Suas notas ficam neste dispositivo';
  }

  @override
  String get checkForUpdates => 'Verificar atualizações';

  @override
  String get latestVersion => 'Você está na versão mais recente';

  @override
  String get updateCheckFailed =>
      'Não foi possível verificar atualizações. Tente mais tarde.';

  @override
  String get updateDownloading => 'Baixando atualização…';

  @override
  String get updateReady => 'Uma nova versão do Inkleaf está pronta';

  @override
  String get restart => 'Reiniciar';

  @override
  String get updateAvailable => 'Atualização disponível';

  @override
  String updateOnStore(String version) {
    return 'O Inkleaf $version está na App Store.';
  }

  @override
  String get whatsNew => 'Novidades';

  @override
  String get stickyBoard => 'Mural';

  @override
  String get newSticky => 'Novo adesivo';

  @override
  String get stickyEmptyTitle => 'Nada colado ainda';

  @override
  String get stickyEmptyMessage =>
      'Adicione um adesivo aqui ou escolha “Adicionar ao mural” no menu de qualquer nota.';

  @override
  String stickySemantics(String title) {
    return 'Adesivo: $title';
  }

  @override
  String get stickyHint =>
      'Arraste para mover. Toque e segure para ver opções.';

  @override
  String get emptyNote => 'Nota vazia';

  @override
  String get reminderChannelName => 'Lembretes de notas';

  @override
  String get reminderChannelDescription =>
      'Lembretes que você define em notas e listas';

  @override
  String get reminderFallbackTitle => 'Lembrete do Inkleaf';

  @override
  String get reminderLockedBody => 'Você tem uma nota bloqueada esperando.';

  @override
  String get reminderEmptyBody => 'Toque para abrir sua nota';

  @override
  String get tagline => 'Notas que crescem com você';

  @override
  String get getStarted => 'Começar';

  @override
  String pageOf(String current, String total) {
    return 'Página $current de $total';
  }

  @override
  String get onbCaptureEyebrow => 'Capture';

  @override
  String get onbCaptureTitle => 'Cada ideia,\nbem guardada';

  @override
  String get onbCaptureBody =>
      'Escreva notas formatadas, marque listas e desenhe em páginas que parecem papel. Tudo é salvo enquanto você escreve.';

  @override
  String get onbOrganiseEyebrow => 'Organize';

  @override
  String get onbOrganiseTitle => 'Um lugar\npara tudo';

  @override
  String get onbOrganiseBody =>
      'Separe as notas em pastas, dê cores a elas e fixe o que importa no seu mural.';

  @override
  String get onbRemindEyebrow => 'Lembre';

  @override
  String get onbRemindTitle => 'Não perca\nnenhum momento';

  @override
  String get onbRemindBody =>
      'Adicione um lembrete a qualquer nota e veja seus dias rapidinho no calendário.';

  @override
  String get onbPrivateEyebrow => 'Privado';

  @override
  String get onbPrivateTitle => 'Seu, e\nsó seu';

  @override
  String get onbPrivateBody =>
      'Bloqueie o Inkleaf com um PIN ou sua digital. Suas notas ficam neste dispositivo.';

  @override
  String get sampleGroceries => 'Mercado';

  @override
  String get sampleMorningPages => 'Diário';

  @override
  String get sampleCallBakery => 'Ligar para a\npadaria';

  @override
  String get sampleBigIdea => 'Grande ideia\npara maio';

  @override
  String get sampleWork => 'Trabalho';

  @override
  String get sampleIdeas => 'Ideias';

  @override
  String get sampleTravel => 'Viagens';

  @override
  String get sampleCallMom => 'Ligar para a mãe';

  @override
  String get onDevice => 'No aparelho';

  @override
  String get colorPaper => 'Papel';

  @override
  String get colorSage => 'Sálvia';

  @override
  String get colorPeach => 'Pêssego';

  @override
  String get colorLavender => 'Lavanda';

  @override
  String get colorSky => 'Céu';

  @override
  String get colorButter => 'Manteiga';

  @override
  String get colorRose => 'Rosa';

  @override
  String get colorMint => 'Menta';

  @override
  String get colorSand => 'Areia';

  @override
  String get colorLagoon => 'Lagoa';

  @override
  String get colorEmber => 'Brasa';

  @override
  String get colorPlum => 'Ameixa';

  @override
  String get colorFern => 'Samambaia';

  @override
  String get colorHarbor => 'Porto';

  @override
  String get colorGold => 'Ouro';

  @override
  String get colorIndigo => 'Índigo';

  @override
  String get colorBlue => 'Azul';

  @override
  String get colorViolet => 'Violeta';

  @override
  String get colorCyan => 'Ciano';

  @override
  String get colorEmerald => 'Esmeralda';

  @override
  String get tplCategorySimple => 'Básicas';

  @override
  String get tplCategoryPlanner => 'Agenda';

  @override
  String get tplCategoryCreative => 'Criativas';

  @override
  String get tplCategoryStudy => 'Estudo';

  @override
  String get tplCategoryWork => 'Trabalho';

  @override
  String get tplBlank => 'Em branco';

  @override
  String get tplLined => 'Pautada';

  @override
  String get tplGrid => 'Quadriculada';

  @override
  String get tplDots => 'Pontilhada';

  @override
  String get tplGraph => 'Milimetrada';

  @override
  String get tplIsometric => 'Isométrica';

  @override
  String get tplTodo => 'Tarefas';

  @override
  String get tplDaily => 'Diária';

  @override
  String get tplWeekly => 'Semanal';

  @override
  String get tplMonthly => 'Mensal';

  @override
  String get tplHabits => 'Hábitos';

  @override
  String get tplGoals => 'Metas';

  @override
  String get tplStoryboard => 'Storyboard';

  @override
  String get tplComic => 'Quadrinhos';

  @override
  String get tplMoodboard => 'Painel de inspiração';

  @override
  String get tplRadarWeb => 'Teia radar';

  @override
  String get tplMandala => 'Mandala';

  @override
  String get tplPerspective => 'Perspectiva';

  @override
  String get tplCornell => 'Notas Cornell';

  @override
  String get tplHandwriting => 'Caligrafia';

  @override
  String get tplAxes => 'Eixos';

  @override
  String get tplMindMap => 'Mapa mental';

  @override
  String get tplMusicStaff => 'Pauta musical';

  @override
  String get tplVocabulary => 'Vocabulário';

  @override
  String get tplMeeting => 'Reunião';

  @override
  String get tplKanban => 'Kanban';

  @override
  String get tplPriorityMatrix => 'Matriz de prioridades';

  @override
  String get tplSwot => 'FOFA';

  @override
  String get tplTimeline => 'Linha do tempo';

  @override
  String get tplWireframe => 'Wireframe';

  @override
  String get pgTodo => 'A FAZER';

  @override
  String get pgToday => 'HOJE';

  @override
  String get pgNotes => 'NOTAS';

  @override
  String get pgMonth => 'MÊS';

  @override
  String get pgHabits => 'HÁBITOS';

  @override
  String get pgTopic => 'TEMA';

  @override
  String get pgCues => 'PISTAS';

  @override
  String get pgSummary => 'RESUMO';

  @override
  String get pgWord => 'PALAVRA';

  @override
  String get pgMeaning => 'SIGNIFICADO';

  @override
  String get pgDate => 'DATA';

  @override
  String get pgAttendees => 'PARTICIPANTES';

  @override
  String get pgAgenda => 'PAUTA';

  @override
  String get pgActionItems => 'AÇÕES';

  @override
  String get pgDoing => 'FAZENDO';

  @override
  String get pgDone => 'FEITO';

  @override
  String get pgDoNow => 'FAZER JÁ';

  @override
  String get pgPlan => 'PLANEJAR';

  @override
  String get pgDelegate => 'DELEGAR';

  @override
  String get pgDrop => 'DESCARTAR';

  @override
  String get pgUrgent => 'URGENTE';

  @override
  String get pgNotUrgent => 'NÃO URGENTE';

  @override
  String get pgImportant => 'IMPORTANTE';

  @override
  String get pgNotImportant => 'NÃO IMPORTANTE';

  @override
  String get pgStrengths => 'Forças';

  @override
  String get pgWeaknesses => 'Fraquezas';

  @override
  String get pgOpportunities => 'Oportunidades';

  @override
  String get pgThreats => 'Ameaças';

  @override
  String pgWeek(String number) {
    return 'S$number';
  }

  @override
  String get account => 'Conta';

  @override
  String get accountTitle => 'Sua conta';

  @override
  String get accountOptional =>
      'Opcional — o Inkleaf funciona por completo sem login.';

  @override
  String get continueWithGoogle => 'Continuar com o Google';

  @override
  String get signOut => 'Sair';

  @override
  String get signOutTitle => 'Sair da conta?';

  @override
  String get signOutMessage => 'Suas notas ficam neste dispositivo.';

  @override
  String get signedOutSnack => 'Você saiu da conta';

  @override
  String signedInAs(String name) {
    return 'Conectado como $name';
  }

  @override
  String get signedInWithGoogle => 'Conta do Google';

  @override
  String get signInFailed => 'Não foi possível entrar. Tente de novo.';

  @override
  String get signInNetworkError =>
      'Sem conexão. Verifique sua internet e tente de novo.';

  @override
  String get tabToday => 'Hoje';

  @override
  String get dailyBrief => 'Resumo do dia';

  @override
  String get todosHeading => 'Tarefas';

  @override
  String get upNext => 'A seguir';

  @override
  String get ringDone => 'feito';

  @override
  String briefStartWith(String task) {
    return 'Comece por “$task”.';
  }

  @override
  String inMinutes(int count) {
    return 'em $count min';
  }

  @override
  String inHours(int count) {
    return 'em $count h';
  }

  @override
  String greetingWithName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String get profile => 'Perfil';

  @override
  String tasksProgress(int done, int total) {
    return '$done de $total tarefas feitas';
  }

  @override
  String get tabTasks => 'Tarefas';

  @override
  String get tabPlan => 'Plano';

  @override
  String get quickTask => 'Tarefa';

  @override
  String get quickVoice => 'Voz';

  @override
  String get seeAll => 'Ver tudo';

  @override
  String get filterUpcoming => 'Próximas';

  @override
  String get filterDone => 'Feitas';

  @override
  String get groupOverdue => 'Atrasadas';

  @override
  String get groupTomorrow => 'Amanhã';

  @override
  String get groupLater => 'Mais tarde';

  @override
  String get groupNoDate => 'Sem data';

  @override
  String get tasksEmptyTitle => 'Nada a fazer';

  @override
  String get tasksEmptyMessage =>
      'Os itens das suas listas aparecem aqui. Toque em + para criar uma.';

  @override
  String get voiceNoteTitle => 'Nota de voz';

  @override
  String get planDay => 'Dia';

  @override
  String get planWeek => 'Semana';

  @override
  String get planMonth => 'Mês';

  @override
  String unscheduledCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tarefas sem horário',
      one: '1 tarefa sem horário',
    );
    return '$_temp0';
  }

  @override
  String get unscheduledHint => 'Dê um lembrete à lista para vê-la aqui';

  @override
  String get viewTasks => 'Ver';

  @override
  String get newPlan => 'Novo plano';

  @override
  String get planDayEmpty =>
      'Nada planejado. Toque na linha do tempo para adicionar algo.';

  @override
  String get focusTitle => 'Foco';

  @override
  String get focusModeFocus => 'Foco';

  @override
  String get focusModeShort => 'Curta';

  @override
  String get focusModeLong => 'Longa';

  @override
  String focusSession(int current, int total) {
    return 'Sessão $current de $total';
  }

  @override
  String get focusNoTask => 'Sem tarefa';

  @override
  String get focusPickTask => 'Escolher tarefa';

  @override
  String get focusStart => 'Iniciar';

  @override
  String get focusPause => 'Pausar';

  @override
  String get focusRestart => 'Recomeçar';

  @override
  String get focusSkip => 'Pular para o próximo';

  @override
  String get focusSettings => 'Ajustes do timer';

  @override
  String focusMinutes(int count) {
    return '$count min';
  }

  @override
  String get focusAlert => 'Avisar ao terminar';

  @override
  String get focusAlertHint => 'Uma notificação quando o tempo acabar';

  @override
  String get focusAutoStart => 'Iniciar o próximo';

  @override
  String get focusAutoStartHint => 'Pausas e sessões em sequência';

  @override
  String get focusDoneFocus => 'Bom trabalho. Hora da pausa.';

  @override
  String get focusDoneBreak => 'Pausa encerrada. De volta ao foco.';

  @override
  String get focusLengths => 'Duração das sessões';

  @override
  String get focusOpen => 'Timer de foco';
}
