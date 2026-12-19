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
  String get validate => 'Confirm';

  @override
  String get close => 'Close';

  @override
  String get save => 'Save';

  @override
  String get install => 'Install';

  @override
  String get later => 'Later';

  @override
  String get update => 'Update';

  @override
  String get searchHint => 'Search for an application or command...';

  @override
  String get noResults => 'No results';

  @override
  String get settingsTooltip => 'Settings (Ctrl+,)';

  @override
  String get addAppTooltip => 'Add an application (Ctrl+O)';

  @override
  String get noCategory => 'No category';

  @override
  String indexingError(String error) {
    return 'Indexing error: $error';
  }

  @override
  String get installedAppTitle => 'Already installed application';

  @override
  String get searchPlaceholder => 'Search...';

  @override
  String get noAppFound => 'No application found';

  @override
  String get lutrisGameTitle => 'Game via Lutris';

  @override
  String get lutrisSearchHint => 'Game name (online Lutris catalog)...';

  @override
  String get typeToSearchLutris => 'Type at least 2 letters to see games';

  @override
  String get noLutrisGameFound => 'No game found';

  @override
  String get categoryLabel => 'Category';

  @override
  String get categoryGames => 'Games';

  @override
  String get categoryUtility => 'Utility';

  @override
  String get rawgSearching => 'Looking up genre (RAWG)...';

  @override
  String get rawgSuggestedGenre => 'Suggested genre (RAWG)';

  @override
  String get rawgUnreachable => 'RAWG unreachable or invalid key.';

  @override
  String get checkMyKey => 'Check my key';

  @override
  String get subcategoryLabel => 'Subcategory (optional)';

  @override
  String get createDesktopEntryLabel => 'Add to applications menu (.desktop)';

  @override
  String get createBundleLabel => 'Create an exportable bundle (to share)';

  @override
  String get newYalinVersionTitle => 'New Yalın version';

  @override
  String newYalinVersionBody(String version, String current) {
    return 'Yalın $version is available (you have $current).\n\nDownload and install now in a terminal?';
  }

  @override
  String get updatesAvailableTitle => 'Updates available';

  @override
  String updatesAvailableBody(String list) {
    return 'Update available for: $list.\n\nRun the update now in a terminal (you\'ll be asked for your password)?';
  }

  @override
  String get yalinUpdateOpened => 'Terminal opened for the update.';

  @override
  String get yalinUpdateNoPackageOrTerminal =>
      'No package available for your distribution, or no graphical terminal found.';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get autoCategorizationSection => 'AUTOMATIC CATEGORIZATION';

  @override
  String get rawgExplanation =>
      'Optional — lets Yalın automatically suggest category/genre via the public RAWG database (video games). Free key at rawg.io/apidocs.\nYalın only queries RAWG online when you add a game, never in the background.';

  @override
  String get rawgApiKeyLabel => 'RAWG API key';

  @override
  String get aboutSection => 'ABOUT';

  @override
  String yalinVersionLabel(String version) {
    return 'Yalın — version $version';
  }

  @override
  String get aboutBody =>
      'Developed by HARPUTOGLU David Yilmaz, AI-assisted.\nGPLv3 license — see the LICENSE file.\nContact: kasparof57@gmail.com';

  @override
  String yalinUpToDate(String version) {
    return 'Yalın is up to date ($version).';
  }

  @override
  String get checkForUpdatesButton => 'Check for updates';

  @override
  String get addToYalinTitle => 'Add to Yalın';

  @override
  String get browseFileOption => 'Browse for a file';

  @override
  String get browseFileSubtitle => '.swf, .exe, .appimage, .sh...';

  @override
  String get installedAppOption => 'Already installed application';

  @override
  String get installedAppSubtitle => 'Choose from apps detected on this system';

  @override
  String get scummvmGameOption => 'ScummVM game';

  @override
  String get scummvmGameSubtitle => 'Folder of a classic point-and-click game';

  @override
  String get lutrisGameOption => 'Game via Lutris';

  @override
  String get lutrisGameSubtitle =>
      'Lutris community catalog (installation delegated to Lutris)';

  @override
  String alreadyAddedMessage(String name) {
    return '$name is already in your library.';
  }

  @override
  String addedSearchToLaunch(String name) {
    return '$name added — search for it to launch it.';
  }

  @override
  String categorizeQuestion(String name) {
    return '$name — which category?';
  }

  @override
  String get lutrisNotInstalledTitle => 'Lutris not installed';

  @override
  String get lutrisNotInstalledBody =>
      'Lutris is required to install games from its community catalog. Lutris itself handles the installation (its own script engine, not reimplemented by Yalın).';

  @override
  String get classicInstallOption => 'Classic installation';

  @override
  String get viaFlatpakOption => 'Via Flatpak';

  @override
  String get lutrisTerminalOpened =>
      'Terminal opened. Once Lutris is installed, redo adding a Lutris game.';

  @override
  String get noTerminalFound => 'No graphical terminal found on this system.';

  @override
  String get scummvmNotInstalledTitle => 'ScummVM not installed';

  @override
  String get scummvmNotInstalledBody =>
      'ScummVM is required to launch this type of game. Install it now (official Fedora repositories, in a terminal where you\'ll see every command)?';

  @override
  String get scummvmCategorizeTitle => 'ScummVM game — which category?';

  @override
  String get scummvmTerminalOpened =>
      'Terminal opened. Once installation is done, redo adding the ScummVM game.';

  @override
  String get windowsFilesystemBlocked =>
      'This file is on a Windows-formatted disk (NTFS/exFAT/FAT). Linux permissions (execution, Wine prefixes) don\'t work correctly there.\n\nYalın can\'t handle this file while it stays on this disk — move it to an ext4 or btrfs partition, or reformat this disk to a Linux filesystem.';

  @override
  String get windowsFilesystemBlockedFolder =>
      'This folder is on a Windows-formatted disk (NTFS/exFAT/FAT). Move it to an ext4 or btrfs partition.';

  @override
  String unsupportedFileType(String ext) {
    return 'File type not supported yet (.$ext).';
  }

  @override
  String get ruffleNotInstalledMessage =>
      'Ruffle is not installed (or not in PATH). Install it from https://ruffle.rs then try again.';

  @override
  String get ruffleDownloading =>
      'Ruffle isn\'t installed yet — downloading now (may take a moment depending on your connection)...';

  @override
  String get ruffleInstallFailed =>
      'Couldn\'t install Ruffle automatically (no network?). Install it manually from https://ruffle.rs then try again.';

  @override
  String get swfDetected =>
      'Flash file (.swf) detected. Choose its category and Ruffle settings.';

  @override
  String get appimageDetected =>
      'AppImage detected — make it executable and launch?';

  @override
  String get shDetected =>
      'Script (.sh) detected. Choose its category and how to launch it.';

  @override
  String exeDetected(String handler) {
    return 'Windows file (.exe) detected — open with $handler?';
  }

  @override
  String get handlerWine => 'Wine';

  @override
  String get handlerCrossOver => 'CrossOver';

  @override
  String get handlerWineZGUI => 'WineZGUI';

  @override
  String get directLaunch => 'Direct launch';

  @override
  String get alreadyInstalledOnSystem => 'Already installed on this system';

  @override
  String get dedicatedPrefixGui => 'Dedicated prefix + graphical interface';

  @override
  String get whichToolTitle => 'Open with which tool?';

  @override
  String get wineHqNotYetAvailableTitle =>
      'WineHQ repository not yet available';

  @override
  String wineHqFallbackBody(String versions, String target) {
    return 'WineHQ doesn\'t have a repository for your exact version yet.\n\nVersions available from WineHQ: $versions\n\nUse \"$target\" instead (may work but isn\'t guaranteed)? Otherwise cancel and try again once WineHQ has published yours.';
  }

  @override
  String get cancelIWait => 'Cancel, I\'ll wait';

  @override
  String useAnywayButton(String target) {
    return 'Use $target anyway';
  }

  @override
  String get warningTitle => 'Warning';

  @override
  String get wineRiskBody =>
      'Installing WineHQ adds a third-party repository to your system and installs packages that aren\'t provided by Fedora. In rare cases, this can cause package conflicts or instability.\n\nYalın runs the commands in a visible terminal, under your own password — but this installation is done AT YOUR OWN RISK. Neither Yalın nor its author are responsible for any issues caused by WineHQ itself.';

  @override
  String get understoodContinue => 'Understood, continue';

  @override
  String get wineNotDetectedTitle => 'Wine not detected';

  @override
  String get stableRecommended => 'Stable (recommended)';

  @override
  String get nativePackageSubtitle => 'Your distribution\'s native package';

  @override
  String get stagingOption => 'Staging';

  @override
  String get stagingSubtitle => 'WineHQ repository, extra patches';

  @override
  String get develOption => 'Devel';

  @override
  String get develSubtitle => 'WineHQ repository, development version';

  @override
  String get winezguiSubtitle =>
      'Wine + graphical interface, dedicated prefix per game';

  @override
  String get wineInstallOpened =>
      'Terminal opened for the installation. Once done, relaunch this .exe file to run it with Wine.';

  @override
  String get wineNoRepoNetworkError =>
      'Couldn\'t reach the WineHQ server to check available versions (no network?). Try again later.';

  @override
  String get installWineZguiTitle => 'Install WineZGUI';

  @override
  String get classicInstallRecommended => 'Classic installation (recommended)';

  @override
  String get fromGithubSources => 'From GitHub sources — no Flatpak';

  @override
  String get flatpakVersionOption => 'Flatpak version';

  @override
  String get viaFlathub =>
      'Via Flathub — runtime shared with other Flatpak apps';

  @override
  String get bothOption => 'Both';

  @override
  String get bothSubtitle => 'Installs both versions in parallel';

  @override
  String get wineZguiInstallOpened =>
      'Terminal opened for the installation. Once done, relaunch this .exe file.';

  @override
  String get afterLaunchSection => 'AFTER LAUNCHING AN APPLICATION';

  @override
  String get afterLaunchStay => 'Stay open';

  @override
  String get afterLaunchHide => 'Hide the window';

  @override
  String get afterLaunchQuit => 'Quit Yalın';

  @override
  String get afterLaunchHint =>
      '\"Hide\" keeps Yalın running in the background: launch it again (menu or shortcut) to bring the window back. Escape quits Yalın, except in \"Hide\" mode.';

  @override
  String get dosboxNotInstalledTitle => 'DOSBox not installed';

  @override
  String get dosboxNotInstalledBody =>
      'DOSBox is required to run MS-DOS games. Install it now (in a terminal where you\'ll see every command)?';

  @override
  String get dosboxTerminalOpened =>
      'Terminal opened. Once DOSBox is installed, redo adding the game.';

  @override
  String get dosDetected => 'MS-DOS game detected — run it with DOSBox?';

  @override
  String get dosSpeedTitle => 'Game speed';

  @override
  String get dosSpeedAuto => 'Automatic';

  @override
  String get dosSpeedSlow => 'Slow (≈ 286)';

  @override
  String get dosSpeedNormal => 'Normal (≈ 386)';

  @override
  String get dosSpeedFast => 'Fast (≈ 486)';

  @override
  String get dosSpeedMax => 'Maximum';

  @override
  String get dosSpeedHint =>
      'In game: Ctrl+F11 slows down, Ctrl+F12 speeds up.';

  @override
  String editEntryTitle(String name) {
    return 'Edit $name';
  }

  @override
  String get editEntryTooltip => 'Edit (F2)';

  @override
  String get bannerSection => 'IMAGE / BANNER';

  @override
  String get bannerNone => 'No image';

  @override
  String get bannerChange => 'Choose an image…';

  @override
  String get bannerAuto => 'Automatic (Steam)';

  @override
  String get bannerRemove => 'Remove image';

  @override
  String get bannerAutoNeedsKey => 'Add your RAWG key in Settings first.';

  @override
  String get bannerAutoNotFound => 'No image found for this name.';

  @override
  String get speedSection => 'SPEED (DOSBOX)';

  @override
  String get rawgCredit => 'Data and images: RAWG';

  @override
  String get isolateDataLabel =>
      'Keep data in the application\'s folder (not on the main disk)';

  @override
  String get wineRunnersSection => 'WINE VERSIONS';

  @override
  String get wineRunnersManage => 'Manage Wine versions…';

  @override
  String get wineRunnersTitle => 'Wine versions';

  @override
  String get wineRunnersHint =>
      'Private Wine versions, installed without root in ~/.local/share/yalin/wine (several hundred MB each). You choose which one to use for each application.';

  @override
  String get wineRunnersInstalled => 'INSTALLED';

  @override
  String get wineRunnersAvailable => 'AVAILABLE ONLINE';

  @override
  String get wineRunnersNoneInstalled => 'No private version installed.';

  @override
  String get wineRunnersFetching => 'Looking for available versions...';

  @override
  String get wineRunnersFetchFailed =>
      'Couldn\'t fetch the list (no network, or GitHub limit reached). Try again later.';

  @override
  String get wineRunnersInstalledBadge => 'Installed';

  @override
  String wineRunnersDownloading(int percent) {
    return 'Downloading… $percent%';
  }

  @override
  String get wineRunnersVerifying => 'Verifying…';

  @override
  String get wineRunnersExtracting => 'Extracting…';

  @override
  String wineRunnersInstallFailed(String name) {
    return 'Installing $name failed.';
  }

  @override
  String get wineRunnersDeleteTooltip => 'Delete this version';

  @override
  String get wineRunnersSystem => 'System Wine';

  @override
  String get wineRunnerChoiceSubtitle => 'Yalın private version';

  @override
  String get wineVersionSection => 'WINE VERSION';

  @override
  String get makeExecOption => 'Make a folder\'s files executable';

  @override
  String get makeExecSubtitle =>
      'Binaries and scripts of an unpacked Linux game';

  @override
  String get makeExecNone => 'No files to make executable in this folder.';

  @override
  String get makeExecConfirmTitle => 'Make executable?';

  @override
  String makeExecConfirmBody(int count, String list) {
    return '$count file(s) will be made executable (binaries and scripts):\n\n$list';
  }

  @override
  String get makeExecApply => 'Make executable';

  @override
  String makeExecDone(int count) {
    return '$count file(s) made executable.';
  }

  @override
  String get pickFileTitle => 'Choose a file';

  @override
  String get pickFileAccept => 'Open';

  @override
  String get pickFolderTitle => 'Choose a folder';

  @override
  String get pickFolderAccept => 'Choose';

  @override
  String get windowMinimize => 'Minimize';

  @override
  String get windowMaximize => 'Maximize / restore';

  @override
  String launchingApp(String name) {
    return 'Launching $name…';
  }

  @override
  String get settingsSectionGeneral => 'General';

  @override
  String get settingsSectionWindow => 'Window';

  @override
  String get settingsSectionLibrary => 'Library';

  @override
  String get settingsSectionWine => 'Wine';

  @override
  String get settingsSectionOnline => 'Online categorization';

  @override
  String get settingsSectionUpdates => 'Updates';

  @override
  String get settingsSectionAbout => 'About';

  @override
  String get languageLabel => 'Language';

  @override
  String get languageSystem => 'System language';

  @override
  String get windowStyleLabel => 'Window style';

  @override
  String get windowStyleNormal => 'Normal window (title bar)';

  @override
  String get windowStyleFrameless => 'Borderless (launcher style)';

  @override
  String get windowStyleHint =>
      'The normal window can be minimized, maximized, closed and resized like any other application. Borderless mode shows its own buttons at the top right; resize it by dragging its edges.';

  @override
  String get libraryManageButton => 'Manage my library…';

  @override
  String get libraryHint =>
      'Rename, recategorize, edit the launch command or delete applications and games.';

  @override
  String get openDataFolder => 'Open Yalın\'s data folder';

  @override
  String get autoBannerToggle => 'Fetch banners automatically';

  @override
  String get rawgKeySaved => 'Key saved.';

  @override
  String get checkUpdatesOnStart => 'Check for updates at startup';

  @override
  String get libraryTitle => 'My library';

  @override
  String get librarySearchHint => 'Filter by name or category...';

  @override
  String get libraryEmpty =>
      'Your library is empty. Add applications with \"+\".';

  @override
  String libraryCount(int count) {
    return '$count item(s)';
  }

  @override
  String get selectAll => 'Select all';

  @override
  String selectedCount(int count) {
    return '$count selected';
  }

  @override
  String get bulkCategoryButton => 'Change category…';

  @override
  String bulkCategoryTitle(int count) {
    return 'Change the category of $count item(s)';
  }

  @override
  String get deleteButton => 'Delete';

  @override
  String get deleteEntriesTitle => 'Remove from library?';

  @override
  String deleteEntriesBody(int count) {
    return '$count item(s) will be removed from Yalın. The files themselves are not deleted.';
  }

  @override
  String deleteOneBody(String name) {
    return '$name will be removed from Yalın. The files themselves are not deleted.';
  }

  @override
  String get editNameLabel => 'Name';

  @override
  String get editCommandLabel => 'Launch command';

  @override
  String get editCommandHint =>
      'Advanced: only change it if you know what you\'re doing.';

  @override
  String get openFolderButton => 'Open folder';

  @override
  String get editMenuItem => 'Edit…';

  @override
  String get settingsSectionDos => 'DOS and QBasic';

  @override
  String get qbasicDetected =>
      'QBasic program (.bas) detected — run it with DOSBox?';

  @override
  String get qbasicNeedExeTitle => 'QBASIC.EXE required';

  @override
  String get qbasicNeedExeBody =>
      'To run a QBasic program, Yalın needs your copy of QBASIC.EXE (included with MS-DOS 5/6.22 and Windows 95/98). It will be copied into Yalın\'s data folder, only once.';

  @override
  String get qbasicPickExe => 'Choose QBASIC.EXE…';

  @override
  String get qbasicBadFile => 'This file is not QBASIC.EXE (nor QB.EXE).';

  @override
  String qbasicShortName(String name) {
    return 'The name \"$name\" doesn\'t work for DOS (8 characters maximum before the extension, no spaces). Rename the file (for example GORILLAS.BAS) and try again.';
  }

  @override
  String get qbasicPathLabel => 'QBASIC.EXE in use';

  @override
  String get qbasicNotSet => 'Not set';

  @override
  String get qbasicRemove => 'Remove';

  @override
  String get qbasicHint =>
      'QBasic is Microsoft\'s old programming language for MS-DOS. To run a QBasic game (a .bas file), Yalın needs the QBASIC.EXE program, which Microsoft does not allow to be distributed. If you have a copy (MS-DOS 5/6.22, Windows 95/98…), click “Choose QBASIC.EXE…”: Yalın copies it into its own folder and uses it for all your .bas games. When a program ends, QBasic returns to its editor: just close the DOSBox window. Don\'t play QBasic games? You can ignore this page.';

  @override
  String get installerMenuOption => 'Install a Windows program';

  @override
  String get installerMenuSubtitle => 'Setup files .exe or .msi (via Wine)';

  @override
  String get installerLooksTitle => 'Installer program?';

  @override
  String installerLooksBody(String name) {
    return '\"$name\" looks like an installer. Do you want to install it (Yalın will then find the installed program to add it to your library) or run it as is?';
  }

  @override
  String get installerRunAsIs => 'Run as is';

  @override
  String get wineRequiredTitle => 'Wine required';

  @override
  String get wineRequiredBody =>
      'Wine is required to install Windows programs. Download a Wine version without root (“Manage Wine versions”), or install Wine with your distribution\'s package manager.';

  @override
  String get installerPrefixTitle => 'Where to install the program?';

  @override
  String get installerPrefixBody =>
      'Yalın creates a Wine environment dedicated to this program (several hundred MB). You can place it on another disk to avoid filling the main disk.';

  @override
  String get installerPrefixDefault => 'Yalın\'s default folder';

  @override
  String get installerPrefixChoose => 'Choose another folder…';

  @override
  String get installerWaitTitle => 'Installing…';

  @override
  String get installerWaitBody =>
      'Finish the installation in the window that just opened. Yalın will then continue on its own. (The first start may take a moment: Wine is preparing its environment.)';

  @override
  String get installerStopWaiting => 'Stop waiting';

  @override
  String get installerFoundTitle => 'Installed programs';

  @override
  String get installerFoundBody =>
      'Choose the programs to add to your library:';

  @override
  String installerNothingFound(String path) {
    return 'No new program detected in the Wine environment:\n$path\n\nIf the installation succeeded, add its .exe with “Browse for a file”.';
  }

  @override
  String get installerAddSelected => 'Add';

  @override
  String installerAdded(int count) {
    return '$count program(s) added.';
  }

  @override
  String get optShellSection => 'SCRIPT LAUNCH';

  @override
  String get optTerminalShow => 'Show a terminal';

  @override
  String get optTerminalInDir => 'Open the terminal in the program\'s folder';

  @override
  String get optRuffleSection => 'RUFFLE SETTINGS';

  @override
  String get optQuality => 'Image quality';

  @override
  String get optQualityLow => 'Low';

  @override
  String get optQualityMedium => 'Medium';

  @override
  String get optQualityHigh => 'High';

  @override
  String get optQualityBest => 'Best';

  @override
  String get optFullscreen => 'Fullscreen';

  @override
  String get optNoGui => 'Hide Ruffle\'s menu bar';

  @override
  String get optGraphics => 'Graphics rendering';

  @override
  String get optGraphicsHint => 'If the game doesn\'t open, try “OpenGL”.';

  @override
  String get optFrameRate => 'Game speed (frames per second)';

  @override
  String get optFrameRateHint =>
      'Leave empty to keep the game\'s original speed. The lower the number, the slower the game.';

  @override
  String get launchFailedTitle => 'The program stopped';

  @override
  String launchFailedBody(String name, int code) {
    return '$name stopped right after starting (code $code). Here is what it printed:';
  }

  @override
  String get launchNoOutput => '(the program printed no message)';

  @override
  String get settingsSectionLaunch => 'Program launching';

  @override
  String get shDefaultsTitle => 'Scripts (.sh)';

  @override
  String get shDefaultsHint =>
      'Settings applied by default when you add a script. You can also choose them script by script, when adding or later with “Edit”.';

  @override
  String get askFileAtLaunch => 'Ask for a file at every launch';

  @override
  String get askFileAtLaunchHint =>
      'Yalın opens a window to choose a file, then starts the program with that file as an argument.';

  @override
  String get battleNetSection => 'Battle.net (optional)';

  @override
  String get battleNetHint =>
      'To open a game installed by Battle.net directly, add its code below (e.g. WoW for World of Warcraft, D3 for Diablo III). The command keeps the same Wine folder.';

  @override
  String get battleNetGameLabel => 'Game code (e.g. WoW, D3)';

  @override
  String get battleNetAddArg => 'Add the argument to the launch command';

  @override
  String get lutrisOnlineSection => 'Lutris (online)';

  @override
  String get lutrisOnlineSubtitle => 'Install or launch via Lutris';

  @override
  String get settingsSectionGog => 'GOG.com';

  @override
  String get gogHint =>
      'Connect your GOG account to see and install your games. Yalın downloads and updates gogdl by itself, with no system package.';

  @override
  String get gogLoginButton => 'Sign in to GOG';

  @override
  String get gogLogoutButton => 'Sign out';

  @override
  String get gogLoggedIn => 'Signed in to GOG';

  @override
  String get gogNotLoggedIn => 'Not signed in to GOG';

  @override
  String get gogLoginTitle => 'GOG sign-in';

  @override
  String get gogLoginBody =>
      '1. Your browser opens the GOG sign-in page.\n2. After signing in, copy the page address (it contains code=...) or only the code.\n3. Paste it below and confirm.';

  @override
  String get gogLoginFieldLabel => 'Code or return address';

  @override
  String get gogLoginAction => 'Confirm sign-in';

  @override
  String get gogLoginFailed =>
      'GOG sign-in failed. Check the code and try again.';

  @override
  String get gogGamesButton => 'My GOG games';

  @override
  String get gogGamesTitle => 'My GOG games';

  @override
  String get gogGamesEmpty => 'No games found on this GOG account.';

  @override
  String get gogGamesLoading => 'Loading your GOG games…';

  @override
  String get gogGamesError =>
      'Could not get the GOG game list (sign-in or network).';

  @override
  String get gogRetry => 'Retry';

  @override
  String get gogMenuOption => 'GOG.com game';

  @override
  String get gogMenuSubtitle =>
      'Download and install a game from your GOG account';

  @override
  String gogInstallTitle(String name) {
    return 'Install $name';
  }

  @override
  String get gogInstallBody => 'Choose where to download and install the game.';

  @override
  String get gogInstallDefault => 'Yalın default folder';

  @override
  String get gogInstallChoose => 'Choose another folder…';

  @override
  String gogDownloading(String name) {
    return 'Downloading and installing $name…';
  }

  @override
  String gogDownloadFailed(String name) {
    return 'Download of $name failed.';
  }

  @override
  String gogNoExe(String path) {
    return 'Game downloaded to $path, but no .exe program was found.';
  }

  @override
  String gogInstalled(String name) {
    return '$name added to the library.';
  }

  @override
  String get gogGogdlMissing => 'Could not download gogdl (no network?).';

  @override
  String get gogSearchHint => 'Search for a game';

  @override
  String gogVersionLabel(String version) {
    return 'gogdl $version';
  }

  @override
  String yalinUpdateReady(String version) {
    return 'Update $version is ready. It will install by itself the next time Yalın starts.';
  }

  @override
  String get yalinAutoUpdateHint =>
      'Yalın updates itself in the background, with no password. The new version starts on the next launch.';

  @override
  String get offlineImportButton => 'I already have the installer files…';

  @override
  String get offlineImportTitle => 'Offline installer';

  @override
  String offlineImportFound(String count) {
    return '$count .bin file(s) found next to the installer. Yalın will start the installation with Wine from this folder.';
  }

  @override
  String get offlineImportNoBin =>
      'No .bin file found next to the installer. Continue if this is normal (for example for an .msi).';

  @override
  String get offlineMenuOption => 'Offline installer (GOG…)';

  @override
  String get offlineMenuSubtitle =>
      'Install from .exe and .bin files you already downloaded';

  @override
  String gogPlatformTitle(String name) {
    return 'Choose the version of $name';
  }

  @override
  String get gogPlatformLinux => 'Native Linux version';

  @override
  String get gogPlatformLinuxHint =>
      'Downloaded for Linux, launched directly without Wine.';

  @override
  String get gogPlatformWindows => 'Windows version (Wine)';

  @override
  String get gogPlatformWindowsHint =>
      'Downloaded for Windows, launched with Wine.';

  @override
  String gogNoLinuxExe(String path) {
    return 'Game downloaded to $path, but no executable Linux program was found.';
  }

  @override
  String get bannerFromFolder => 'Choose from folder…';

  @override
  String get bannerFromFolderTitle => 'Images found in the folder';

  @override
  String get optRunInDir => 'Run in the application folder';

  @override
  String get searchImagesLabel => 'Search for images in the folder';

  @override
  String get labelFileType => 'File type';

  @override
  String get labelOrigin => 'Origin';

  @override
  String get typeShellScript => 'Shell script (.sh)';

  @override
  String get typeFlashSwf => 'Flash animation (.swf)';

  @override
  String get typeAppImage => 'AppImage application (.AppImage)';

  @override
  String get typeWindowsExe => 'Windows program (.exe)';

  @override
  String get typeDosProgram => 'MS-DOS program';

  @override
  String get typeQBasic => 'QBasic program (.bas)';

  @override
  String get typeLinuxBinary => 'Linux binary';

  @override
  String get typeLutrisGame => 'Lutris game';

  @override
  String get typeScummVmGame => 'ScummVM game';

  @override
  String get typeDesktopApp => 'Linux application (.desktop)';

  @override
  String get typeUnknown => 'File';

  @override
  String get originLocalFile => 'Local file';

  @override
  String get originLinux => 'Linux';

  @override
  String get originWindows => 'Windows';

  @override
  String get originWine => 'Wine';

  @override
  String get originDos => 'MS-DOS';

  @override
  String get originGogLinux => 'GOG · Native Linux';

  @override
  String get originGogWindows => 'GOG · Windows (Wine)';

  @override
  String get originUnknown => 'Unknown';

  @override
  String get launchTooltip => 'Launch';

  @override
  String get steamMenuOption => 'Steam game';

  @override
  String get steamMenuSubtitle => 'Add an already installed Steam game';

  @override
  String get steamGamesTitle => 'Installed Steam games';

  @override
  String get steamGamesEmpty =>
      'No installed Steam games found. Check that Steam is installed.';

  @override
  String get steamGamesLoading => 'Searching Steam games…';

  @override
  String get typeSteamGame => 'Steam game';

  @override
  String get battlenetMenuOption => 'Battle.net (Blizzard)';

  @override
  String get battlenetMenuSubtitle => 'Install or add the Battle.net launcher';

  @override
  String get battlenetDownloadTitle => 'Battle.net installation';

  @override
  String get battlenetDownloading => 'Downloading the Battle.net installer…';

  @override
  String get battlenetDownloadFailed => 'Battle.net download failed.';

  @override
  String get battlenetInstallTitle => 'Battle.net installation';

  @override
  String get battlenetInstalling =>
      'Installing the Battle.net launcher with Wine…';

  @override
  String get battlenetInstallFailed =>
      'Battle.net could not be installed (launcher not found).';

  @override
  String get typeBattleNet => 'Battle.net launcher';

  @override
  String get originBattleNet => 'Blizzard · Battle.net (Wine)';

  @override
  String get gogToolDownloading => 'Downloading gogdl…';

  @override
  String get gogInstallFolderLabel => 'Installation folder';

  @override
  String get gogInstallDlcs => 'Also install DLCs';

  @override
  String get gogInstallLanguage => 'Game language';

  @override
  String get gogViewStore => 'View GOG page (videos, images)';

  @override
  String get archiveMenuOption => 'Import a compressed archive';

  @override
  String get archiveMenuSubtitle =>
      'ZIP, 7Z, RAR, TAR…: extract and add the game or utility';

  @override
  String archiveDetected(String name) {
    return 'Archive detected: $name';
  }

  @override
  String get archiveBody =>
      'Yalın extracts the archive into this folder, then looks for the program to add to the library.';

  @override
  String get archiveFolderLabel => 'Installation folder';

  @override
  String get archiveExtract => 'Extract';

  @override
  String archiveExtracting(String name) {
    return 'Extracting $name…';
  }

  @override
  String get archiveExtractFailed => 'Cannot extract the archive.';

  @override
  String get archiveMissingTool =>
      'Install an extraction tool (unzip, 7zip/7z or unrar), then try again.';

  @override
  String archiveNoProgram(String folder) {
    return 'Archive extracted to $folder, but no program to launch was found.';
  }

  @override
  String get archiveChooseTitle => 'Choose the program to add';

  @override
  String get binaryDetected => 'Linux binary detected';

  @override
  String get settingsSectionExport => 'Export and import';

  @override
  String get exportHint =>
      'Export your applications and Yalın configuration to an external disk formatted with a Linux filesystem (ext4, ext3, btrfs, xfs…). NTFS, exFAT and FAT disks are not accepted.';

  @override
  String get exportAppsTitle => 'Export applications (games and utilities)';

  @override
  String get exportAppsSubtitle =>
      'Copies the application files, the library and the banners to an external Linux disk.';

  @override
  String get exportAppsButton => 'Export applications…';

  @override
  String get exportConfigTitle => 'Export Yalın configuration';

  @override
  String get exportConfigSubtitle =>
      'Copies settings, library, banners, scripts and the GOG session.';

  @override
  String get exportConfigButton => 'Export configuration…';

  @override
  String get exportConfigNote =>
      'Games and tools (Wine, Ruffle, GOG) are not included in the configuration: export them with “Export applications”.';

  @override
  String get exportLinuxOnlyTitle => 'Linux disk required';

  @override
  String get exportLinuxOnlyBody =>
      'The chosen folder is not on a Linux disk (ext4, ext3, btrfs, xfs…).\n\nChoose a folder on an external disk formatted with a Linux filesystem. NTFS, exFAT and FAT disks are not accepted.';

  @override
  String get exportEmptyLibrary =>
      'Your library is empty: there is no application to export.';

  @override
  String exportAppsProgress(String name) {
    return 'Exporting $name…';
  }

  @override
  String exportAppsDone(int count, String folder) {
    return '$count application(s) exported to $folder.';
  }

  @override
  String exportAppsDoneMissing(int count, String folder, int missing) {
    return '$count application(s) exported to $folder.\n$missing application(s) without files (system application or missing file): only the entry was exported.';
  }

  @override
  String get exportConfigProgress => 'Exporting configuration…';

  @override
  String exportConfigDone(String folder) {
    return 'Configuration exported to $folder.';
  }

  @override
  String exportFailed(String error) {
    return 'Export failed: $error';
  }

  @override
  String get settingsSectionAppearance => 'Appearance';

  @override
  String get appearanceHint =>
      'Customize Yalın\'s look. The chosen theme is saved and applied again at the next launch.';

  @override
  String get themeSectionPresets => 'BUILT-IN THEMES';

  @override
  String get themeSectionCustom => 'MY THEMES';

  @override
  String get themeCustomEmpty =>
      'No custom theme yet. Create your own with your colors.';

  @override
  String get themeCreateButton => 'Create a custom theme…';

  @override
  String get themeEditButton => 'Edit';

  @override
  String get themeDeleteButton => 'Delete';

  @override
  String get themeEditorTitleNew => 'New custom theme';

  @override
  String get themeEditorTitleEdit => 'Edit theme';

  @override
  String get themeNameLabel => 'Theme name';

  @override
  String get themeNameRequired => 'Give the theme a name.';

  @override
  String get themeColorBackground => 'Background';

  @override
  String get themeColorContainer => 'Panels';

  @override
  String get themeColorAccent => 'Accent color';

  @override
  String get themeColorText => 'Text';

  @override
  String get themePreview => 'Preview';

  @override
  String get themeHue => 'Hue';

  @override
  String get themeSaturation => 'Saturation';

  @override
  String get themeBrightness => 'Brightness';

  @override
  String get themeHexLabel => 'Color code (#RRGGBB)';

  @override
  String themeSaved(String name) {
    return 'Theme “$name” saved.';
  }

  @override
  String get themeDeleted => 'Theme deleted.';

  @override
  String get themeDeleteConfirmTitle => 'Delete this theme?';

  @override
  String themeDeleteConfirmBody(String name) {
    return 'Theme “$name” will be removed from your custom themes.';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get themeNameTurquoise => 'Turquoise';

  @override
  String get themeNameAquamarine => 'Aquamarine';

  @override
  String get themeNameBlack => 'Black';

  @override
  String get themeNameDark => 'Dark';

  @override
  String get themeNameOcean => 'Ocean';

  @override
  String get themeNameEmerald => 'Emerald';

  @override
  String get themeNameAmethyst => 'Amethyst';

  @override
  String get themeNameAmber => 'Amber';

  @override
  String get themeNameRuby => 'Ruby';

  @override
  String get themeNameRose => 'Rose';

  @override
  String get retry => 'Retry';

  @override
  String get settingsSectionSteam => 'Steam';

  @override
  String get settingsSectionEpic => 'Epic Games';

  @override
  String get settingsSectionEa => 'EA';

  @override
  String get typeEpicGame => 'Epic Games game';

  @override
  String get typeEaApp => 'EA App';

  @override
  String get originEpic => 'Epic Games';

  @override
  String get originEa => 'EA';

  @override
  String get steamAccountMenuOption => 'My Steam account games';

  @override
  String get steamAccountMenuSubtitle =>
      'View and add games from your Steam account';

  @override
  String get steamAccountHint =>
      'Enter your Steam API key and Steam ID (SteamID64, profile link or custom name) to load the games on your account.';

  @override
  String get steamApiKeyLabel => 'Steam API key';

  @override
  String get steamIdLabel => 'Steam ID (SteamID64 or profile link)';

  @override
  String get steamOpenApiKey => 'Get a Steam API key';

  @override
  String get steamProfilePublicHint =>
      'Your Steam profile must be public (Privacy → Game details: Public) so Yalın can read your game list.';

  @override
  String get steamConnectButton => 'Connect Steam account';

  @override
  String get steamDisconnectButton => 'Disconnect';

  @override
  String steamAccountConnected(String name) {
    return 'Steam account connected: $name';
  }

  @override
  String get steamConnectedToast => 'Steam account connected.';

  @override
  String get steamNotConnected => 'No Steam account connected.';

  @override
  String get steamAccountConnectFailed =>
      'Could not connect to Steam. Check the API key and Steam ID.';

  @override
  String get steamAccountEmptyFields => 'Enter the API key and Steam ID.';

  @override
  String get steamAccountPrivate =>
      'Your game list is hidden: make your Steam profile public (Game details: Public).';

  @override
  String get steamAccountGamesTitle => 'My Steam account games';

  @override
  String get steamAccountGamesEmpty => 'No games found on this Steam account.';

  @override
  String get steamGamesSearchHint => 'Search for a game';

  @override
  String steamInstallOpened(String name) {
    return 'Installation of \"$name\" opened in Steam.';
  }

  @override
  String get steamMenuInAddHint =>
      'You can also find these accounts in the library\'s + menu.';

  @override
  String get epicMenuOption => 'Epic Games account';

  @override
  String get epicMenuSubtitle => 'Connect and install Epic Games games';

  @override
  String get epicAccountHint =>
      'Connect your Epic Games account with Legendary (open source tool). Yalın downloads Legendary automatically and installs games with Wine.';

  @override
  String epicConnected(String name) {
    return 'Epic account connected: $name';
  }

  @override
  String get epicConnectedToast => 'Epic Games account connected.';

  @override
  String get epicNotConnected => 'No Epic Games account connected.';

  @override
  String get epicLoginTitle => 'Epic Games account';

  @override
  String get epicLoginBody =>
      'Open the Epic login page, sign in, then copy the \"authorizationCode\" value shown and paste it here (the full JSON is also accepted).';

  @override
  String get epicLoginOpenPage => 'Open the Epic login page';

  @override
  String get epicLoginFieldLabel => 'Epic authorization code';

  @override
  String get epicLoginAction => 'Connect';

  @override
  String get epicLoginFailed =>
      'Could not connect to Epic. Check the pasted code.';

  @override
  String get epicLogout => 'Disconnect';

  @override
  String get epicPreparing => 'Preparing Legendary…';

  @override
  String get epicLegendaryDownloading => 'Downloading Legendary (Epic Games)…';

  @override
  String get epicLegendaryFailed =>
      'Could not download Legendary for Epic Games.';

  @override
  String get epicLoggingIn => 'Signing in to Epic…';

  @override
  String get epicGamesTitle => 'My Epic account games';

  @override
  String get epicGamesLoading => 'Loading Epic games…';

  @override
  String get epicGamesLoadFailed =>
      'Could not load Epic games. Check your connection.';

  @override
  String get epicGamesEmpty => 'No games found on this Epic account.';

  @override
  String get epicInstalled => 'Installed';

  @override
  String get epicNotInstalled => 'Not installed';

  @override
  String epicDownloading(String name) {
    return 'Downloading $name…';
  }

  @override
  String epicInstallTitle(String name) {
    return 'Installing $name';
  }

  @override
  String get epicInstallFailed => 'The Epic game installation failed.';

  @override
  String epicInstalledMessage(String name) {
    return 'Epic game installed: $name';
  }

  @override
  String get epicGamesButton => 'View my Epic games';

  @override
  String get eaMenuOption => 'EA App (EA)';

  @override
  String get eaMenuSubtitle => 'Install or add the EA App launcher';

  @override
  String get eaInfoHint =>
      'Signing in to your EA account is done in the EA App. Yalın downloads the official installer, installs it with Wine and adds the launcher to the library.';

  @override
  String get eaInstalledStatus => 'EA App installed.';

  @override
  String get eaNotInstalledStatus => 'EA App not installed.';

  @override
  String get eaInstallButton => 'Install EA App';

  @override
  String get eaAddButton => 'Add EA App to library';

  @override
  String get eaWebsiteButton => 'Official EA website';

  @override
  String get eaDownloadTitle => 'Downloading EA App';

  @override
  String get eaDownloading => 'Downloading the EA App installer…';

  @override
  String get eaDownloadFailed => 'Could not download EA App.';

  @override
  String get eaInstallTitle => 'Installing EA App';

  @override
  String get eaInstalling => 'Installing EA App with Wine…';

  @override
  String get eaInstallFailed => 'Could not install EA App.';

  @override
  String get eaAddedToLibrary => 'EA App added to library.';

  @override
  String get deleteForeverButton => 'Delete permanently';

  @override
  String get deleteForeverTitle => 'Delete permanently?';

  @override
  String deleteForeverBody(String name) {
    return '\"$name\" and its files will be erased from the disk. This action is irreversible.';
  }

  @override
  String deleteForeverBodyCount(int count) {
    return '$count items and their files will be erased from the disk. This action is irreversible.';
  }

  @override
  String get deleteForeverTargetsLabel => 'Will be deleted:';

  @override
  String get deleteForeverKindGame => 'Game / application folder';

  @override
  String get deleteForeverKindPrefix => 'Wine prefix';

  @override
  String get deleteForeverKindData => 'Data folder';

  @override
  String get deleteForeverKindFile => 'File';

  @override
  String get deleteForeverNoTargets =>
      'No game folder or Wine prefix found: only the library entry and its banner will be deleted.';

  @override
  String get deleteForeverFailedTitle => 'Deletion incomplete';

  @override
  String deleteForeverFailedBody(String paths) {
    return 'Could not delete:\n$paths\nThe entry is kept in the library.';
  }

  @override
  String get deleteForeverKindLauncher => 'Desktop shortcut (.desktop)';

  @override
  String get deleteForeverCheckTitle => 'Post-deletion check';

  @override
  String get deleteForeverCheckBody =>
      'These files or prefixes linked to the entry are still present:';

  @override
  String get deleteForeverCheckHint =>
      'They were not deleted automatically (shared folder, outside your home folder or item not managed by Yalın). You can delete them manually if you no longer need them.';

  @override
  String get deleteForeverCleanButton => 'Delete leftovers';

  @override
  String get deleteForeverCleanTitle => 'Delete leftovers?';

  @override
  String deleteForeverCleanBody(int count) {
    return '$count remaining item(s) will be erased permanently. This action is irreversible.';
  }

  @override
  String get deleteForeverCleanDone =>
      'The deleted leftovers have been erased.';

  @override
  String get deleteForeverCheckSafeHint =>
      'Only leftovers that can be deleted safely can be erased with the button below; delete the others manually if you no longer need them.';

  @override
  String get lutrisChooseVersionTitle => 'Choose a version';

  @override
  String get lutrisNoVersionFound => 'No version found';

  @override
  String get lutrisUseDefaultVersion => 'Use default version';

  @override
  String get settingsSectionItch => 'itch.io';

  @override
  String get itchHint =>
      'Connect your itch.io account with an API key to see your purchased games and install them.';

  @override
  String get itchApiKeyLabel => 'itch.io API key';

  @override
  String get itchOpenApiKey => 'Open the itch.io API keys page';

  @override
  String get itchConnectButton => 'Connect to itch.io';

  @override
  String get itchConnectTitle => 'Connect to itch.io';

  @override
  String get itchConnectFailed =>
      'itch.io connection failed. Check the API key.';

  @override
  String itchConnected(String name) {
    return 'Connected to itch.io: $name';
  }

  @override
  String get itchNotConnected => 'Not connected to itch.io';

  @override
  String get itchLogoutButton => 'Disconnect';

  @override
  String get itchGamesButton => 'My itch.io games';

  @override
  String get itchGamesTitle => 'My itch.io games';

  @override
  String get itchGamesLoading => 'Loading your itch.io games…';

  @override
  String get itchGamesEmpty => 'No games found on this itch.io account.';

  @override
  String get itchGamesError =>
      'Could not get the itch.io game list (key or network).';

  @override
  String get itchConnectedToast => 'Connected to itch.io';

  @override
  String get itchMenuOption => 'itch.io game';

  @override
  String get itchMenuSubtitle =>
      'Download and install a game from your itch.io account';

  @override
  String get itchChooseUploadTitle => 'Choose a file';

  @override
  String get itchNoUploads => 'No downloadable file for this game.';

  @override
  String get itchUploadsError => 'Could not get the game files.';

  @override
  String itchDownloading(String name) {
    return 'Downloading $name…';
  }

  @override
  String itchDownloadFailed(String name) {
    return 'Download of $name failed.';
  }

  @override
  String itchExtracting(String name) {
    return 'Installing $name…';
  }

  @override
  String get itchExtractFailed => 'Extraction failed.';

  @override
  String get itchMissingTool =>
      'Extraction tool missing (install unzip, 7z or bsdtar).';

  @override
  String get itchNoProgram => 'No runnable program found in the file.';

  @override
  String itchInstalled(String name) {
    return '$name added to the library.';
  }

  @override
  String get itchNoFileUrl => 'Download link not found.';

  @override
  String get settingsSectionUbisoft => 'Ubisoft';

  @override
  String get ubisoftMenuOption => 'Ubisoft Connect';

  @override
  String get ubisoftMenuSubtitle =>
      'Install or add the Ubisoft Connect launcher';

  @override
  String get ubisoftInfoHint =>
      'You sign in to your Ubisoft account inside Ubisoft Connect. Yalın downloads the official installer, installs it with Wine and adds the launcher to the library.';

  @override
  String get ubisoftInstalledStatus => 'Ubisoft Connect is installed.';

  @override
  String get ubisoftNotInstalledStatus => 'Ubisoft Connect is not installed.';

  @override
  String get ubisoftInstallButton => 'Install Ubisoft Connect';

  @override
  String get ubisoftAddButton => 'Add Ubisoft Connect to the library';

  @override
  String get ubisoftWebsiteButton => 'Ubisoft official website';

  @override
  String get ubisoftDownloading => 'Downloading Ubisoft Connect…';

  @override
  String get ubisoftDownloadTitle => 'Downloading Ubisoft Connect';

  @override
  String get ubisoftInstalling => 'Installing Ubisoft Connect…';

  @override
  String get ubisoftInstallTitle => 'Installing Ubisoft Connect';

  @override
  String get ubisoftDownloadFailed => 'Could not download Ubisoft Connect.';

  @override
  String get ubisoftInstallFailed => 'Could not install Ubisoft Connect.';

  @override
  String get ubisoftAddedToLibrary => 'Ubisoft Connect added to the library.';

  @override
  String get typeUbisoft => 'Ubisoft Connect';

  @override
  String get originUbisoft => 'Ubisoft';

  @override
  String get settingsSectionExtras => 'Game features';

  @override
  String get extrasHint =>
      'Turn on only the features you want to use. They are off by default.';

  @override
  String get featurePlaytimeTitle => 'Playtime tracking';

  @override
  String get featurePlaytimeHint =>
      'Records how long each game runs and when it was last launched.';

  @override
  String get featureSavesTitle => 'Save backups';

  @override
  String get featureSavesHint =>
      'Back up and restore save folders in Wine prefixes.';

  @override
  String get featureGamepadTitle => 'Controllers';

  @override
  String get featureGamepadHint =>
      'Test controller buttons and choose a profile per game.';

  @override
  String get featurePerformanceTitle => 'Performance';

  @override
  String get featurePerformanceHint =>
      'Show MangoHud and GameMode options for each game.';

  @override
  String get featureGameUpdatesTitle => 'Game updates';

  @override
  String get featureGameUpdatesHint =>
      'Check Steam and Epic updates at startup and show them in the library.';

  @override
  String get featureSteamAutoTitle => 'Automatic Steam games';

  @override
  String get featureSteamAutoHint =>
      'Add installed Steam games to the library.';

  @override
  String get featureEpicAutoTitle => 'Automatic Epic games';

  @override
  String get featureEpicAutoHint => 'Add installed Epic games to the library.';

  @override
  String get featureSyncButton => 'Sync now';

  @override
  String featureSyncDone(int count) {
    return '$count game(s) added to the library.';
  }

  @override
  String get gameUpdateBadge => 'Update available';

  @override
  String get checkGameUpdatesButton => 'Check game updates';

  @override
  String get gameUpdatesNone => 'No game update found.';

  @override
  String gameUpdatesFound(int count) {
    return '$count game(s) have an update available.';
  }

  @override
  String get playtimeLabel => 'Playtime';

  @override
  String get playtimeNever => 'Never launched';

  @override
  String playtimeDuration(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String playtimeLastLaunch(String date) {
    return 'Last launch: $date';
  }

  @override
  String get savesButton => 'Saves…';

  @override
  String savesTitle(String name) {
    return 'Saves — $name';
  }

  @override
  String get savesIntro =>
      'Choose the folders to back up, then create a backup. Restore puts the saved files back in place.';

  @override
  String get savesNoPrefix => 'No Wine prefix found for this game.';

  @override
  String get savesNoCandidates => 'No save folder found in this prefix.';

  @override
  String get savesSelectFolders => 'Folders to back up';

  @override
  String get savesCreateBackup => 'Create backup';

  @override
  String get savesBackupCreated => 'Backup created.';

  @override
  String get savesBackupFailed => 'Backup failed.';

  @override
  String get savesRestore => 'Restore';

  @override
  String get savesRestoreConfirmTitle => 'Restore backup?';

  @override
  String savesRestoreConfirmBody(String date) {
    return 'The current files of this game will be replaced by the backup from $date.';
  }

  @override
  String get savesRestored => 'Backup restored.';

  @override
  String get savesRestoreFailed => 'Restore failed.';

  @override
  String get savesDelete => 'Delete';

  @override
  String get savesDeleteConfirm => 'Delete this backup?';

  @override
  String get savesNoBackups => 'No backup for this game.';

  @override
  String savesBackupLabel(String date) {
    return '$date';
  }

  @override
  String get gamepadTestButton => 'Test a controller';

  @override
  String get gamepadTestTitle => 'Controller test';

  @override
  String get gamepadNoDevice =>
      'No controller found. Plug in a controller and try again.';

  @override
  String get gamepadPressButton => 'Press the buttons and move the sticks.';

  @override
  String get gamepadButtons => 'Buttons';

  @override
  String get gamepadAxes => 'Axes';

  @override
  String get gamepadProfileSection => 'Controller profile';

  @override
  String get gamepadProfileAuto => 'Automatic';

  @override
  String get gamepadProfileXbox => 'Xbox';

  @override
  String get gamepadProfilePlaystation => 'PlayStation';

  @override
  String get gamepadProfileNintendo => 'Nintendo';

  @override
  String get gamepadProfileHint =>
      'The Nintendo profile swaps the A/B and X/Y button labels.';

  @override
  String get perfMangoHud => 'Show performance (MangoHud)';

  @override
  String get perfGameMode => 'Enable GameMode';

  @override
  String get perfMissingTools =>
      'MangoHud or GameMode is not installed. Install it for this option to take effect.';

  @override
  String get perfHint => 'These options are applied when the game starts.';

  @override
  String get themeNameLight => 'Light';

  @override
  String get bannerSizeLabel => 'Banner size';

  @override
  String get bannerSizeSmall => 'Small';

  @override
  String get bannerSizeNormal => 'Normal';

  @override
  String get bannerSizeLarge => 'Large';

  @override
  String get quickAccentLabel => 'Accent colour';

  @override
  String get quickAccentHint =>
      'Creates a custom theme from the current theme with this accent colour.';

  @override
  String get globalShortcutTitle => 'Global keyboard shortcut';

  @override
  String get globalShortcutHint =>
      'Open Yalın with one key, even when another window is active. Set up automatically on GNOME, KDE, XFCE, Cinnamon, MATE and LXQt.';

  @override
  String get globalShortcutEnable => 'Enable the global keyboard shortcut';

  @override
  String get globalShortcutKeyLabel => 'Key';

  @override
  String get globalShortcutSaved => 'Keyboard shortcut saved.';

  @override
  String get globalShortcutFailed =>
      'Could not save the shortcut automatically. Add a shortcut to yalin in your desktop settings.';

  @override
  String get importAppsTitle => 'Import applications';

  @override
  String get importAppsSubtitle =>
      'Import a Yalin-Applications-… folder created on another PC.';

  @override
  String get importAppsButton => 'Import applications';

  @override
  String importAppsDone(int count) {
    return '$count application(s) imported.';
  }

  @override
  String get importAppsNone => 'No application to import in this folder.';

  @override
  String get importAppsFailed => 'Import failed: invalid export folder.';

  @override
  String get importConfigTitle => 'Import configuration';

  @override
  String get importConfigSubtitle =>
      'Import a Yalin-Config-… folder (settings, library).';

  @override
  String get importConfigButton => 'Import configuration';

  @override
  String get importConfigConfirmTitle => 'Import configuration?';

  @override
  String get importConfigConfirmBody =>
      'Settings and library entries that are missing will be added. Your current entries are not removed.';

  @override
  String importConfigDone(int count) {
    return 'Configuration imported: $count entry(ies).';
  }

  @override
  String get importConfigFailed => 'Could not import configuration.';

  @override
  String get featureGamepadNavTitle => 'Gamepad navigation';

  @override
  String get featureGamepadNavHint =>
      'Use the D-pad or stick to move, A to confirm, B to go back.';

  @override
  String get dxvkSection => 'DXVK and VKD3D';

  @override
  String get dxvkHint =>
      'DXVK improves Direct3D 9, 10 and 11 games. VKD3D improves Direct3D 12 games. They are copied into this game\'s Wine prefix.';

  @override
  String get dxvkName => 'DXVK';

  @override
  String get vkd3dName => 'VKD3D';

  @override
  String dxvkInstalled(String version) {
    return 'Installed: $version';
  }

  @override
  String get dxvkNotInstalled => 'Not installed';

  @override
  String get dxvkInstall => 'Install';

  @override
  String get dxvkUpdate => 'Update';

  @override
  String get dxvkRemove => 'Uninstall';

  @override
  String get dxvkWorking => 'Installing…';

  @override
  String get dxvkFailed =>
      'Installation failed. Check the internet connection and the Wine prefix.';

  @override
  String get dxvkRemoved => 'DXVK and VKD3D removed from the prefix.';

  @override
  String get dxvkNoPrefix => 'Wine prefix not found for this game.';

  @override
  String get gameUpdatesInstallButton => 'Install updates';

  @override
  String get gameUpdatesNoneFound => 'No pending updates.';

  @override
  String get gameUpdatesAll => 'Update all';

  @override
  String gameUpdateDone(String name) {
    return '$name is up to date.';
  }

  @override
  String gameUpdateFailed(String name) {
    return 'Failed to update $name.';
  }

  @override
  String gameUpdateNotSupported(String name) {
    return 'Automatic update is not possible for $name.';
  }

  @override
  String get gameUpdateSteam => 'Steam installs the update on the next launch.';

  @override
  String gameUpdateWorking(String name) {
    return 'Updating $name…';
  }

  @override
  String get settingsSectionEmulators => 'Emulators';

  @override
  String get emulatorsHint =>
      'Yalın detects installed emulators. Add a games folder to create library entries.';

  @override
  String get emulatorsDetected => 'Detected emulators';

  @override
  String get emulatorsNone => 'No emulator detected.';

  @override
  String get emulatorsAddFolder => 'Add a games folder';

  @override
  String emulatorsScanDone(int count) {
    return '$count game(s) added.';
  }

  @override
  String get emulatorsScanNone => 'No compatible game found.';

  @override
  String get emulatorNotInstalledTitle => 'Emulator not installed';

  @override
  String emulatorNotInstalledBody(String ext) {
    return 'Install an emulator for .$ext files with your distribution\'s package manager, then try again.';
  }

  @override
  String get originEmulator => 'Emulator';

  @override
  String get diagnosticsButton => 'Check requirements';

  @override
  String get diagnosticsTitle => 'Requirements check';

  @override
  String get diagnosticsHint => 'Checks the tools needed by Yalın and games.';

  @override
  String get diagnosticsOk => 'Ready';

  @override
  String get diagnosticsMissing => 'Missing';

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
  String get diagnosticsCheckGpu => 'Graphics card';

  @override
  String get diagnosticsInstallHint =>
      'Install it with your distribution\'s package manager.';

  @override
  String get diagnosticsVulkanHint => 'Vulkan is required for DXVK and VKD3D.';

  @override
  String get diagnosticsAllOk => 'All main requirements are present.';

  @override
  String get dxvkInvalidPrefix =>
      'Invalid Wine prefix: user.reg is missing. Start the game once to create the prefix.';

  @override
  String get dxvkZstdMissing =>
      'zstd is required to install VKD3D. Install it with your distribution package manager.';

  @override
  String get uiSoundsTitle => 'Interface sounds';

  @override
  String get uiSoundsHint =>
      'Short, neutral sounds for clicks, navigation, switches and confirmations. No game sounds.';
}
