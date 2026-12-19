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
  String get validate => 'Confirmar';

  @override
  String get close => 'Cerrar';

  @override
  String get save => 'Guardar';

  @override
  String get install => 'Instalar';

  @override
  String get later => 'Más tarde';

  @override
  String get update => 'Actualizar';

  @override
  String get searchHint => 'Buscar una aplicación o comando...';

  @override
  String get noResults => 'Sin resultados';

  @override
  String get settingsTooltip => 'Ajustes (Ctrl+,)';

  @override
  String get addAppTooltip => 'Añadir una aplicación (Ctrl+O)';

  @override
  String get noCategory => 'Sin categoría';

  @override
  String indexingError(String error) {
    return 'Error de indexación: $error';
  }

  @override
  String get installedAppTitle => 'Aplicación ya instalada';

  @override
  String get searchPlaceholder => 'Buscar...';

  @override
  String get noAppFound => 'No se encontró ninguna aplicación';

  @override
  String get lutrisGameTitle => 'Juego vía Lutris';

  @override
  String get lutrisSearchHint =>
      'Nombre del juego (catálogo Lutris en línea)...';

  @override
  String get typeToSearchLutris =>
      'Escribe al menos 2 letras para ver los juegos';

  @override
  String get noLutrisGameFound => 'No se encontró ningún juego';

  @override
  String get categoryLabel => 'Categoría';

  @override
  String get categoryGames => 'Juegos';

  @override
  String get categoryUtility => 'Utilidad';

  @override
  String get rawgSearching => 'Buscando el género (RAWG)...';

  @override
  String get rawgSuggestedGenre => 'Género sugerido (RAWG)';

  @override
  String get rawgUnreachable => 'RAWG inaccesible o clave no válida.';

  @override
  String get checkMyKey => 'Verificar mi clave';

  @override
  String get subcategoryLabel => 'Subcategoría (opcional)';

  @override
  String get createDesktopEntryLabel =>
      'Añadir al menú de aplicaciones (.desktop)';

  @override
  String get createBundleLabel =>
      'Crear un paquete exportable (para compartir)';

  @override
  String get newYalinVersionTitle => 'Nueva versión de Yalın';

  @override
  String newYalinVersionBody(String version, String current) {
    return 'Yalın $version está disponible (tienes $current).\n\n¿Descargar e instalar ahora en una terminal?';
  }

  @override
  String get updatesAvailableTitle => 'Actualizaciones disponibles';

  @override
  String updatesAvailableBody(String list) {
    return 'Actualización disponible para: $list.\n\n¿Ejecutar la actualización ahora en una terminal (se te pedirá tu contraseña)?';
  }

  @override
  String get yalinUpdateOpened => 'Terminal abierta para la actualización.';

  @override
  String get yalinUpdateNoPackageOrTerminal =>
      'No hay paquete disponible para tu distribución, o no se encontró ninguna terminal gráfica.';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get autoCategorizationSection => 'CATEGORIZACIÓN AUTOMÁTICA';

  @override
  String get rawgExplanation =>
      'Opcional — permite a Yalın sugerir automáticamente categoría/género mediante la base de datos pública RAWG (videojuegos). Clave gratuita en rawg.io/apidocs.\nYalın solo consulta RAWG en línea cuando añades un juego, nunca en segundo plano.';

  @override
  String get rawgApiKeyLabel => 'Clave API de RAWG';

  @override
  String get aboutSection => 'ACERCA DE';

  @override
  String yalinVersionLabel(String version) {
    return 'Yalın — versión $version';
  }

  @override
  String get aboutBody =>
      'Desarrollado por HARPUTOGLU David Yilmaz, con asistencia de IA.\nLicencia GPLv3 — ver el archivo LICENSE.\nContacto: kasparof57@gmail.com';

  @override
  String yalinUpToDate(String version) {
    return 'Yalın está actualizado ($version).';
  }

  @override
  String get checkForUpdatesButton => 'Buscar actualizaciones';

  @override
  String get addToYalinTitle => 'Añadir a Yalın';

  @override
  String get browseFileOption => 'Examinar un archivo';

  @override
  String get browseFileSubtitle => '.swf, .exe, .appimage, .sh...';

  @override
  String get installedAppOption => 'Aplicación ya instalada';

  @override
  String get installedAppSubtitle =>
      'Elegir entre las apps detectadas en este sistema';

  @override
  String get scummvmGameOption => 'Juego ScummVM';

  @override
  String get scummvmGameSubtitle =>
      'Carpeta de un juego clásico point-and-click';

  @override
  String get lutrisGameOption => 'Juego vía Lutris';

  @override
  String get lutrisGameSubtitle =>
      'Catálogo comunitario de Lutris (instalación delegada a Lutris)';

  @override
  String alreadyAddedMessage(String name) {
    return '$name ya está en tu biblioteca.';
  }

  @override
  String addedSearchToLaunch(String name) {
    return '$name añadido — búscalo para iniciarlo.';
  }

  @override
  String categorizeQuestion(String name) {
    return '$name — ¿en qué categoría?';
  }

  @override
  String get lutrisNotInstalledTitle => 'Lutris no instalado';

  @override
  String get lutrisNotInstalledBody =>
      'Lutris es necesario para instalar juegos desde su catálogo comunitario. Es el propio Lutris quien gestiona la instalación (motor de scripts propio, no reimplementado por Yalın).';

  @override
  String get classicInstallOption => 'Instalación clásica';

  @override
  String get viaFlatpakOption => 'Vía Flatpak';

  @override
  String get lutrisTerminalOpened =>
      'Terminal abierta. Una vez instalado Lutris, repite la adición de un juego Lutris.';

  @override
  String get noTerminalFound =>
      'No se encontró ninguna terminal gráfica en este sistema.';

  @override
  String get scummvmNotInstalledTitle => 'ScummVM no instalado';

  @override
  String get scummvmNotInstalledBody =>
      'ScummVM es necesario para iniciar este tipo de juego. ¿Instalarlo ahora (repositorios oficiales de Fedora, en una terminal donde verás cada comando)?';

  @override
  String get scummvmCategorizeTitle => 'Juego ScummVM — ¿en qué categoría?';

  @override
  String get scummvmTerminalOpened =>
      'Terminal abierta. Una vez completada la instalación, repite la adición del juego ScummVM.';

  @override
  String get windowsFilesystemBlocked =>
      'Este archivo está en un disco con formato Windows (NTFS/exFAT/FAT). Los permisos de Linux (ejecución, prefijos de Wine) no funcionan correctamente ahí.\n\nYalın no puede gestionar este archivo mientras esté en este disco — muévelo a una partición ext4 o btrfs, o reformatea este disco a un sistema de archivos Linux.';

  @override
  String get windowsFilesystemBlockedFolder =>
      'Esta carpeta está en un disco con formato Windows (NTFS/exFAT/FAT). Muévela a una partición ext4 o btrfs.';

  @override
  String unsupportedFileType(String ext) {
    return 'Tipo de archivo aún no compatible (.$ext).';
  }

  @override
  String get ruffleNotInstalledMessage =>
      'Ruffle no está instalado (o no está en el PATH). Instálalo desde https://ruffle.rs y vuelve a intentarlo.';

  @override
  String get ruffleDownloading =>
      'Ruffle aún no está instalado — descargando ahora (puede tardar un momento según tu conexión)...';

  @override
  String get ruffleInstallFailed =>
      'No se pudo instalar Ruffle automáticamente (¿sin red?). Instálalo manualmente desde https://ruffle.rs y vuelve a intentarlo.';

  @override
  String get swfDetected =>
      'Archivo Flash (.swf) detectado. Elige su categoría y los ajustes de Ruffle.';

  @override
  String get appimageDetected =>
      'AppImage detectada — ¿hacerla ejecutable e iniciarla?';

  @override
  String get shDetected =>
      'Script (.sh) detectado. Elige su categoría y cómo iniciarlo.';

  @override
  String exeDetected(String handler) {
    return 'Archivo Windows (.exe) detectado — ¿abrir con $handler?';
  }

  @override
  String get handlerWine => 'Wine';

  @override
  String get handlerCrossOver => 'CrossOver';

  @override
  String get handlerWineZGUI => 'WineZGUI';

  @override
  String get directLaunch => 'Inicio directo';

  @override
  String get alreadyInstalledOnSystem => 'Ya instalado en este sistema';

  @override
  String get dedicatedPrefixGui => 'Prefijo dedicado + interfaz gráfica';

  @override
  String get whichToolTitle => '¿Abrir con qué herramienta?';

  @override
  String get wineHqNotYetAvailableTitle =>
      'Repositorio WineHQ aún no disponible';

  @override
  String wineHqFallbackBody(String versions, String target) {
    return 'WineHQ todavía no tiene un repositorio para tu versión exacta.\n\nVersiones disponibles en WineHQ: $versions\n\n¿Usar \"$target\" en su lugar (puede funcionar pero no está garantizado)? Si no, cancela e inténtalo de nuevo cuando WineHQ haya publicado la tuya.';
  }

  @override
  String get cancelIWait => 'Cancelar, espero';

  @override
  String useAnywayButton(String target) {
    return 'Usar $target de todos modos';
  }

  @override
  String get warningTitle => 'Advertencia';

  @override
  String get wineRiskBody =>
      'La instalación de WineHQ añade un repositorio de terceros a tu sistema e instala paquetes no proporcionados por Fedora. En raras ocasiones, esto puede causar conflictos de paquetes o inestabilidad.\n\nYalın ejecuta los comandos en una terminal visible, con tu propia contraseña — pero esta instalación se realiza BAJO TU PROPIO RIESGO. Ni Yalın ni su autor son responsables de los problemas que pueda causar WineHQ en sí.';

  @override
  String get understoodContinue => 'Entendido, continuar';

  @override
  String get wineNotDetectedTitle => 'Wine no detectado';

  @override
  String get stableRecommended => 'Estable (recomendado)';

  @override
  String get nativePackageSubtitle => 'Paquete nativo de tu distribución';

  @override
  String get stagingOption => 'Staging';

  @override
  String get stagingSubtitle => 'Repositorio WineHQ, parches adicionales';

  @override
  String get develOption => 'Devel';

  @override
  String get develSubtitle => 'Repositorio WineHQ, versión en desarrollo';

  @override
  String get winezguiSubtitle =>
      'Wine + interfaz gráfica, prefijo dedicado por juego';

  @override
  String get wineInstallOpened =>
      'Terminal abierta para la instalación. Una vez terminada, reinicia este archivo .exe para ejecutarlo con Wine.';

  @override
  String get wineNoRepoNetworkError =>
      'No se pudo contactar con el servidor de WineHQ para verificar las versiones disponibles (¿sin red?). Inténtalo de nuevo más tarde.';

  @override
  String get installWineZguiTitle => 'Instalar WineZGUI';

  @override
  String get classicInstallRecommended => 'Instalación clásica (recomendada)';

  @override
  String get fromGithubSources => 'Desde las fuentes de GitHub — sin Flatpak';

  @override
  String get flatpakVersionOption => 'Versión Flatpak';

  @override
  String get viaFlathub =>
      'Vía Flathub — runtime compartido con otras apps Flatpak';

  @override
  String get bothOption => 'Ambas';

  @override
  String get bothSubtitle => 'Instala ambas versiones en paralelo';

  @override
  String get wineZguiInstallOpened =>
      'Terminal abierta para la instalación. Una vez terminada, reinicia este archivo .exe.';

  @override
  String get afterLaunchSection => 'DESPUÉS DE INICIAR UNA APLICACIÓN';

  @override
  String get afterLaunchStay => 'Mantener abierto';

  @override
  String get afterLaunchHide => 'Ocultar la ventana';

  @override
  String get afterLaunchQuit => 'Salir de Yalın';

  @override
  String get afterLaunchHint =>
      '«Ocultar» mantiene Yalın activo en segundo plano: vuelve a iniciarlo (menú o atajo) para mostrar la ventana de nuevo. Esc cierra Yalın, salvo en modo «Ocultar».';

  @override
  String get dosboxNotInstalledTitle => 'DOSBox no instalado';

  @override
  String get dosboxNotInstalledBody =>
      'DOSBox es necesario para ejecutar juegos MS-DOS. ¿Instalarlo ahora (en una terminal donde verás cada comando)?';

  @override
  String get dosboxTerminalOpened =>
      'Terminal abierta. Una vez instalado DOSBox, repite la adición del juego.';

  @override
  String get dosDetected => 'Juego MS-DOS detectado — ¿ejecutarlo con DOSBox?';

  @override
  String get dosSpeedTitle => 'Velocidad del juego';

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
  String get dosSpeedHint =>
      'En el juego: Ctrl+F11 ralentiza, Ctrl+F12 acelera.';

  @override
  String editEntryTitle(String name) {
    return 'Editar $name';
  }

  @override
  String get editEntryTooltip => 'Editar (F2)';

  @override
  String get bannerSection => 'IMAGEN / BANNER';

  @override
  String get bannerNone => 'Sin imagen';

  @override
  String get bannerChange => 'Elegir una imagen…';

  @override
  String get bannerAuto => 'Automática (Steam)';

  @override
  String get bannerRemove => 'Quitar imagen';

  @override
  String get bannerAutoNeedsKey => 'Añade primero tu clave de RAWG en Ajustes.';

  @override
  String get bannerAutoNotFound =>
      'No se encontró ninguna imagen para este nombre.';

  @override
  String get speedSection => 'VELOCIDAD (DOSBOX)';

  @override
  String get rawgCredit => 'Datos e imágenes: RAWG';

  @override
  String get isolateDataLabel =>
      'Mantener los datos en la carpeta de la aplicación (no en el disco principal)';

  @override
  String get wineRunnersSection => 'VERSIONES DE WINE';

  @override
  String get wineRunnersManage => 'Gestionar las versiones de Wine…';

  @override
  String get wineRunnersTitle => 'Versiones de Wine';

  @override
  String get wineRunnersHint =>
      'Versiones privadas de Wine, instaladas sin root en ~/.local/share/yalin/wine (varios cientos de MB cada una). Tú eliges cuál usar para cada aplicación.';

  @override
  String get wineRunnersInstalled => 'INSTALADAS';

  @override
  String get wineRunnersAvailable => 'DISPONIBLES EN LÍNEA';

  @override
  String get wineRunnersNoneInstalled => 'Ninguna versión privada instalada.';

  @override
  String get wineRunnersFetching => 'Buscando las versiones disponibles...';

  @override
  String get wineRunnersFetchFailed =>
      'No se pudo obtener la lista (sin red, o límite de GitHub alcanzado). Inténtalo de nuevo más tarde.';

  @override
  String get wineRunnersInstalledBadge => 'Instalada';

  @override
  String wineRunnersDownloading(int percent) {
    return 'Descargando… $percent %';
  }

  @override
  String get wineRunnersVerifying => 'Verificando…';

  @override
  String get wineRunnersExtracting => 'Extrayendo…';

  @override
  String wineRunnersInstallFailed(String name) {
    return 'Falló la instalación de $name.';
  }

  @override
  String get wineRunnersDeleteTooltip => 'Eliminar esta versión';

  @override
  String get wineRunnersSystem => 'Wine del sistema';

  @override
  String get wineRunnerChoiceSubtitle => 'Versión privada de Yalın';

  @override
  String get wineVersionSection => 'VERSIÓN DE WINE';

  @override
  String get makeExecOption => 'Hacer ejecutables los archivos de una carpeta';

  @override
  String get makeExecSubtitle =>
      'Binarios y scripts de un juego de Linux descomprimido';

  @override
  String get makeExecNone =>
      'No hay archivos que hacer ejecutables en esta carpeta.';

  @override
  String get makeExecConfirmTitle => '¿Hacer ejecutables?';

  @override
  String makeExecConfirmBody(int count, String list) {
    return '$count archivo(s) se harán ejecutables (binarios y scripts):\n\n$list';
  }

  @override
  String get makeExecApply => 'Hacer ejecutables';

  @override
  String makeExecDone(int count) {
    return '$count archivo(s) hechos ejecutables.';
  }

  @override
  String get pickFileTitle => 'Elegir un archivo';

  @override
  String get pickFileAccept => 'Abrir';

  @override
  String get pickFolderTitle => 'Elegir una carpeta';

  @override
  String get pickFolderAccept => 'Elegir';

  @override
  String get windowMinimize => 'Minimizar';

  @override
  String get windowMaximize => 'Maximizar / restaurar';

  @override
  String launchingApp(String name) {
    return 'Iniciando $name…';
  }

  @override
  String get settingsSectionGeneral => 'General';

  @override
  String get settingsSectionWindow => 'Ventana';

  @override
  String get settingsSectionLibrary => 'Biblioteca';

  @override
  String get settingsSectionWine => 'Wine';

  @override
  String get settingsSectionOnline => 'Categorización en línea';

  @override
  String get settingsSectionUpdates => 'Actualizaciones';

  @override
  String get settingsSectionAbout => 'Acerca de';

  @override
  String get languageLabel => 'Idioma';

  @override
  String get languageSystem => 'Idioma del sistema';

  @override
  String get windowStyleLabel => 'Estilo de ventana';

  @override
  String get windowStyleNormal => 'Ventana normal (barra de título)';

  @override
  String get windowStyleFrameless => 'Sin bordes (estilo lanzador)';

  @override
  String get windowStyleHint =>
      'La ventana normal se minimiza, maximiza, cierra y redimensiona como cualquier aplicación. El modo sin bordes muestra sus propios botones arriba a la derecha; redimensiónala arrastrando los bordes.';

  @override
  String get libraryManageButton => 'Gestionar mi biblioteca…';

  @override
  String get libraryHint =>
      'Renombra, cambia de categoría, edita el comando de inicio o elimina aplicaciones y juegos.';

  @override
  String get openDataFolder => 'Abrir la carpeta de datos de Yalın';

  @override
  String get autoBannerToggle => 'Obtener banners automáticamente';

  @override
  String get rawgKeySaved => 'Clave guardada.';

  @override
  String get checkUpdatesOnStart => 'Buscar actualizaciones al iniciar';

  @override
  String get libraryTitle => 'Mi biblioteca';

  @override
  String get librarySearchHint => 'Filtrar por nombre o categoría...';

  @override
  String get libraryEmpty =>
      'Tu biblioteca está vacía. Añade aplicaciones con «+».';

  @override
  String libraryCount(int count) {
    return '$count elemento(s)';
  }

  @override
  String get selectAll => 'Seleccionar todo';

  @override
  String selectedCount(int count) {
    return '$count seleccionado(s)';
  }

  @override
  String get bulkCategoryButton => 'Cambiar categoría…';

  @override
  String bulkCategoryTitle(int count) {
    return 'Cambiar la categoría de $count elemento(s)';
  }

  @override
  String get deleteButton => 'Eliminar';

  @override
  String get deleteEntriesTitle => '¿Quitar de la biblioteca?';

  @override
  String deleteEntriesBody(int count) {
    return '$count elemento(s) se quitarán de Yalın. Los archivos en sí no se eliminan.';
  }

  @override
  String deleteOneBody(String name) {
    return '$name se quitará de Yalın. Los archivos en sí no se eliminan.';
  }

  @override
  String get editNameLabel => 'Nombre';

  @override
  String get editCommandLabel => 'Comando de inicio';

  @override
  String get editCommandHint =>
      'Avanzado: modifícalo solo si sabes lo que haces.';

  @override
  String get openFolderButton => 'Abrir la carpeta';

  @override
  String get editMenuItem => 'Editar…';

  @override
  String get settingsSectionDos => 'DOS y QBasic';

  @override
  String get qbasicDetected =>
      'Programa QBasic (.bas) detectado — ¿ejecutarlo con DOSBox?';

  @override
  String get qbasicNeedExeTitle => 'Se necesita QBASIC.EXE';

  @override
  String get qbasicNeedExeBody =>
      'Para ejecutar un programa QBasic, Yalın necesita tu copia de QBASIC.EXE (incluida con MS-DOS 5/6.22 y Windows 95/98). Se copiará a la carpeta de datos de Yalın, una sola vez.';

  @override
  String get qbasicPickExe => 'Elegir QBASIC.EXE…';

  @override
  String get qbasicBadFile => 'Este archivo no es QBASIC.EXE (ni QB.EXE).';

  @override
  String qbasicShortName(String name) {
    return 'El nombre «$name» no sirve para DOS (máximo 8 caracteres antes de la extensión, sin espacios). Renombra el archivo (por ejemplo GORILLAS.BAS) e inténtalo de nuevo.';
  }

  @override
  String get qbasicPathLabel => 'QBASIC.EXE en uso';

  @override
  String get qbasicNotSet => 'No definido';

  @override
  String get qbasicRemove => 'Quitar';

  @override
  String get qbasicHint =>
      'QBasic es el antiguo lenguaje de programación de Microsoft para MS-DOS. Para ejecutar un juego QBasic (archivo .bas), Yalın necesita el programa QBASIC.EXE, que Microsoft no permite distribuir. Si tienes una copia (MS-DOS 5/6.22, Windows 95/98…), haz clic en «Elegir QBASIC.EXE…»: Yalın la copia a su propia carpeta y la usará para todos tus juegos .bas. Cuando un programa termina, QBasic vuelve a su editor: cierra simplemente la ventana de DOSBox. ¿No juegas a juegos QBasic? Puedes ignorar esta página.';

  @override
  String get installerMenuOption => 'Instalar un programa de Windows';

  @override
  String get installerMenuSubtitle =>
      'Archivos de instalación .exe o .msi (con Wine)';

  @override
  String get installerLooksTitle => '¿Programa de instalación?';

  @override
  String installerLooksBody(String name) {
    return '«$name» parece un programa de instalación. ¿Quieres instalarlo (Yalın encontrará después el programa instalado para añadirlo a tu biblioteca) o ejecutarlo tal cual?';
  }

  @override
  String get installerRunAsIs => 'Ejecutar tal cual';

  @override
  String get wineRequiredTitle => 'Se necesita Wine';

  @override
  String get wineRequiredBody =>
      'Wine es necesario para instalar programas de Windows. Descarga una versión de Wine sin root («Gestionar las versiones de Wine») o instala Wine con el gestor de paquetes de tu distribución.';

  @override
  String get installerPrefixTitle => '¿Dónde instalar el programa?';

  @override
  String get installerPrefixBody =>
      'Yalın crea un entorno Wine dedicado a este programa (varios cientos de MB). Puedes colocarlo en otro disco para no sobrecargar el disco principal.';

  @override
  String get installerPrefixDefault => 'Carpeta predeterminada de Yalın';

  @override
  String get installerPrefixChoose => 'Elegir otra carpeta…';

  @override
  String get installerWaitTitle => 'Instalando…';

  @override
  String get installerWaitBody =>
      'Termina la instalación en la ventana que se acaba de abrir. Yalın continuará después solo. (El primer inicio puede tardar: Wine prepara su entorno.)';

  @override
  String get installerStopWaiting => 'Dejar de esperar';

  @override
  String get installerFoundTitle => 'Programas instalados';

  @override
  String get installerFoundBody =>
      'Elige los programas que añadir a tu biblioteca:';

  @override
  String installerNothingFound(String path) {
    return 'No se detectó ningún programa nuevo en el entorno Wine:\n$path\n\nSi la instalación tuvo éxito, añade su .exe con «Examinar un archivo».';
  }

  @override
  String get installerAddSelected => 'Añadir';

  @override
  String installerAdded(int count) {
    return '$count programa(s) añadido(s).';
  }

  @override
  String get optShellSection => 'INICIO DEL SCRIPT';

  @override
  String get optTerminalShow => 'Mostrar una terminal';

  @override
  String get optTerminalInDir => 'Abrir la terminal en la carpeta del programa';

  @override
  String get optRuffleSection => 'AJUSTES DE RUFFLE';

  @override
  String get optQuality => 'Calidad de imagen';

  @override
  String get optQualityLow => 'Baja';

  @override
  String get optQualityMedium => 'Media';

  @override
  String get optQualityHigh => 'Alta';

  @override
  String get optQualityBest => 'Máxima';

  @override
  String get optFullscreen => 'Pantalla completa';

  @override
  String get optNoGui => 'Ocultar la barra de menús de Ruffle';

  @override
  String get optGraphics => 'Renderizado gráfico';

  @override
  String get optGraphicsHint => 'Si el juego no se abre, prueba «OpenGL».';

  @override
  String get optFrameRate => 'Velocidad del juego (fotogramas por segundo)';

  @override
  String get optFrameRateHint =>
      'Déjalo vacío para mantener la velocidad original del juego. Cuanto más bajo el número, más lento el juego.';

  @override
  String get launchFailedTitle => 'El programa se detuvo';

  @override
  String launchFailedBody(String name, int code) {
    return '$name se detuvo justo después de iniciarse (código $code). Esto es lo que mostró:';
  }

  @override
  String get launchNoOutput => '(el programa no mostró ningún mensaje)';

  @override
  String get settingsSectionLaunch => 'Inicio de programas';

  @override
  String get shDefaultsTitle => 'Scripts (.sh)';

  @override
  String get shDefaultsHint =>
      'Ajustes aplicados por defecto al añadir un script. También puedes elegirlos script por script, al añadir o más tarde con «Editar».';

  @override
  String get askFileAtLaunch => 'Pedir un archivo en cada inicio';

  @override
  String get askFileAtLaunchHint =>
      'Yalın abre una ventana para elegir un archivo y luego inicia el programa con ese archivo como argumento.';

  @override
  String get battleNetSection => 'Battle.net (opcional)';

  @override
  String get battleNetHint =>
      'Para abrir directamente un juego instalado por Battle.net, añade su código abajo (p. ej. WoW para World of Warcraft, D3 para Diablo III). El comando mantiene la misma carpeta Wine.';

  @override
  String get battleNetGameLabel => 'Código del juego (p. ej. WoW, D3)';

  @override
  String get battleNetAddArg => 'Añadir el argumento al inicio';

  @override
  String get lutrisOnlineSection => 'Lutris (en línea)';

  @override
  String get lutrisOnlineSubtitle => 'Instalar o iniciar mediante Lutris';

  @override
  String get settingsSectionGog => 'GOG.com';

  @override
  String get gogHint =>
      'Conecta tu cuenta GOG para ver e instalar tus juegos. Yalın descarga y actualiza gogdl por sí solo, sin paquetes del sistema.';

  @override
  String get gogLoginButton => 'Iniciar sesión en GOG';

  @override
  String get gogLogoutButton => 'Cerrar sesión';

  @override
  String get gogLoggedIn => 'Sesión iniciada en GOG';

  @override
  String get gogNotLoggedIn => 'Sin sesión en GOG';

  @override
  String get gogLoginTitle => 'Inicio de sesión en GOG';

  @override
  String get gogLoginBody =>
      '1. Tu navegador abre la página de inicio de sesión de GOG.\n2. Tras iniciar sesión, copia la dirección de la página (contiene code=...) o solo el código.\n3. Pégala abajo y confirma.';

  @override
  String get gogLoginFieldLabel => 'Código o dirección de retorno';

  @override
  String get gogLoginAction => 'Confirmar inicio de sesión';

  @override
  String get gogLoginFailed =>
      'No se pudo iniciar sesión en GOG. Comprueba el código e inténtalo de nuevo.';

  @override
  String get gogGamesButton => 'Mis juegos de GOG';

  @override
  String get gogGamesTitle => 'Mis juegos de GOG';

  @override
  String get gogGamesEmpty => 'No se encontraron juegos en esta cuenta GOG.';

  @override
  String get gogGamesLoading => 'Cargando tus juegos de GOG…';

  @override
  String get gogGamesError =>
      'No se pudo obtener la lista de juegos de GOG (sesión o red).';

  @override
  String get gogRetry => 'Reintentar';

  @override
  String get gogMenuOption => 'Juego de GOG.com';

  @override
  String get gogMenuSubtitle =>
      'Descargar e instalar un juego de tu cuenta GOG';

  @override
  String gogInstallTitle(String name) {
    return 'Instalar $name';
  }

  @override
  String get gogInstallBody => 'Elige dónde descargar e instalar el juego.';

  @override
  String get gogInstallDefault => 'Carpeta predeterminada de Yalın';

  @override
  String get gogInstallChoose => 'Elegir otra carpeta…';

  @override
  String gogDownloading(String name) {
    return 'Descargando e instalando $name…';
  }

  @override
  String gogDownloadFailed(String name) {
    return 'Error al descargar $name.';
  }

  @override
  String gogNoExe(String path) {
    return 'Juego descargado en $path, pero no se encontró ningún programa .exe.';
  }

  @override
  String gogInstalled(String name) {
    return '$name añadido a la biblioteca.';
  }

  @override
  String get gogGogdlMissing => 'No se pudo descargar gogdl (¿sin red?).';

  @override
  String get gogSearchHint => 'Buscar un juego';

  @override
  String gogVersionLabel(String version) {
    return 'gogdl $version';
  }

  @override
  String yalinUpdateReady(String version) {
    return 'La actualización $version está lista. Se instalará sola la próxima vez que inicies Yalın.';
  }

  @override
  String get yalinAutoUpdateHint =>
      'Yalın se actualiza solo en segundo plano, sin contraseña. La nueva versión se activa en el próximo inicio.';

  @override
  String get offlineImportButton => 'Ya tengo los archivos de instalación…';

  @override
  String get offlineImportTitle => 'Instalador sin conexión';

  @override
  String offlineImportFound(String count) {
    return 'Se encontraron $count archivo(s) .bin junto al instalador. Yalın iniciará la instalación con Wine desde esta carpeta.';
  }

  @override
  String get offlineImportNoBin =>
      'No se encontró ningún archivo .bin junto al instalador. Continúa si es normal (por ejemplo, para un .msi).';

  @override
  String get offlineMenuOption => 'Instalador sin conexión (GOG…)';

  @override
  String get offlineMenuSubtitle =>
      'Instalar con archivos .exe y .bin ya descargados';

  @override
  String gogPlatformTitle(String name) {
    return 'Elegir la versión de $name';
  }

  @override
  String get gogPlatformLinux => 'Versión nativa para Linux';

  @override
  String get gogPlatformLinuxHint =>
      'Descargada para Linux, se inicia directamente sin Wine.';

  @override
  String get gogPlatformWindows => 'Versión Windows (Wine)';

  @override
  String get gogPlatformWindowsHint =>
      'Descargada para Windows, se inicia con Wine.';

  @override
  String gogNoLinuxExe(String path) {
    return 'Juego descargado en $path, pero no se encontró ningún programa ejecutable de Linux.';
  }

  @override
  String get bannerFromFolder => 'Elegir de la carpeta…';

  @override
  String get bannerFromFolderTitle => 'Imágenes encontradas en la carpeta';

  @override
  String get optRunInDir => 'Ejecutar en la carpeta de la aplicación';

  @override
  String get searchImagesLabel => 'Buscar imágenes en la carpeta';

  @override
  String get labelFileType => 'Tipo de archivo';

  @override
  String get labelOrigin => 'Origen';

  @override
  String get typeShellScript => 'Script de shell (.sh)';

  @override
  String get typeFlashSwf => 'Animación Flash (.swf)';

  @override
  String get typeAppImage => 'Aplicación AppImage (.AppImage)';

  @override
  String get typeWindowsExe => 'Programa Windows (.exe)';

  @override
  String get typeDosProgram => 'Programa MS-DOS';

  @override
  String get typeQBasic => 'Programa QBasic (.bas)';

  @override
  String get typeLinuxBinary => 'Binario Linux';

  @override
  String get typeLutrisGame => 'Juego Lutris';

  @override
  String get typeScummVmGame => 'Juego ScummVM';

  @override
  String get typeDesktopApp => 'Aplicación Linux (.desktop)';

  @override
  String get typeUnknown => 'Archivo';

  @override
  String get originLocalFile => 'Archivo local';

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
  String get originUnknown => 'Desconocido';

  @override
  String get launchTooltip => 'Iniciar';

  @override
  String get steamMenuOption => 'Juego de Steam';

  @override
  String get steamMenuSubtitle => 'Añadir un juego de Steam ya instalado';

  @override
  String get steamGamesTitle => 'Juegos de Steam instalados';

  @override
  String get steamGamesEmpty =>
      'No se encontraron juegos de Steam instalados. Comprueba que Steam esté instalado.';

  @override
  String get steamGamesLoading => 'Buscando juegos de Steam…';

  @override
  String get typeSteamGame => 'Juego de Steam';

  @override
  String get battlenetMenuOption => 'Battle.net (Blizzard)';

  @override
  String get battlenetMenuSubtitle =>
      'Instalar o añadir el lanzador Battle.net';

  @override
  String get battlenetDownloadTitle => 'Instalación de Battle.net';

  @override
  String get battlenetDownloading => 'Descargando el instalador de Battle.net…';

  @override
  String get battlenetDownloadFailed => 'La descarga de Battle.net ha fallado.';

  @override
  String get battlenetInstallTitle => 'Instalación de Battle.net';

  @override
  String get battlenetInstalling =>
      'Instalando el lanzador Battle.net con Wine…';

  @override
  String get battlenetInstallFailed =>
      'No se pudo instalar Battle.net (lanzador no encontrado).';

  @override
  String get typeBattleNet => 'Lanzador Battle.net';

  @override
  String get originBattleNet => 'Blizzard · Battle.net (Wine)';

  @override
  String get gogToolDownloading => 'Descargando gogdl…';

  @override
  String get gogInstallFolderLabel => 'Carpeta de instalación';

  @override
  String get gogInstallDlcs => 'Instalar también los DLC';

  @override
  String get gogInstallLanguage => 'Idioma del juego';

  @override
  String get gogViewStore => 'Ver la ficha de GOG (vídeos, imágenes)';

  @override
  String get archiveMenuOption => 'Importar un archivo comprimido';

  @override
  String get archiveMenuSubtitle =>
      'ZIP, 7Z, RAR, TAR…: descomprimir y añadir el juego o la utilidad';

  @override
  String archiveDetected(String name) {
    return 'Archivo detectado: $name';
  }

  @override
  String get archiveBody =>
      'Yalın descomprime el archivo en esta carpeta y busca el programa para añadir a la biblioteca.';

  @override
  String get archiveFolderLabel => 'Carpeta de instalación';

  @override
  String get archiveExtract => 'Descomprimir';

  @override
  String archiveExtracting(String name) {
    return 'Descomprimiendo $name…';
  }

  @override
  String get archiveExtractFailed => 'No se puede descomprimir el archivo.';

  @override
  String get archiveMissingTool =>
      'Instala una herramienta de descompresión (unzip, 7zip/7z o unrar) y vuelve a intentarlo.';

  @override
  String archiveNoProgram(String folder) {
    return 'Archivo descomprimido en $folder, pero no se encontró ningún programa para iniciar.';
  }

  @override
  String get archiveChooseTitle => 'Elige el programa que quieres añadir';

  @override
  String get binaryDetected => 'Binario Linux detectado';

  @override
  String get settingsSectionExport => 'Exportar e importar';

  @override
  String get exportHint =>
      'Exporta tus aplicaciones y la configuración de Yalın a un disco externo formateado con un sistema de archivos Linux (ext4, ext3, btrfs, xfs…). No se aceptan discos NTFS, exFAT ni FAT.';

  @override
  String get exportAppsTitle =>
      'Exportar las aplicaciones (juegos y utilidades)';

  @override
  String get exportAppsSubtitle =>
      'Copia los archivos de las aplicaciones, la biblioteca y las portadas a un disco externo Linux.';

  @override
  String get exportAppsButton => 'Exportar las aplicaciones…';

  @override
  String get exportConfigTitle => 'Exportar la configuración de Yalın';

  @override
  String get exportConfigSubtitle =>
      'Copia los ajustes, la biblioteca, las portadas, los scripts y la sesión de GOG.';

  @override
  String get exportConfigButton => 'Exportar la configuración…';

  @override
  String get exportConfigNote =>
      'Los juegos y las herramientas (Wine, Ruffle, GOG) no se incluyen en la configuración: expórtalos con «Exportar las aplicaciones».';

  @override
  String get exportLinuxOnlyTitle => 'Se requiere un disco Linux';

  @override
  String get exportLinuxOnlyBody =>
      'La carpeta elegida no está en un disco Linux (ext4, ext3, btrfs, xfs…).\n\nElige una carpeta en un disco externo formateado con un sistema de archivos Linux. No se aceptan discos NTFS, exFAT ni FAT.';

  @override
  String get exportEmptyLibrary =>
      'Tu biblioteca está vacía: no hay ninguna aplicación para exportar.';

  @override
  String exportAppsProgress(String name) {
    return 'Exportando $name…';
  }

  @override
  String exportAppsDone(int count, String folder) {
    return '$count aplicación(es) exportada(s) a $folder.';
  }

  @override
  String exportAppsDoneMissing(int count, String folder, int missing) {
    return '$count aplicación(es) exportada(s) a $folder.\n$missing aplicación(es) sin archivos (aplicación del sistema o archivo no encontrado): solo se exportó la ficha.';
  }

  @override
  String get exportConfigProgress => 'Exportando la configuración…';

  @override
  String exportConfigDone(String folder) {
    return 'Configuración exportada a $folder.';
  }

  @override
  String exportFailed(String error) {
    return 'La exportación falló: $error';
  }

  @override
  String get settingsSectionAppearance => 'Apariencia';

  @override
  String get appearanceHint =>
      'Personaliza el aspecto de Yalın. El tema elegido se guarda y se vuelve a aplicar en el próximo inicio.';

  @override
  String get themeSectionPresets => 'TEMAS INTEGRADOS';

  @override
  String get themeSectionCustom => 'MIS TEMAS';

  @override
  String get themeCustomEmpty =>
      'Aún no hay temas personalizados. Crea el tuyo con tus propios colores.';

  @override
  String get themeCreateButton => 'Crear un tema personalizado…';

  @override
  String get themeEditButton => 'Editar';

  @override
  String get themeDeleteButton => 'Eliminar';

  @override
  String get themeEditorTitleNew => 'Nuevo tema personalizado';

  @override
  String get themeEditorTitleEdit => 'Editar tema';

  @override
  String get themeNameLabel => 'Nombre del tema';

  @override
  String get themeNameRequired => 'Ponle un nombre al tema.';

  @override
  String get themeColorBackground => 'Fondo';

  @override
  String get themeColorContainer => 'Paneles';

  @override
  String get themeColorAccent => 'Color de acento';

  @override
  String get themeColorText => 'Texto';

  @override
  String get themePreview => 'Vista previa';

  @override
  String get themeHue => 'Tono';

  @override
  String get themeSaturation => 'Saturación';

  @override
  String get themeBrightness => 'Brillo';

  @override
  String get themeHexLabel => 'Código de color (#RRGGBB)';

  @override
  String themeSaved(String name) {
    return 'Tema «$name» guardado.';
  }

  @override
  String get themeDeleted => 'Tema eliminado.';

  @override
  String get themeDeleteConfirmTitle => '¿Eliminar este tema?';

  @override
  String themeDeleteConfirmBody(String name) {
    return 'El tema «$name» se eliminará de tus temas personalizados.';
  }

  @override
  String get clearSearch => 'Borrar búsqueda';

  @override
  String get themeNameTurquoise => 'Turquesa';

  @override
  String get themeNameAquamarine => 'Aguamarina';

  @override
  String get themeNameBlack => 'Negro';

  @override
  String get themeNameDark => 'Oscuro';

  @override
  String get themeNameOcean => 'Océano';

  @override
  String get themeNameEmerald => 'Esmeralda';

  @override
  String get themeNameAmethyst => 'Amatista';

  @override
  String get themeNameAmber => 'Ámbar';

  @override
  String get themeNameRuby => 'Rubí';

  @override
  String get themeNameRose => 'Rosa';

  @override
  String get retry => 'Reintentar';

  @override
  String get settingsSectionSteam => 'Steam';

  @override
  String get settingsSectionEpic => 'Epic Games';

  @override
  String get settingsSectionEa => 'EA';

  @override
  String get typeEpicGame => 'Juego de Epic Games';

  @override
  String get typeEaApp => 'EA App';

  @override
  String get originEpic => 'Epic Games';

  @override
  String get originEa => 'EA';

  @override
  String get steamAccountMenuOption => 'Juegos de mi cuenta de Steam';

  @override
  String get steamAccountMenuSubtitle =>
      'Ver y añadir los juegos de tu cuenta de Steam';

  @override
  String get steamAccountHint =>
      'Introduce tu clave API de Steam y tu identificador de Steam (SteamID64, enlace de perfil o nombre personalizado) para cargar los juegos de tu cuenta.';

  @override
  String get steamApiKeyLabel => 'Clave API de Steam';

  @override
  String get steamIdLabel => 'ID de Steam (SteamID64 o enlace de perfil)';

  @override
  String get steamOpenApiKey => 'Obtener una clave API de Steam';

  @override
  String get steamProfilePublicHint =>
      'Tu perfil de Steam debe ser público (Privacidad → Detalles de juego: Público) para que Yalın pueda leer tu lista de juegos.';

  @override
  String get steamConnectButton => 'Conectar cuenta de Steam';

  @override
  String get steamDisconnectButton => 'Desconectar';

  @override
  String steamAccountConnected(String name) {
    return 'Cuenta de Steam conectada: $name';
  }

  @override
  String get steamConnectedToast => 'Cuenta de Steam conectada.';

  @override
  String get steamNotConnected => 'Ninguna cuenta de Steam conectada.';

  @override
  String get steamAccountConnectFailed =>
      'No se pudo conectar con Steam. Comprueba la clave API y el ID.';

  @override
  String get steamAccountEmptyFields =>
      'Introduce la clave API y el ID de Steam.';

  @override
  String get steamAccountPrivate =>
      'La lista de juegos está oculta: haz tu perfil de Steam público (Detalles de juego: Público).';

  @override
  String get steamAccountGamesTitle => 'Juegos de mi cuenta de Steam';

  @override
  String get steamAccountGamesEmpty =>
      'No se encontraron juegos en esta cuenta de Steam.';

  @override
  String get steamGamesSearchHint => 'Buscar un juego';

  @override
  String steamInstallOpened(String name) {
    return 'Instalación de «$name» abierta en Steam.';
  }

  @override
  String get steamMenuInAddHint =>
      'También encontrarás estas cuentas en el menú + de la biblioteca.';

  @override
  String get epicMenuOption => 'Cuenta de Epic Games';

  @override
  String get epicMenuSubtitle => 'Conectarse e instalar juegos de Epic Games';

  @override
  String get epicAccountHint =>
      'Conecta tu cuenta de Epic Games con Legendary (herramienta de código abierto). Yalın descarga Legendary automáticamente e instala los juegos con Wine.';

  @override
  String epicConnected(String name) {
    return 'Cuenta de Epic conectada: $name';
  }

  @override
  String get epicConnectedToast => 'Cuenta de Epic Games conectada.';

  @override
  String get epicNotConnected => 'Ninguna cuenta de Epic Games conectada.';

  @override
  String get epicLoginTitle => 'Cuenta de Epic Games';

  @override
  String get epicLoginBody =>
      'Abre la página de inicio de sesión de Epic, inicia sesión, copia el valor de «authorizationCode» que aparece y pégalo aquí (también se acepta el JSON completo).';

  @override
  String get epicLoginOpenPage => 'Abrir la página de inicio de sesión de Epic';

  @override
  String get epicLoginFieldLabel => 'Código de autorización de Epic';

  @override
  String get epicLoginAction => 'Conectarse';

  @override
  String get epicLoginFailed =>
      'No se pudo conectar con Epic. Comprueba el código pegado.';

  @override
  String get epicLogout => 'Desconectar';

  @override
  String get epicPreparing => 'Preparando Legendary…';

  @override
  String get epicLegendaryDownloading => 'Descargando Legendary (Epic Games)…';

  @override
  String get epicLegendaryFailed =>
      'No se pudo descargar Legendary para Epic Games.';

  @override
  String get epicLoggingIn => 'Iniciando sesión en Epic…';

  @override
  String get epicGamesTitle => 'Juegos de mi cuenta de Epic';

  @override
  String get epicGamesLoading => 'Cargando juegos de Epic…';

  @override
  String get epicGamesLoadFailed =>
      'No se pudieron cargar los juegos de Epic. Comprueba tu conexión.';

  @override
  String get epicGamesEmpty =>
      'No se encontraron juegos en esta cuenta de Epic.';

  @override
  String get epicInstalled => 'Instalado';

  @override
  String get epicNotInstalled => 'No instalado';

  @override
  String epicDownloading(String name) {
    return 'Descargando $name…';
  }

  @override
  String epicInstallTitle(String name) {
    return 'Instalando $name';
  }

  @override
  String get epicInstallFailed => 'Falló la instalación del juego de Epic.';

  @override
  String epicInstalledMessage(String name) {
    return 'Juego de Epic instalado: $name';
  }

  @override
  String get epicGamesButton => 'Ver mis juegos de Epic';

  @override
  String get eaMenuOption => 'EA App (EA)';

  @override
  String get eaMenuSubtitle => 'Instalar o añadir el lanzador EA App';

  @override
  String get eaInfoHint =>
      'El inicio de sesión en tu cuenta de EA se hace en la EA App. Yalın descarga el instalador oficial, lo instala con Wine y añade el lanzador a la biblioteca.';

  @override
  String get eaInstalledStatus => 'EA App instalada.';

  @override
  String get eaNotInstalledStatus => 'EA App no instalada.';

  @override
  String get eaInstallButton => 'Instalar EA App';

  @override
  String get eaAddButton => 'Añadir EA App a la biblioteca';

  @override
  String get eaWebsiteButton => 'Sitio oficial de EA';

  @override
  String get eaDownloadTitle => 'Descargando EA App';

  @override
  String get eaDownloading => 'Descargando el instalador de EA App…';

  @override
  String get eaDownloadFailed => 'No se pudo descargar EA App.';

  @override
  String get eaInstallTitle => 'Instalando EA App';

  @override
  String get eaInstalling => 'Instalando EA App con Wine…';

  @override
  String get eaInstallFailed => 'No se pudo instalar EA App.';

  @override
  String get eaAddedToLibrary => 'EA App añadida a la biblioteca.';

  @override
  String get deleteForeverButton => 'Eliminar definitivamente';

  @override
  String get deleteForeverTitle => '¿Eliminar definitivamente?';

  @override
  String deleteForeverBody(String name) {
    return '«$name» y sus archivos se borrarán del disco. Esta acción es irreversible.';
  }

  @override
  String deleteForeverBodyCount(int count) {
    return 'Se borrarán $count elementos y sus archivos del disco. Esta acción es irreversible.';
  }

  @override
  String get deleteForeverTargetsLabel => 'Se eliminarán:';

  @override
  String get deleteForeverKindGame => 'Carpeta del juego / aplicación';

  @override
  String get deleteForeverKindPrefix => 'Prefijo de Wine';

  @override
  String get deleteForeverKindData => 'Carpeta de datos';

  @override
  String get deleteForeverKindFile => 'Archivo';

  @override
  String get deleteForeverNoTargets =>
      'No se encontró ninguna carpeta de juego ni prefijo de Wine: solo se eliminarán la entrada de la biblioteca y su banner.';

  @override
  String get deleteForeverFailedTitle => 'Eliminación incompleta';

  @override
  String deleteForeverFailedBody(String paths) {
    return 'No se pudo eliminar:\n$paths\nLa entrada se conserva en la biblioteca.';
  }

  @override
  String get deleteForeverKindLauncher => 'Acceso directo .desktop';

  @override
  String get deleteForeverCheckTitle => 'Comprobación tras la eliminación';

  @override
  String get deleteForeverCheckBody =>
      'Estos archivos o prefijos vinculados a la entrada siguen presentes:';

  @override
  String get deleteForeverCheckHint =>
      'No se eliminaron automáticamente (carpeta compartida, fuera de tu carpeta personal o elemento no gestionado por Yalın). Puedes eliminarlos manualmente si ya no los necesitas.';

  @override
  String get deleteForeverCleanButton => 'Eliminar restos';

  @override
  String get deleteForeverCleanTitle => '¿Eliminar restos?';

  @override
  String deleteForeverCleanBody(int count) {
    return '$count elemento(s) restante(s) se borrarán definitivamente. Esta acción es irreversible.';
  }

  @override
  String get deleteForeverCleanDone => 'Los restos eliminados se han borrado.';

  @override
  String get deleteForeverCheckSafeHint =>
      'Solo los restos que se pueden eliminar sin riesgo pueden borrarse con el botón de abajo; elimina los demás manualmente si ya no los necesitas.';

  @override
  String get lutrisChooseVersionTitle => 'Elegir una versión';

  @override
  String get lutrisNoVersionFound => 'No se encontró ninguna versión';

  @override
  String get lutrisUseDefaultVersion => 'Usar la versión predeterminada';

  @override
  String get settingsSectionItch => 'itch.io';

  @override
  String get itchHint =>
      'Conecta tu cuenta de itch.io con una clave API para ver tus juegos comprados e instalarlos.';

  @override
  String get itchApiKeyLabel => 'Clave API de itch.io';

  @override
  String get itchOpenApiKey => 'Abrir la página de claves API de itch.io';

  @override
  String get itchConnectButton => 'Conectar con itch.io';

  @override
  String get itchConnectTitle => 'Conexión con itch.io';

  @override
  String get itchConnectFailed =>
      'No se pudo conectar con itch.io. Comprueba la clave API.';

  @override
  String itchConnected(String name) {
    return 'Conectado a itch.io: $name';
  }

  @override
  String get itchNotConnected => 'No conectado a itch.io';

  @override
  String get itchLogoutButton => 'Desconectar';

  @override
  String get itchGamesButton => 'Mis juegos de itch.io';

  @override
  String get itchGamesTitle => 'Mis juegos de itch.io';

  @override
  String get itchGamesLoading => 'Cargando tus juegos de itch.io…';

  @override
  String get itchGamesEmpty =>
      'No se encontraron juegos en esta cuenta de itch.io.';

  @override
  String get itchGamesError =>
      'No se pudo obtener la lista de juegos de itch.io (clave o red).';

  @override
  String get itchConnectedToast => 'Conectado a itch.io';

  @override
  String get itchMenuOption => 'Juego de itch.io';

  @override
  String get itchMenuSubtitle =>
      'Descargar e instalar un juego de tu cuenta de itch.io';

  @override
  String get itchChooseUploadTitle => 'Elegir un archivo';

  @override
  String get itchNoUploads =>
      'No hay ningún archivo descargable para este juego.';

  @override
  String get itchUploadsError =>
      'No se pudieron obtener los archivos del juego.';

  @override
  String itchDownloading(String name) {
    return 'Descargando $name…';
  }

  @override
  String itchDownloadFailed(String name) {
    return 'No se pudo descargar $name.';
  }

  @override
  String itchExtracting(String name) {
    return 'Instalando $name…';
  }

  @override
  String get itchExtractFailed => 'No se pudo extraer.';

  @override
  String get itchMissingTool =>
      'Falta una herramienta de extracción (instala unzip, 7z o bsdtar).';

  @override
  String get itchNoProgram =>
      'No se encontró ningún programa ejecutable en el archivo.';

  @override
  String itchInstalled(String name) {
    return '$name se añadió a la biblioteca.';
  }

  @override
  String get itchNoFileUrl => 'No se encontró el enlace de descarga.';

  @override
  String get settingsSectionUbisoft => 'Ubisoft';

  @override
  String get ubisoftMenuOption => 'Ubisoft Connect';

  @override
  String get ubisoftMenuSubtitle =>
      'Instalar o añadir el lanzador Ubisoft Connect';

  @override
  String get ubisoftInfoHint =>
      'La conexión con tu cuenta Ubisoft se hace en Ubisoft Connect. Yalın descarga el instalador oficial, lo instala con Wine y añade el lanzador a la biblioteca.';

  @override
  String get ubisoftInstalledStatus => 'Ubisoft Connect está instalado.';

  @override
  String get ubisoftNotInstalledStatus => 'Ubisoft Connect no está instalado.';

  @override
  String get ubisoftInstallButton => 'Instalar Ubisoft Connect';

  @override
  String get ubisoftAddButton => 'Añadir Ubisoft Connect a la biblioteca';

  @override
  String get ubisoftWebsiteButton => 'Sitio oficial de Ubisoft';

  @override
  String get ubisoftDownloading => 'Descargando Ubisoft Connect…';

  @override
  String get ubisoftDownloadTitle => 'Descarga de Ubisoft Connect';

  @override
  String get ubisoftInstalling => 'Instalando Ubisoft Connect…';

  @override
  String get ubisoftInstallTitle => 'Instalación de Ubisoft Connect';

  @override
  String get ubisoftDownloadFailed => 'No se pudo descargar Ubisoft Connect.';

  @override
  String get ubisoftInstallFailed => 'No se pudo instalar Ubisoft Connect.';

  @override
  String get ubisoftAddedToLibrary =>
      'Ubisoft Connect añadido a la biblioteca.';

  @override
  String get typeUbisoft => 'Ubisoft Connect';

  @override
  String get originUbisoft => 'Ubisoft';

  @override
  String get settingsSectionExtras => 'Funciones de juego';

  @override
  String get extrasHint =>
      'Activa solo las funciones que quieras usar. Están desactivadas por defecto.';

  @override
  String get featurePlaytimeTitle => 'Tiempo de juego';

  @override
  String get featurePlaytimeHint =>
      'Registra la duración y la fecha del último lanzamiento de cada juego.';

  @override
  String get featureSavesTitle => 'Copias de seguridad';

  @override
  String get featureSavesHint =>
      'Guarda y restaura las carpetas de guardado de los prefijos Wine.';

  @override
  String get featureGamepadTitle => 'Mandos';

  @override
  String get featureGamepadHint =>
      'Prueba los botones de un mando y elige un perfil por juego.';

  @override
  String get featurePerformanceTitle => 'Rendimiento';

  @override
  String get featurePerformanceHint =>
      'Muestra las opciones MangoHud y GameMode por juego.';

  @override
  String get featureGameUpdatesTitle => 'Actualizaciones de juegos';

  @override
  String get featureGameUpdatesHint =>
      'Comprueba al inicio las actualizaciones de Steam y Epic y las muestra en la biblioteca.';

  @override
  String get featureSteamAutoTitle => 'Juegos Steam automáticos';

  @override
  String get featureSteamAutoHint =>
      'Añade los juegos Steam instalados a la biblioteca.';

  @override
  String get featureEpicAutoTitle => 'Juegos Epic automáticos';

  @override
  String get featureEpicAutoHint =>
      'Añade los juegos Epic instalados a la biblioteca.';

  @override
  String get featureSyncButton => 'Sincronizar ahora';

  @override
  String featureSyncDone(int count) {
    return '$count juego(s) añadido(s) a la biblioteca.';
  }

  @override
  String get gameUpdateBadge => 'Actualización disponible';

  @override
  String get checkGameUpdatesButton => 'Comprobar actualizaciones de juegos';

  @override
  String get gameUpdatesNone =>
      'No se encontró ninguna actualización de juego.';

  @override
  String gameUpdatesFound(int count) {
    return '$count juego(s) con actualización disponible.';
  }

  @override
  String get playtimeLabel => 'Tiempo de juego';

  @override
  String get playtimeNever => 'Nunca iniciado';

  @override
  String playtimeDuration(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String playtimeLastLaunch(String date) {
    return 'Último inicio: $date';
  }

  @override
  String get savesButton => 'Guardados…';

  @override
  String savesTitle(String name) {
    return 'Guardados — $name';
  }

  @override
  String get savesIntro =>
      'Elige las carpetas a guardar y crea una copia. Restaurar devuelve los archivos guardados a su sitio.';

  @override
  String get savesNoPrefix =>
      'No se encontró ningún prefijo Wine para este juego.';

  @override
  String get savesNoCandidates =>
      'No se encontró ninguna carpeta de guardado en este prefijo.';

  @override
  String get savesSelectFolders => 'Carpetas a guardar';

  @override
  String get savesCreateBackup => 'Crear copia';

  @override
  String get savesBackupCreated => 'Copia creada.';

  @override
  String get savesBackupFailed => 'No se pudo crear la copia.';

  @override
  String get savesRestore => 'Restaurar';

  @override
  String get savesRestoreConfirmTitle => '¿Restaurar la copia?';

  @override
  String savesRestoreConfirmBody(String date) {
    return 'Los archivos actuales de este juego se reemplazarán por la copia del $date.';
  }

  @override
  String get savesRestored => 'Copia restaurada.';

  @override
  String get savesRestoreFailed => 'No se pudo restaurar.';

  @override
  String get savesDelete => 'Eliminar';

  @override
  String get savesDeleteConfirm => '¿Eliminar esta copia?';

  @override
  String get savesNoBackups => 'No hay copias para este juego.';

  @override
  String savesBackupLabel(String date) {
    return '$date';
  }

  @override
  String get gamepadTestButton => 'Probar un mando';

  @override
  String get gamepadTestTitle => 'Prueba de mando';

  @override
  String get gamepadNoDevice =>
      'No se detectó ningún mando. Conecta uno e inténtalo de nuevo.';

  @override
  String get gamepadPressButton => 'Pulsa los botones y mueve los sticks.';

  @override
  String get gamepadButtons => 'Botones';

  @override
  String get gamepadAxes => 'Ejes';

  @override
  String get gamepadProfileSection => 'Perfil de mando';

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
      'El perfil Nintendo intercambia las etiquetas de los botones A/B y X/Y.';

  @override
  String get perfMangoHud => 'Mostrar rendimiento (MangoHud)';

  @override
  String get perfGameMode => 'Activar GameMode';

  @override
  String get perfMissingTools =>
      'MangoHud o GameMode no está instalado. Instálalo para que la opción surta efecto.';

  @override
  String get perfHint => 'Estas opciones se aplican al iniciar el juego.';

  @override
  String get themeNameLight => 'Claro';

  @override
  String get bannerSizeLabel => 'Tamaño de los banners';

  @override
  String get bannerSizeSmall => 'Pequeño';

  @override
  String get bannerSizeNormal => 'Normal';

  @override
  String get bannerSizeLarge => 'Grande';

  @override
  String get quickAccentLabel => 'Color de acento';

  @override
  String get quickAccentHint =>
      'Crea un tema personalizado a partir del tema actual con este color de acento.';

  @override
  String get globalShortcutTitle => 'Atajo de teclado global';

  @override
  String get globalShortcutHint =>
      'Abre Yalın con una tecla, incluso cuando otra ventana está activa. Se configura automáticamente en GNOME, KDE, XFCE, Cinnamon, MATE y LXQt.';

  @override
  String get globalShortcutEnable => 'Activar el atajo de teclado global';

  @override
  String get globalShortcutKeyLabel => 'Tecla';

  @override
  String get globalShortcutSaved => 'Atajo de teclado guardado.';

  @override
  String get globalShortcutFailed =>
      'No se pudo guardar el atajo automáticamente. Añade un atajo a yalin en los ajustes de tu escritorio.';

  @override
  String get importAppsTitle => 'Importar aplicaciones';

  @override
  String get importAppsSubtitle =>
      'Importar una carpeta Yalin-Applications-… creada en otro PC.';

  @override
  String get importAppsButton => 'Importar aplicaciones';

  @override
  String importAppsDone(int count) {
    return '$count aplicación(es) importada(s).';
  }

  @override
  String get importAppsNone =>
      'No hay aplicaciones para importar en esta carpeta.';

  @override
  String get importAppsFailed =>
      'Importación imposible: carpeta de exportación no válida.';

  @override
  String get importConfigTitle => 'Importar configuración';

  @override
  String get importConfigSubtitle =>
      'Importar una carpeta Yalin-Config-… (ajustes, biblioteca).';

  @override
  String get importConfigButton => 'Importar configuración';

  @override
  String get importConfigConfirmTitle => '¿Importar la configuración?';

  @override
  String get importConfigConfirmBody =>
      'Se añadirán los ajustes y las entradas que falten en la biblioteca. Tus entradas actuales no se eliminan.';

  @override
  String importConfigDone(int count) {
    return 'Configuración importada: $count entrada(s).';
  }

  @override
  String get importConfigFailed => 'No se pudo importar la configuración.';

  @override
  String get featureGamepadNavTitle => 'Navegación con mando';

  @override
  String get featureGamepadNavHint =>
      'Usa la cruceta o el stick para moverte, A para confirmar, B para volver atrás.';

  @override
  String get dxvkSection => 'DXVK y VKD3D';

  @override
  String get dxvkHint =>
      'DXVK mejora los juegos Direct3D 9, 10 y 11. VKD3D mejora los juegos Direct3D 12. Se copian en el prefijo Wine de este juego.';

  @override
  String get dxvkName => 'DXVK';

  @override
  String get vkd3dName => 'VKD3D';

  @override
  String dxvkInstalled(String version) {
    return 'Instalado: $version';
  }

  @override
  String get dxvkNotInstalled => 'No instalado';

  @override
  String get dxvkInstall => 'Instalar';

  @override
  String get dxvkUpdate => 'Actualizar';

  @override
  String get dxvkRemove => 'Desinstalar';

  @override
  String get dxvkWorking => 'Instalación en curso…';

  @override
  String get dxvkFailed =>
      'Error en la instalación. Comprueba la conexión a internet y el prefijo Wine.';

  @override
  String get dxvkRemoved => 'DXVK y VKD3D eliminados del prefijo.';

  @override
  String get dxvkNoPrefix => 'Prefijo Wine no encontrado para este juego.';

  @override
  String get gameUpdatesInstallButton => 'Instalar actualizaciones';

  @override
  String get gameUpdatesNoneFound => 'No hay actualizaciones pendientes.';

  @override
  String get gameUpdatesAll => 'Actualizar todo';

  @override
  String gameUpdateDone(String name) {
    return '$name está actualizado.';
  }

  @override
  String gameUpdateFailed(String name) {
    return 'Error al actualizar $name.';
  }

  @override
  String gameUpdateNotSupported(String name) {
    return 'No se puede actualizar automáticamente $name.';
  }

  @override
  String get gameUpdateSteam =>
      'Steam instala la actualización en el próximo inicio.';

  @override
  String gameUpdateWorking(String name) {
    return 'Actualizando $name…';
  }

  @override
  String get settingsSectionEmulators => 'Emuladores';

  @override
  String get emulatorsHint =>
      'Yalın detecta los emuladores instalados. Añade una carpeta de juegos para crear las entradas de la biblioteca.';

  @override
  String get emulatorsDetected => 'Emuladores detectados';

  @override
  String get emulatorsNone => 'No se ha detectado ningún emulador.';

  @override
  String get emulatorsAddFolder => 'Añadir una carpeta de juegos';

  @override
  String emulatorsScanDone(int count) {
    return '$count juego(s) añadido(s).';
  }

  @override
  String get emulatorsScanNone =>
      'No se ha encontrado ningún juego compatible.';

  @override
  String get emulatorNotInstalledTitle => 'Emulador no instalado';

  @override
  String emulatorNotInstalledBody(String ext) {
    return 'Instala un emulador para archivos .$ext con el gestor de paquetes de tu distribución y vuelve a intentarlo.';
  }

  @override
  String get originEmulator => 'Emulador';

  @override
  String get diagnosticsButton => 'Comprobar requisitos';

  @override
  String get diagnosticsTitle => 'Diagnóstico de requisitos';

  @override
  String get diagnosticsHint =>
      'Comprueba las herramientas útiles para Yalın y los juegos.';

  @override
  String get diagnosticsOk => 'Listo';

  @override
  String get diagnosticsMissing => 'Falta';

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
  String get diagnosticsCheckGpu => 'Tarjeta gráfica';

  @override
  String get diagnosticsInstallHint =>
      'Instálalo con el gestor de paquetes de tu distribución.';

  @override
  String get diagnosticsVulkanHint => 'Vulkan es necesario para DXVK y VKD3D.';

  @override
  String get diagnosticsAllOk =>
      'Todos los requisitos principales están presentes.';

  @override
  String get dxvkInvalidPrefix =>
      'Prefijo Wine no válido: falta user.reg. Inicia el juego una vez para crear el prefijo.';

  @override
  String get dxvkZstdMissing =>
      'zstd es necesario para instalar VKD3D. Instálalo con el gestor de paquetes de tu distribución.';

  @override
  String get uiSoundsTitle => 'Sonidos de la interfaz';

  @override
  String get uiSoundsHint =>
      'Sonidos cortos y neutros para clics, navegación, interruptores y confirmaciones. Sin sonidos de juego.';
}
