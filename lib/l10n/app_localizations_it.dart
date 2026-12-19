// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get cancel => 'Annulla';

  @override
  String get validate => 'Conferma';

  @override
  String get close => 'Chiudi';

  @override
  String get save => 'Salva';

  @override
  String get install => 'Installa';

  @override
  String get later => 'Più tardi';

  @override
  String get update => 'Aggiorna';

  @override
  String get searchHint => 'Cerca un\'applicazione o un comando...';

  @override
  String get noResults => 'Nessun risultato';

  @override
  String get settingsTooltip => 'Impostazioni (Ctrl+,)';

  @override
  String get addAppTooltip => 'Aggiungi un\'applicazione (Ctrl+O)';

  @override
  String get noCategory => 'Nessuna categoria';

  @override
  String indexingError(String error) {
    return 'Errore di indicizzazione: $error';
  }

  @override
  String get installedAppTitle => 'Applicazione già installata';

  @override
  String get searchPlaceholder => 'Cerca...';

  @override
  String get noAppFound => 'Nessuna applicazione trovata';

  @override
  String get lutrisGameTitle => 'Gioco tramite Lutris';

  @override
  String get lutrisSearchHint => 'Nome del gioco (catalogo Lutris online)...';

  @override
  String get typeToSearchLutris =>
      'Digita almeno 2 lettere per vedere i giochi';

  @override
  String get noLutrisGameFound => 'Nessun gioco trovato';

  @override
  String get categoryLabel => 'Categoria';

  @override
  String get categoryGames => 'Giochi';

  @override
  String get categoryUtility => 'Utilità';

  @override
  String get rawgSearching => 'Ricerca del genere (RAWG)...';

  @override
  String get rawgSuggestedGenre => 'Genere suggerito (RAWG)';

  @override
  String get rawgUnreachable => 'RAWG irraggiungibile o chiave non valida.';

  @override
  String get checkMyKey => 'Verifica la mia chiave';

  @override
  String get subcategoryLabel => 'Sottocategoria (opzionale)';

  @override
  String get createDesktopEntryLabel =>
      'Aggiungi al menu applicazioni (.desktop)';

  @override
  String get createBundleLabel => 'Crea un bundle esportabile (da condividere)';

  @override
  String get newYalinVersionTitle => 'Nuova versione di Yalın';

  @override
  String newYalinVersionBody(String version, String current) {
    return 'Yalın $version è disponibile (hai $current).\n\nScaricare e installare ora in un terminale?';
  }

  @override
  String get updatesAvailableTitle => 'Aggiornamenti disponibili';

  @override
  String updatesAvailableBody(String list) {
    return 'Aggiornamento disponibile per: $list.\n\nEseguire l\'aggiornamento ora in un terminale (ti verrà chiesta la password)?';
  }

  @override
  String get yalinUpdateOpened => 'Terminale aperto per l\'aggiornamento.';

  @override
  String get yalinUpdateNoPackageOrTerminal =>
      'Nessun pacchetto disponibile per la tua distribuzione, o nessun terminale grafico trovato.';

  @override
  String get settingsTitle => 'Impostazioni';

  @override
  String get autoCategorizationSection => 'CATEGORIZZAZIONE AUTOMATICA';

  @override
  String get rawgExplanation =>
      'Facoltativo — permette a Yalın di suggerire automaticamente categoria/genere tramite il database pubblico RAWG (videogiochi). Chiave gratuita su rawg.io/apidocs.\nYalın interroga RAWG online solo quando aggiungi un gioco, mai in background.';

  @override
  String get rawgApiKeyLabel => 'Chiave API RAWG';

  @override
  String get aboutSection => 'INFORMAZIONI';

  @override
  String yalinVersionLabel(String version) {
    return 'Yalın — versione $version';
  }

  @override
  String get aboutBody =>
      'Sviluppato da HARPUTOGLU David Yilmaz, con assistenza IA.\nLicenza GPLv3 — vedi il file LICENSE.\nContatto: kasparof57@gmail.com';

  @override
  String yalinUpToDate(String version) {
    return 'Yalın è aggiornato ($version).';
  }

  @override
  String get checkForUpdatesButton => 'Controlla aggiornamenti';

  @override
  String get addToYalinTitle => 'Aggiungi a Yalın';

  @override
  String get browseFileOption => 'Sfoglia un file';

  @override
  String get browseFileSubtitle => '.swf, .exe, .appimage, .sh...';

  @override
  String get installedAppOption => 'Applicazione già installata';

  @override
  String get installedAppSubtitle =>
      'Scegli tra le app rilevate su questo sistema';

  @override
  String get scummvmGameOption => 'Gioco ScummVM';

  @override
  String get scummvmGameSubtitle =>
      'Cartella di un classico gioco point-and-click';

  @override
  String get lutrisGameOption => 'Gioco tramite Lutris';

  @override
  String get lutrisGameSubtitle =>
      'Catalogo comunitario Lutris (installazione delegata a Lutris)';

  @override
  String alreadyAddedMessage(String name) {
    return '$name è già nella tua libreria.';
  }

  @override
  String addedSearchToLaunch(String name) {
    return '$name aggiunto — cercalo per avviarlo.';
  }

  @override
  String categorizeQuestion(String name) {
    return '$name — quale categoria?';
  }

  @override
  String get lutrisNotInstalledTitle => 'Lutris non installato';

  @override
  String get lutrisNotInstalledBody =>
      'Lutris è necessario per installare giochi dal suo catalogo comunitario. È Lutris stesso a gestire l\'installazione (proprio motore di script, non reimplementato da Yalın).';

  @override
  String get classicInstallOption => 'Installazione classica';

  @override
  String get viaFlatpakOption => 'Tramite Flatpak';

  @override
  String get lutrisTerminalOpened =>
      'Terminale aperto. Una volta installato Lutris, ripeti l\'aggiunta di un gioco Lutris.';

  @override
  String get noTerminalFound =>
      'Nessun terminale grafico trovato su questo sistema.';

  @override
  String get scummvmNotInstalledTitle => 'ScummVM non installato';

  @override
  String get scummvmNotInstalledBody =>
      'ScummVM è necessario per avviare questo tipo di gioco. Installarlo ora (repository Fedora ufficiali, in un terminale dove vedrai ogni comando)?';

  @override
  String get scummvmCategorizeTitle => 'Gioco ScummVM — quale categoria?';

  @override
  String get scummvmTerminalOpened =>
      'Terminale aperto. Una volta completata l\'installazione, ripeti l\'aggiunta del gioco ScummVM.';

  @override
  String get windowsFilesystemBlocked =>
      'Questo file si trova su un disco in formato Windows (NTFS/exFAT/FAT). I permessi Linux (esecuzione, prefissi Wine) non funzionano correttamente lì.\n\nYalın non può gestire questo file finché resta su questo disco — spostalo su una partizione ext4 o btrfs, oppure riformatta questo disco con un filesystem Linux.';

  @override
  String get windowsFilesystemBlockedFolder =>
      'Questa cartella si trova su un disco in formato Windows (NTFS/exFAT/FAT). Spostala su una partizione ext4 o btrfs.';

  @override
  String unsupportedFileType(String ext) {
    return 'Tipo di file non ancora supportato (.$ext).';
  }

  @override
  String get ruffleNotInstalledMessage =>
      'Ruffle non è installato (o non è nel PATH). Installalo da https://ruffle.rs poi riprova.';

  @override
  String get ruffleDownloading =>
      'Ruffle non è ancora installato — download in corso (potrebbe richiedere un momento in base alla tua connessione)...';

  @override
  String get ruffleInstallFailed =>
      'Impossibile installare Ruffle automaticamente (nessuna rete?). Installalo manualmente da https://ruffle.rs poi riprova.';

  @override
  String get swfDetected =>
      'File Flash (.swf) rilevato. Scegli la sua categoria e le impostazioni di Ruffle.';

  @override
  String get appimageDetected =>
      'AppImage rilevata — renderla eseguibile e avviarla?';

  @override
  String get shDetected =>
      'Script (.sh) rilevato. Scegli la sua categoria e come avviarlo.';

  @override
  String exeDetected(String handler) {
    return 'File Windows (.exe) rilevato — aprire con $handler?';
  }

  @override
  String get handlerWine => 'Wine';

  @override
  String get handlerCrossOver => 'CrossOver';

  @override
  String get handlerWineZGUI => 'WineZGUI';

  @override
  String get directLaunch => 'Avvio diretto';

  @override
  String get alreadyInstalledOnSystem => 'Già installato su questo sistema';

  @override
  String get dedicatedPrefixGui => 'Prefisso dedicato + interfaccia grafica';

  @override
  String get whichToolTitle => 'Aprire con quale strumento?';

  @override
  String get wineHqNotYetAvailableTitle =>
      'Repository WineHQ non ancora disponibile';

  @override
  String wineHqFallbackBody(String versions, String target) {
    return 'WineHQ non ha ancora un repository per la tua versione esatta.\n\nVersioni disponibili su WineHQ: $versions\n\nUsare \"$target\" al suo posto (potrebbe funzionare ma non è garantito)? Altrimenti annulla e riprova quando WineHQ avrà pubblicato la tua.';
  }

  @override
  String get cancelIWait => 'Annulla, aspetto';

  @override
  String useAnywayButton(String target) {
    return 'Usa $target comunque';
  }

  @override
  String get warningTitle => 'Avviso';

  @override
  String get wineRiskBody =>
      'L\'installazione di WineHQ aggiunge un repository di terze parti al tuo sistema e installa pacchetti non forniti da Fedora. In rari casi, ciò può causare conflitti di pacchetti o instabilità.\n\nYalın esegue i comandi in un terminale visibile, con la tua password — ma questa installazione avviene A TUO RISCHIO E PERICOLO. Né Yalın né il suo autore sono responsabili di eventuali problemi causati da WineHQ stesso.';

  @override
  String get understoodContinue => 'Ho capito, continua';

  @override
  String get wineNotDetectedTitle => 'Wine non rilevato';

  @override
  String get stableRecommended => 'Stabile (consigliato)';

  @override
  String get nativePackageSubtitle =>
      'Pacchetto nativo della tua distribuzione';

  @override
  String get stagingOption => 'Staging';

  @override
  String get stagingSubtitle => 'Repository WineHQ, patch aggiuntive';

  @override
  String get develOption => 'Devel';

  @override
  String get develSubtitle => 'Repository WineHQ, versione di sviluppo';

  @override
  String get winezguiSubtitle =>
      'Wine + interfaccia grafica, prefisso dedicato per gioco';

  @override
  String get wineInstallOpened =>
      'Terminale aperto per l\'installazione. Una volta completata, riavvia questo file .exe per eseguirlo con Wine.';

  @override
  String get wineNoRepoNetworkError =>
      'Impossibile contattare il server WineHQ per verificare le versioni disponibili (nessuna rete?). Riprova più tardi.';

  @override
  String get installWineZguiTitle => 'Installa WineZGUI';

  @override
  String get classicInstallRecommended =>
      'Installazione classica (consigliata)';

  @override
  String get fromGithubSources => 'Dai sorgenti GitHub — nessun Flatpak';

  @override
  String get flatpakVersionOption => 'Versione Flatpak';

  @override
  String get viaFlathub =>
      'Tramite Flathub — runtime condiviso con altre app Flatpak';

  @override
  String get bothOption => 'Entrambe';

  @override
  String get bothSubtitle => 'Installa entrambe le versioni in parallelo';

  @override
  String get wineZguiInstallOpened =>
      'Terminale aperto per l\'installazione. Una volta completata, riavvia questo file .exe.';

  @override
  String get afterLaunchSection => 'DOPO L\'AVVIO DI UN\'APPLICAZIONE';

  @override
  String get afterLaunchStay => 'Resta aperto';

  @override
  String get afterLaunchHide => 'Nascondi la finestra';

  @override
  String get afterLaunchQuit => 'Esci da Yalın';

  @override
  String get afterLaunchHint =>
      '«Nascondi» mantiene Yalın attivo in background: riavvialo (menu o scorciatoia) per mostrare di nuovo la finestra. Esc chiude Yalın, tranne in modalità «Nascondi».';

  @override
  String get dosboxNotInstalledTitle => 'DOSBox non installato';

  @override
  String get dosboxNotInstalledBody =>
      'DOSBox è necessario per avviare i giochi MS-DOS. Installarlo ora (in un terminale dove vedrai ogni comando)?';

  @override
  String get dosboxTerminalOpened =>
      'Terminale aperto. Una volta installato DOSBox, ripeti l\'aggiunta del gioco.';

  @override
  String get dosDetected => 'Gioco MS-DOS rilevato — avviarlo con DOSBox?';

  @override
  String get dosSpeedTitle => 'Velocità del gioco';

  @override
  String get dosSpeedAuto => 'Automatica';

  @override
  String get dosSpeedSlow => 'Lenta (≈ 286)';

  @override
  String get dosSpeedNormal => 'Normale (≈ 386)';

  @override
  String get dosSpeedFast => 'Veloce (≈ 486)';

  @override
  String get dosSpeedMax => 'Massima';

  @override
  String get dosSpeedHint => 'Nel gioco: Ctrl+F11 rallenta, Ctrl+F12 accelera.';

  @override
  String editEntryTitle(String name) {
    return 'Modifica $name';
  }

  @override
  String get editEntryTooltip => 'Modifica (F2)';

  @override
  String get bannerSection => 'IMMAGINE / BANNER';

  @override
  String get bannerNone => 'Nessuna immagine';

  @override
  String get bannerChange => 'Scegli un\'immagine…';

  @override
  String get bannerAuto => 'Automatica (Steam)';

  @override
  String get bannerRemove => 'Rimuovi immagine';

  @override
  String get bannerAutoNeedsKey =>
      'Aggiungi prima la tua chiave RAWG nelle Impostazioni.';

  @override
  String get bannerAutoNotFound => 'Nessuna immagine trovata per questo nome.';

  @override
  String get speedSection => 'VELOCITÀ (DOSBOX)';

  @override
  String get rawgCredit => 'Dati e immagini: RAWG';

  @override
  String get isolateDataLabel =>
      'Mantieni i dati nella cartella dell\'applicazione (non sul disco principale)';

  @override
  String get wineRunnersSection => 'VERSIONI DI WINE';

  @override
  String get wineRunnersManage => 'Gestisci le versioni di Wine…';

  @override
  String get wineRunnersTitle => 'Versioni di Wine';

  @override
  String get wineRunnersHint =>
      'Versioni private di Wine, installate senza root in ~/.local/share/yalin/wine (diverse centinaia di MB ciascuna). Scegli quale usare per ogni applicazione.';

  @override
  String get wineRunnersInstalled => 'INSTALLATE';

  @override
  String get wineRunnersAvailable => 'DISPONIBILI ONLINE';

  @override
  String get wineRunnersNoneInstalled => 'Nessuna versione privata installata.';

  @override
  String get wineRunnersFetching => 'Ricerca delle versioni disponibili...';

  @override
  String get wineRunnersFetchFailed =>
      'Impossibile ottenere l\'elenco (nessuna rete, o limite di GitHub raggiunto). Riprova più tardi.';

  @override
  String get wineRunnersInstalledBadge => 'Installata';

  @override
  String wineRunnersDownloading(int percent) {
    return 'Download… $percent%';
  }

  @override
  String get wineRunnersVerifying => 'Verifica…';

  @override
  String get wineRunnersExtracting => 'Estrazione…';

  @override
  String wineRunnersInstallFailed(String name) {
    return 'Installazione di $name non riuscita.';
  }

  @override
  String get wineRunnersDeleteTooltip => 'Elimina questa versione';

  @override
  String get wineRunnersSystem => 'Wine di sistema';

  @override
  String get wineRunnerChoiceSubtitle => 'Versione privata di Yalın';

  @override
  String get wineVersionSection => 'VERSIONE DI WINE';

  @override
  String get makeExecOption => 'Rendi eseguibili i file di una cartella';

  @override
  String get makeExecSubtitle =>
      'Binari e script di un gioco Linux decompresso';

  @override
  String get makeExecNone =>
      'Nessun file da rendere eseguibile in questa cartella.';

  @override
  String get makeExecConfirmTitle => 'Rendere eseguibili?';

  @override
  String makeExecConfirmBody(int count, String list) {
    return '$count file verranno resi eseguibili (binari e script):\n\n$list';
  }

  @override
  String get makeExecApply => 'Rendi eseguibili';

  @override
  String makeExecDone(int count) {
    return '$count file resi eseguibili.';
  }

  @override
  String get pickFileTitle => 'Scegli un file';

  @override
  String get pickFileAccept => 'Apri';

  @override
  String get pickFolderTitle => 'Scegli una cartella';

  @override
  String get pickFolderAccept => 'Scegli';

  @override
  String get windowMinimize => 'Riduci a icona';

  @override
  String get windowMaximize => 'Ingrandisci / ripristina';

  @override
  String launchingApp(String name) {
    return 'Avvio di $name…';
  }

  @override
  String get settingsSectionGeneral => 'Generale';

  @override
  String get settingsSectionWindow => 'Finestra';

  @override
  String get settingsSectionLibrary => 'Libreria';

  @override
  String get settingsSectionWine => 'Wine';

  @override
  String get settingsSectionOnline => 'Categorizzazione online';

  @override
  String get settingsSectionUpdates => 'Aggiornamenti';

  @override
  String get settingsSectionAbout => 'Informazioni';

  @override
  String get languageLabel => 'Lingua';

  @override
  String get languageSystem => 'Lingua del sistema';

  @override
  String get windowStyleLabel => 'Stile della finestra';

  @override
  String get windowStyleNormal => 'Finestra normale (barra del titolo)';

  @override
  String get windowStyleFrameless => 'Senza bordi (stile launcher)';

  @override
  String get windowStyleHint =>
      'La finestra normale si riduce, ingrandisce, chiude e ridimensiona come qualsiasi applicazione. La modalità senza bordi mostra i propri pulsanti in alto a destra; ridimensionala trascinando i bordi.';

  @override
  String get libraryManageButton => 'Gestisci la mia libreria…';

  @override
  String get libraryHint =>
      'Rinomina, cambia categoria, modifica il comando di avvio o elimina applicazioni e giochi.';

  @override
  String get openDataFolder => 'Apri la cartella dati di Yalın';

  @override
  String get autoBannerToggle => 'Recupera automaticamente i banner';

  @override
  String get rawgKeySaved => 'Chiave salvata.';

  @override
  String get checkUpdatesOnStart => 'Controlla gli aggiornamenti all\'avvio';

  @override
  String get libraryTitle => 'La mia libreria';

  @override
  String get librarySearchHint => 'Filtra per nome o categoria...';

  @override
  String get libraryEmpty =>
      'La tua libreria è vuota. Aggiungi applicazioni con «+».';

  @override
  String libraryCount(int count) {
    return '$count elementi';
  }

  @override
  String get selectAll => 'Seleziona tutto';

  @override
  String selectedCount(int count) {
    return '$count selezionati';
  }

  @override
  String get bulkCategoryButton => 'Cambia categoria…';

  @override
  String bulkCategoryTitle(int count) {
    return 'Cambia la categoria di $count elementi';
  }

  @override
  String get deleteButton => 'Elimina';

  @override
  String get deleteEntriesTitle => 'Rimuovere dalla libreria?';

  @override
  String deleteEntriesBody(int count) {
    return '$count elementi verranno rimossi da Yalın. I file stessi non vengono eliminati.';
  }

  @override
  String deleteOneBody(String name) {
    return '$name verrà rimosso da Yalın. I file stessi non vengono eliminati.';
  }

  @override
  String get editNameLabel => 'Nome';

  @override
  String get editCommandLabel => 'Comando di avvio';

  @override
  String get editCommandHint =>
      'Avanzato: modificalo solo se sai cosa stai facendo.';

  @override
  String get openFolderButton => 'Apri la cartella';

  @override
  String get editMenuItem => 'Modifica…';

  @override
  String get settingsSectionDos => 'DOS e QBasic';

  @override
  String get qbasicDetected =>
      'Programma QBasic (.bas) rilevato — avviarlo con DOSBox?';

  @override
  String get qbasicNeedExeTitle => 'QBASIC.EXE necessario';

  @override
  String get qbasicNeedExeBody =>
      'Per avviare un programma QBasic, Yalın ha bisogno della tua copia di QBASIC.EXE (inclusa in MS-DOS 5/6.22 e Windows 95/98). Verrà copiata nella cartella dati di Yalın, una sola volta.';

  @override
  String get qbasicPickExe => 'Scegli QBASIC.EXE…';

  @override
  String get qbasicBadFile => 'Questo file non è QBASIC.EXE (né QB.EXE).';

  @override
  String qbasicShortName(String name) {
    return 'Il nome «$name» non è adatto a DOS (massimo 8 caratteri prima dell\'estensione, senza spazi). Rinomina il file (ad esempio GORILLAS.BAS) e riprova.';
  }

  @override
  String get qbasicPathLabel => 'QBASIC.EXE in uso';

  @override
  String get qbasicNotSet => 'Non impostato';

  @override
  String get qbasicRemove => 'Rimuovi';

  @override
  String get qbasicHint =>
      'QBasic è il vecchio linguaggio di programmazione di Microsoft per MS-DOS. Per avviare un gioco QBasic (file .bas), Yalın ha bisogno del programma QBASIC.EXE, che Microsoft non permette di distribuire. Se ne hai una copia (MS-DOS 5/6.22, Windows 95/98…), clicca su «Scegli QBASIC.EXE…»: Yalın la copia nella propria cartella e la userà per tutti i tuoi giochi .bas. Quando un programma termina, QBasic torna al suo editor: chiudi semplicemente la finestra di DOSBox. Non giochi a giochi QBasic? Puoi ignorare questa pagina.';

  @override
  String get installerMenuOption => 'Installa un programma Windows';

  @override
  String get installerMenuSubtitle =>
      'File di installazione .exe o .msi (tramite Wine)';

  @override
  String get installerLooksTitle => 'Programma di installazione?';

  @override
  String installerLooksBody(String name) {
    return '«$name» sembra un programma di installazione. Vuoi installarlo (Yalın troverà poi il programma installato per aggiungerlo alla tua libreria) o avviarlo così com\'è?';
  }

  @override
  String get installerRunAsIs => 'Avvia così com\'è';

  @override
  String get wineRequiredTitle => 'Wine necessario';

  @override
  String get wineRequiredBody =>
      'Wine è necessario per installare programmi Windows. Scarica una versione di Wine senza root («Gestisci le versioni di Wine») oppure installa Wine con il gestore di pacchetti della tua distribuzione.';

  @override
  String get installerPrefixTitle => 'Dove installare il programma?';

  @override
  String get installerPrefixBody =>
      'Yalın crea un ambiente Wine dedicato a questo programma (diverse centinaia di MB). Puoi collocarlo su un altro disco per non appesantire quello principale.';

  @override
  String get installerPrefixDefault => 'Cartella predefinita di Yalın';

  @override
  String get installerPrefixChoose => 'Scegli un\'altra cartella…';

  @override
  String get installerWaitTitle => 'Installazione in corso…';

  @override
  String get installerWaitBody =>
      'Completa l\'installazione nella finestra appena aperta. Yalın proseguirà poi da solo. (Il primo avvio può richiedere un po\': Wine prepara il suo ambiente.)';

  @override
  String get installerStopWaiting => 'Non attendere più';

  @override
  String get installerFoundTitle => 'Programmi installati';

  @override
  String get installerFoundBody =>
      'Scegli i programmi da aggiungere alla tua libreria:';

  @override
  String installerNothingFound(String path) {
    return 'Nessun nuovo programma rilevato nell\'ambiente Wine:\n$path\n\nSe l\'installazione è riuscita, aggiungi il suo .exe con «Sfoglia un file».';
  }

  @override
  String get installerAddSelected => 'Aggiungi';

  @override
  String installerAdded(int count) {
    return '$count programmi aggiunti.';
  }

  @override
  String get optShellSection => 'AVVIO DELLO SCRIPT';

  @override
  String get optTerminalShow => 'Mostra un terminale';

  @override
  String get optTerminalInDir =>
      'Apri il terminale nella cartella del programma';

  @override
  String get optRuffleSection => 'IMPOSTAZIONI RUFFLE';

  @override
  String get optQuality => 'Qualità dell\'immagine';

  @override
  String get optQualityLow => 'Bassa';

  @override
  String get optQualityMedium => 'Media';

  @override
  String get optQualityHigh => 'Alta';

  @override
  String get optQualityBest => 'Massima';

  @override
  String get optFullscreen => 'Schermo intero';

  @override
  String get optNoGui => 'Nascondi la barra dei menu di Ruffle';

  @override
  String get optGraphics => 'Rendering grafico';

  @override
  String get optGraphicsHint => 'Se il gioco non si apre, prova «OpenGL».';

  @override
  String get optFrameRate => 'Velocità del gioco (fotogrammi al secondo)';

  @override
  String get optFrameRateHint =>
      'Lascia vuoto per mantenere la velocità originale del gioco. Più basso è il numero, più lento è il gioco.';

  @override
  String get launchFailedTitle => 'Il programma si è fermato';

  @override
  String launchFailedBody(String name, int code) {
    return '$name si è fermato subito dopo l\'avvio (codice $code). Ecco cosa ha mostrato:';
  }

  @override
  String get launchNoOutput => '(il programma non ha mostrato alcun messaggio)';

  @override
  String get settingsSectionLaunch => 'Avvio dei programmi';

  @override
  String get shDefaultsTitle => 'Script (.sh)';

  @override
  String get shDefaultsHint =>
      'Impostazioni applicate per impostazione predefinita quando aggiungi uno script. Puoi sceglierle anche script per script, durante l\'aggiunta o più tardi con «Modifica».';

  @override
  String get askFileAtLaunch => 'Chiedi un file a ogni avvio';

  @override
  String get askFileAtLaunchHint =>
      'Yalın apre una finestra per scegliere un file, poi avvia il programma con quel file come argomento.';

  @override
  String get battleNetSection => 'Battle.net (facoltativo)';

  @override
  String get battleNetHint =>
      'Per aprire direttamente un gioco installato da Battle.net, aggiungi qui sotto il suo codice (es. WoW per World of Warcraft, D3 per Diablo III). Il comando mantiene la stessa cartella Wine.';

  @override
  String get battleNetGameLabel => 'Codice del gioco (es. WoW, D3)';

  @override
  String get battleNetAddArg => 'Aggiungi l\'argomento all\'avvio';

  @override
  String get lutrisOnlineSection => 'Lutris (online)';

  @override
  String get lutrisOnlineSubtitle => 'Installa o avvia tramite Lutris';

  @override
  String get settingsSectionGog => 'GOG.com';

  @override
  String get gogHint =>
      'Collega il tuo account GOG per vedere e installare i tuoi giochi. Yalın scarica e aggiorna gogdl da solo, senza pacchetti di sistema.';

  @override
  String get gogLoginButton => 'Accedi a GOG';

  @override
  String get gogLogoutButton => 'Disconnetti';

  @override
  String get gogLoggedIn => 'Connesso a GOG';

  @override
  String get gogNotLoggedIn => 'Non connesso a GOG';

  @override
  String get gogLoginTitle => 'Accesso a GOG';

  @override
  String get gogLoginBody =>
      '1. Il browser apre la pagina di accesso GOG.\n2. Dopo l\'accesso, copia l\'indirizzo della pagina (contiene code=...) o solo il codice.\n3. Incollalo qui sotto e conferma.';

  @override
  String get gogLoginFieldLabel => 'Codice o indirizzo di ritorno';

  @override
  String get gogLoginAction => 'Conferma accesso';

  @override
  String get gogLoginFailed =>
      'Accesso a GOG non riuscito. Controlla il codice e riprova.';

  @override
  String get gogGamesButton => 'I miei giochi GOG';

  @override
  String get gogGamesTitle => 'I miei giochi GOG';

  @override
  String get gogGamesEmpty => 'Nessun gioco trovato su questo account GOG.';

  @override
  String get gogGamesLoading => 'Caricamento dei tuoi giochi GOG…';

  @override
  String get gogGamesError =>
      'Impossibile ottenere l\'elenco dei giochi GOG (accesso o rete).';

  @override
  String get gogRetry => 'Riprova';

  @override
  String get gogMenuOption => 'Gioco GOG.com';

  @override
  String get gogMenuSubtitle =>
      'Scarica e installa un gioco dal tuo account GOG';

  @override
  String gogInstallTitle(String name) {
    return 'Installa $name';
  }

  @override
  String get gogInstallBody => 'Scegli dove scaricare e installare il gioco.';

  @override
  String get gogInstallDefault => 'Cartella predefinita di Yalın';

  @override
  String get gogInstallChoose => 'Scegli un\'altra cartella…';

  @override
  String gogDownloading(String name) {
    return 'Download e installazione di $name…';
  }

  @override
  String gogDownloadFailed(String name) {
    return 'Download di $name non riuscito.';
  }

  @override
  String gogNoExe(String path) {
    return 'Gioco scaricato in $path, ma nessun programma .exe trovato.';
  }

  @override
  String gogInstalled(String name) {
    return '$name aggiunto alla libreria.';
  }

  @override
  String get gogGogdlMissing => 'Impossibile scaricare gogdl (nessuna rete?).';

  @override
  String get gogSearchHint => 'Cerca un gioco';

  @override
  String gogVersionLabel(String version) {
    return 'gogdl $version';
  }

  @override
  String yalinUpdateReady(String version) {
    return 'L\'aggiornamento $version è pronto. Si installerà da solo al prossimo avvio di Yalın.';
  }

  @override
  String get yalinAutoUpdateHint =>
      'Yalın si aggiorna da solo in background, senza password. La nuova versione si attiva al prossimo avvio.';

  @override
  String get offlineImportButton => 'Ho già i file di installazione…';

  @override
  String get offlineImportTitle => 'Programma di installazione offline';

  @override
  String offlineImportFound(String count) {
    return 'Trovati $count file .bin accanto al programma di installazione. Yalın avvierà l\'installazione con Wine da questa cartella.';
  }

  @override
  String get offlineImportNoBin =>
      'Nessun file .bin trovato accanto al programma di installazione. Continua se è normale (per esempio per un .msi).';

  @override
  String get offlineMenuOption => 'Programma di installazione offline (GOG…)';

  @override
  String get offlineMenuSubtitle =>
      'Installa con file .exe e .bin già scaricati';

  @override
  String gogPlatformTitle(String name) {
    return 'Scegli la versione di $name';
  }

  @override
  String get gogPlatformLinux => 'Versione nativa per Linux';

  @override
  String get gogPlatformLinuxHint =>
      'Scaricata per Linux, avviata direttamente senza Wine.';

  @override
  String get gogPlatformWindows => 'Versione Windows (Wine)';

  @override
  String get gogPlatformWindowsHint =>
      'Scaricata per Windows, avviata con Wine.';

  @override
  String gogNoLinuxExe(String path) {
    return 'Gioco scaricato in $path, ma nessun programma eseguibile Linux trovato.';
  }

  @override
  String get bannerFromFolder => 'Scegli dalla cartella…';

  @override
  String get bannerFromFolderTitle => 'Immagini trovate nella cartella';

  @override
  String get optRunInDir => 'Esegui nella cartella dell\'applicazione';

  @override
  String get searchImagesLabel => 'Cerca immagini nella cartella';

  @override
  String get labelFileType => 'Tipo di file';

  @override
  String get labelOrigin => 'Origine';

  @override
  String get typeShellScript => 'Script shell (.sh)';

  @override
  String get typeFlashSwf => 'Animazione Flash (.swf)';

  @override
  String get typeAppImage => 'Applicazione AppImage (.AppImage)';

  @override
  String get typeWindowsExe => 'Programma Windows (.exe)';

  @override
  String get typeDosProgram => 'Programma MS-DOS';

  @override
  String get typeQBasic => 'Programma QBasic (.bas)';

  @override
  String get typeLinuxBinary => 'Binario Linux';

  @override
  String get typeLutrisGame => 'Gioco Lutris';

  @override
  String get typeScummVmGame => 'Gioco ScummVM';

  @override
  String get typeDesktopApp => 'Applicazione Linux (.desktop)';

  @override
  String get typeUnknown => 'File';

  @override
  String get originLocalFile => 'File locale';

  @override
  String get originLinux => 'Linux';

  @override
  String get originWindows => 'Windows';

  @override
  String get originWine => 'Wine';

  @override
  String get originDos => 'MS-DOS';

  @override
  String get originGogLinux => 'GOG · Linux nativo';

  @override
  String get originGogWindows => 'GOG · Windows (Wine)';

  @override
  String get originUnknown => 'Sconosciuta';

  @override
  String get launchTooltip => 'Avvia';

  @override
  String get steamMenuOption => 'Gioco Steam';

  @override
  String get steamMenuSubtitle => 'Aggiungi un gioco Steam già installato';

  @override
  String get steamGamesTitle => 'Giochi Steam installati';

  @override
  String get steamGamesEmpty =>
      'Nessun gioco Steam installato trovato. Controlla che Steam sia installato.';

  @override
  String get steamGamesLoading => 'Ricerca dei giochi Steam…';

  @override
  String get typeSteamGame => 'Gioco Steam';

  @override
  String get battlenetMenuOption => 'Battle.net (Blizzard)';

  @override
  String get battlenetMenuSubtitle =>
      'Installa o aggiungi il launcher Battle.net';

  @override
  String get battlenetDownloadTitle => 'Installazione di Battle.net';

  @override
  String get battlenetDownloading =>
      'Download del programma di installazione di Battle.net…';

  @override
  String get battlenetDownloadFailed => 'Download di Battle.net non riuscito.';

  @override
  String get battlenetInstallTitle => 'Installazione di Battle.net';

  @override
  String get battlenetInstalling =>
      'Installazione del launcher Battle.net con Wine…';

  @override
  String get battlenetInstallFailed =>
      'Impossibile installare Battle.net (launcher non trovato).';

  @override
  String get typeBattleNet => 'Launcher Battle.net';

  @override
  String get originBattleNet => 'Blizzard · Battle.net (Wine)';

  @override
  String get gogToolDownloading => 'Download di gogdl…';

  @override
  String get gogInstallFolderLabel => 'Cartella di installazione';

  @override
  String get gogInstallDlcs => 'Installa anche i DLC';

  @override
  String get gogInstallLanguage => 'Lingua del gioco';

  @override
  String get gogViewStore => 'Vedi la scheda GOG (video, immagini)';

  @override
  String get archiveMenuOption => 'Importa un archivio compresso';

  @override
  String get archiveMenuSubtitle =>
      'ZIP, 7Z, RAR, TAR…: estrai e aggiungi il gioco o l\'utilità';

  @override
  String archiveDetected(String name) {
    return 'Archivio rilevato: $name';
  }

  @override
  String get archiveBody =>
      'Yalın estrae l\'archivio in questa cartella e cerca il programma da aggiungere alla libreria.';

  @override
  String get archiveFolderLabel => 'Cartella di installazione';

  @override
  String get archiveExtract => 'Estrai';

  @override
  String archiveExtracting(String name) {
    return 'Estrazione di $name…';
  }

  @override
  String get archiveExtractFailed => 'Impossibile estrarre l\'archivio.';

  @override
  String get archiveMissingTool =>
      'Installa uno strumento di estrazione (unzip, 7zip/7z o unrar) e riprova.';

  @override
  String archiveNoProgram(String folder) {
    return 'Archivio estratto in $folder, ma non è stato trovato alcun programma da avviare.';
  }

  @override
  String get archiveChooseTitle => 'Scegli il programma da aggiungere';

  @override
  String get binaryDetected => 'Binario Linux rilevato';

  @override
  String get settingsSectionExport => 'Esporta e importa';

  @override
  String get exportHint =>
      'Esporta le tue applicazioni e la configurazione di Yalın su un disco esterno formattato con un file system Linux (ext4, ext3, btrfs, xfs…). I dischi NTFS, exFAT e FAT non sono accettati.';

  @override
  String get exportAppsTitle => 'Esporta le applicazioni (giochi e utilità)';

  @override
  String get exportAppsSubtitle =>
      'Copia i file delle applicazioni, la libreria e le copertine su un disco esterno Linux.';

  @override
  String get exportAppsButton => 'Esporta le applicazioni…';

  @override
  String get exportConfigTitle => 'Esporta la configurazione di Yalın';

  @override
  String get exportConfigSubtitle =>
      'Copia impostazioni, libreria, copertine, script e sessione GOG.';

  @override
  String get exportConfigButton => 'Esporta la configurazione…';

  @override
  String get exportConfigNote =>
      'Giochi e strumenti (Wine, Ruffle, GOG) non sono inclusi nella configurazione: esportali con «Esporta le applicazioni».';

  @override
  String get exportLinuxOnlyTitle => 'Serve un disco Linux';

  @override
  String get exportLinuxOnlyBody =>
      'La cartella scelta non si trova su un disco Linux (ext4, ext3, btrfs, xfs…).\n\nScegli una cartella su un disco esterno formattato con un file system Linux. I dischi NTFS, exFAT e FAT non sono accettati.';

  @override
  String get exportEmptyLibrary =>
      'La tua libreria è vuota: non c\'è nessuna applicazione da esportare.';

  @override
  String exportAppsProgress(String name) {
    return 'Esportazione di $name…';
  }

  @override
  String exportAppsDone(int count, String folder) {
    return '$count applicazione/i esportata/e in $folder.';
  }

  @override
  String exportAppsDoneMissing(int count, String folder, int missing) {
    return '$count applicazione/i esportata/e in $folder.\n$missing applicazione/i senza file (applicazione di sistema o file non trovato): è stata esportata solo la scheda.';
  }

  @override
  String get exportConfigProgress => 'Esportazione della configurazione…';

  @override
  String exportConfigDone(String folder) {
    return 'Configurazione esportata in $folder.';
  }

  @override
  String exportFailed(String error) {
    return 'Esportazione non riuscita: $error';
  }

  @override
  String get settingsSectionAppearance => 'Aspetto';

  @override
  String get appearanceHint =>
      'Personalizza l\'aspetto di Yalın. Il tema scelto viene salvato e riapplicato al prossimo avvio.';

  @override
  String get themeSectionPresets => 'TEMI INTEGRATI';

  @override
  String get themeSectionCustom => 'I MIEI TEMI';

  @override
  String get themeCustomEmpty =>
      'Nessun tema personalizzato per ora. Crea il tuo con i tuoi colori.';

  @override
  String get themeCreateButton => 'Crea un tema personalizzato…';

  @override
  String get themeEditButton => 'Modifica';

  @override
  String get themeDeleteButton => 'Elimina';

  @override
  String get themeEditorTitleNew => 'Nuovo tema personalizzato';

  @override
  String get themeEditorTitleEdit => 'Modifica tema';

  @override
  String get themeNameLabel => 'Nome del tema';

  @override
  String get themeNameRequired => 'Dai un nome al tema.';

  @override
  String get themeColorBackground => 'Sfondo';

  @override
  String get themeColorContainer => 'Pannelli';

  @override
  String get themeColorAccent => 'Colore d\'accento';

  @override
  String get themeColorText => 'Testo';

  @override
  String get themePreview => 'Anteprima';

  @override
  String get themeHue => 'Tonalità';

  @override
  String get themeSaturation => 'Saturazione';

  @override
  String get themeBrightness => 'Luminosità';

  @override
  String get themeHexLabel => 'Codice colore (#RRGGBB)';

  @override
  String themeSaved(String name) {
    return 'Tema «$name» salvato.';
  }

  @override
  String get themeDeleted => 'Tema eliminato.';

  @override
  String get themeDeleteConfirmTitle => 'Eliminare questo tema?';

  @override
  String themeDeleteConfirmBody(String name) {
    return 'Il tema «$name» verrà rimosso dai tuoi temi personalizzati.';
  }

  @override
  String get clearSearch => 'Cancella ricerca';

  @override
  String get themeNameTurquoise => 'Turchese';

  @override
  String get themeNameAquamarine => 'Acquamarina';

  @override
  String get themeNameBlack => 'Nero';

  @override
  String get themeNameDark => 'Scuro';

  @override
  String get themeNameOcean => 'Oceano';

  @override
  String get themeNameEmerald => 'Smeraldo';

  @override
  String get themeNameAmethyst => 'Ametista';

  @override
  String get themeNameAmber => 'Ambra';

  @override
  String get themeNameRuby => 'Rubino';

  @override
  String get themeNameRose => 'Rosa';

  @override
  String get retry => 'Riprova';

  @override
  String get settingsSectionSteam => 'Steam';

  @override
  String get settingsSectionEpic => 'Epic Games';

  @override
  String get settingsSectionEa => 'EA';

  @override
  String get typeEpicGame => 'Gioco Epic Games';

  @override
  String get typeEaApp => 'EA App';

  @override
  String get originEpic => 'Epic Games';

  @override
  String get originEa => 'EA';

  @override
  String get steamAccountMenuOption => 'Giochi del mio account Steam';

  @override
  String get steamAccountMenuSubtitle =>
      'Vedi e aggiungi i giochi del tuo account Steam';

  @override
  String get steamAccountHint =>
      'Inserisci la chiave API Steam e il tuo identificativo Steam (SteamID64, link del profilo o nome personalizzato) per caricare i giochi del tuo account.';

  @override
  String get steamApiKeyLabel => 'Chiave API Steam';

  @override
  String get steamIdLabel => 'ID Steam (SteamID64 o link del profilo)';

  @override
  String get steamOpenApiKey => 'Ottieni una chiave API Steam';

  @override
  String get steamProfilePublicHint =>
      'Il tuo profilo Steam deve essere pubblico (Privacy → Dettagli gioco: Pubblico) perché Yalın possa leggere l\'elenco dei giochi.';

  @override
  String get steamConnectButton => 'Collega account Steam';

  @override
  String get steamDisconnectButton => 'Disconnetti';

  @override
  String steamAccountConnected(String name) {
    return 'Account Steam collegato: $name';
  }

  @override
  String get steamConnectedToast => 'Account Steam collegato.';

  @override
  String get steamNotConnected => 'Nessun account Steam collegato.';

  @override
  String get steamAccountConnectFailed =>
      'Impossibile collegare Steam. Controlla la chiave API e l\'ID.';

  @override
  String get steamAccountEmptyFields =>
      'Inserisci la chiave API e l\'ID Steam.';

  @override
  String get steamAccountPrivate =>
      'L\'elenco dei giochi è nascosto: rendi pubblico il tuo profilo Steam (Dettagli gioco: Pubblico).';

  @override
  String get steamAccountGamesTitle => 'Giochi del mio account Steam';

  @override
  String get steamAccountGamesEmpty =>
      'Nessun gioco trovato su questo account Steam.';

  @override
  String get steamGamesSearchHint => 'Cerca un gioco';

  @override
  String steamInstallOpened(String name) {
    return 'Installazione di «$name» aperta in Steam.';
  }

  @override
  String get steamMenuInAddHint =>
      'Trovi questi account anche nel menu + della libreria.';

  @override
  String get epicMenuOption => 'Account Epic Games';

  @override
  String get epicMenuSubtitle => 'Accedi e installa giochi Epic Games';

  @override
  String get epicAccountHint =>
      'Collega il tuo account Epic Games con Legendary (strumento open source). Yalın scarica Legendary automaticamente e installa i giochi con Wine.';

  @override
  String epicConnected(String name) {
    return 'Account Epic collegato: $name';
  }

  @override
  String get epicConnectedToast => 'Account Epic Games collegato.';

  @override
  String get epicNotConnected => 'Nessun account Epic Games collegato.';

  @override
  String get epicLoginTitle => 'Account Epic Games';

  @override
  String get epicLoginBody =>
      'Apri la pagina di accesso Epic, accedi, poi copia il valore di «authorizationCode» mostrato e incollalo qui (è accettato anche il JSON completo).';

  @override
  String get epicLoginOpenPage => 'Apri la pagina di accesso Epic';

  @override
  String get epicLoginFieldLabel => 'Codice di autorizzazione Epic';

  @override
  String get epicLoginAction => 'Accedi';

  @override
  String get epicLoginFailed =>
      'Impossibile accedere a Epic. Controlla il codice incollato.';

  @override
  String get epicLogout => 'Disconnetti';

  @override
  String get epicPreparing => 'Preparazione di Legendary…';

  @override
  String get epicLegendaryDownloading => 'Download di Legendary (Epic Games)…';

  @override
  String get epicLegendaryFailed =>
      'Impossibile scaricare Legendary per Epic Games.';

  @override
  String get epicLoggingIn => 'Accesso all\'account Epic…';

  @override
  String get epicGamesTitle => 'Giochi del mio account Epic';

  @override
  String get epicGamesLoading => 'Caricamento dei giochi Epic…';

  @override
  String get epicGamesLoadFailed =>
      'Impossibile caricare i giochi Epic. Controlla la connessione.';

  @override
  String get epicGamesEmpty => 'Nessun gioco trovato su questo account Epic.';

  @override
  String get epicInstalled => 'Installato';

  @override
  String get epicNotInstalled => 'Non installato';

  @override
  String epicDownloading(String name) {
    return 'Download di $name…';
  }

  @override
  String epicInstallTitle(String name) {
    return 'Installazione di $name';
  }

  @override
  String get epicInstallFailed => 'Installazione del gioco Epic non riuscita.';

  @override
  String epicInstalledMessage(String name) {
    return 'Gioco Epic installato: $name';
  }

  @override
  String get epicGamesButton => 'Vedi i miei giochi Epic';

  @override
  String get eaMenuOption => 'EA App (EA)';

  @override
  String get eaMenuSubtitle => 'Installa o aggiungi il launcher EA App';

  @override
  String get eaInfoHint =>
      'L\'accesso al tuo account EA avviene nell\'EA App. Yalın scarica l\'installer ufficiale, lo installa con Wine e aggiunge il launcher alla libreria.';

  @override
  String get eaInstalledStatus => 'EA App installata.';

  @override
  String get eaNotInstalledStatus => 'EA App non installata.';

  @override
  String get eaInstallButton => 'Installa EA App';

  @override
  String get eaAddButton => 'Aggiungi EA App alla libreria';

  @override
  String get eaWebsiteButton => 'Sito ufficiale EA';

  @override
  String get eaDownloadTitle => 'Download di EA App';

  @override
  String get eaDownloading => 'Download dell\'installer EA App…';

  @override
  String get eaDownloadFailed => 'Impossibile scaricare EA App.';

  @override
  String get eaInstallTitle => 'Installazione di EA App';

  @override
  String get eaInstalling => 'Installazione di EA App con Wine…';

  @override
  String get eaInstallFailed => 'Impossibile installare EA App.';

  @override
  String get eaAddedToLibrary => 'EA App aggiunta alla libreria.';

  @override
  String get deleteForeverButton => 'Elimina definitivamente';

  @override
  String get deleteForeverTitle => 'Eliminare definitivamente?';

  @override
  String deleteForeverBody(String name) {
    return '«$name» e i suoi file verranno cancellati dal disco. Questa azione è irreversibile.';
  }

  @override
  String deleteForeverBodyCount(int count) {
    return '$count elementi e i loro file verranno cancellati dal disco. Questa azione è irreversibile.';
  }

  @override
  String get deleteForeverTargetsLabel => 'Verranno eliminati:';

  @override
  String get deleteForeverKindGame => 'Cartella gioco / applicazione';

  @override
  String get deleteForeverKindPrefix => 'Prefisso Wine';

  @override
  String get deleteForeverKindData => 'Cartella dati';

  @override
  String get deleteForeverKindFile => 'File';

  @override
  String get deleteForeverNoTargets =>
      'Nessuna cartella di gioco o prefisso Wine trovato: verranno eliminati solo la voce della libreria e il suo banner.';

  @override
  String get deleteForeverFailedTitle => 'Eliminazione incompleta';

  @override
  String deleteForeverFailedBody(String paths) {
    return 'Impossibile eliminare:\n$paths\nLa voce viene mantenuta nella libreria.';
  }

  @override
  String get deleteForeverKindLauncher => 'Scorciatoia .desktop';

  @override
  String get deleteForeverCheckTitle => 'Controllo dopo l\'eliminazione';

  @override
  String get deleteForeverCheckBody =>
      'Questi file o prefissi collegati alla voce sono ancora presenti:';

  @override
  String get deleteForeverCheckHint =>
      'Non sono stati eliminati automaticamente (cartella condivisa, fuori dalla cartella personale o elemento non gestito da Yalın). Puoi eliminarli manualmente se non ti servono più.';

  @override
  String get deleteForeverCleanButton => 'Elimina resti';

  @override
  String get deleteForeverCleanTitle => 'Eliminare i resti?';

  @override
  String deleteForeverCleanBody(int count) {
    return '$count elemento/i rimanente/i verrà/verranno cancellato/i definitivamente. Questa azione è irreversibile.';
  }

  @override
  String get deleteForeverCleanDone =>
      'I resti eliminati sono stati cancellati.';

  @override
  String get deleteForeverCheckSafeHint =>
      'Solo i resti eliminabili senza rischio possono essere cancellati con il pulsante qui sotto; elimina gli altri manualmente se non ti servono più.';

  @override
  String get lutrisChooseVersionTitle => 'Scegli una versione';

  @override
  String get lutrisNoVersionFound => 'Nessuna versione trovata';

  @override
  String get lutrisUseDefaultVersion => 'Usa la versione predefinita';

  @override
  String get settingsSectionItch => 'itch.io';

  @override
  String get itchHint =>
      'Collega il tuo account itch.io con una chiave API per vedere i giochi acquistati e installarli.';

  @override
  String get itchApiKeyLabel => 'Chiave API itch.io';

  @override
  String get itchOpenApiKey => 'Apri la pagina delle chiavi API itch.io';

  @override
  String get itchConnectButton => 'Connetti a itch.io';

  @override
  String get itchConnectTitle => 'Connessione a itch.io';

  @override
  String get itchConnectFailed =>
      'Connessione a itch.io non riuscita. Controlla la chiave API.';

  @override
  String itchConnected(String name) {
    return 'Connesso a itch.io: $name';
  }

  @override
  String get itchNotConnected => 'Non connesso a itch.io';

  @override
  String get itchLogoutButton => 'Disconnetti';

  @override
  String get itchGamesButton => 'I miei giochi itch.io';

  @override
  String get itchGamesTitle => 'I miei giochi itch.io';

  @override
  String get itchGamesLoading => 'Caricamento dei tuoi giochi itch.io…';

  @override
  String get itchGamesEmpty =>
      'Nessun gioco trovato su questo account itch.io.';

  @override
  String get itchGamesError =>
      'Impossibile ottenere l\'elenco dei giochi itch.io (chiave o rete).';

  @override
  String get itchConnectedToast => 'Connesso a itch.io';

  @override
  String get itchMenuOption => 'Gioco itch.io';

  @override
  String get itchMenuSubtitle =>
      'Scarica e installa un gioco dal tuo account itch.io';

  @override
  String get itchChooseUploadTitle => 'Scegli un file';

  @override
  String get itchNoUploads => 'Nessun file scaricabile per questo gioco.';

  @override
  String get itchUploadsError => 'Impossibile ottenere i file del gioco.';

  @override
  String itchDownloading(String name) {
    return 'Download di $name…';
  }

  @override
  String itchDownloadFailed(String name) {
    return 'Download di $name non riuscito.';
  }

  @override
  String itchExtracting(String name) {
    return 'Installazione di $name…';
  }

  @override
  String get itchExtractFailed => 'Estrazione non riuscita.';

  @override
  String get itchMissingTool =>
      'Strumento di estrazione mancante (installa unzip, 7z o bsdtar).';

  @override
  String get itchNoProgram => 'Nessun programma eseguibile trovato nel file.';

  @override
  String itchInstalled(String name) {
    return '$name aggiunto alla libreria.';
  }

  @override
  String get itchNoFileUrl => 'Link di download non trovato.';

  @override
  String get settingsSectionUbisoft => 'Ubisoft';

  @override
  String get ubisoftMenuOption => 'Ubisoft Connect';

  @override
  String get ubisoftMenuSubtitle =>
      'Installa o aggiungi il launcher Ubisoft Connect';

  @override
  String get ubisoftInfoHint =>
      'L\'accesso al tuo account Ubisoft si fa in Ubisoft Connect. Yalın scarica l\'installer ufficiale, lo installa con Wine e aggiunge il launcher alla libreria.';

  @override
  String get ubisoftInstalledStatus => 'Ubisoft Connect è installato.';

  @override
  String get ubisoftNotInstalledStatus => 'Ubisoft Connect non è installato.';

  @override
  String get ubisoftInstallButton => 'Installa Ubisoft Connect';

  @override
  String get ubisoftAddButton => 'Aggiungi Ubisoft Connect alla libreria';

  @override
  String get ubisoftWebsiteButton => 'Sito ufficiale Ubisoft';

  @override
  String get ubisoftDownloading => 'Download di Ubisoft Connect…';

  @override
  String get ubisoftDownloadTitle => 'Download di Ubisoft Connect';

  @override
  String get ubisoftInstalling => 'Installazione di Ubisoft Connect…';

  @override
  String get ubisoftInstallTitle => 'Installazione di Ubisoft Connect';

  @override
  String get ubisoftDownloadFailed =>
      'Download di Ubisoft Connect non riuscito.';

  @override
  String get ubisoftInstallFailed =>
      'Installazione di Ubisoft Connect non riuscita.';

  @override
  String get ubisoftAddedToLibrary => 'Ubisoft Connect aggiunto alla libreria.';

  @override
  String get typeUbisoft => 'Ubisoft Connect';

  @override
  String get originUbisoft => 'Ubisoft';

  @override
  String get settingsSectionExtras => 'Funzioni di gioco';

  @override
  String get extrasHint =>
      'Attiva solo le funzioni che vuoi usare. Sono disattivate per impostazione predefinita.';

  @override
  String get featurePlaytimeTitle => 'Tempo di gioco';

  @override
  String get featurePlaytimeHint =>
      'Registra la durata e la data dell\'ultimo avvio di ogni gioco.';

  @override
  String get featureSavesTitle => 'Backup dei salvataggi';

  @override
  String get featureSavesHint =>
      'Salva e ripristina le cartelle dei salvataggi nei prefissi Wine.';

  @override
  String get featureGamepadTitle => 'Controller';

  @override
  String get featureGamepadHint =>
      'Testa i pulsanti di un controller e scegli un profilo per gioco.';

  @override
  String get featurePerformanceTitle => 'Prestazioni';

  @override
  String get featurePerformanceHint =>
      'Mostra le opzioni MangoHud e GameMode per ogni gioco.';

  @override
  String get featureGameUpdatesTitle => 'Aggiornamenti dei giochi';

  @override
  String get featureGameUpdatesHint =>
      'Controlla all\'avvio gli aggiornamenti Steam ed Epic e li segnala nella libreria.';

  @override
  String get featureSteamAutoTitle => 'Giochi Steam automatici';

  @override
  String get featureSteamAutoHint =>
      'Aggiunge i giochi Steam installati alla libreria.';

  @override
  String get featureEpicAutoTitle => 'Giochi Epic automatici';

  @override
  String get featureEpicAutoHint =>
      'Aggiunge i giochi Epic installati alla libreria.';

  @override
  String get featureSyncButton => 'Sincronizza ora';

  @override
  String featureSyncDone(int count) {
    return '$count gioco/i aggiunto/i alla libreria.';
  }

  @override
  String get gameUpdateBadge => 'Aggiornamento disponibile';

  @override
  String get checkGameUpdatesButton => 'Controlla gli aggiornamenti dei giochi';

  @override
  String get gameUpdatesNone => 'Nessun aggiornamento dei giochi trovato.';

  @override
  String gameUpdatesFound(int count) {
    return '$count gioco/i con un aggiornamento disponibile.';
  }

  @override
  String get playtimeLabel => 'Tempo di gioco';

  @override
  String get playtimeNever => 'Mai avviato';

  @override
  String playtimeDuration(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String playtimeLastLaunch(String date) {
    return 'Ultimo avvio: $date';
  }

  @override
  String get savesButton => 'Salvataggi…';

  @override
  String savesTitle(String name) {
    return 'Salvataggi — $name';
  }

  @override
  String get savesIntro =>
      'Scegli le cartelle da salvare, poi crea un backup. Ripristina rimette i file salvati al loro posto.';

  @override
  String get savesNoPrefix => 'Nessun prefisso Wine trovato per questo gioco.';

  @override
  String get savesNoCandidates =>
      'Nessuna cartella di salvataggio trovata in questo prefisso.';

  @override
  String get savesSelectFolders => 'Cartelle da salvare';

  @override
  String get savesCreateBackup => 'Crea backup';

  @override
  String get savesBackupCreated => 'Backup creato.';

  @override
  String get savesBackupFailed => 'Backup non riuscito.';

  @override
  String get savesRestore => 'Ripristina';

  @override
  String get savesRestoreConfirmTitle => 'Ripristinare il backup?';

  @override
  String savesRestoreConfirmBody(String date) {
    return 'I file attuali di questo gioco saranno sostituiti dal backup del $date.';
  }

  @override
  String get savesRestored => 'Backup ripristinato.';

  @override
  String get savesRestoreFailed => 'Ripristino non riuscito.';

  @override
  String get savesDelete => 'Elimina';

  @override
  String get savesDeleteConfirm => 'Eliminare questo backup?';

  @override
  String get savesNoBackups => 'Nessun backup per questo gioco.';

  @override
  String savesBackupLabel(String date) {
    return '$date';
  }

  @override
  String get gamepadTestButton => 'Testa un controller';

  @override
  String get gamepadTestTitle => 'Test controller';

  @override
  String get gamepadNoDevice =>
      'Nessun controller rilevato. Collega un controller e riprova.';

  @override
  String get gamepadPressButton => 'Premi i pulsanti e muovi gli stick.';

  @override
  String get gamepadButtons => 'Pulsanti';

  @override
  String get gamepadAxes => 'Assi';

  @override
  String get gamepadProfileSection => 'Profilo del controller';

  @override
  String get gamepadProfileAuto => 'Automatico';

  @override
  String get gamepadProfileXbox => 'Xbox';

  @override
  String get gamepadProfilePlaystation => 'PlayStation';

  @override
  String get gamepadProfileNintendo => 'Nintendo';

  @override
  String get gamepadProfileHint =>
      'Il profilo Nintendo scambia le etichette dei pulsanti A/B e X/Y.';

  @override
  String get perfMangoHud => 'Mostra prestazioni (MangoHud)';

  @override
  String get perfGameMode => 'Attiva GameMode';

  @override
  String get perfMissingTools =>
      'MangoHud o GameMode non è installato. Installalo per attivare l\'opzione.';

  @override
  String get perfHint =>
      'Queste opzioni vengono applicate all\'avvio del gioco.';

  @override
  String get themeNameLight => 'Chiaro';

  @override
  String get bannerSizeLabel => 'Dimensione dei banner';

  @override
  String get bannerSizeSmall => 'Piccola';

  @override
  String get bannerSizeNormal => 'Normale';

  @override
  String get bannerSizeLarge => 'Grande';

  @override
  String get quickAccentLabel => 'Colore d\'accento';

  @override
  String get quickAccentHint =>
      'Crea un tema personalizzato dal tema attuale con questo colore d\'accento.';

  @override
  String get globalShortcutTitle => 'Scorciatoia da tastiera globale';

  @override
  String get globalShortcutHint =>
      'Apri Yalın con un tasto, anche quando un\'altra finestra è attiva. Configurato automaticamente su GNOME, KDE, XFCE, Cinnamon, MATE e LXQt.';

  @override
  String get globalShortcutEnable =>
      'Attiva la scorciatoia da tastiera globale';

  @override
  String get globalShortcutKeyLabel => 'Tasto';

  @override
  String get globalShortcutSaved => 'Scorciatoia da tastiera salvata.';

  @override
  String get globalShortcutFailed =>
      'Impossibile salvare la scorciatoia automaticamente. Aggiungi una scorciatoia a yalin nelle impostazioni del desktop.';

  @override
  String get importAppsTitle => 'Importa applicazioni';

  @override
  String get importAppsSubtitle =>
      'Importa una cartella Yalin-Applications-… creata su un altro PC.';

  @override
  String get importAppsButton => 'Importa applicazioni';

  @override
  String importAppsDone(int count) {
    return '$count applicazione/i importata/e.';
  }

  @override
  String get importAppsNone =>
      'Nessuna applicazione da importare in questa cartella.';

  @override
  String get importAppsFailed =>
      'Importazione impossibile: cartella di esportazione non valida.';

  @override
  String get importConfigTitle => 'Importa configurazione';

  @override
  String get importConfigSubtitle =>
      'Importa una cartella Yalin-Config-… (impostazioni, libreria).';

  @override
  String get importConfigButton => 'Importa configurazione';

  @override
  String get importConfigConfirmTitle => 'Importare la configurazione?';

  @override
  String get importConfigConfirmBody =>
      'Saranno aggiunte le impostazioni e le voci mancanti della libreria. Le tue voci attuali non vengono eliminate.';

  @override
  String importConfigDone(int count) {
    return 'Configurazione importata: $count voce/i.';
  }

  @override
  String get importConfigFailed =>
      'Importazione della configurazione non riuscita.';

  @override
  String get featureGamepadNavTitle => 'Navigazione con gamepad';

  @override
  String get featureGamepadNavHint =>
      'Usa il tasto direzionale o lo stick per spostarti, A per confermare, B per tornare indietro.';

  @override
  String get dxvkSection => 'DXVK e VKD3D';

  @override
  String get dxvkHint =>
      'DXVK migliora i giochi Direct3D 9, 10 e 11. VKD3D migliora i giochi Direct3D 12. Vengono copiati nel prefisso Wine di questo gioco.';

  @override
  String get dxvkName => 'DXVK';

  @override
  String get vkd3dName => 'VKD3D';

  @override
  String dxvkInstalled(String version) {
    return 'Installato: $version';
  }

  @override
  String get dxvkNotInstalled => 'Non installato';

  @override
  String get dxvkInstall => 'Installa';

  @override
  String get dxvkUpdate => 'Aggiorna';

  @override
  String get dxvkRemove => 'Disinstalla';

  @override
  String get dxvkWorking => 'Installazione in corso…';

  @override
  String get dxvkFailed =>
      'Installazione non riuscita. Controlla la connessione internet e il prefisso Wine.';

  @override
  String get dxvkRemoved => 'DXVK e VKD3D rimossi dal prefisso.';

  @override
  String get dxvkNoPrefix => 'Prefisso Wine non trovato per questo gioco.';

  @override
  String get gameUpdatesInstallButton => 'Installa aggiornamenti';

  @override
  String get gameUpdatesNoneFound => 'Nessun aggiornamento in sospeso.';

  @override
  String get gameUpdatesAll => 'Aggiorna tutto';

  @override
  String gameUpdateDone(String name) {
    return '$name è aggiornato.';
  }

  @override
  String gameUpdateFailed(String name) {
    return 'Aggiornamento di $name non riuscito.';
  }

  @override
  String gameUpdateNotSupported(String name) {
    return 'Aggiornamento automatico non possibile per $name.';
  }

  @override
  String get gameUpdateSteam =>
      'Steam installa l\'aggiornamento al prossimo avvio.';

  @override
  String gameUpdateWorking(String name) {
    return 'Aggiornamento di $name…';
  }

  @override
  String get settingsSectionEmulators => 'Emulatori';

  @override
  String get emulatorsHint =>
      'Yalın rileva gli emulatori installati. Aggiungi una cartella di giochi per creare le voci della libreria.';

  @override
  String get emulatorsDetected => 'Emulatori rilevati';

  @override
  String get emulatorsNone => 'Nessun emulatore rilevato.';

  @override
  String get emulatorsAddFolder => 'Aggiungi una cartella di giochi';

  @override
  String emulatorsScanDone(int count) {
    return '$count gioco/i aggiunto/i.';
  }

  @override
  String get emulatorsScanNone => 'Nessun gioco compatibile trovato.';

  @override
  String get emulatorNotInstalledTitle => 'Emulatore non installato';

  @override
  String emulatorNotInstalledBody(String ext) {
    return 'Installa un emulatore per i file .$ext con il gestore di pacchetti della tua distribuzione, poi riprova.';
  }

  @override
  String get originEmulator => 'Emulatore';

  @override
  String get diagnosticsButton => 'Controlla i prerequisiti';

  @override
  String get diagnosticsTitle => 'Diagnostica dei prerequisiti';

  @override
  String get diagnosticsHint =>
      'Controlla gli strumenti utili a Yalın e ai giochi.';

  @override
  String get diagnosticsOk => 'Pronto';

  @override
  String get diagnosticsMissing => 'Mancante';

  @override
  String get diagnosticsCheckGtk => 'GTK 3';

  @override
  String get diagnosticsCheckSqlite => 'SQLite';

  @override
  String get diagnosticsCheckXdg => 'xdg-open';

  @override
  String get diagnosticsCheckTerminal => 'Terminale';

  @override
  String get diagnosticsCheckWine => 'Wine';

  @override
  String get diagnosticsCheckVulkan => 'Vulkan';

  @override
  String get diagnosticsCheckGpu => 'Scheda grafica';

  @override
  String get diagnosticsInstallHint =>
      'Installalo con il gestore di pacchetti della tua distribuzione.';

  @override
  String get diagnosticsVulkanHint => 'Vulkan è necessario per DXVK e VKD3D.';

  @override
  String get diagnosticsAllOk =>
      'Tutti i prerequisiti principali sono presenti.';

  @override
  String get dxvkInvalidPrefix =>
      'Prefisso Wine non valido: manca user.reg. Avvia il gioco una volta per creare il prefisso.';

  @override
  String get dxvkZstdMissing =>
      'zstd è necessario per installare VKD3D. Installalo con il gestore di pacchetti della tua distribuzione.';

  @override
  String get uiSoundsTitle => 'Suoni dell\'interfaccia';

  @override
  String get uiSoundsHint =>
      'Suoni brevi e neutri per clic, navigazione, interruttori e conferme. Nessun suono di gioco.';
}
