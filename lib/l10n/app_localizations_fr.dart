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
  String get validate => 'Valider';

  @override
  String get close => 'Fermer';

  @override
  String get save => 'Enregistrer';

  @override
  String get install => 'Installer';

  @override
  String get later => 'Plus tard';

  @override
  String get update => 'Mettre à jour';

  @override
  String get searchHint => 'Rechercher une application ou une commande...';

  @override
  String get noResults => 'Aucun résultat';

  @override
  String get settingsTooltip => 'Paramètres (Ctrl+,)';

  @override
  String get addAppTooltip => 'Ajouter une application (Ctrl+O)';

  @override
  String get noCategory => 'Sans catégorie';

  @override
  String indexingError(String error) {
    return 'Erreur d\'indexation : $error';
  }

  @override
  String get installedAppTitle => 'Application déjà installée';

  @override
  String get searchPlaceholder => 'Rechercher...';

  @override
  String get noAppFound => 'Aucune application trouvée';

  @override
  String get lutrisGameTitle => 'Jeu via Lutris';

  @override
  String get lutrisSearchHint => 'Nom du jeu (catalogue Lutris en ligne)...';

  @override
  String get typeToSearchLutris => 'Tape au moins 2 lettres pour voir les jeux';

  @override
  String get noLutrisGameFound => 'Aucun jeu trouvé';

  @override
  String get categoryLabel => 'Catégorie';

  @override
  String get categoryGames => 'Jeux';

  @override
  String get categoryUtility => 'Utilitaire';

  @override
  String get rawgSearching => 'Recherche du genre (RAWG)...';

  @override
  String get rawgSuggestedGenre => 'Genre suggéré (RAWG)';

  @override
  String get rawgUnreachable => 'RAWG injoignable ou clé invalide.';

  @override
  String get checkMyKey => 'Vérifier ma clé';

  @override
  String get subcategoryLabel => 'Sous-catégorie (optionnel)';

  @override
  String get createDesktopEntryLabel =>
      'Ajouter au menu applications (.desktop)';

  @override
  String get createBundleLabel => 'Créer un bundle exportable (à partager)';

  @override
  String get newYalinVersionTitle => 'Nouvelle version de Yalın';

  @override
  String newYalinVersionBody(String version, String current) {
    return 'Yalın $version est disponible (tu as $current).\n\nTélécharger et installer maintenant dans un terminal ?';
  }

  @override
  String get updatesAvailableTitle => 'Mises à jour disponibles';

  @override
  String updatesAvailableBody(String list) {
    return 'Mise à jour disponible pour : $list.\n\nLancer la mise à jour maintenant dans un terminal (ton mot de passe te sera demandé) ?';
  }

  @override
  String get yalinUpdateOpened => 'Terminal ouvert pour la mise à jour.';

  @override
  String get yalinUpdateNoPackageOrTerminal =>
      'Pas de paquet disponible pour ta distribution, ou aucun terminal graphique trouvé.';

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get autoCategorizationSection => 'CATÉGORISATION AUTOMATIQUE';

  @override
  String get rawgExplanation =>
      'Optionnel — permet à Yalın de suggérer catégorie/genre automatiquement via la base de données publique RAWG (jeux vidéo). Clé gratuite sur rawg.io/apidocs.\nYalın interroge RAWG sur internet uniquement quand tu ajoutes un jeu, jamais en arrière-plan.';

  @override
  String get rawgApiKeyLabel => 'Clé API RAWG';

  @override
  String get aboutSection => 'À PROPOS';

  @override
  String yalinVersionLabel(String version) {
    return 'Yalın — version $version';
  }

  @override
  String get aboutBody =>
      'Développé par HARPUTOGLU David Yilmaz, aidé par l\'IA.\nLicence GPLv3 — voir le fichier LICENSE.\nContact : kasparof57@gmail.com';

  @override
  String yalinUpToDate(String version) {
    return 'Yalın est à jour ($version).';
  }

  @override
  String get checkForUpdatesButton => 'Vérifier les mises à jour';

  @override
  String get addToYalinTitle => 'Ajouter à Yalın';

  @override
  String get browseFileOption => 'Parcourir un fichier';

  @override
  String get browseFileSubtitle => '.swf, .exe, .appimage, .sh...';

  @override
  String get installedAppOption => 'Application déjà installée';

  @override
  String get installedAppSubtitle =>
      'Choisir dans les apps détectées sur ce système';

  @override
  String get scummvmGameOption => 'Jeu ScummVM';

  @override
  String get scummvmGameSubtitle =>
      'Dossier d\'un jeu point-and-click classique';

  @override
  String get lutrisGameOption => 'Jeu via Lutris';

  @override
  String get lutrisGameSubtitle =>
      'Catalogue communautaire Lutris (installation déléguée à Lutris)';

  @override
  String alreadyAddedMessage(String name) {
    return '$name est déjà dans ta bibliothèque.';
  }

  @override
  String addedSearchToLaunch(String name) {
    return '$name ajouté — cherche-le pour le lancer.';
  }

  @override
  String categorizeQuestion(String name) {
    return '$name — dans quelle catégorie ?';
  }

  @override
  String get lutrisNotInstalledTitle => 'Lutris non installé';

  @override
  String get lutrisNotInstalledBody =>
      'Lutris est nécessaire pour installer des jeux depuis son catalogue communautaire. C\'est Lutris lui-même qui gère l\'installation (moteur de scripts propre, non réimplémenté par Yalın).';

  @override
  String get classicInstallOption => 'Installation classique';

  @override
  String get viaFlatpakOption => 'Via Flatpak';

  @override
  String get lutrisTerminalOpened =>
      'Terminal ouvert. Une fois Lutris installé, relance l\'ajout d\'un jeu Lutris.';

  @override
  String get noTerminalFound =>
      'Aucun terminal graphique trouvé sur ce système.';

  @override
  String get scummvmNotInstalledTitle => 'ScummVM non installé';

  @override
  String get scummvmNotInstalledBody =>
      'ScummVM est nécessaire pour lancer ce type de jeu. L\'installer maintenant (dépôts Fedora officiels, dans un terminal où tu verras chaque commande) ?';

  @override
  String get scummvmCategorizeTitle => 'Jeu ScummVM — dans quelle catégorie ?';

  @override
  String get scummvmTerminalOpened =>
      'Terminal ouvert. Une fois l\'installation terminée, relance l\'ajout du jeu ScummVM.';

  @override
  String get windowsFilesystemBlocked =>
      'Ce fichier est sur un disque au format Windows (NTFS/exFAT/FAT). Les permissions Linux (exécution, préfixes Wine) n\'y fonctionnent pas correctement.\n\nYalın ne peut pas gérer ce fichier tant qu\'il est sur ce disque — déplace-le vers une partition en ext4 ou btrfs, ou reformate ce disque en système de fichiers Linux.';

  @override
  String get windowsFilesystemBlockedFolder =>
      'Ce dossier est sur un disque au format Windows (NTFS/exFAT/FAT). Déplace-le vers une partition ext4 ou btrfs.';

  @override
  String unsupportedFileType(String ext) {
    return 'Type de fichier non pris en charge pour l\'instant (.$ext).';
  }

  @override
  String get ruffleNotInstalledMessage =>
      'Ruffle n\'est pas installé (ou pas dans le PATH). Installe-le depuis https://ruffle.rs puis réessaie.';

  @override
  String get ruffleDownloading =>
      'Ruffle n\'est pas encore installé — téléchargement en cours (peut prendre un instant selon ta connexion)...';

  @override
  String get ruffleInstallFailed =>
      'Impossible d\'installer Ruffle automatiquement (pas de réseau ?). Installe-le manuellement depuis https://ruffle.rs puis réessaie.';

  @override
  String get swfDetected =>
      'Fichier Flash (.swf) détecté. Choisis sa catégorie et ses réglages Ruffle.';

  @override
  String get appimageDetected =>
      'AppImage détectée — rendre exécutable et lancer ?';

  @override
  String get shDetected =>
      'Script (.sh) détecté. Choisis sa catégorie et comment le lancer.';

  @override
  String exeDetected(String handler) {
    return 'Fichier Windows (.exe) détecté — ouvrir avec $handler ?';
  }

  @override
  String get handlerWine => 'Wine';

  @override
  String get handlerCrossOver => 'CrossOver';

  @override
  String get handlerWineZGUI => 'WineZGUI';

  @override
  String get directLaunch => 'Lancement direct';

  @override
  String get alreadyInstalledOnSystem => 'Déjà installé sur ce système';

  @override
  String get dedicatedPrefixGui => 'Préfixe dédié + interface graphique';

  @override
  String get whichToolTitle => 'Ouvrir avec quel outil ?';

  @override
  String get wineHqNotYetAvailableTitle => 'Dépôt WineHQ pas encore disponible';

  @override
  String wineHqFallbackBody(String versions, String target) {
    return 'WineHQ n\'a pas encore de dépôt pour ta version exacte.\n\nVersions disponibles chez WineHQ : $versions\n\nUtiliser \"$target\" à la place (peut fonctionner mais non garanti) ? Sinon annule et réessaie quand WineHQ aura publié la tienne.';
  }

  @override
  String get cancelIWait => 'Annuler, j\'attends';

  @override
  String useAnywayButton(String target) {
    return 'Utiliser $target quand même';
  }

  @override
  String get warningTitle => 'Avertissement';

  @override
  String get wineRiskBody =>
      'L\'installation de WineHQ ajoute un dépôt tiers à votre système et installe des paquets qui ne sont pas fournis par Fedora. Dans de rares cas, cela peut entraîner des conflits de paquets ou de l\'instabilité.\n\nYalın exécute les commandes dans un terminal visible, sous ton propre mot de passe — mais cette installation se fait À TES RISQUES ET PÉRILS. Ni Yalın ni son auteur ne sont responsables d\'éventuels problèmes causés par WineHQ lui-même.';

  @override
  String get understoodContinue => 'J\'ai compris, continuer';

  @override
  String get wineNotDetectedTitle => 'Wine non détecté';

  @override
  String get stableRecommended => 'Stable (recommandé)';

  @override
  String get nativePackageSubtitle => 'Paquet natif de ta distribution';

  @override
  String get stagingOption => 'Staging';

  @override
  String get stagingSubtitle => 'Dépôt WineHQ, patchs supplémentaires';

  @override
  String get develOption => 'Devel';

  @override
  String get develSubtitle => 'Dépôt WineHQ, version en développement';

  @override
  String get winezguiSubtitle =>
      'Wine + interface graphique, préfixe dédié par jeu';

  @override
  String get wineInstallOpened =>
      'Terminal ouvert pour l\'installation. Une fois terminée, relance ce fichier .exe pour le lancer avec Wine.';

  @override
  String get wineNoRepoNetworkError =>
      'Impossible de joindre le serveur WineHQ pour vérifier les versions disponibles (pas de réseau ?). Réessaie plus tard.';

  @override
  String get installWineZguiTitle => 'Installer WineZGUI';

  @override
  String get classicInstallRecommended => 'Installation classique (recommandé)';

  @override
  String get fromGithubSources => 'Depuis les sources GitHub — pas de Flatpak';

  @override
  String get flatpakVersionOption => 'Version Flatpak';

  @override
  String get viaFlathub =>
      'Via Flathub — runtime partagé avec d\'autres apps Flatpak';

  @override
  String get bothOption => 'Les deux';

  @override
  String get bothSubtitle => 'Installe les deux versions en parallèle';

  @override
  String get wineZguiInstallOpened =>
      'Terminal ouvert pour l\'installation. Une fois terminée, relance ce fichier .exe.';

  @override
  String get afterLaunchSection => 'APRÈS LE LANCEMENT D\'UNE APPLICATION';

  @override
  String get afterLaunchStay => 'Rester ouvert';

  @override
  String get afterLaunchHide => 'Masquer la fenêtre';

  @override
  String get afterLaunchQuit => 'Quitter Yalın';

  @override
  String get afterLaunchHint =>
      '« Masquer » garde Yalın actif en arrière-plan : relance-le (menu ou raccourci) pour réafficher la fenêtre. Échap quitte Yalın, sauf en mode « Masquer ».';

  @override
  String get dosboxNotInstalledTitle => 'DOSBox non installé';

  @override
  String get dosboxNotInstalledBody =>
      'DOSBox est nécessaire pour lancer les jeux MS-DOS. L\'installer maintenant (dans un terminal où tu verras chaque commande) ?';

  @override
  String get dosboxTerminalOpened =>
      'Terminal ouvert. Une fois DOSBox installé, relance l\'ajout du jeu.';

  @override
  String get dosDetected => 'Jeu MS-DOS détecté — le lancer avec DOSBox ?';

  @override
  String get dosSpeedTitle => 'Vitesse du jeu';

  @override
  String get dosSpeedAuto => 'Automatique';

  @override
  String get dosSpeedSlow => 'Lent (≈ 286)';

  @override
  String get dosSpeedNormal => 'Normal (≈ 386)';

  @override
  String get dosSpeedFast => 'Rapide (≈ 486)';

  @override
  String get dosSpeedMax => 'Maximum';

  @override
  String get dosSpeedHint => 'En jeu : Ctrl+F11 ralentit, Ctrl+F12 accélère.';

  @override
  String editEntryTitle(String name) {
    return 'Modifier $name';
  }

  @override
  String get editEntryTooltip => 'Modifier (F2)';

  @override
  String get bannerSection => 'IMAGE / BANNIÈRE';

  @override
  String get bannerNone => 'Aucune image';

  @override
  String get bannerChange => 'Choisir une image…';

  @override
  String get bannerAuto => 'Automatique (Steam)';

  @override
  String get bannerRemove => 'Retirer l\'image';

  @override
  String get bannerAutoNeedsKey =>
      'Ajoute d\'abord ta clé RAWG dans Paramètres.';

  @override
  String get bannerAutoNotFound => 'Aucune image trouvée pour ce nom.';

  @override
  String get speedSection => 'VITESSE (DOSBOX)';

  @override
  String get rawgCredit => 'Données et images : RAWG';

  @override
  String get isolateDataLabel =>
      'Garder les données dans le dossier de l\'application (pas sur le disque principal)';

  @override
  String get wineRunnersSection => 'VERSIONS DE WINE';

  @override
  String get wineRunnersManage => 'Gérer les versions de Wine…';

  @override
  String get wineRunnersTitle => 'Versions de Wine';

  @override
  String get wineRunnersHint =>
      'Versions privées de Wine, installées sans droits root dans ~/.local/share/yalin/wine (plusieurs centaines de Mo chacune). Tu choisis laquelle utiliser pour chaque application.';

  @override
  String get wineRunnersInstalled => 'INSTALLÉES';

  @override
  String get wineRunnersAvailable => 'DISPONIBLES EN LIGNE';

  @override
  String get wineRunnersNoneInstalled => 'Aucune version privée installée.';

  @override
  String get wineRunnersFetching => 'Recherche des versions disponibles...';

  @override
  String get wineRunnersFetchFailed =>
      'Impossible de récupérer la liste (pas de réseau, ou limite GitHub atteinte). Réessaie plus tard.';

  @override
  String get wineRunnersInstalledBadge => 'Installée';

  @override
  String wineRunnersDownloading(int percent) {
    return 'Téléchargement… $percent %';
  }

  @override
  String get wineRunnersVerifying => 'Vérification…';

  @override
  String get wineRunnersExtracting => 'Extraction…';

  @override
  String wineRunnersInstallFailed(String name) {
    return 'Échec de l\'installation de $name.';
  }

  @override
  String get wineRunnersDeleteTooltip => 'Supprimer cette version';

  @override
  String get wineRunnersSystem => 'Wine du système';

  @override
  String get wineRunnerChoiceSubtitle => 'Version privée de Yalın';

  @override
  String get wineVersionSection => 'VERSION DE WINE';

  @override
  String get makeExecOption => 'Rendre exécutables les fichiers d\'un dossier';

  @override
  String get makeExecSubtitle =>
      'Binaires et scripts d\'un jeu Linux décompressé';

  @override
  String get makeExecNone =>
      'Aucun fichier à rendre exécutable dans ce dossier.';

  @override
  String get makeExecConfirmTitle => 'Rendre exécutables ?';

  @override
  String makeExecConfirmBody(int count, String list) {
    return '$count fichier(s) seront rendus exécutables (binaires et scripts) :\n\n$list';
  }

  @override
  String get makeExecApply => 'Rendre exécutables';

  @override
  String makeExecDone(int count) {
    return '$count fichier(s) rendus exécutables.';
  }

  @override
  String get pickFileTitle => 'Choisir un fichier';

  @override
  String get pickFileAccept => 'Ouvrir';

  @override
  String get pickFolderTitle => 'Choisir un dossier';

  @override
  String get pickFolderAccept => 'Choisir';

  @override
  String get windowMinimize => 'Réduire';

  @override
  String get windowMaximize => 'Agrandir / restaurer';

  @override
  String launchingApp(String name) {
    return 'Lancement de $name…';
  }

  @override
  String get settingsSectionGeneral => 'Général';

  @override
  String get settingsSectionWindow => 'Fenêtre';

  @override
  String get settingsSectionLibrary => 'Bibliothèque';

  @override
  String get settingsSectionWine => 'Wine';

  @override
  String get settingsSectionOnline => 'Catégorisation en ligne';

  @override
  String get settingsSectionUpdates => 'Mises à jour';

  @override
  String get settingsSectionAbout => 'À propos';

  @override
  String get languageLabel => 'Langue';

  @override
  String get languageSystem => 'Langue du système';

  @override
  String get windowStyleLabel => 'Style de fenêtre';

  @override
  String get windowStyleNormal => 'Fenêtre normale (barre de titre)';

  @override
  String get windowStyleFrameless => 'Sans bordure (style lanceur)';

  @override
  String get windowStyleHint =>
      'La fenêtre normale se réduit, s\'agrandit, se ferme et se redimensionne comme n\'importe quelle application. Le mode sans bordure affiche ses propres boutons en haut à droite ; redimensionne-le en tirant sur ses bords.';

  @override
  String get libraryManageButton => 'Gérer ma bibliothèque…';

  @override
  String get libraryHint =>
      'Renomme, change de catégorie, modifie la commande de lancement ou supprime des applications et des jeux.';

  @override
  String get openDataFolder => 'Ouvrir le dossier de données de Yalın';

  @override
  String get autoBannerToggle => 'Récupérer automatiquement les bannières';

  @override
  String get rawgKeySaved => 'Clé enregistrée.';

  @override
  String get checkUpdatesOnStart => 'Vérifier les mises à jour au démarrage';

  @override
  String get libraryTitle => 'Ma bibliothèque';

  @override
  String get librarySearchHint => 'Filtrer par nom ou catégorie...';

  @override
  String get libraryEmpty =>
      'Ta bibliothèque est vide. Ajoute des applications avec « + ».';

  @override
  String libraryCount(int count) {
    return '$count élément(s)';
  }

  @override
  String get selectAll => 'Tout sélectionner';

  @override
  String selectedCount(int count) {
    return '$count sélectionné(s)';
  }

  @override
  String get bulkCategoryButton => 'Changer la catégorie…';

  @override
  String bulkCategoryTitle(int count) {
    return 'Changer la catégorie de $count élément(s)';
  }

  @override
  String get deleteButton => 'Supprimer';

  @override
  String get deleteEntriesTitle => 'Supprimer de la bibliothèque ?';

  @override
  String deleteEntriesBody(int count) {
    return '$count élément(s) seront retirés de Yalın. Les fichiers eux-mêmes ne sont pas supprimés.';
  }

  @override
  String deleteOneBody(String name) {
    return '$name sera retiré de Yalın. Les fichiers eux-mêmes ne sont pas supprimés.';
  }

  @override
  String get editNameLabel => 'Nom';

  @override
  String get editCommandLabel => 'Commande de lancement';

  @override
  String get editCommandHint =>
      'Avancé : ne la modifie que si tu sais ce que tu fais.';

  @override
  String get openFolderButton => 'Ouvrir le dossier';

  @override
  String get editMenuItem => 'Modifier…';

  @override
  String get settingsSectionDos => 'DOS et QBasic';

  @override
  String get qbasicDetected =>
      'Programme QBasic (.bas) détecté — le lancer avec DOSBox ?';

  @override
  String get qbasicNeedExeTitle => 'QBASIC.EXE requis';

  @override
  String get qbasicNeedExeBody =>
      'Pour lancer un programme QBasic, Yalın a besoin de ton exemplaire de QBASIC.EXE (fourni avec MS-DOS 5/6.22 et Windows 95/98). Il sera copié dans le dossier de données de Yalın, une seule fois.';

  @override
  String get qbasicPickExe => 'Choisir QBASIC.EXE…';

  @override
  String get qbasicBadFile => 'Ce fichier n\'est pas QBASIC.EXE (ni QB.EXE).';

  @override
  String qbasicShortName(String name) {
    return 'Le nom « $name » ne convient pas à DOS (8 caractères maximum avant l\'extension, sans espaces). Renomme le fichier (par exemple GORILLAS.BAS) puis réessaie.';
  }

  @override
  String get qbasicPathLabel => 'QBASIC.EXE utilisé';

  @override
  String get qbasicNotSet => 'Non défini';

  @override
  String get qbasicRemove => 'Retirer';

  @override
  String get qbasicHint =>
      'QBasic est l\'ancien langage de programmation de Microsoft pour MS-DOS. Pour lancer un jeu QBasic (fichier .bas), Yalın a besoin du programme QBASIC.EXE, que Microsoft ne permet pas de distribuer. Si tu en as un exemplaire (MS-DOS 5/6.22, Windows 95/98…), clique sur « Choisir QBASIC.EXE… » : Yalın le copie chez lui et s\'en servira pour tous tes jeux .bas. À la fin d\'un programme, QBasic revient à son éditeur : ferme alors la fenêtre DOSBox. Tu ne joues pas à des jeux QBasic ? Tu peux ignorer cette page.';

  @override
  String get installerMenuOption => 'Installer un programme Windows';

  @override
  String get installerMenuSubtitle =>
      'Fichiers d\'installation .exe ou .msi (via Wine)';

  @override
  String get installerLooksTitle => 'Programme d\'installation ?';

  @override
  String installerLooksBody(String name) {
    return '« $name » ressemble à un programme d\'installation. Veux-tu l\'installer (Yalın retrouvera ensuite le programme installé pour l\'ajouter à ta bibliothèque) ou le lancer tel quel ?';
  }

  @override
  String get installerRunAsIs => 'Lancer tel quel';

  @override
  String get wineRequiredTitle => 'Wine requis';

  @override
  String get wineRequiredBody =>
      'Wine est nécessaire pour installer des programmes Windows. Télécharge une version de Wine sans droits root (« Gérer les versions de Wine »), ou installe Wine avec le gestionnaire de paquets de ta distribution.';

  @override
  String get installerPrefixTitle => 'Où installer le programme ?';

  @override
  String get installerPrefixBody =>
      'Yalın crée un environnement Wine dédié à ce programme (plusieurs centaines de Mo). Tu peux le placer sur un autre disque pour ne pas alourdir le disque principal.';

  @override
  String get installerPrefixDefault => 'Dossier par défaut de Yalın';

  @override
  String get installerPrefixChoose => 'Choisir un autre dossier…';

  @override
  String get installerWaitTitle => 'Installation en cours…';

  @override
  String get installerWaitBody =>
      'Termine l\'installation dans la fenêtre qui vient de s\'ouvrir. Yalın continue ensuite tout seul. (Le premier lancement peut prendre un moment : Wine prépare son environnement.)';

  @override
  String get installerStopWaiting => 'Ne plus attendre';

  @override
  String get installerFoundTitle => 'Programmes installés';

  @override
  String get installerFoundBody =>
      'Choisis les programmes à ajouter à ta bibliothèque :';

  @override
  String installerNothingFound(String path) {
    return 'Aucun nouveau programme détecté dans l\'environnement Wine :\n$path\n\nSi l\'installation a réussi, ajoute son .exe avec « Parcourir un fichier ».';
  }

  @override
  String get installerAddSelected => 'Ajouter';

  @override
  String installerAdded(int count) {
    return '$count programme(s) ajouté(s).';
  }

  @override
  String get optShellSection => 'LANCEMENT DU SCRIPT';

  @override
  String get optTerminalShow => 'Afficher un terminal';

  @override
  String get optTerminalInDir =>
      'Ouvrir le terminal dans le dossier du programme';

  @override
  String get optRuffleSection => 'RÉGLAGES RUFFLE';

  @override
  String get optQuality => 'Qualité d\'image';

  @override
  String get optQualityLow => 'Basse';

  @override
  String get optQualityMedium => 'Moyenne';

  @override
  String get optQualityHigh => 'Haute';

  @override
  String get optQualityBest => 'Maximale';

  @override
  String get optFullscreen => 'Plein écran';

  @override
  String get optNoGui => 'Masquer la barre de menus de Ruffle';

  @override
  String get optGraphics => 'Rendu graphique';

  @override
  String get optGraphicsHint => 'Si le jeu ne s\'ouvre pas, essaie « OpenGL ».';

  @override
  String get optFrameRate => 'Vitesse du jeu (images par seconde)';

  @override
  String get optFrameRateHint =>
      'Laisse vide pour garder la vitesse d\'origine du jeu. Plus le nombre est bas, plus le jeu est lent.';

  @override
  String get launchFailedTitle => 'Le programme s\'est arrêté';

  @override
  String launchFailedBody(String name, int code) {
    return '$name s\'est arrêté juste après son lancement (code $code). Voici ce qu\'il a affiché :';
  }

  @override
  String get launchNoOutput => '(le programme n\'a affiché aucun message)';

  @override
  String get settingsSectionLaunch => 'Lancement des programmes';

  @override
  String get shDefaultsTitle => 'Scripts (.sh)';

  @override
  String get shDefaultsHint =>
      'Réglages appliqués par défaut quand tu ajoutes un script. Tu peux aussi les choisir script par script, à l\'ajout ou plus tard avec « Modifier ».';

  @override
  String get askFileAtLaunch => 'Demander un fichier à chaque lancement';

  @override
  String get askFileAtLaunchHint =>
      'Yalın ouvre une fenêtre pour choisir un fichier, puis lance le programme avec ce fichier en argument.';

  @override
  String get battleNetSection => 'Battle.net (optionnel)';

  @override
  String get battleNetHint =>
      'Pour ouvrir directement un jeu installé par Battle.net, ajoute son code ci-dessous (ex. WoW pour World of Warcraft, D3 pour Diablo III). La commande garde le même dossier Wine.';

  @override
  String get battleNetGameLabel => 'Code du jeu (ex. WoW, D3)';

  @override
  String get battleNetAddArg => 'Ajouter l\'argument au lancement';

  @override
  String get lutrisOnlineSection => 'Lutris (en ligne)';

  @override
  String get lutrisOnlineSubtitle => 'Installer ou lancer via Lutris';

  @override
  String get settingsSectionGog => 'GOG.com';

  @override
  String get gogHint =>
      'Connecte ton compte GOG pour voir tes jeux et les installer. Yalın télécharge et met à jour gogdl tout seul, sans paquet système.';

  @override
  String get gogLoginButton => 'Se connecter à GOG';

  @override
  String get gogLogoutButton => 'Se déconnecter';

  @override
  String get gogLoggedIn => 'Connecté à GOG';

  @override
  String get gogNotLoggedIn => 'Non connecté à GOG';

  @override
  String get gogLoginTitle => 'Connexion à GOG';

  @override
  String get gogLoginBody =>
      '1. Ton navigateur s\'ouvre sur la page de connexion GOG.\n2. Après la connexion, copie l\'adresse de la page (elle contient code=...) ou seulement le code.\n3. Colle-la ci-dessous puis valide.';

  @override
  String get gogLoginFieldLabel => 'Code ou adresse de retour';

  @override
  String get gogLoginAction => 'Valider la connexion';

  @override
  String get gogLoginFailed =>
      'Connexion GOG impossible. Vérifie le code et réessaie.';

  @override
  String get gogGamesButton => 'Mes jeux GOG';

  @override
  String get gogGamesTitle => 'Mes jeux GOG';

  @override
  String get gogGamesEmpty => 'Aucun jeu trouvé sur ce compte GOG.';

  @override
  String get gogGamesLoading => 'Chargement de tes jeux GOG…';

  @override
  String get gogGamesError =>
      'Impossible de récupérer la liste des jeux GOG (connexion ou réseau).';

  @override
  String get gogRetry => 'Réessayer';

  @override
  String get gogMenuOption => 'Jeu GOG.com';

  @override
  String get gogMenuSubtitle =>
      'Télécharger et installer un jeu de ton compte GOG';

  @override
  String gogInstallTitle(String name) {
    return 'Installer $name';
  }

  @override
  String get gogInstallBody => 'Choisis où télécharger et installer le jeu.';

  @override
  String get gogInstallDefault => 'Dossier par défaut de Yalın';

  @override
  String get gogInstallChoose => 'Choisir un autre dossier…';

  @override
  String gogDownloading(String name) {
    return 'Téléchargement et installation de $name…';
  }

  @override
  String gogDownloadFailed(String name) {
    return 'Échec du téléchargement de $name.';
  }

  @override
  String gogNoExe(String path) {
    return 'Jeu téléchargé dans $path, mais aucun programme .exe trouvé.';
  }

  @override
  String gogInstalled(String name) {
    return '$name ajouté à la bibliothèque.';
  }

  @override
  String get gogGogdlMissing =>
      'Impossible de télécharger gogdl (pas de réseau ?).';

  @override
  String get gogSearchHint => 'Rechercher un jeu';

  @override
  String gogVersionLabel(String version) {
    return 'gogdl $version';
  }

  @override
  String yalinUpdateReady(String version) {
    return 'Mise à jour $version prête. Elle s\'installera toute seule au prochain lancement de Yalın.';
  }

  @override
  String get yalinAutoUpdateHint =>
      'Yalın se met à jour tout seul en arrière-plan, sans mot de passe. La nouvelle version s\'active au prochain lancement.';

  @override
  String get offlineImportButton => 'J\'ai déjà les fichiers d\'installation…';

  @override
  String get offlineImportTitle => 'Installateur hors ligne';

  @override
  String offlineImportFound(String count) {
    return '$count fichier(s) .bin trouvé(s) à côté de l\'installateur. Yalın va lancer l\'installation avec Wine depuis ce dossier.';
  }

  @override
  String get offlineImportNoBin =>
      'Aucun fichier .bin trouvé à côté de l\'installateur. Continue si c\'est normal (par exemple pour un .msi).';

  @override
  String get offlineMenuOption => 'Installateur hors ligne (GOG…)';

  @override
  String get offlineMenuSubtitle =>
      'Installer avec des fichiers .exe et .bin déjà téléchargés';

  @override
  String gogPlatformTitle(String name) {
    return 'Choisir la version de $name';
  }

  @override
  String get gogPlatformLinux => 'Version Linux native';

  @override
  String get gogPlatformLinuxHint =>
      'Téléchargée pour Linux, lancée directement sans Wine.';

  @override
  String get gogPlatformWindows => 'Version Windows (Wine)';

  @override
  String get gogPlatformWindowsHint =>
      'Téléchargée pour Windows, lancée avec Wine.';

  @override
  String gogNoLinuxExe(String path) {
    return 'Jeu téléchargé dans $path, mais aucun programme Linux exécutable trouvé.';
  }

  @override
  String get bannerFromFolder => 'Choisir dans le dossier…';

  @override
  String get bannerFromFolderTitle => 'Images trouvées dans le dossier';

  @override
  String get optRunInDir => 'Lancer dans le dossier de l\'application';

  @override
  String get searchImagesLabel => 'Chercher des images dans le dossier';

  @override
  String get labelFileType => 'Type de fichier';

  @override
  String get labelOrigin => 'Origine';

  @override
  String get typeShellScript => 'Script shell (.sh)';

  @override
  String get typeFlashSwf => 'Animation Flash (.swf)';

  @override
  String get typeAppImage => 'Application AppImage (.AppImage)';

  @override
  String get typeWindowsExe => 'Programme Windows (.exe)';

  @override
  String get typeDosProgram => 'Programme MS-DOS';

  @override
  String get typeQBasic => 'Programme QBasic (.bas)';

  @override
  String get typeLinuxBinary => 'Binaire Linux';

  @override
  String get typeLutrisGame => 'Jeu Lutris';

  @override
  String get typeScummVmGame => 'Jeu ScummVM';

  @override
  String get typeDesktopApp => 'Application Linux (.desktop)';

  @override
  String get typeUnknown => 'Fichier';

  @override
  String get originLocalFile => 'Fichier local';

  @override
  String get originLinux => 'Linux';

  @override
  String get originWindows => 'Windows';

  @override
  String get originWine => 'Wine';

  @override
  String get originDos => 'MS-DOS';

  @override
  String get originGogLinux => 'GOG · Linux natif';

  @override
  String get originGogWindows => 'GOG · Windows (Wine)';

  @override
  String get originUnknown => 'Inconnue';

  @override
  String get launchTooltip => 'Lancer';

  @override
  String get steamMenuOption => 'Jeu Steam';

  @override
  String get steamMenuSubtitle => 'Ajouter un jeu Steam déjà installé';

  @override
  String get steamGamesTitle => 'Jeux Steam installés';

  @override
  String get steamGamesEmpty =>
      'Aucun jeu Steam installé trouvé. Vérifie que Steam est installé.';

  @override
  String get steamGamesLoading => 'Recherche des jeux Steam…';

  @override
  String get typeSteamGame => 'Jeu Steam';

  @override
  String get battlenetMenuOption => 'Battle.net (Blizzard)';

  @override
  String get battlenetMenuSubtitle =>
      'Installer ou ajouter le lanceur Battle.net';

  @override
  String get battlenetDownloadTitle => 'Installation de Battle.net';

  @override
  String get battlenetDownloading =>
      'Téléchargement de l\'installeur Battle.net…';

  @override
  String get battlenetDownloadFailed =>
      'Le téléchargement de Battle.net a échoué.';

  @override
  String get battlenetInstallTitle => 'Installation de Battle.net';

  @override
  String get battlenetInstalling =>
      'Installation du lanceur Battle.net avec Wine…';

  @override
  String get battlenetInstallFailed =>
      'Battle.net n\'a pas pu être installé (lanceur introuvable).';

  @override
  String get typeBattleNet => 'Lanceur Battle.net';

  @override
  String get originBattleNet => 'Blizzard · Battle.net (Wine)';

  @override
  String get gogToolDownloading => 'Téléchargement de gogdl…';

  @override
  String get gogInstallFolderLabel => 'Dossier d\'installation';

  @override
  String get gogInstallDlcs => 'Installer aussi les DLC';

  @override
  String get gogInstallLanguage => 'Langue du jeu';

  @override
  String get gogViewStore => 'Voir la fiche GOG (vidéos, images)';

  @override
  String get archiveMenuOption => 'Importer une archive compressée';

  @override
  String get archiveMenuSubtitle =>
      'ZIP, 7Z, RAR, TAR… : décompresser et ajouter le jeu ou l\'utilitaire';

  @override
  String archiveDetected(String name) {
    return 'Archive détectée : $name';
  }

  @override
  String get archiveBody =>
      'Yalın décompresse l\'archive dans ce dossier, puis cherche le programme à ajouter à la bibliothèque.';

  @override
  String get archiveFolderLabel => 'Dossier d\'installation';

  @override
  String get archiveExtract => 'Décompresser';

  @override
  String archiveExtracting(String name) {
    return 'Décompression de $name…';
  }

  @override
  String get archiveExtractFailed => 'Impossible de décompresser l\'archive.';

  @override
  String get archiveMissingTool =>
      'Installe un outil de décompression (unzip, 7zip/7z ou unrar), puis réessaie.';

  @override
  String archiveNoProgram(String folder) {
    return 'Archive décompressée dans $folder, mais aucun programme à lancer n\'a été trouvé.';
  }

  @override
  String get archiveChooseTitle => 'Choisis le programme à ajouter';

  @override
  String get binaryDetected => 'Binaire Linux détecté';

  @override
  String get settingsSectionExport => 'Export et import';

  @override
  String get exportHint =>
      'Exporte tes applications et la configuration de Yalın vers un disque externe formaté en système de fichiers Linux (ext4, ext3, btrfs, xfs…). Les disques NTFS, exFAT et FAT ne sont pas acceptés.';

  @override
  String get exportAppsTitle =>
      'Exporter les applications (jeux et utilitaires)';

  @override
  String get exportAppsSubtitle =>
      'Copie les fichiers des applications, la bibliothèque et les bannières vers un disque externe Linux.';

  @override
  String get exportAppsButton => 'Exporter les applications…';

  @override
  String get exportConfigTitle => 'Exporter la configuration de Yalın';

  @override
  String get exportConfigSubtitle =>
      'Copie les réglages, la bibliothèque, les bannières, les scripts et la session GOG.';

  @override
  String get exportConfigButton => 'Exporter la configuration…';

  @override
  String get exportConfigNote =>
      'Les jeux et les outils (Wine, Ruffle, GOG) ne sont pas inclus dans la configuration : exporte-les avec « Exporter les applications ».';

  @override
  String get exportLinuxOnlyTitle => 'Disque Linux requis';

  @override
  String get exportLinuxOnlyBody =>
      'Le dossier choisi n\'est pas sur un disque Linux (ext4, ext3, btrfs, xfs…).\n\nChoisis un dossier sur un disque externe formaté en système de fichiers Linux. Les disques NTFS, exFAT et FAT ne sont pas acceptés.';

  @override
  String get exportEmptyLibrary =>
      'Ta bibliothèque est vide : il n\'y a aucune application à exporter.';

  @override
  String exportAppsProgress(String name) {
    return 'Export de $name…';
  }

  @override
  String exportAppsDone(int count, String folder) {
    return '$count application(s) exportée(s) dans $folder.';
  }

  @override
  String exportAppsDoneMissing(int count, String folder, int missing) {
    return '$count application(s) exportée(s) dans $folder.\n$missing application(s) sans fichiers (application système ou fichier introuvable) : seule la fiche a été exportée.';
  }

  @override
  String get exportConfigProgress => 'Export de la configuration…';

  @override
  String exportConfigDone(String folder) {
    return 'Configuration exportée dans $folder.';
  }

  @override
  String exportFailed(String error) {
    return 'L\'export a échoué : $error';
  }

  @override
  String get settingsSectionAppearance => 'Apparence';

  @override
  String get appearanceHint =>
      'Personnalise l\'apparence de Yalın. Le thème choisi est enregistré et réappliqué au prochain lancement.';

  @override
  String get themeSectionPresets => 'THÈMES INTÉGRÉS';

  @override
  String get themeSectionCustom => 'MES THÈMES';

  @override
  String get themeCustomEmpty =>
      'Aucun thème personnalisé pour l\'instant. Crée le tien avec tes propres couleurs.';

  @override
  String get themeCreateButton => 'Créer un thème personnalisé…';

  @override
  String get themeEditButton => 'Modifier';

  @override
  String get themeDeleteButton => 'Supprimer';

  @override
  String get themeEditorTitleNew => 'Nouveau thème personnalisé';

  @override
  String get themeEditorTitleEdit => 'Modifier le thème';

  @override
  String get themeNameLabel => 'Nom du thème';

  @override
  String get themeNameRequired => 'Donne un nom au thème.';

  @override
  String get themeColorBackground => 'Arrière-plan';

  @override
  String get themeColorContainer => 'Panneaux';

  @override
  String get themeColorAccent => 'Couleur d\'accent';

  @override
  String get themeColorText => 'Texte';

  @override
  String get themePreview => 'Aperçu';

  @override
  String get themeHue => 'Teinte';

  @override
  String get themeSaturation => 'Saturation';

  @override
  String get themeBrightness => 'Luminosité';

  @override
  String get themeHexLabel => 'Code couleur (#RRGGBB)';

  @override
  String themeSaved(String name) {
    return 'Thème « $name » enregistré.';
  }

  @override
  String get themeDeleted => 'Thème supprimé.';

  @override
  String get themeDeleteConfirmTitle => 'Supprimer ce thème ?';

  @override
  String themeDeleteConfirmBody(String name) {
    return 'Le thème « $name » sera supprimé de tes thèmes personnalisés.';
  }

  @override
  String get clearSearch => 'Effacer la recherche';

  @override
  String get themeNameTurquoise => 'Turquoise';

  @override
  String get themeNameAquamarine => 'Aigue-marine';

  @override
  String get themeNameBlack => 'Noir';

  @override
  String get themeNameDark => 'Sombre';

  @override
  String get themeNameOcean => 'Océan';

  @override
  String get themeNameEmerald => 'Émeraude';

  @override
  String get themeNameAmethyst => 'Améthyste';

  @override
  String get themeNameAmber => 'Ambre';

  @override
  String get themeNameRuby => 'Rubis';

  @override
  String get themeNameRose => 'Rose';

  @override
  String get retry => 'Réessayer';

  @override
  String get settingsSectionSteam => 'Steam';

  @override
  String get settingsSectionEpic => 'Epic Games';

  @override
  String get settingsSectionEa => 'EA';

  @override
  String get typeEpicGame => 'Jeu Epic Games';

  @override
  String get typeEaApp => 'EA App';

  @override
  String get originEpic => 'Epic Games';

  @override
  String get originEa => 'EA';

  @override
  String get steamAccountMenuOption => 'Jeux de mon compte Steam';

  @override
  String get steamAccountMenuSubtitle =>
      'Voir et ajouter les jeux de ton compte Steam';

  @override
  String get steamAccountHint =>
      'Entre ta clé API Steam et ton identifiant Steam (SteamID64, lien de profil ou nom personnalisé) pour retrouver les jeux de ton compte.';

  @override
  String get steamApiKeyLabel => 'Clé API Steam';

  @override
  String get steamIdLabel => 'Identifiant Steam (SteamID64 ou lien de profil)';

  @override
  String get steamOpenApiKey => 'Obtenir une clé API Steam';

  @override
  String get steamProfilePublicHint =>
      'Ton profil Steam doit être public (Confidentialité → Jeux : Public) pour que Yalın puisse lire la liste des jeux.';

  @override
  String get steamConnectButton => 'Connecter le compte Steam';

  @override
  String get steamDisconnectButton => 'Déconnecter';

  @override
  String steamAccountConnected(String name) {
    return 'Compte Steam connecté : $name';
  }

  @override
  String get steamConnectedToast => 'Compte Steam connecté.';

  @override
  String get steamNotConnected => 'Aucun compte Steam connecté.';

  @override
  String get steamAccountConnectFailed =>
      'Connexion Steam impossible. Vérifie la clé API et l\'identifiant.';

  @override
  String get steamAccountEmptyFields =>
      'Renseigne la clé API et l\'identifiant Steam.';

  @override
  String get steamAccountPrivate =>
      'La liste des jeux est masquée : rends ton profil Steam public (Jeux : Public).';

  @override
  String get steamAccountGamesTitle => 'Jeux de mon compte Steam';

  @override
  String get steamAccountGamesEmpty => 'Aucun jeu trouvé sur ce compte Steam.';

  @override
  String get steamGamesSearchHint => 'Rechercher un jeu';

  @override
  String steamInstallOpened(String name) {
    return 'Installation de « $name » ouverte dans Steam.';
  }

  @override
  String get steamMenuInAddHint =>
      'Retrouve aussi ces comptes dans le menu + de la bibliothèque.';

  @override
  String get epicMenuOption => 'Compte Epic Games';

  @override
  String get epicMenuSubtitle =>
      'Se connecter et installer des jeux Epic Games';

  @override
  String get epicAccountHint =>
      'Connecte ton compte Epic Games avec Legendary (outil open source). Yalın télécharge Legendary automatiquement et installe les jeux avec Wine.';

  @override
  String epicConnected(String name) {
    return 'Compte Epic connecté : $name';
  }

  @override
  String get epicConnectedToast => 'Compte Epic Games connecté.';

  @override
  String get epicNotConnected => 'Aucun compte Epic Games connecté.';

  @override
  String get epicLoginTitle => 'Compte Epic Games';

  @override
  String get epicLoginBody =>
      'Ouvre la page de connexion Epic, connecte-toi, puis copie la valeur de « authorizationCode » affichée et colle-la ici (le JSON complet est aussi accepté).';

  @override
  String get epicLoginOpenPage => 'Ouvrir la page de connexion Epic';

  @override
  String get epicLoginFieldLabel => 'Code d\'autorisation Epic';

  @override
  String get epicLoginAction => 'Se connecter';

  @override
  String get epicLoginFailed =>
      'Connexion Epic impossible. Vérifie le code collé.';

  @override
  String get epicLogout => 'Déconnecter';

  @override
  String get epicPreparing => 'Préparation de Legendary…';

  @override
  String get epicLegendaryDownloading =>
      'Téléchargement de Legendary (Epic Games)…';

  @override
  String get epicLegendaryFailed =>
      'Impossible de télécharger Legendary pour Epic Games.';

  @override
  String get epicLoggingIn => 'Connexion au compte Epic…';

  @override
  String get epicGamesTitle => 'Jeux de mon compte Epic';

  @override
  String get epicGamesLoading => 'Chargement des jeux Epic…';

  @override
  String get epicGamesLoadFailed =>
      'Impossible de charger les jeux Epic. Vérifie ta connexion.';

  @override
  String get epicGamesEmpty => 'Aucun jeu trouvé sur ce compte Epic.';

  @override
  String get epicInstalled => 'Installé';

  @override
  String get epicNotInstalled => 'Non installé';

  @override
  String epicDownloading(String name) {
    return 'Téléchargement de $name…';
  }

  @override
  String epicInstallTitle(String name) {
    return 'Installation de $name';
  }

  @override
  String get epicInstallFailed => 'L\'installation du jeu Epic a échoué.';

  @override
  String epicInstalledMessage(String name) {
    return 'Jeu Epic installé : $name';
  }

  @override
  String get epicGamesButton => 'Voir mes jeux Epic';

  @override
  String get eaMenuOption => 'EA App (EA)';

  @override
  String get eaMenuSubtitle => 'Installer ou ajouter le lanceur EA App';

  @override
  String get eaInfoHint =>
      'La connexion à ton compte EA se fait dans l\'EA App. Yalın télécharge l\'installeur officiel, l\'installe avec Wine et ajoute le lanceur à la bibliothèque.';

  @override
  String get eaInstalledStatus => 'EA App installée.';

  @override
  String get eaNotInstalledStatus => 'EA App non installée.';

  @override
  String get eaInstallButton => 'Installer l\'EA App';

  @override
  String get eaAddButton => 'Ajouter l\'EA App à la bibliothèque';

  @override
  String get eaWebsiteButton => 'Site officiel EA';

  @override
  String get eaDownloadTitle => 'Téléchargement de l\'EA App';

  @override
  String get eaDownloading => 'Téléchargement de l\'installateur EA App…';

  @override
  String get eaDownloadFailed => 'Téléchargement de l\'EA App impossible.';

  @override
  String get eaInstallTitle => 'Installation de l\'EA App';

  @override
  String get eaInstalling => 'Installation de l\'EA App avec Wine…';

  @override
  String get eaInstallFailed => 'Installation de l\'EA App impossible.';

  @override
  String get eaAddedToLibrary => 'EA App ajoutée à la bibliothèque.';

  @override
  String get deleteForeverButton => 'Supprimer définitivement';

  @override
  String get deleteForeverTitle => 'Supprimer définitivement ?';

  @override
  String deleteForeverBody(String name) {
    return '« $name » et ses fichiers seront effacés du disque. Cette action est irréversible.';
  }

  @override
  String deleteForeverBodyCount(int count) {
    return '$count éléments et leurs fichiers seront effacés du disque. Cette action est irréversible.';
  }

  @override
  String get deleteForeverTargetsLabel => 'Seront supprimés :';

  @override
  String get deleteForeverKindGame => 'Dossier du jeu / de l\'application';

  @override
  String get deleteForeverKindPrefix => 'Préfixe Wine';

  @override
  String get deleteForeverKindData => 'Dossier de données';

  @override
  String get deleteForeverKindFile => 'Fichier';

  @override
  String get deleteForeverNoTargets =>
      'Aucun dossier de jeu ni préfixe Wine associé détecté : seule l\'entrée de la bibliothèque et sa bannière seront supprimées.';

  @override
  String get deleteForeverFailedTitle => 'Suppression incomplète';

  @override
  String deleteForeverFailedBody(String paths) {
    return 'Impossible de supprimer :\n$paths\nL\'entrée est conservée dans la bibliothèque.';
  }

  @override
  String get deleteForeverKindLauncher => 'Raccourci .desktop';

  @override
  String get deleteForeverCheckTitle => 'Contrôle après suppression';

  @override
  String get deleteForeverCheckBody =>
      'Ces fichiers ou préfixes liés à l\'entrée sont encore présents :';

  @override
  String get deleteForeverCheckHint =>
      'Ils n\'ont pas été supprimés automatiquement (dossier partagé, hors du dossier personnel ou élément non géré par Yalın). Tu peux les supprimer manuellement si tu n\'en as plus besoin.';

  @override
  String get deleteForeverCleanButton => 'Supprimer les restes';

  @override
  String get deleteForeverCleanTitle => 'Supprimer les restes ?';

  @override
  String deleteForeverCleanBody(int count) {
    return '$count élément(s) restant(s) seront effacés définitivement. Cette action est irréversible.';
  }

  @override
  String get deleteForeverCleanDone => 'Les restes supprimés ont été effacés.';

  @override
  String get deleteForeverCheckSafeHint =>
      'Seuls les restes supprimables sans risque peuvent être effacés avec le bouton ci-dessous ; les autres sont à supprimer manuellement si tu n\'en as plus besoin.';

  @override
  String get lutrisChooseVersionTitle => 'Choisir une version';

  @override
  String get lutrisNoVersionFound => 'Aucune version trouvée';

  @override
  String get lutrisUseDefaultVersion => 'Utiliser la version par défaut';

  @override
  String get settingsSectionItch => 'itch.io';

  @override
  String get itchHint =>
      'Connecte ton compte itch.io avec une clé API pour voir tes jeux achetés et les installer.';

  @override
  String get itchApiKeyLabel => 'Clé API itch.io';

  @override
  String get itchOpenApiKey => 'Ouvrir la page des clés API itch.io';

  @override
  String get itchConnectButton => 'Se connecter à itch.io';

  @override
  String get itchConnectTitle => 'Connexion à itch.io';

  @override
  String get itchConnectFailed =>
      'Connexion itch.io impossible. Vérifie la clé API.';

  @override
  String itchConnected(String name) {
    return 'Connecté à itch.io : $name';
  }

  @override
  String get itchNotConnected => 'Non connecté à itch.io';

  @override
  String get itchLogoutButton => 'Se déconnecter';

  @override
  String get itchGamesButton => 'Mes jeux itch.io';

  @override
  String get itchGamesTitle => 'Mes jeux itch.io';

  @override
  String get itchGamesLoading => 'Chargement de tes jeux itch.io…';

  @override
  String get itchGamesEmpty => 'Aucun jeu trouvé sur ce compte itch.io.';

  @override
  String get itchGamesError =>
      'Impossible de récupérer la liste des jeux itch.io (clé ou réseau).';

  @override
  String get itchConnectedToast => 'Connecté à itch.io';

  @override
  String get itchMenuOption => 'Jeu itch.io';

  @override
  String get itchMenuSubtitle =>
      'Télécharger et installer un jeu de ton compte itch.io';

  @override
  String get itchChooseUploadTitle => 'Choisir un fichier';

  @override
  String get itchNoUploads => 'Aucun fichier téléchargeable pour ce jeu.';

  @override
  String get itchUploadsError => 'Impossible de récupérer les fichiers du jeu.';

  @override
  String itchDownloading(String name) {
    return 'Téléchargement de $name…';
  }

  @override
  String itchDownloadFailed(String name) {
    return 'Téléchargement de $name impossible.';
  }

  @override
  String itchExtracting(String name) {
    return 'Installation de $name…';
  }

  @override
  String get itchExtractFailed => 'Décompression impossible.';

  @override
  String get itchMissingTool =>
      'Outil de décompression manquant (installe unzip, 7z ou bsdtar).';

  @override
  String get itchNoProgram =>
      'Aucun programme lançable trouvé dans le fichier.';

  @override
  String itchInstalled(String name) {
    return '$name ajouté à la bibliothèque.';
  }

  @override
  String get itchNoFileUrl => 'Lien de téléchargement introuvable.';

  @override
  String get settingsSectionUbisoft => 'Ubisoft';

  @override
  String get ubisoftMenuOption => 'Ubisoft Connect';

  @override
  String get ubisoftMenuSubtitle =>
      'Installer ou ajouter le lanceur Ubisoft Connect';

  @override
  String get ubisoftInfoHint =>
      'La connexion à ton compte Ubisoft se fait dans Ubisoft Connect. Yalın télécharge l\'installeur officiel, l\'installe avec Wine et ajoute le lanceur à la bibliothèque.';

  @override
  String get ubisoftInstalledStatus => 'Ubisoft Connect est installé.';

  @override
  String get ubisoftNotInstalledStatus =>
      'Ubisoft Connect n\'est pas installé.';

  @override
  String get ubisoftInstallButton => 'Installer Ubisoft Connect';

  @override
  String get ubisoftAddButton => 'Ajouter Ubisoft Connect à la bibliothèque';

  @override
  String get ubisoftWebsiteButton => 'Site officiel Ubisoft';

  @override
  String get ubisoftDownloading => 'Téléchargement d\'Ubisoft Connect…';

  @override
  String get ubisoftDownloadTitle => 'Téléchargement d\'Ubisoft Connect';

  @override
  String get ubisoftInstalling => 'Installation d\'Ubisoft Connect…';

  @override
  String get ubisoftInstallTitle => 'Installation d\'Ubisoft Connect';

  @override
  String get ubisoftDownloadFailed =>
      'Téléchargement d\'Ubisoft Connect impossible.';

  @override
  String get ubisoftInstallFailed =>
      'Installation d\'Ubisoft Connect impossible.';

  @override
  String get ubisoftAddedToLibrary =>
      'Ubisoft Connect ajouté à la bibliothèque.';

  @override
  String get typeUbisoft => 'Ubisoft Connect';

  @override
  String get originUbisoft => 'Ubisoft';

  @override
  String get settingsSectionExtras => 'Fonctions de jeu';

  @override
  String get extrasHint =>
      'Active seulement les fonctions que tu veux utiliser. Elles sont désactivées par défaut.';

  @override
  String get featurePlaytimeTitle => 'Suivi du temps de jeu';

  @override
  String get featurePlaytimeHint =>
      'Enregistre la durée et la date du dernier lancement de chaque jeu.';

  @override
  String get featureSavesTitle => 'Sauvegardes';

  @override
  String get featureSavesHint =>
      'Sauvegarde et restaure les dossiers de sauvegarde des préfixes Wine.';

  @override
  String get featureGamepadTitle => 'Manettes';

  @override
  String get featureGamepadHint =>
      'Teste les boutons d\'une manette et choisis un profil par jeu.';

  @override
  String get featurePerformanceTitle => 'Performances';

  @override
  String get featurePerformanceHint =>
      'Affiche les options MangoHud et GameMode par jeu.';

  @override
  String get featureGameUpdatesTitle => 'Mises à jour des jeux';

  @override
  String get featureGameUpdatesHint =>
      'Vérifie au démarrage les mises à jour Steam et Epic et les signale dans la bibliothèque.';

  @override
  String get featureSteamAutoTitle => 'Jeux Steam automatiques';

  @override
  String get featureSteamAutoHint =>
      'Ajoute les jeux Steam installés à la bibliothèque.';

  @override
  String get featureEpicAutoTitle => 'Jeux Epic automatiques';

  @override
  String get featureEpicAutoHint =>
      'Ajoute les jeux Epic installés à la bibliothèque.';

  @override
  String get featureSyncButton => 'Synchroniser maintenant';

  @override
  String featureSyncDone(int count) {
    return '$count jeu(x) ajouté(s) à la bibliothèque.';
  }

  @override
  String get gameUpdateBadge => 'Mise à jour disponible';

  @override
  String get checkGameUpdatesButton => 'Vérifier les mises à jour des jeux';

  @override
  String get gameUpdatesNone => 'Aucune mise à jour de jeu détectée.';

  @override
  String gameUpdatesFound(int count) {
    return '$count jeu(x) avec une mise à jour disponible.';
  }

  @override
  String get playtimeLabel => 'Temps de jeu';

  @override
  String get playtimeNever => 'Jamais lancé';

  @override
  String playtimeDuration(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String playtimeLastLaunch(String date) {
    return 'Dernier lancement : $date';
  }

  @override
  String get savesButton => 'Sauvegardes…';

  @override
  String savesTitle(String name) {
    return 'Sauvegardes — $name';
  }

  @override
  String get savesIntro =>
      'Choisis les dossiers à sauvegarder, puis crée une sauvegarde. Restaurer remet les fichiers sauvegardés à leur place.';

  @override
  String get savesNoPrefix => 'Aucun préfixe Wine trouvé pour ce jeu.';

  @override
  String get savesNoCandidates =>
      'Aucun dossier de sauvegarde trouvé dans ce préfixe.';

  @override
  String get savesSelectFolders => 'Dossiers à sauvegarder';

  @override
  String get savesCreateBackup => 'Créer une sauvegarde';

  @override
  String get savesBackupCreated => 'Sauvegarde créée.';

  @override
  String get savesBackupFailed => 'Sauvegarde impossible.';

  @override
  String get savesRestore => 'Restaurer';

  @override
  String get savesRestoreConfirmTitle => 'Restaurer la sauvegarde ?';

  @override
  String savesRestoreConfirmBody(String date) {
    return 'Les fichiers actuels de ce jeu seront remplacés par la sauvegarde du $date.';
  }

  @override
  String get savesRestored => 'Sauvegarde restaurée.';

  @override
  String get savesRestoreFailed => 'Restauration impossible.';

  @override
  String get savesDelete => 'Supprimer';

  @override
  String get savesDeleteConfirm => 'Supprimer cette sauvegarde ?';

  @override
  String get savesNoBackups => 'Aucune sauvegarde pour ce jeu.';

  @override
  String savesBackupLabel(String date) {
    return '$date';
  }

  @override
  String get gamepadTestButton => 'Tester une manette';

  @override
  String get gamepadTestTitle => 'Test de manette';

  @override
  String get gamepadNoDevice =>
      'Aucune manette détectée. Branche une manette et réessaie.';

  @override
  String get gamepadPressButton =>
      'Appuie sur les boutons et bouge les sticks.';

  @override
  String get gamepadButtons => 'Boutons';

  @override
  String get gamepadAxes => 'Axes';

  @override
  String get gamepadProfileSection => 'Profil de manette';

  @override
  String get gamepadProfileAuto => 'Automatique';

  @override
  String get gamepadProfileXbox => 'Xbox';

  @override
  String get gamepadProfilePlaystation => 'PlayStation';

  @override
  String get gamepadProfileNintendo => 'Nintendo';

  @override
  String get gamepadProfileHint =>
      'Le profil Nintendo échange les libellés des boutons A/B et X/Y.';

  @override
  String get perfMangoHud => 'Afficher les performances (MangoHud)';

  @override
  String get perfGameMode => 'Activer GameMode';

  @override
  String get perfMissingTools =>
      'MangoHud ou GameMode n\'est pas installé. Installe-le pour que l\'option agisse.';

  @override
  String get perfHint => 'Ces options sont appliquées au lancement du jeu.';

  @override
  String get themeNameLight => 'Clair';

  @override
  String get bannerSizeLabel => 'Taille des bannières';

  @override
  String get bannerSizeSmall => 'Petite';

  @override
  String get bannerSizeNormal => 'Normale';

  @override
  String get bannerSizeLarge => 'Grande';

  @override
  String get quickAccentLabel => 'Couleur d\'accent';

  @override
  String get quickAccentHint =>
      'Crée un thème personnalisé à partir du thème actuel avec cette couleur d\'accent.';

  @override
  String get globalShortcutTitle => 'Raccourci clavier global';

  @override
  String get globalShortcutHint =>
      'Ouvre Yalın avec une touche, même quand une autre fenêtre est active. Configuré automatiquement sur GNOME, KDE, XFCE, Cinnamon, MATE et LXQt.';

  @override
  String get globalShortcutEnable => 'Activer le raccourci clavier global';

  @override
  String get globalShortcutKeyLabel => 'Touche';

  @override
  String get globalShortcutSaved => 'Raccourci clavier enregistré.';

  @override
  String get globalShortcutFailed =>
      'Impossible d\'enregistrer le raccourci automatiquement. Ajoute un raccourci vers yalin dans les paramètres de ton bureau.';

  @override
  String get importAppsTitle => 'Importer des applications';

  @override
  String get importAppsSubtitle =>
      'Importer un dossier Yalin-Applications-… créé sur un autre PC.';

  @override
  String get importAppsButton => 'Importer des applications';

  @override
  String importAppsDone(int count) {
    return '$count application(s) importée(s).';
  }

  @override
  String get importAppsNone => 'Aucune application à importer dans ce dossier.';

  @override
  String get importAppsFailed =>
      'Import impossible : dossier d\'export invalide.';

  @override
  String get importConfigTitle => 'Importer une configuration';

  @override
  String get importConfigSubtitle =>
      'Importer un dossier Yalin-Config-… (réglages, bibliothèque).';

  @override
  String get importConfigButton => 'Importer une configuration';

  @override
  String get importConfigConfirmTitle => 'Importer la configuration ?';

  @override
  String get importConfigConfirmBody =>
      'Les réglages et les entrées absentes de la bibliothèque seront ajoutés. Tes entrées actuelles ne sont pas supprimées.';

  @override
  String importConfigDone(int count) {
    return 'Configuration importée : $count entrée(s).';
  }

  @override
  String get importConfigFailed => 'Import de la configuration impossible.';

  @override
  String get featureGamepadNavTitle => 'Navigation au gamepad';

  @override
  String get featureGamepadNavHint =>
      'Croix directionnelle ou stick pour te déplacer, A pour valider, B pour revenir en arrière.';

  @override
  String get dxvkSection => 'DXVK et VKD3D';

  @override
  String get dxvkHint =>
      'DXVK améliore les jeux Direct3D 9, 10 et 11. VKD3D améliore les jeux Direct3D 12. Ils sont copiés dans le préfixe Wine de ce jeu.';

  @override
  String get dxvkName => 'DXVK';

  @override
  String get vkd3dName => 'VKD3D';

  @override
  String dxvkInstalled(String version) {
    return 'Installé : $version';
  }

  @override
  String get dxvkNotInstalled => 'Non installé';

  @override
  String get dxvkInstall => 'Installer';

  @override
  String get dxvkUpdate => 'Mettre à jour';

  @override
  String get dxvkRemove => 'Désinstaller';

  @override
  String get dxvkWorking => 'Installation en cours…';

  @override
  String get dxvkFailed =>
      'Échec de l\'installation. Vérifie la connexion internet et le préfixe Wine.';

  @override
  String get dxvkRemoved => 'DXVK et VKD3D retirés du préfixe.';

  @override
  String get dxvkNoPrefix => 'Préfixe Wine introuvable pour ce jeu.';

  @override
  String get gameUpdatesInstallButton => 'Installer les mises à jour';

  @override
  String get gameUpdatesNoneFound => 'Aucune mise à jour en attente.';

  @override
  String get gameUpdatesAll => 'Tout mettre à jour';

  @override
  String gameUpdateDone(String name) {
    return '$name est à jour.';
  }

  @override
  String gameUpdateFailed(String name) {
    return 'Échec de la mise à jour de $name.';
  }

  @override
  String gameUpdateNotSupported(String name) {
    return 'Mise à jour automatique impossible pour $name.';
  }

  @override
  String get gameUpdateSteam =>
      'Steam installe la mise à jour au prochain lancement.';

  @override
  String gameUpdateWorking(String name) {
    return 'Mise à jour de $name…';
  }

  @override
  String get settingsSectionEmulators => 'Émulateurs';

  @override
  String get emulatorsHint =>
      'Yalın détecte les émulateurs installés. Ajoute un dossier de jeux pour créer les entrées de la bibliothèque.';

  @override
  String get emulatorsDetected => 'Émulateurs détectés';

  @override
  String get emulatorsNone => 'Aucun émulateur détecté.';

  @override
  String get emulatorsAddFolder => 'Ajouter un dossier de jeux';

  @override
  String emulatorsScanDone(int count) {
    return '$count jeu(x) ajouté(s).';
  }

  @override
  String get emulatorsScanNone => 'Aucun jeu compatible trouvé.';

  @override
  String get emulatorNotInstalledTitle => 'Émulateur non installé';

  @override
  String emulatorNotInstalledBody(String ext) {
    return 'Installe un émulateur pour les fichiers .$ext avec le gestionnaire de paquets de ta distribution, puis réessaie.';
  }

  @override
  String get originEmulator => 'Émulateur';

  @override
  String get diagnosticsButton => 'Vérifier les prérequis';

  @override
  String get diagnosticsTitle => 'Diagnostic des prérequis';

  @override
  String get diagnosticsHint =>
      'Vérifie les outils utiles à Yalın et aux jeux.';

  @override
  String get diagnosticsOk => 'Prêt';

  @override
  String get diagnosticsMissing => 'Manquant';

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
  String get diagnosticsCheckGpu => 'Carte graphique';

  @override
  String get diagnosticsInstallHint =>
      'Installe-le avec le gestionnaire de paquets de ta distribution.';

  @override
  String get diagnosticsVulkanHint =>
      'Vulkan est nécessaire pour DXVK et VKD3D.';

  @override
  String get diagnosticsAllOk => 'Tous les prérequis principaux sont présents.';

  @override
  String get dxvkInvalidPrefix =>
      'Préfixe Wine invalide : user.reg est absent. Lance le jeu une première fois pour créer le préfixe.';

  @override
  String get dxvkZstdMissing =>
      'zstd est nécessaire pour installer VKD3D. Installe-le avec le gestionnaire de paquets de ta distribution.';

  @override
  String get uiSoundsTitle => 'Sons de l\'interface';

  @override
  String get uiSoundsHint =>
      'Sons courts et neutres pour les clics, la navigation, les bascules et les confirmations. Aucun son de jeu.';
}
