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
  String get validate => 'Confirmar';

  @override
  String get close => 'Fechar';

  @override
  String get save => 'Guardar';

  @override
  String get install => 'Instalar';

  @override
  String get later => 'Mais tarde';

  @override
  String get update => 'Atualizar';

  @override
  String get searchHint => 'Pesquisar uma aplicação ou comando...';

  @override
  String get noResults => 'Sem resultados';

  @override
  String get settingsTooltip => 'Definições (Ctrl+,)';

  @override
  String get addAppTooltip => 'Adicionar uma aplicação (Ctrl+O)';

  @override
  String get noCategory => 'Sem categoria';

  @override
  String indexingError(String error) {
    return 'Erro de indexação: $error';
  }

  @override
  String get installedAppTitle => 'Aplicação já instalada';

  @override
  String get searchPlaceholder => 'Pesquisar...';

  @override
  String get noAppFound => 'Nenhuma aplicação encontrada';

  @override
  String get lutrisGameTitle => 'Jogo via Lutris';

  @override
  String get lutrisSearchHint => 'Nome do jogo (catálogo Lutris online)...';

  @override
  String get typeToSearchLutris =>
      'Escreve pelo menos 2 letras para ver os jogos';

  @override
  String get noLutrisGameFound => 'Nenhum jogo encontrado';

  @override
  String get categoryLabel => 'Categoria';

  @override
  String get categoryGames => 'Jogos';

  @override
  String get categoryUtility => 'Utilitário';

  @override
  String get rawgSearching => 'A procurar o género (RAWG)...';

  @override
  String get rawgSuggestedGenre => 'Género sugerido (RAWG)';

  @override
  String get rawgUnreachable => 'RAWG inacessível ou chave inválida.';

  @override
  String get checkMyKey => 'Verificar a minha chave';

  @override
  String get subcategoryLabel => 'Subcategoria (opcional)';

  @override
  String get createDesktopEntryLabel =>
      'Adicionar ao menu de aplicações (.desktop)';

  @override
  String get createBundleLabel => 'Criar um pacote exportável (para partilhar)';

  @override
  String get newYalinVersionTitle => 'Nova versão do Yalın';

  @override
  String newYalinVersionBody(String version, String current) {
    return 'O Yalın $version está disponível (tens $current).\n\nTransferir e instalar agora num terminal?';
  }

  @override
  String get updatesAvailableTitle => 'Atualizações disponíveis';

  @override
  String updatesAvailableBody(String list) {
    return 'Atualização disponível para: $list.\n\nExecutar a atualização agora num terminal (será pedida a tua palavra-passe)?';
  }

  @override
  String get yalinUpdateOpened => 'Terminal aberto para a atualização.';

  @override
  String get yalinUpdateNoPackageOrTerminal =>
      'Nenhum pacote disponível para a tua distribuição, ou nenhum terminal gráfico encontrado.';

  @override
  String get settingsTitle => 'Definições';

  @override
  String get autoCategorizationSection => 'CATEGORIZAÇÃO AUTOMÁTICA';

  @override
  String get rawgExplanation =>
      'Opcional — permite ao Yalın sugerir automaticamente categoria/género através da base de dados pública RAWG (videojogos). Chave gratuita em rawg.io/apidocs.\nO Yalın só consulta o RAWG online quando adicionas um jogo, nunca em segundo plano.';

  @override
  String get rawgApiKeyLabel => 'Chave API RAWG';

  @override
  String get aboutSection => 'SOBRE';

  @override
  String yalinVersionLabel(String version) {
    return 'Yalın — versão $version';
  }

  @override
  String get aboutBody =>
      'Desenvolvido por HARPUTOGLU David Yilmaz, com assistência de IA.\nLicença GPLv3 — ver o ficheiro LICENSE.\nContacto: kasparof57@gmail.com';

  @override
  String yalinUpToDate(String version) {
    return 'O Yalın está atualizado ($version).';
  }

  @override
  String get checkForUpdatesButton => 'Verificar atualizações';

  @override
  String get addToYalinTitle => 'Adicionar ao Yalın';

  @override
  String get browseFileOption => 'Procurar um ficheiro';

  @override
  String get browseFileSubtitle => '.swf, .exe, .appimage, .sh...';

  @override
  String get installedAppOption => 'Aplicação já instalada';

  @override
  String get installedAppSubtitle =>
      'Escolher entre as apps detetadas neste sistema';

  @override
  String get scummvmGameOption => 'Jogo ScummVM';

  @override
  String get scummvmGameSubtitle => 'Pasta de um jogo clássico point-and-click';

  @override
  String get lutrisGameOption => 'Jogo via Lutris';

  @override
  String get lutrisGameSubtitle =>
      'Catálogo comunitário Lutris (instalação delegada ao Lutris)';

  @override
  String alreadyAddedMessage(String name) {
    return '$name já está na tua biblioteca.';
  }

  @override
  String addedSearchToLaunch(String name) {
    return '$name adicionado — procura-o para o iniciar.';
  }

  @override
  String categorizeQuestion(String name) {
    return '$name — em que categoria?';
  }

  @override
  String get lutrisNotInstalledTitle => 'Lutris não instalado';

  @override
  String get lutrisNotInstalledBody =>
      'O Lutris é necessário para instalar jogos do seu catálogo comunitário. É o próprio Lutris que trata da instalação (motor de scripts próprio, não reimplementado pelo Yalın).';

  @override
  String get classicInstallOption => 'Instalação clássica';

  @override
  String get viaFlatpakOption => 'Via Flatpak';

  @override
  String get lutrisTerminalOpened =>
      'Terminal aberto. Assim que o Lutris estiver instalado, repete a adição de um jogo Lutris.';

  @override
  String get noTerminalFound =>
      'Nenhum terminal gráfico encontrado neste sistema.';

  @override
  String get scummvmNotInstalledTitle => 'ScummVM não instalado';

  @override
  String get scummvmNotInstalledBody =>
      'O ScummVM é necessário para iniciar este tipo de jogo. Instalar agora (repositórios oficiais Fedora, num terminal onde verás cada comando)?';

  @override
  String get scummvmCategorizeTitle => 'Jogo ScummVM — em que categoria?';

  @override
  String get scummvmTerminalOpened =>
      'Terminal aberto. Assim que a instalação terminar, repete a adição do jogo ScummVM.';

  @override
  String get windowsFilesystemBlocked =>
      'Este ficheiro está num disco em formato Windows (NTFS/exFAT/FAT). As permissões Linux (execução, prefixos Wine) não funcionam corretamente aí.\n\nO Yalın não consegue gerir este ficheiro enquanto estiver neste disco — move-o para uma partição ext4 ou btrfs, ou reformata este disco para um sistema de ficheiros Linux.';

  @override
  String get windowsFilesystemBlockedFolder =>
      'Esta pasta está num disco em formato Windows (NTFS/exFAT/FAT). Move-a para uma partição ext4 ou btrfs.';

  @override
  String unsupportedFileType(String ext) {
    return 'Tipo de ficheiro ainda não suportado (.$ext).';
  }

  @override
  String get ruffleNotInstalledMessage =>
      'O Ruffle não está instalado (ou não está no PATH). Instala-o em https://ruffle.rs e tenta novamente.';

  @override
  String get ruffleDownloading =>
      'O Ruffle ainda não está instalado — a transferir agora (pode demorar um pouco consoante a tua ligação)...';

  @override
  String get ruffleInstallFailed =>
      'Não foi possível instalar o Ruffle automaticamente (sem rede?). Instala-o manualmente em https://ruffle.rs e tenta novamente.';

  @override
  String get swfDetected =>
      'Ficheiro Flash (.swf) detetado. Escolhe a categoria e as definições do Ruffle.';

  @override
  String get appimageDetected =>
      'AppImage detetada — torná-la executável e iniciar?';

  @override
  String get shDetected =>
      'Script (.sh) detetado. Escolhe a categoria e como o iniciar.';

  @override
  String exeDetected(String handler) {
    return 'Ficheiro Windows (.exe) detetado — abrir com $handler?';
  }

  @override
  String get handlerWine => 'Wine';

  @override
  String get handlerCrossOver => 'CrossOver';

  @override
  String get handlerWineZGUI => 'WineZGUI';

  @override
  String get directLaunch => 'Início direto';

  @override
  String get alreadyInstalledOnSystem => 'Já instalado neste sistema';

  @override
  String get dedicatedPrefixGui => 'Prefixo dedicado + interface gráfica';

  @override
  String get whichToolTitle => 'Abrir com que ferramenta?';

  @override
  String get wineHqNotYetAvailableTitle =>
      'Repositório WineHQ ainda não disponível';

  @override
  String wineHqFallbackBody(String versions, String target) {
    return 'O WineHQ ainda não tem um repositório para a tua versão exata.\n\nVersões disponíveis no WineHQ: $versions\n\nUsar \"$target\" em vez disso (pode funcionar mas não é garantido)? Caso contrário, cancela e tenta novamente quando o WineHQ tiver publicado a tua.';
  }

  @override
  String get cancelIWait => 'Cancelar, eu espero';

  @override
  String useAnywayButton(String target) {
    return 'Usar $target mesmo assim';
  }

  @override
  String get warningTitle => 'Aviso';

  @override
  String get wineRiskBody =>
      'A instalação do WineHQ adiciona um repositório de terceiros ao teu sistema e instala pacotes não fornecidos pela Fedora. Em casos raros, isto pode causar conflitos de pacotes ou instabilidade.\n\nO Yalın executa os comandos num terminal visível, com a tua própria palavra-passe — mas esta instalação é feita POR TUA CONTA E RISCO. Nem o Yalın nem o seu autor são responsáveis por eventuais problemas causados pelo próprio WineHQ.';

  @override
  String get understoodContinue => 'Entendi, continuar';

  @override
  String get wineNotDetectedTitle => 'Wine não detetado';

  @override
  String get stableRecommended => 'Estável (recomendado)';

  @override
  String get nativePackageSubtitle => 'Pacote nativo da tua distribuição';

  @override
  String get stagingOption => 'Staging';

  @override
  String get stagingSubtitle => 'Repositório WineHQ, patches adicionais';

  @override
  String get develOption => 'Devel';

  @override
  String get develSubtitle => 'Repositório WineHQ, versão de desenvolvimento';

  @override
  String get winezguiSubtitle =>
      'Wine + interface gráfica, prefixo dedicado por jogo';

  @override
  String get wineInstallOpened =>
      'Terminal aberto para a instalação. Assim que terminar, reinicia este ficheiro .exe para o executar com Wine.';

  @override
  String get wineNoRepoNetworkError =>
      'Não foi possível contactar o servidor WineHQ para verificar as versões disponíveis (sem rede?). Tenta novamente mais tarde.';

  @override
  String get installWineZguiTitle => 'Instalar WineZGUI';

  @override
  String get classicInstallRecommended => 'Instalação clássica (recomendada)';

  @override
  String get fromGithubSources => 'A partir das fontes do GitHub — sem Flatpak';

  @override
  String get flatpakVersionOption => 'Versão Flatpak';

  @override
  String get viaFlathub =>
      'Via Flathub — runtime partilhado com outras apps Flatpak';

  @override
  String get bothOption => 'Ambas';

  @override
  String get bothSubtitle => 'Instala ambas as versões em paralelo';

  @override
  String get wineZguiInstallOpened =>
      'Terminal aberto para a instalação. Assim que terminar, reinicia este ficheiro .exe.';

  @override
  String get afterLaunchSection => 'APÓS INICIAR UMA APLICAÇÃO';

  @override
  String get afterLaunchStay => 'Manter aberto';

  @override
  String get afterLaunchHide => 'Ocultar a janela';

  @override
  String get afterLaunchQuit => 'Sair do Yalın';

  @override
  String get afterLaunchHint =>
      '«Ocultar» mantém o Yalın ativo em segundo plano: inicia-o novamente (menu ou atalho) para voltar a mostrar a janela. Esc fecha o Yalın, exceto no modo «Ocultar».';

  @override
  String get dosboxNotInstalledTitle => 'DOSBox não instalado';

  @override
  String get dosboxNotInstalledBody =>
      'O DOSBox é necessário para executar jogos MS-DOS. Instalar agora (num terminal onde verás cada comando)?';

  @override
  String get dosboxTerminalOpened =>
      'Terminal aberto. Assim que o DOSBox estiver instalado, repete a adição do jogo.';

  @override
  String get dosDetected => 'Jogo MS-DOS detetado — executá-lo com o DOSBox?';

  @override
  String get dosSpeedTitle => 'Velocidade do jogo';

  @override
  String get dosSpeedAuto => 'Automática';

  @override
  String get dosSpeedSlow => 'Lenta (≈ 286)';

  @override
  String get dosSpeedNormal => 'Normal (≈ 386)';

  @override
  String get dosSpeedFast => 'Rápida (≈ 486)';

  @override
  String get dosSpeedMax => 'Máxima';

  @override
  String get dosSpeedHint => 'No jogo: Ctrl+F11 abranda, Ctrl+F12 acelera.';

  @override
  String editEntryTitle(String name) {
    return 'Editar $name';
  }

  @override
  String get editEntryTooltip => 'Editar (F2)';

  @override
  String get bannerSection => 'IMAGEM / BANNER';

  @override
  String get bannerNone => 'Sem imagem';

  @override
  String get bannerChange => 'Escolher uma imagem…';

  @override
  String get bannerAuto => 'Automática (Steam)';

  @override
  String get bannerRemove => 'Remover imagem';

  @override
  String get bannerAutoNeedsKey =>
      'Adiciona primeiro a tua chave RAWG nas Definições.';

  @override
  String get bannerAutoNotFound => 'Nenhuma imagem encontrada para este nome.';

  @override
  String get speedSection => 'VELOCIDADE (DOSBOX)';

  @override
  String get rawgCredit => 'Dados e imagens: RAWG';

  @override
  String get isolateDataLabel =>
      'Manter os dados na pasta da aplicação (não no disco principal)';

  @override
  String get wineRunnersSection => 'VERSÕES DO WINE';

  @override
  String get wineRunnersManage => 'Gerir as versões do Wine…';

  @override
  String get wineRunnersTitle => 'Versões do Wine';

  @override
  String get wineRunnersHint =>
      'Versões privadas do Wine, instaladas sem root em ~/.local/share/yalin/wine (várias centenas de MB cada). Tu escolhes qual usar em cada aplicação.';

  @override
  String get wineRunnersInstalled => 'INSTALADAS';

  @override
  String get wineRunnersAvailable => 'DISPONÍVEIS ONLINE';

  @override
  String get wineRunnersNoneInstalled => 'Nenhuma versão privada instalada.';

  @override
  String get wineRunnersFetching => 'A procurar as versões disponíveis...';

  @override
  String get wineRunnersFetchFailed =>
      'Não foi possível obter a lista (sem rede, ou limite do GitHub atingido). Tenta novamente mais tarde.';

  @override
  String get wineRunnersInstalledBadge => 'Instalada';

  @override
  String wineRunnersDownloading(int percent) {
    return 'A transferir… $percent%';
  }

  @override
  String get wineRunnersVerifying => 'A verificar…';

  @override
  String get wineRunnersExtracting => 'A extrair…';

  @override
  String wineRunnersInstallFailed(String name) {
    return 'Falha na instalação de $name.';
  }

  @override
  String get wineRunnersDeleteTooltip => 'Eliminar esta versão';

  @override
  String get wineRunnersSystem => 'Wine do sistema';

  @override
  String get wineRunnerChoiceSubtitle => 'Versão privada do Yalın';

  @override
  String get wineVersionSection => 'VERSÃO DO WINE';

  @override
  String get makeExecOption => 'Tornar executáveis os ficheiros de uma pasta';

  @override
  String get makeExecSubtitle =>
      'Binários e scripts de um jogo Linux descompactado';

  @override
  String get makeExecNone => 'Nenhum ficheiro a tornar executável nesta pasta.';

  @override
  String get makeExecConfirmTitle => 'Tornar executáveis?';

  @override
  String makeExecConfirmBody(int count, String list) {
    return '$count ficheiro(s) serão tornados executáveis (binários e scripts):\n\n$list';
  }

  @override
  String get makeExecApply => 'Tornar executáveis';

  @override
  String makeExecDone(int count) {
    return '$count ficheiro(s) tornados executáveis.';
  }

  @override
  String get pickFileTitle => 'Escolher um ficheiro';

  @override
  String get pickFileAccept => 'Abrir';

  @override
  String get pickFolderTitle => 'Escolher uma pasta';

  @override
  String get pickFolderAccept => 'Escolher';

  @override
  String get windowMinimize => 'Minimizar';

  @override
  String get windowMaximize => 'Maximizar / restaurar';

  @override
  String launchingApp(String name) {
    return 'A iniciar $name…';
  }

  @override
  String get settingsSectionGeneral => 'Geral';

  @override
  String get settingsSectionWindow => 'Janela';

  @override
  String get settingsSectionLibrary => 'Biblioteca';

  @override
  String get settingsSectionWine => 'Wine';

  @override
  String get settingsSectionOnline => 'Categorização online';

  @override
  String get settingsSectionUpdates => 'Atualizações';

  @override
  String get settingsSectionAbout => 'Sobre';

  @override
  String get languageLabel => 'Idioma';

  @override
  String get languageSystem => 'Idioma do sistema';

  @override
  String get windowStyleLabel => 'Estilo da janela';

  @override
  String get windowStyleNormal => 'Janela normal (barra de título)';

  @override
  String get windowStyleFrameless => 'Sem bordas (estilo lançador)';

  @override
  String get windowStyleHint =>
      'A janela normal pode ser minimizada, maximizada, fechada e redimensionada como qualquer aplicação. O modo sem bordas mostra os seus próprios botões no canto superior direito; redimensiona-o arrastando as margens.';

  @override
  String get libraryManageButton => 'Gerir a minha biblioteca…';

  @override
  String get libraryHint =>
      'Muda o nome, muda a categoria, edita o comando de arranque ou elimina aplicações e jogos.';

  @override
  String get openDataFolder => 'Abrir a pasta de dados do Yalın';

  @override
  String get autoBannerToggle => 'Buscar banners automaticamente';

  @override
  String get rawgKeySaved => 'Chave guardada.';

  @override
  String get checkUpdatesOnStart => 'Verificar atualizações ao iniciar';

  @override
  String get libraryTitle => 'A minha biblioteca';

  @override
  String get librarySearchHint => 'Filtrar por nome ou categoria...';

  @override
  String get libraryEmpty =>
      'A tua biblioteca está vazia. Adiciona aplicações com «+».';

  @override
  String libraryCount(int count) {
    return '$count item(ns)';
  }

  @override
  String get selectAll => 'Selecionar tudo';

  @override
  String selectedCount(int count) {
    return '$count selecionado(s)';
  }

  @override
  String get bulkCategoryButton => 'Mudar categoria…';

  @override
  String bulkCategoryTitle(int count) {
    return 'Mudar a categoria de $count item(ns)';
  }

  @override
  String get deleteButton => 'Eliminar';

  @override
  String get deleteEntriesTitle => 'Remover da biblioteca?';

  @override
  String deleteEntriesBody(int count) {
    return '$count item(ns) serão removidos do Yalın. Os ficheiros em si não são eliminados.';
  }

  @override
  String deleteOneBody(String name) {
    return '$name será removido do Yalın. Os ficheiros em si não são eliminados.';
  }

  @override
  String get editNameLabel => 'Nome';

  @override
  String get editCommandLabel => 'Comando de arranque';

  @override
  String get editCommandHint =>
      'Avançado: só a alteres se souberes o que estás a fazer.';

  @override
  String get openFolderButton => 'Abrir a pasta';

  @override
  String get editMenuItem => 'Editar…';

  @override
  String get settingsSectionDos => 'DOS e QBasic';

  @override
  String get qbasicDetected =>
      'Programa QBasic (.bas) detetado — executá-lo com o DOSBox?';

  @override
  String get qbasicNeedExeTitle => 'QBASIC.EXE necessário';

  @override
  String get qbasicNeedExeBody =>
      'Para executar um programa QBasic, o Yalın precisa da tua cópia do QBASIC.EXE (incluída no MS-DOS 5/6.22 e no Windows 95/98). Será copiada para a pasta de dados do Yalın, apenas uma vez.';

  @override
  String get qbasicPickExe => 'Escolher QBASIC.EXE…';

  @override
  String get qbasicBadFile => 'Este ficheiro não é QBASIC.EXE (nem QB.EXE).';

  @override
  String qbasicShortName(String name) {
    return 'O nome «$name» não serve para o DOS (máximo de 8 caracteres antes da extensão, sem espaços). Muda o nome do ficheiro (por exemplo GORILLAS.BAS) e tenta novamente.';
  }

  @override
  String get qbasicPathLabel => 'QBASIC.EXE em uso';

  @override
  String get qbasicNotSet => 'Não definido';

  @override
  String get qbasicRemove => 'Remover';

  @override
  String get qbasicHint =>
      'O QBasic é a antiga linguagem de programação da Microsoft para MS-DOS. Para executar um jogo QBasic (ficheiro .bas), o Yalın precisa do programa QBASIC.EXE, que a Microsoft não permite distribuir. Se tiveres uma cópia (MS-DOS 5/6.22, Windows 95/98…), clica em «Escolher QBASIC.EXE…»: o Yalın copia-a para a sua pasta e usa-a para todos os teus jogos .bas. Quando um programa termina, o QBasic volta ao seu editor: fecha simplesmente a janela do DOSBox. Não jogas jogos QBasic? Podes ignorar esta página.';

  @override
  String get installerMenuOption => 'Instalar um programa Windows';

  @override
  String get installerMenuSubtitle =>
      'Ficheiros de instalação .exe ou .msi (via Wine)';

  @override
  String get installerLooksTitle => 'Programa de instalação?';

  @override
  String installerLooksBody(String name) {
    return '«$name» parece um programa de instalação. Queres instalá-lo (o Yalın encontrará depois o programa instalado para o adicionar à tua biblioteca) ou executá-lo tal como está?';
  }

  @override
  String get installerRunAsIs => 'Executar tal como está';

  @override
  String get wineRequiredTitle => 'Wine necessário';

  @override
  String get wineRequiredBody =>
      'O Wine é necessário para instalar programas Windows. Transfere uma versão do Wine sem root («Gerir as versões do Wine») ou instala o Wine com o gestor de pacotes da tua distribuição.';

  @override
  String get installerPrefixTitle => 'Onde instalar o programa?';

  @override
  String get installerPrefixBody =>
      'O Yalın cria um ambiente Wine dedicado a este programa (várias centenas de MB). Podes colocá-lo noutro disco para não sobrecarregar o disco principal.';

  @override
  String get installerPrefixDefault => 'Pasta predefinida do Yalın';

  @override
  String get installerPrefixChoose => 'Escolher outra pasta…';

  @override
  String get installerWaitTitle => 'A instalar…';

  @override
  String get installerWaitBody =>
      'Termina a instalação na janela que acabou de abrir. O Yalın continua depois sozinho. (O primeiro arranque pode demorar: o Wine está a preparar o seu ambiente.)';

  @override
  String get installerStopWaiting => 'Deixar de esperar';

  @override
  String get installerFoundTitle => 'Programas instalados';

  @override
  String get installerFoundBody =>
      'Escolhe os programas a adicionar à tua biblioteca:';

  @override
  String installerNothingFound(String path) {
    return 'Nenhum programa novo detetado no ambiente Wine:\n$path\n\nSe a instalação teve êxito, adiciona o seu .exe com «Procurar um ficheiro».';
  }

  @override
  String get installerAddSelected => 'Adicionar';

  @override
  String installerAdded(int count) {
    return '$count programa(s) adicionado(s).';
  }

  @override
  String get optShellSection => 'ARRANQUE DO SCRIPT';

  @override
  String get optTerminalShow => 'Mostrar um terminal';

  @override
  String get optTerminalInDir => 'Abrir o terminal na pasta do programa';

  @override
  String get optRuffleSection => 'DEFINIÇÕES DO RUFFLE';

  @override
  String get optQuality => 'Qualidade da imagem';

  @override
  String get optQualityLow => 'Baixa';

  @override
  String get optQualityMedium => 'Média';

  @override
  String get optQualityHigh => 'Alta';

  @override
  String get optQualityBest => 'Máxima';

  @override
  String get optFullscreen => 'Ecrã inteiro';

  @override
  String get optNoGui => 'Ocultar a barra de menus do Ruffle';

  @override
  String get optGraphics => 'Renderização gráfica';

  @override
  String get optGraphicsHint => 'Se o jogo não abrir, experimenta «OpenGL».';

  @override
  String get optFrameRate => 'Velocidade do jogo (imagens por segundo)';

  @override
  String get optFrameRateHint =>
      'Deixa vazio para manter a velocidade original do jogo. Quanto mais baixo o número, mais lento o jogo.';

  @override
  String get launchFailedTitle => 'O programa parou';

  @override
  String launchFailedBody(String name, int code) {
    return '$name parou logo após iniciar (código $code). Isto foi o que mostrou:';
  }

  @override
  String get launchNoOutput => '(o programa não mostrou nenhuma mensagem)';

  @override
  String get settingsSectionLaunch => 'Arranque dos programas';

  @override
  String get shDefaultsTitle => 'Scripts (.sh)';

  @override
  String get shDefaultsHint =>
      'Definições aplicadas por predefinição ao adicionares um script. Também as podes escolher script a script, ao adicionar ou mais tarde com «Editar».';

  @override
  String get askFileAtLaunch => 'Pedir um ficheiro em cada arranque';

  @override
  String get askFileAtLaunchHint =>
      'O Yalın abre uma janela para escolher um ficheiro e depois inicia o programa com esse ficheiro como argumento.';

  @override
  String get battleNetSection => 'Battle.net (opcional)';

  @override
  String get battleNetHint =>
      'Para abrir diretamente um jogo instalado pelo Battle.net, adiciona o código abaixo (ex. WoW para World of Warcraft, D3 para Diablo III). O comando mantém a mesma pasta Wine.';

  @override
  String get battleNetGameLabel => 'Código do jogo (ex. WoW, D3)';

  @override
  String get battleNetAddArg => 'Adicionar o argumento ao arranque';

  @override
  String get lutrisOnlineSection => 'Lutris (online)';

  @override
  String get lutrisOnlineSubtitle => 'Instalar ou iniciar via Lutris';

  @override
  String get settingsSectionGog => 'GOG.com';

  @override
  String get gogHint =>
      'Liga a tua conta GOG para ver e instalar os teus jogos. O Yalın descarrega e atualiza o gogdl sozinho, sem pacotes do sistema.';

  @override
  String get gogLoginButton => 'Iniciar sessão na GOG';

  @override
  String get gogLogoutButton => 'Terminar sessão';

  @override
  String get gogLoggedIn => 'Sessão iniciada na GOG';

  @override
  String get gogNotLoggedIn => 'Sem sessão na GOG';

  @override
  String get gogLoginTitle => 'Início de sessão na GOG';

  @override
  String get gogLoginBody =>
      '1. O navegador abre a página de início de sessão da GOG.\n2. Depois de iniciares sessão, copia o endereço da página (contém code=...) ou apenas o código.\n3. Cola-o abaixo e confirma.';

  @override
  String get gogLoginFieldLabel => 'Código ou endereço de retorno';

  @override
  String get gogLoginAction => 'Confirmar início de sessão';

  @override
  String get gogLoginFailed =>
      'Não foi possível iniciar sessão na GOG. Verifica o código e tenta de novo.';

  @override
  String get gogGamesButton => 'Os meus jogos GOG';

  @override
  String get gogGamesTitle => 'Os meus jogos GOG';

  @override
  String get gogGamesEmpty => 'Nenhum jogo encontrado nesta conta GOG.';

  @override
  String get gogGamesLoading => 'A carregar os teus jogos GOG…';

  @override
  String get gogGamesError =>
      'Não foi possível obter a lista de jogos GOG (sessão ou rede).';

  @override
  String get gogRetry => 'Tentar de novo';

  @override
  String get gogMenuOption => 'Jogo GOG.com';

  @override
  String get gogMenuSubtitle =>
      'Descarregar e instalar um jogo da tua conta GOG';

  @override
  String gogInstallTitle(String name) {
    return 'Instalar $name';
  }

  @override
  String get gogInstallBody => 'Escolhe onde descarregar e instalar o jogo.';

  @override
  String get gogInstallDefault => 'Pasta predefinida do Yalın';

  @override
  String get gogInstallChoose => 'Escolher outra pasta…';

  @override
  String gogDownloading(String name) {
    return 'A descarregar e instalar $name…';
  }

  @override
  String gogDownloadFailed(String name) {
    return 'Falha ao descarregar $name.';
  }

  @override
  String gogNoExe(String path) {
    return 'Jogo descarregado em $path, mas não foi encontrado nenhum programa .exe.';
  }

  @override
  String gogInstalled(String name) {
    return '$name adicionado à biblioteca.';
  }

  @override
  String get gogGogdlMissing =>
      'Não foi possível descarregar o gogdl (sem rede?).';

  @override
  String get gogSearchHint => 'Procurar um jogo';

  @override
  String gogVersionLabel(String version) {
    return 'gogdl $version';
  }

  @override
  String yalinUpdateReady(String version) {
    return 'A atualização $version está pronta. Instala-se sozinha na próxima vez que iniciares o Yalın.';
  }

  @override
  String get yalinAutoUpdateHint =>
      'O Yalın atualiza-se sozinho em segundo plano, sem palavra-passe. A nova versão fica ativa no próximo arranque.';

  @override
  String get offlineImportButton => 'Já tenho os ficheiros de instalação…';

  @override
  String get offlineImportTitle => 'Instalador offline';

  @override
  String offlineImportFound(String count) {
    return 'Encontrado(s) $count ficheiro(s) .bin junto ao instalador. O Yalın vai iniciar a instalação com Wine a partir desta pasta.';
  }

  @override
  String get offlineImportNoBin =>
      'Nenhum ficheiro .bin encontrado junto ao instalador. Continua se for normal (por exemplo, para um .msi).';

  @override
  String get offlineMenuOption => 'Instalador offline (GOG…)';

  @override
  String get offlineMenuSubtitle =>
      'Instalar com ficheiros .exe e .bin já descarregados';

  @override
  String gogPlatformTitle(String name) {
    return 'Escolher a versão de $name';
  }

  @override
  String get gogPlatformLinux => 'Versão nativa para Linux';

  @override
  String get gogPlatformLinuxHint =>
      'Descarregada para Linux, iniciada diretamente sem Wine.';

  @override
  String get gogPlatformWindows => 'Versão Windows (Wine)';

  @override
  String get gogPlatformWindowsHint =>
      'Descarregada para Windows, iniciada com Wine.';

  @override
  String gogNoLinuxExe(String path) {
    return 'Jogo descarregado em $path, mas não foi encontrado nenhum programa executável Linux.';
  }

  @override
  String get bannerFromFolder => 'Escolher da pasta…';

  @override
  String get bannerFromFolderTitle => 'Imagens encontradas na pasta';

  @override
  String get optRunInDir => 'Executar na pasta da aplicação';

  @override
  String get searchImagesLabel => 'Procurar imagens na pasta';

  @override
  String get labelFileType => 'Tipo de arquivo';

  @override
  String get labelOrigin => 'Origem';

  @override
  String get typeShellScript => 'Script shell (.sh)';

  @override
  String get typeFlashSwf => 'Animação Flash (.swf)';

  @override
  String get typeAppImage => 'Aplicação AppImage (.AppImage)';

  @override
  String get typeWindowsExe => 'Programa Windows (.exe)';

  @override
  String get typeDosProgram => 'Programa MS-DOS';

  @override
  String get typeQBasic => 'Programa QBasic (.bas)';

  @override
  String get typeLinuxBinary => 'Binário Linux';

  @override
  String get typeLutrisGame => 'Jogo Lutris';

  @override
  String get typeScummVmGame => 'Jogo ScummVM';

  @override
  String get typeDesktopApp => 'Aplicação Linux (.desktop)';

  @override
  String get typeUnknown => 'Arquivo';

  @override
  String get originLocalFile => 'Arquivo local';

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
  String get originUnknown => 'Desconhecida';

  @override
  String get launchTooltip => 'Iniciar';

  @override
  String get steamMenuOption => 'Jogo Steam';

  @override
  String get steamMenuSubtitle => 'Adicionar um jogo Steam já instalado';

  @override
  String get steamGamesTitle => 'Jogos Steam instalados';

  @override
  String get steamGamesEmpty =>
      'Nenhum jogo Steam instalado encontrado. Verifique se o Steam está instalado.';

  @override
  String get steamGamesLoading => 'Procurando jogos Steam…';

  @override
  String get typeSteamGame => 'Jogo Steam';

  @override
  String get battlenetMenuOption => 'Battle.net (Blizzard)';

  @override
  String get battlenetMenuSubtitle =>
      'Instalar ou adicionar o launcher Battle.net';

  @override
  String get battlenetDownloadTitle => 'Instalação do Battle.net';

  @override
  String get battlenetDownloading => 'Baixando o instalador do Battle.net…';

  @override
  String get battlenetDownloadFailed => 'O download do Battle.net falhou.';

  @override
  String get battlenetInstallTitle => 'Instalação do Battle.net';

  @override
  String get battlenetInstalling =>
      'Instalando o launcher Battle.net com Wine…';

  @override
  String get battlenetInstallFailed =>
      'Não foi possível instalar o Battle.net (launcher não encontrado).';

  @override
  String get typeBattleNet => 'Launcher Battle.net';

  @override
  String get originBattleNet => 'Blizzard · Battle.net (Wine)';

  @override
  String get gogToolDownloading => 'Baixando o gogdl…';

  @override
  String get gogInstallFolderLabel => 'Pasta de instalação';

  @override
  String get gogInstallDlcs => 'Instalar também os DLC';

  @override
  String get gogInstallLanguage => 'Idioma do jogo';

  @override
  String get gogViewStore => 'Ver a página GOG (vídeos, imagens)';

  @override
  String get archiveMenuOption => 'Importar um arquivo comprimido';

  @override
  String get archiveMenuSubtitle =>
      'ZIP, 7Z, RAR, TAR…: extrair e adicionar o jogo ou o utilitário';

  @override
  String archiveDetected(String name) {
    return 'Arquivo detetado: $name';
  }

  @override
  String get archiveBody =>
      'Yalın extrai o arquivo nesta pasta e procura o programa para adicionar à biblioteca.';

  @override
  String get archiveFolderLabel => 'Pasta de instalação';

  @override
  String get archiveExtract => 'Extrair';

  @override
  String archiveExtracting(String name) {
    return 'A extrair $name…';
  }

  @override
  String get archiveExtractFailed => 'Não é possível extrair o arquivo.';

  @override
  String get archiveMissingTool =>
      'Instala uma ferramenta de extração (unzip, 7zip/7z ou unrar) e tenta novamente.';

  @override
  String archiveNoProgram(String folder) {
    return 'Arquivo extraído para $folder, mas não foi encontrado nenhum programa para abrir.';
  }

  @override
  String get archiveChooseTitle => 'Escolhe o programa a adicionar';

  @override
  String get binaryDetected => 'Binário Linux detetado';

  @override
  String get settingsSectionExport => 'Exportar e importar';

  @override
  String get exportHint =>
      'Exporta as tuas aplicações e a configuração do Yalın para um disco externo formatado com um sistema de ficheiros Linux (ext4, ext3, btrfs, xfs…). Os discos NTFS, exFAT e FAT não são aceites.';

  @override
  String get exportAppsTitle => 'Exportar as aplicações (jogos e utilitários)';

  @override
  String get exportAppsSubtitle =>
      'Copia os ficheiros das aplicações, a biblioteca e as capas para um disco externo Linux.';

  @override
  String get exportAppsButton => 'Exportar as aplicações…';

  @override
  String get exportConfigTitle => 'Exportar a configuração do Yalın';

  @override
  String get exportConfigSubtitle =>
      'Copia as definições, a biblioteca, as capas, os scripts e a sessão GOG.';

  @override
  String get exportConfigButton => 'Exportar a configuração…';

  @override
  String get exportConfigNote =>
      'Os jogos e as ferramentas (Wine, Ruffle, GOG) não estão incluídos na configuração: exporta-os com «Exportar as aplicações».';

  @override
  String get exportLinuxOnlyTitle => 'É necessário um disco Linux';

  @override
  String get exportLinuxOnlyBody =>
      'A pasta escolhida não está num disco Linux (ext4, ext3, btrfs, xfs…).\n\nEscolhe uma pasta num disco externo formatado com um sistema de ficheiros Linux. Os discos NTFS, exFAT e FAT não são aceites.';

  @override
  String get exportEmptyLibrary =>
      'A tua biblioteca está vazia: não há nenhuma aplicação para exportar.';

  @override
  String exportAppsProgress(String name) {
    return 'A exportar $name…';
  }

  @override
  String exportAppsDone(int count, String folder) {
    return '$count aplicação(ões) exportada(s) para $folder.';
  }

  @override
  String exportAppsDoneMissing(int count, String folder, int missing) {
    return '$count aplicação(ões) exportada(s) para $folder.\n$missing aplicação(ões) sem ficheiros (aplicação do sistema ou ficheiro não encontrado): apenas a ficha foi exportada.';
  }

  @override
  String get exportConfigProgress => 'A exportar a configuração…';

  @override
  String exportConfigDone(String folder) {
    return 'Configuração exportada para $folder.';
  }

  @override
  String exportFailed(String error) {
    return 'A exportação falhou: $error';
  }

  @override
  String get settingsSectionAppearance => 'Aspeto';

  @override
  String get appearanceHint =>
      'Personaliza o aspeto do Yalın. O tema escolhido é guardado e reaplicado no próximo arranque.';

  @override
  String get themeSectionPresets => 'TEMAS INTEGRADOS';

  @override
  String get themeSectionCustom => 'OS MEUS TEMAS';

  @override
  String get themeCustomEmpty =>
      'Ainda não há temas personalizados. Cria o teu com as tuas cores.';

  @override
  String get themeCreateButton => 'Criar um tema personalizado…';

  @override
  String get themeEditButton => 'Editar';

  @override
  String get themeDeleteButton => 'Eliminar';

  @override
  String get themeEditorTitleNew => 'Novo tema personalizado';

  @override
  String get themeEditorTitleEdit => 'Editar tema';

  @override
  String get themeNameLabel => 'Nome do tema';

  @override
  String get themeNameRequired => 'Dá um nome ao tema.';

  @override
  String get themeColorBackground => 'Fundo';

  @override
  String get themeColorContainer => 'Painéis';

  @override
  String get themeColorAccent => 'Cor de destaque';

  @override
  String get themeColorText => 'Texto';

  @override
  String get themePreview => 'Pré-visualização';

  @override
  String get themeHue => 'Matiz';

  @override
  String get themeSaturation => 'Saturação';

  @override
  String get themeBrightness => 'Brilho';

  @override
  String get themeHexLabel => 'Código de cor (#RRGGBB)';

  @override
  String themeSaved(String name) {
    return 'Tema «$name» guardado.';
  }

  @override
  String get themeDeleted => 'Tema eliminado.';

  @override
  String get themeDeleteConfirmTitle => 'Eliminar este tema?';

  @override
  String themeDeleteConfirmBody(String name) {
    return 'O tema «$name» será removido dos teus temas personalizados.';
  }

  @override
  String get clearSearch => 'Limpar pesquisa';

  @override
  String get themeNameTurquoise => 'Turquesa';

  @override
  String get themeNameAquamarine => 'Água-marinha';

  @override
  String get themeNameBlack => 'Preto';

  @override
  String get themeNameDark => 'Escuro';

  @override
  String get themeNameOcean => 'Oceano';

  @override
  String get themeNameEmerald => 'Esmeralda';

  @override
  String get themeNameAmethyst => 'Ametista';

  @override
  String get themeNameAmber => 'Âmbar';

  @override
  String get themeNameRuby => 'Rubi';

  @override
  String get themeNameRose => 'Rosa';

  @override
  String get retry => 'Tentar novamente';

  @override
  String get settingsSectionSteam => 'Steam';

  @override
  String get settingsSectionEpic => 'Epic Games';

  @override
  String get settingsSectionEa => 'EA';

  @override
  String get typeEpicGame => 'Jogo Epic Games';

  @override
  String get typeEaApp => 'EA App';

  @override
  String get originEpic => 'Epic Games';

  @override
  String get originEa => 'EA';

  @override
  String get steamAccountMenuOption => 'Jogos da minha conta Steam';

  @override
  String get steamAccountMenuSubtitle =>
      'Ver e adicionar os jogos da sua conta Steam';

  @override
  String get steamAccountHint =>
      'Digite sua chave API Steam e seu identificador Steam (SteamID64, link do perfil ou nome personalizado) para carregar os jogos da sua conta.';

  @override
  String get steamApiKeyLabel => 'Chave API Steam';

  @override
  String get steamIdLabel => 'ID Steam (SteamID64 ou link do perfil)';

  @override
  String get steamOpenApiKey => 'Obter uma chave API Steam';

  @override
  String get steamProfilePublicHint =>
      'Seu perfil Steam deve ser público (Privacidade → Detalhes do jogo: Público) para que o Yalın possa ler sua lista de jogos.';

  @override
  String get steamConnectButton => 'Conectar conta Steam';

  @override
  String get steamDisconnectButton => 'Desconectar';

  @override
  String steamAccountConnected(String name) {
    return 'Conta Steam conectada: $name';
  }

  @override
  String get steamConnectedToast => 'Conta Steam conectada.';

  @override
  String get steamNotConnected => 'Nenhuma conta Steam conectada.';

  @override
  String get steamAccountConnectFailed =>
      'Não foi possível conectar ao Steam. Verifique a chave API e o ID.';

  @override
  String get steamAccountEmptyFields => 'Informe a chave API e o ID Steam.';

  @override
  String get steamAccountPrivate =>
      'A lista de jogos está oculta: torne seu perfil Steam público (Detalhes do jogo: Público).';

  @override
  String get steamAccountGamesTitle => 'Jogos da minha conta Steam';

  @override
  String get steamAccountGamesEmpty =>
      'Nenhum jogo encontrado nesta conta Steam.';

  @override
  String get steamGamesSearchHint => 'Pesquisar um jogo';

  @override
  String steamInstallOpened(String name) {
    return 'Instalação de \"$name\" aberta no Steam.';
  }

  @override
  String get steamMenuInAddHint =>
      'Você também encontra essas contas no menu + da biblioteca.';

  @override
  String get epicMenuOption => 'Conta Epic Games';

  @override
  String get epicMenuSubtitle => 'Conectar e instalar jogos da Epic Games';

  @override
  String get epicAccountHint =>
      'Conecte sua conta Epic Games com o Legendary (ferramenta de código aberto). O Yalın baixa o Legendary automaticamente e instala os jogos com Wine.';

  @override
  String epicConnected(String name) {
    return 'Conta Epic conectada: $name';
  }

  @override
  String get epicConnectedToast => 'Conta Epic Games conectada.';

  @override
  String get epicNotConnected => 'Nenhuma conta Epic Games conectada.';

  @override
  String get epicLoginTitle => 'Conta Epic Games';

  @override
  String get epicLoginBody =>
      'Abra a página de login da Epic, entre na sua conta, copie o valor de \"authorizationCode\" exibido e cole aqui (o JSON completo também é aceito).';

  @override
  String get epicLoginOpenPage => 'Abrir a página de login da Epic';

  @override
  String get epicLoginFieldLabel => 'Código de autorização Epic';

  @override
  String get epicLoginAction => 'Conectar';

  @override
  String get epicLoginFailed =>
      'Não foi possível conectar à Epic. Verifique o código colado.';

  @override
  String get epicLogout => 'Desconectar';

  @override
  String get epicPreparing => 'Preparando o Legendary…';

  @override
  String get epicLegendaryDownloading => 'Baixando o Legendary (Epic Games)…';

  @override
  String get epicLegendaryFailed =>
      'Não foi possível baixar o Legendary para Epic Games.';

  @override
  String get epicLoggingIn => 'Entrando na conta Epic…';

  @override
  String get epicGamesTitle => 'Jogos da minha conta Epic';

  @override
  String get epicGamesLoading => 'Carregando jogos da Epic…';

  @override
  String get epicGamesLoadFailed =>
      'Não foi possível carregar os jogos da Epic. Verifique sua conexão.';

  @override
  String get epicGamesEmpty => 'Nenhum jogo encontrado nesta conta Epic.';

  @override
  String get epicInstalled => 'Instalado';

  @override
  String get epicNotInstalled => 'Não instalado';

  @override
  String epicDownloading(String name) {
    return 'Baixando $name…';
  }

  @override
  String epicInstallTitle(String name) {
    return 'Instalando $name';
  }

  @override
  String get epicInstallFailed => 'Falha na instalação do jogo Epic.';

  @override
  String epicInstalledMessage(String name) {
    return 'Jogo Epic instalado: $name';
  }

  @override
  String get epicGamesButton => 'Ver meus jogos Epic';

  @override
  String get eaMenuOption => 'EA App (EA)';

  @override
  String get eaMenuSubtitle => 'Instalar ou adicionar o launcher EA App';

  @override
  String get eaInfoHint =>
      'O login na sua conta EA é feito no EA App. O Yalın baixa o instalador oficial, instala com Wine e adiciona o launcher à biblioteca.';

  @override
  String get eaInstalledStatus => 'EA App instalada.';

  @override
  String get eaNotInstalledStatus => 'EA App não instalada.';

  @override
  String get eaInstallButton => 'Instalar EA App';

  @override
  String get eaAddButton => 'Adicionar EA App à biblioteca';

  @override
  String get eaWebsiteButton => 'Site oficial da EA';

  @override
  String get eaDownloadTitle => 'Baixando EA App';

  @override
  String get eaDownloading => 'Baixando o instalador do EA App…';

  @override
  String get eaDownloadFailed => 'Não foi possível baixar o EA App.';

  @override
  String get eaInstallTitle => 'Instalando EA App';

  @override
  String get eaInstalling => 'Instalando EA App com Wine…';

  @override
  String get eaInstallFailed => 'Não foi possível instalar o EA App.';

  @override
  String get eaAddedToLibrary => 'EA App adicionada à biblioteca.';

  @override
  String get deleteForeverButton => 'Eliminar definitivamente';

  @override
  String get deleteForeverTitle => 'Eliminar definitivamente?';

  @override
  String deleteForeverBody(String name) {
    return '\"$name\" e seus ficheiros serão apagados do disco. Esta ação é irreversível.';
  }

  @override
  String deleteForeverBodyCount(int count) {
    return '$count itens e seus ficheiros serão apagados do disco. Esta ação é irreversível.';
  }

  @override
  String get deleteForeverTargetsLabel => 'Serão eliminados:';

  @override
  String get deleteForeverKindGame => 'Pasta do jogo / aplicação';

  @override
  String get deleteForeverKindPrefix => 'Prefixo Wine';

  @override
  String get deleteForeverKindData => 'Pasta de dados';

  @override
  String get deleteForeverKindFile => 'Ficheiro';

  @override
  String get deleteForeverNoTargets =>
      'Nenhuma pasta de jogo ou prefixo Wine encontrado: apenas a entrada da biblioteca e seu banner serão eliminados.';

  @override
  String get deleteForeverFailedTitle => 'Eliminação incompleta';

  @override
  String deleteForeverFailedBody(String paths) {
    return 'Não foi possível eliminar:\n$paths\nA entrada é mantida na biblioteca.';
  }

  @override
  String get deleteForeverKindLauncher => 'Atalho .desktop';

  @override
  String get deleteForeverCheckTitle => 'Verificação após eliminação';

  @override
  String get deleteForeverCheckBody =>
      'Estes ficheiros ou prefixos ligados à entrada ainda estão presentes:';

  @override
  String get deleteForeverCheckHint =>
      'Não foram eliminados automaticamente (pasta partilhada, fora da sua pasta pessoal ou elemento não gerido pelo Yalın). Pode eliminá-los manualmente se já não precisar deles.';

  @override
  String get deleteForeverCleanButton => 'Eliminar restos';

  @override
  String get deleteForeverCleanTitle => 'Eliminar restos?';

  @override
  String deleteForeverCleanBody(int count) {
    return '$count item(ns) restante(s) serão apagados definitivamente. Esta ação é irreversível.';
  }

  @override
  String get deleteForeverCleanDone => 'Os restos eliminados foram apagados.';

  @override
  String get deleteForeverCheckSafeHint =>
      'Apenas os restos que podem ser eliminados sem risco podem ser apagados com o botão abaixo; elimina os outros manualmente se já não precisares deles.';

  @override
  String get lutrisChooseVersionTitle => 'Escolher uma versão';

  @override
  String get lutrisNoVersionFound => 'Nenhuma versão encontrada';

  @override
  String get lutrisUseDefaultVersion => 'Usar a versão predefinida';

  @override
  String get settingsSectionItch => 'itch.io';

  @override
  String get itchHint =>
      'Liga a tua conta itch.io com uma chave API para ver os jogos comprados e instalá-los.';

  @override
  String get itchApiKeyLabel => 'Chave API do itch.io';

  @override
  String get itchOpenApiKey => 'Abrir a página de chaves API do itch.io';

  @override
  String get itchConnectButton => 'Ligar ao itch.io';

  @override
  String get itchConnectTitle => 'Ligação ao itch.io';

  @override
  String get itchConnectFailed =>
      'Não foi possível ligar ao itch.io. Verifica a chave API.';

  @override
  String itchConnected(String name) {
    return 'Ligado ao itch.io: $name';
  }

  @override
  String get itchNotConnected => 'Não ligado ao itch.io';

  @override
  String get itchLogoutButton => 'Desligar';

  @override
  String get itchGamesButton => 'Os meus jogos itch.io';

  @override
  String get itchGamesTitle => 'Os meus jogos itch.io';

  @override
  String get itchGamesLoading => 'A carregar os teus jogos itch.io…';

  @override
  String get itchGamesEmpty => 'Nenhum jogo encontrado nesta conta itch.io.';

  @override
  String get itchGamesError =>
      'Não foi possível obter a lista de jogos itch.io (chave ou rede).';

  @override
  String get itchConnectedToast => 'Ligado ao itch.io';

  @override
  String get itchMenuOption => 'Jogo itch.io';

  @override
  String get itchMenuSubtitle =>
      'Transferir e instalar um jogo da tua conta itch.io';

  @override
  String get itchChooseUploadTitle => 'Escolher um ficheiro';

  @override
  String get itchNoUploads => 'Nenhum ficheiro transferível para este jogo.';

  @override
  String get itchUploadsError => 'Não foi possível obter os ficheiros do jogo.';

  @override
  String itchDownloading(String name) {
    return 'A transferir $name…';
  }

  @override
  String itchDownloadFailed(String name) {
    return 'Falha ao transferir $name.';
  }

  @override
  String itchExtracting(String name) {
    return 'A instalar $name…';
  }

  @override
  String get itchExtractFailed => 'Falha ao extrair.';

  @override
  String get itchMissingTool =>
      'Falta uma ferramenta de extração (instala unzip, 7z ou bsdtar).';

  @override
  String get itchNoProgram =>
      'Nenhum programa executável encontrado no ficheiro.';

  @override
  String itchInstalled(String name) {
    return '$name adicionado à biblioteca.';
  }

  @override
  String get itchNoFileUrl => 'Ligação de transferência não encontrada.';

  @override
  String get settingsSectionUbisoft => 'Ubisoft';

  @override
  String get ubisoftMenuOption => 'Ubisoft Connect';

  @override
  String get ubisoftMenuSubtitle =>
      'Instalar ou adicionar o iniciador Ubisoft Connect';

  @override
  String get ubisoftInfoHint =>
      'A ligação à tua conta Ubisoft é feita no Ubisoft Connect. O Yalın descarrega o instalador oficial, instala-o com Wine e adiciona o iniciador à biblioteca.';

  @override
  String get ubisoftInstalledStatus => 'Ubisoft Connect está instalado.';

  @override
  String get ubisoftNotInstalledStatus => 'Ubisoft Connect não está instalado.';

  @override
  String get ubisoftInstallButton => 'Instalar Ubisoft Connect';

  @override
  String get ubisoftAddButton => 'Adicionar Ubisoft Connect à biblioteca';

  @override
  String get ubisoftWebsiteButton => 'Site oficial da Ubisoft';

  @override
  String get ubisoftDownloading => 'A transferir Ubisoft Connect…';

  @override
  String get ubisoftDownloadTitle => 'Transferência do Ubisoft Connect';

  @override
  String get ubisoftInstalling => 'A instalar Ubisoft Connect…';

  @override
  String get ubisoftInstallTitle => 'Instalação do Ubisoft Connect';

  @override
  String get ubisoftDownloadFailed =>
      'Não foi possível transferir o Ubisoft Connect.';

  @override
  String get ubisoftInstallFailed =>
      'Não foi possível instalar o Ubisoft Connect.';

  @override
  String get ubisoftAddedToLibrary =>
      'Ubisoft Connect adicionado à biblioteca.';

  @override
  String get typeUbisoft => 'Ubisoft Connect';

  @override
  String get originUbisoft => 'Ubisoft';

  @override
  String get settingsSectionExtras => 'Funções de jogo';

  @override
  String get extrasHint =>
      'Ativa apenas as funções que queres usar. Estão desativadas por defeito.';

  @override
  String get featurePlaytimeTitle => 'Tempo de jogo';

  @override
  String get featurePlaytimeHint =>
      'Regista a duração e a data do último lançamento de cada jogo.';

  @override
  String get featureSavesTitle => 'Cópias de segurança';

  @override
  String get featureSavesHint =>
      'Guarda e restaura as pastas de gravação dos prefixos Wine.';

  @override
  String get featureGamepadTitle => 'Comandos';

  @override
  String get featureGamepadHint =>
      'Testa os botões de um comando e escolhe um perfil por jogo.';

  @override
  String get featurePerformanceTitle => 'Desempenho';

  @override
  String get featurePerformanceHint =>
      'Mostra as opções MangoHud e GameMode por jogo.';

  @override
  String get featureGameUpdatesTitle => 'Atualizações de jogos';

  @override
  String get featureGameUpdatesHint =>
      'Verifica no arranque as atualizações Steam e Epic e mostra-as na biblioteca.';

  @override
  String get featureSteamAutoTitle => 'Jogos Steam automáticos';

  @override
  String get featureSteamAutoHint =>
      'Adiciona os jogos Steam instalados à biblioteca.';

  @override
  String get featureEpicAutoTitle => 'Jogos Epic automáticos';

  @override
  String get featureEpicAutoHint =>
      'Adiciona os jogos Epic instalados à biblioteca.';

  @override
  String get featureSyncButton => 'Sincronizar agora';

  @override
  String featureSyncDone(int count) {
    return '$count jogo(s) adicionado(s) à biblioteca.';
  }

  @override
  String get gameUpdateBadge => 'Atualização disponível';

  @override
  String get checkGameUpdatesButton => 'Verificar atualizações de jogos';

  @override
  String get gameUpdatesNone => 'Nenhuma atualização de jogo encontrada.';

  @override
  String gameUpdatesFound(int count) {
    return '$count jogo(s) com atualização disponível.';
  }

  @override
  String get playtimeLabel => 'Tempo de jogo';

  @override
  String get playtimeNever => 'Nunca iniciado';

  @override
  String playtimeDuration(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String playtimeLastLaunch(String date) {
    return 'Último início: $date';
  }

  @override
  String get savesButton => 'Gravações…';

  @override
  String savesTitle(String name) {
    return 'Gravações — $name';
  }

  @override
  String get savesIntro =>
      'Escolhe as pastas a guardar e cria uma cópia. Restaurar devolve os ficheiros guardados ao seu lugar.';

  @override
  String get savesNoPrefix => 'Nenhum prefixo Wine encontrado para este jogo.';

  @override
  String get savesNoCandidates =>
      'Nenhuma pasta de gravação encontrada neste prefixo.';

  @override
  String get savesSelectFolders => 'Pastas a guardar';

  @override
  String get savesCreateBackup => 'Criar cópia';

  @override
  String get savesBackupCreated => 'Cópia criada.';

  @override
  String get savesBackupFailed => 'Não foi possível criar a cópia.';

  @override
  String get savesRestore => 'Restaurar';

  @override
  String get savesRestoreConfirmTitle => 'Restaurar a cópia?';

  @override
  String savesRestoreConfirmBody(String date) {
    return 'Os ficheiros atuais deste jogo serão substituídos pela cópia de $date.';
  }

  @override
  String get savesRestored => 'Cópia restaurada.';

  @override
  String get savesRestoreFailed => 'Não foi possível restaurar.';

  @override
  String get savesDelete => 'Eliminar';

  @override
  String get savesDeleteConfirm => 'Eliminar esta cópia?';

  @override
  String get savesNoBackups => 'Sem cópias para este jogo.';

  @override
  String savesBackupLabel(String date) {
    return '$date';
  }

  @override
  String get gamepadTestButton => 'Testar um comando';

  @override
  String get gamepadTestTitle => 'Teste de comando';

  @override
  String get gamepadNoDevice =>
      'Nenhum comando detetado. Liga um comando e tenta novamente.';

  @override
  String get gamepadPressButton => 'Pressiona os botões e move os sticks.';

  @override
  String get gamepadButtons => 'Botões';

  @override
  String get gamepadAxes => 'Eixos';

  @override
  String get gamepadProfileSection => 'Perfil de comando';

  @override
  String get gamepadProfileAuto => 'Automático';

  @override
  String get gamepadProfileXbox => 'Xbox';

  @override
  String get gamepadProfilePlaystation => 'PlayStation';

  @override
  String get gamepadProfileNintendo => 'Nintendo';

  @override
  String get gamepadProfileHint =>
      'O perfil Nintendo troca os rótulos dos botões A/B e X/Y.';

  @override
  String get perfMangoHud => 'Mostrar desempenho (MangoHud)';

  @override
  String get perfGameMode => 'Ativar GameMode';

  @override
  String get perfMissingTools =>
      'O MangoHud ou o GameMode não está instalado. Instala-o para a opção funcionar.';

  @override
  String get perfHint => 'Estas opções são aplicadas ao iniciar o jogo.';

  @override
  String get themeNameLight => 'Claro';

  @override
  String get bannerSizeLabel => 'Tamanho dos banners';

  @override
  String get bannerSizeSmall => 'Pequeno';

  @override
  String get bannerSizeNormal => 'Normal';

  @override
  String get bannerSizeLarge => 'Grande';

  @override
  String get quickAccentLabel => 'Cor de destaque';

  @override
  String get quickAccentHint =>
      'Cria um tema personalizado a partir do tema atual com esta cor de destaque.';

  @override
  String get globalShortcutTitle => 'Atalho de teclado global';

  @override
  String get globalShortcutHint =>
      'Abre o Yalın com uma tecla, mesmo quando outra janela está ativa. Configurado automaticamente no GNOME, KDE, XFCE, Cinnamon, MATE e LXQt.';

  @override
  String get globalShortcutEnable => 'Ativar o atalho de teclado global';

  @override
  String get globalShortcutKeyLabel => 'Tecla';

  @override
  String get globalShortcutSaved => 'Atalho de teclado guardado.';

  @override
  String get globalShortcutFailed =>
      'Não foi possível guardar o atalho automaticamente. Adiciona um atalho para yalin nas definições do teu ambiente de trabalho.';

  @override
  String get importAppsTitle => 'Importar aplicações';

  @override
  String get importAppsSubtitle =>
      'Importar uma pasta Yalin-Applications-… criada noutro PC.';

  @override
  String get importAppsButton => 'Importar aplicações';

  @override
  String importAppsDone(int count) {
    return '$count aplicação(ões) importada(s).';
  }

  @override
  String get importAppsNone => 'Nenhuma aplicação para importar nesta pasta.';

  @override
  String get importAppsFailed =>
      'Importação impossível: pasta de exportação inválida.';

  @override
  String get importConfigTitle => 'Importar configuração';

  @override
  String get importConfigSubtitle =>
      'Importar uma pasta Yalin-Config-… (definições, biblioteca).';

  @override
  String get importConfigButton => 'Importar configuração';

  @override
  String get importConfigConfirmTitle => 'Importar a configuração?';

  @override
  String get importConfigConfirmBody =>
      'As definições e entradas em falta na biblioteca serão adicionadas. As tuas entradas atuais não são eliminadas.';

  @override
  String importConfigDone(int count) {
    return 'Configuração importada: $count entrada(s).';
  }

  @override
  String get importConfigFailed => 'Não foi possível importar a configuração.';

  @override
  String get featureGamepadNavTitle => 'Navegação com gamepad';

  @override
  String get featureGamepadNavHint =>
      'Use o direcional ou o analógico para se mover, A para confirmar, B para voltar.';

  @override
  String get dxvkSection => 'DXVK e VKD3D';

  @override
  String get dxvkHint =>
      'O DXVK melhora os jogos Direct3D 9, 10 e 11. O VKD3D melhora os jogos Direct3D 12. São copiados para o prefixo Wine deste jogo.';

  @override
  String get dxvkName => 'DXVK';

  @override
  String get vkd3dName => 'VKD3D';

  @override
  String dxvkInstalled(String version) {
    return 'Instalado: $version';
  }

  @override
  String get dxvkNotInstalled => 'Não instalado';

  @override
  String get dxvkInstall => 'Instalar';

  @override
  String get dxvkUpdate => 'Atualizar';

  @override
  String get dxvkRemove => 'Desinstalar';

  @override
  String get dxvkWorking => 'Instalação em curso…';

  @override
  String get dxvkFailed =>
      'Falha na instalação. Verifique a conexão à internet e o prefixo Wine.';

  @override
  String get dxvkRemoved => 'DXVK e VKD3D removidos do prefixo.';

  @override
  String get dxvkNoPrefix => 'Prefixo Wine não encontrado para este jogo.';

  @override
  String get gameUpdatesInstallButton => 'Instalar atualizações';

  @override
  String get gameUpdatesNoneFound => 'Nenhuma atualização pendente.';

  @override
  String get gameUpdatesAll => 'Atualizar tudo';

  @override
  String gameUpdateDone(String name) {
    return '$name está atualizado.';
  }

  @override
  String gameUpdateFailed(String name) {
    return 'Falha ao atualizar $name.';
  }

  @override
  String gameUpdateNotSupported(String name) {
    return 'Atualização automática não é possível para $name.';
  }

  @override
  String get gameUpdateSteam =>
      'O Steam instala a atualização no próximo lançamento.';

  @override
  String gameUpdateWorking(String name) {
    return 'Atualizando $name…';
  }

  @override
  String get settingsSectionEmulators => 'Emuladores';

  @override
  String get emulatorsHint =>
      'O Yalın detecta os emuladores instalados. Adicione uma pasta de jogos para criar as entradas da biblioteca.';

  @override
  String get emulatorsDetected => 'Emuladores detectados';

  @override
  String get emulatorsNone => 'Nenhum emulador detectado.';

  @override
  String get emulatorsAddFolder => 'Adicionar uma pasta de jogos';

  @override
  String emulatorsScanDone(int count) {
    return '$count jogo(s) adicionado(s).';
  }

  @override
  String get emulatorsScanNone => 'Nenhum jogo compatível encontrado.';

  @override
  String get emulatorNotInstalledTitle => 'Emulador não instalado';

  @override
  String emulatorNotInstalledBody(String ext) {
    return 'Instale um emulador para arquivos .$ext com o gerenciador de pacotes da sua distribuição e tente novamente.';
  }

  @override
  String get originEmulator => 'Emulador';

  @override
  String get diagnosticsButton => 'Verificar pré-requisitos';

  @override
  String get diagnosticsTitle => 'Diagnóstico de pré-requisitos';

  @override
  String get diagnosticsHint =>
      'Verifica as ferramentas úteis ao Yalın e aos jogos.';

  @override
  String get diagnosticsOk => 'Pronto';

  @override
  String get diagnosticsMissing => 'Em falta';

  @override
  String get diagnosticsCheckGtk => 'GTK 3';

  @override
  String get diagnosticsCheckSqlite => 'SQLite';

  @override
  String get diagnosticsCheckXdg => 'xdg-open';

  @override
  String get diagnosticsCheckTerminal => 'Terminal';

  @override
  String get diagnosticsCheckWine => 'Wine';

  @override
  String get diagnosticsCheckVulkan => 'Vulkan';

  @override
  String get diagnosticsCheckGpu => 'Placa gráfica';

  @override
  String get diagnosticsInstallHint =>
      'Instale-o com o gerenciador de pacotes da sua distribuição.';

  @override
  String get diagnosticsVulkanHint =>
      'O Vulkan é necessário para DXVK e VKD3D.';

  @override
  String get diagnosticsAllOk =>
      'Todos os pré-requisitos principais estão presentes.';

  @override
  String get dxvkInvalidPrefix =>
      'Prefixo Wine inválido: falta o user.reg. Inicia o jogo uma vez para criar o prefixo.';

  @override
  String get dxvkZstdMissing =>
      'O zstd é necessário para instalar o VKD3D. Instala-o com o gestor de pacotes da tua distribuição.';

  @override
  String get uiSoundsTitle => 'Sons da interface';

  @override
  String get uiSoundsHint =>
      'Sons curtos e neutros para cliques, navegação, interruptores e confirmações. Sem sons de jogo.';
}
