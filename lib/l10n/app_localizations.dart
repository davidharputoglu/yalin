import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_it.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_tr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    ...GlobalMaterialLocalizations.delegates,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('it'),
    Locale('pt'),
    Locale('tr')
  ];

  /// No description provided for @cancel.
  ///
  /// In fr, this message translates to:
  /// **'Annuler'**
  String get cancel;

  /// No description provided for @validate.
  ///
  /// In fr, this message translates to:
  /// **'Valider'**
  String get validate;

  /// No description provided for @close.
  ///
  /// In fr, this message translates to:
  /// **'Fermer'**
  String get close;

  /// No description provided for @save.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer'**
  String get save;

  /// No description provided for @install.
  ///
  /// In fr, this message translates to:
  /// **'Installer'**
  String get install;

  /// No description provided for @later.
  ///
  /// In fr, this message translates to:
  /// **'Plus tard'**
  String get later;

  /// No description provided for @update.
  ///
  /// In fr, this message translates to:
  /// **'Mettre à jour'**
  String get update;

  /// No description provided for @searchHint.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher une application ou une commande...'**
  String get searchHint;

  /// No description provided for @noResults.
  ///
  /// In fr, this message translates to:
  /// **'Aucun résultat'**
  String get noResults;

  /// No description provided for @settingsTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Paramètres (Ctrl+,)'**
  String get settingsTooltip;

  /// No description provided for @addAppTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter une application (Ctrl+O)'**
  String get addAppTooltip;

  /// No description provided for @noCategory.
  ///
  /// In fr, this message translates to:
  /// **'Sans catégorie'**
  String get noCategory;

  /// No description provided for @indexingError.
  ///
  /// In fr, this message translates to:
  /// **'Erreur d\'indexation : {error}'**
  String indexingError(String error);

  /// No description provided for @installedAppTitle.
  ///
  /// In fr, this message translates to:
  /// **'Application déjà installée'**
  String get installedAppTitle;

  /// No description provided for @searchPlaceholder.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher...'**
  String get searchPlaceholder;

  /// No description provided for @noAppFound.
  ///
  /// In fr, this message translates to:
  /// **'Aucune application trouvée'**
  String get noAppFound;

  /// No description provided for @lutrisGameTitle.
  ///
  /// In fr, this message translates to:
  /// **'Jeu via Lutris'**
  String get lutrisGameTitle;

  /// No description provided for @lutrisSearchHint.
  ///
  /// In fr, this message translates to:
  /// **'Nom du jeu (catalogue Lutris en ligne)...'**
  String get lutrisSearchHint;

  /// No description provided for @typeToSearchLutris.
  ///
  /// In fr, this message translates to:
  /// **'Tape au moins 2 lettres pour voir les jeux'**
  String get typeToSearchLutris;

  /// No description provided for @noLutrisGameFound.
  ///
  /// In fr, this message translates to:
  /// **'Aucun jeu trouvé'**
  String get noLutrisGameFound;

  /// No description provided for @categoryLabel.
  ///
  /// In fr, this message translates to:
  /// **'Catégorie'**
  String get categoryLabel;

  /// No description provided for @categoryGames.
  ///
  /// In fr, this message translates to:
  /// **'Jeux'**
  String get categoryGames;

  /// No description provided for @categoryUtility.
  ///
  /// In fr, this message translates to:
  /// **'Utilitaire'**
  String get categoryUtility;

  /// No description provided for @rawgSearching.
  ///
  /// In fr, this message translates to:
  /// **'Recherche du genre (RAWG)...'**
  String get rawgSearching;

  /// No description provided for @rawgSuggestedGenre.
  ///
  /// In fr, this message translates to:
  /// **'Genre suggéré (RAWG)'**
  String get rawgSuggestedGenre;

  /// No description provided for @rawgUnreachable.
  ///
  /// In fr, this message translates to:
  /// **'RAWG injoignable ou clé invalide.'**
  String get rawgUnreachable;

  /// No description provided for @checkMyKey.
  ///
  /// In fr, this message translates to:
  /// **'Vérifier ma clé'**
  String get checkMyKey;

  /// No description provided for @subcategoryLabel.
  ///
  /// In fr, this message translates to:
  /// **'Sous-catégorie (optionnel)'**
  String get subcategoryLabel;

  /// No description provided for @createDesktopEntryLabel.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter au menu applications (.desktop)'**
  String get createDesktopEntryLabel;

  /// No description provided for @createBundleLabel.
  ///
  /// In fr, this message translates to:
  /// **'Créer un bundle exportable (à partager)'**
  String get createBundleLabel;

  /// No description provided for @newYalinVersionTitle.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle version de Yalın'**
  String get newYalinVersionTitle;

  /// No description provided for @newYalinVersionBody.
  ///
  /// In fr, this message translates to:
  /// **'Yalın {version} est disponible (tu as {current}).\n\nTélécharger et installer maintenant dans un terminal ?'**
  String newYalinVersionBody(String version, String current);

  /// No description provided for @updatesAvailableTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mises à jour disponibles'**
  String get updatesAvailableTitle;

  /// No description provided for @updatesAvailableBody.
  ///
  /// In fr, this message translates to:
  /// **'Mise à jour disponible pour : {list}.\n\nLancer la mise à jour maintenant dans un terminal (ton mot de passe te sera demandé) ?'**
  String updatesAvailableBody(String list);

  /// No description provided for @yalinUpdateOpened.
  ///
  /// In fr, this message translates to:
  /// **'Terminal ouvert pour la mise à jour.'**
  String get yalinUpdateOpened;

  /// No description provided for @yalinUpdateNoPackageOrTerminal.
  ///
  /// In fr, this message translates to:
  /// **'Pas de paquet disponible pour ta distribution, ou aucun terminal graphique trouvé.'**
  String get yalinUpdateNoPackageOrTerminal;

  /// No description provided for @settingsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Paramètres'**
  String get settingsTitle;

  /// No description provided for @autoCategorizationSection.
  ///
  /// In fr, this message translates to:
  /// **'CATÉGORISATION AUTOMATIQUE'**
  String get autoCategorizationSection;

  /// No description provided for @rawgExplanation.
  ///
  /// In fr, this message translates to:
  /// **'Optionnel — permet à Yalın de suggérer catégorie/genre automatiquement via la base de données publique RAWG (jeux vidéo). Clé gratuite sur rawg.io/apidocs.\nYalın interroge RAWG sur internet uniquement quand tu ajoutes un jeu, jamais en arrière-plan.'**
  String get rawgExplanation;

  /// No description provided for @rawgApiKeyLabel.
  ///
  /// In fr, this message translates to:
  /// **'Clé API RAWG'**
  String get rawgApiKeyLabel;

  /// No description provided for @aboutSection.
  ///
  /// In fr, this message translates to:
  /// **'À PROPOS'**
  String get aboutSection;

  /// No description provided for @yalinVersionLabel.
  ///
  /// In fr, this message translates to:
  /// **'Yalın — version {version}'**
  String yalinVersionLabel(String version);

  /// No description provided for @aboutBody.
  ///
  /// In fr, this message translates to:
  /// **'Développé par HARPUTOGLU David Yilmaz, aidé par l\'IA.\nLicence GPLv3 — voir le fichier LICENSE.\nContact : kasparof57@gmail.com'**
  String get aboutBody;

  /// No description provided for @yalinUpToDate.
  ///
  /// In fr, this message translates to:
  /// **'Yalın est à jour ({version}).'**
  String yalinUpToDate(String version);

  /// No description provided for @checkForUpdatesButton.
  ///
  /// In fr, this message translates to:
  /// **'Vérifier les mises à jour'**
  String get checkForUpdatesButton;

  /// No description provided for @addToYalinTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter à Yalın'**
  String get addToYalinTitle;

  /// No description provided for @browseFileOption.
  ///
  /// In fr, this message translates to:
  /// **'Parcourir un fichier'**
  String get browseFileOption;

  /// No description provided for @browseFileSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'.swf, .exe, .appimage, .sh...'**
  String get browseFileSubtitle;

  /// No description provided for @installedAppOption.
  ///
  /// In fr, this message translates to:
  /// **'Application déjà installée'**
  String get installedAppOption;

  /// No description provided for @installedAppSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Choisir dans les apps détectées sur ce système'**
  String get installedAppSubtitle;

  /// No description provided for @scummvmGameOption.
  ///
  /// In fr, this message translates to:
  /// **'Jeu ScummVM'**
  String get scummvmGameOption;

  /// No description provided for @scummvmGameSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Dossier d\'un jeu point-and-click classique'**
  String get scummvmGameSubtitle;

  /// No description provided for @lutrisGameOption.
  ///
  /// In fr, this message translates to:
  /// **'Jeu via Lutris'**
  String get lutrisGameOption;

  /// No description provided for @lutrisGameSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Catalogue communautaire Lutris (installation déléguée à Lutris)'**
  String get lutrisGameSubtitle;

  /// No description provided for @alreadyAddedMessage.
  ///
  /// In fr, this message translates to:
  /// **'{name} est déjà dans ta bibliothèque.'**
  String alreadyAddedMessage(String name);

  /// No description provided for @addedSearchToLaunch.
  ///
  /// In fr, this message translates to:
  /// **'{name} ajouté — cherche-le pour le lancer.'**
  String addedSearchToLaunch(String name);

  /// No description provided for @categorizeQuestion.
  ///
  /// In fr, this message translates to:
  /// **'{name} — dans quelle catégorie ?'**
  String categorizeQuestion(String name);

  /// No description provided for @lutrisNotInstalledTitle.
  ///
  /// In fr, this message translates to:
  /// **'Lutris non installé'**
  String get lutrisNotInstalledTitle;

  /// No description provided for @lutrisNotInstalledBody.
  ///
  /// In fr, this message translates to:
  /// **'Lutris est nécessaire pour installer des jeux depuis son catalogue communautaire. C\'est Lutris lui-même qui gère l\'installation (moteur de scripts propre, non réimplémenté par Yalın).'**
  String get lutrisNotInstalledBody;

  /// No description provided for @classicInstallOption.
  ///
  /// In fr, this message translates to:
  /// **'Installation classique'**
  String get classicInstallOption;

  /// No description provided for @viaFlatpakOption.
  ///
  /// In fr, this message translates to:
  /// **'Via Flatpak'**
  String get viaFlatpakOption;

  /// No description provided for @lutrisTerminalOpened.
  ///
  /// In fr, this message translates to:
  /// **'Terminal ouvert. Une fois Lutris installé, relance l\'ajout d\'un jeu Lutris.'**
  String get lutrisTerminalOpened;

  /// No description provided for @noTerminalFound.
  ///
  /// In fr, this message translates to:
  /// **'Aucun terminal graphique trouvé sur ce système.'**
  String get noTerminalFound;

  /// No description provided for @scummvmNotInstalledTitle.
  ///
  /// In fr, this message translates to:
  /// **'ScummVM non installé'**
  String get scummvmNotInstalledTitle;

  /// No description provided for @scummvmNotInstalledBody.
  ///
  /// In fr, this message translates to:
  /// **'ScummVM est nécessaire pour lancer ce type de jeu. L\'installer maintenant (dépôts Fedora officiels, dans un terminal où tu verras chaque commande) ?'**
  String get scummvmNotInstalledBody;

  /// No description provided for @scummvmCategorizeTitle.
  ///
  /// In fr, this message translates to:
  /// **'Jeu ScummVM — dans quelle catégorie ?'**
  String get scummvmCategorizeTitle;

  /// No description provided for @scummvmTerminalOpened.
  ///
  /// In fr, this message translates to:
  /// **'Terminal ouvert. Une fois l\'installation terminée, relance l\'ajout du jeu ScummVM.'**
  String get scummvmTerminalOpened;

  /// No description provided for @windowsFilesystemBlocked.
  ///
  /// In fr, this message translates to:
  /// **'Ce fichier est sur un disque au format Windows (NTFS/exFAT/FAT). Les permissions Linux (exécution, préfixes Wine) n\'y fonctionnent pas correctement.\n\nYalın ne peut pas gérer ce fichier tant qu\'il est sur ce disque — déplace-le vers une partition en ext4 ou btrfs, ou reformate ce disque en système de fichiers Linux.'**
  String get windowsFilesystemBlocked;

  /// No description provided for @windowsFilesystemBlockedFolder.
  ///
  /// In fr, this message translates to:
  /// **'Ce dossier est sur un disque au format Windows (NTFS/exFAT/FAT). Déplace-le vers une partition ext4 ou btrfs.'**
  String get windowsFilesystemBlockedFolder;

  /// No description provided for @unsupportedFileType.
  ///
  /// In fr, this message translates to:
  /// **'Type de fichier non pris en charge pour l\'instant (.{ext}).'**
  String unsupportedFileType(String ext);

  /// No description provided for @ruffleNotInstalledMessage.
  ///
  /// In fr, this message translates to:
  /// **'Ruffle n\'est pas installé (ou pas dans le PATH). Installe-le depuis https://ruffle.rs puis réessaie.'**
  String get ruffleNotInstalledMessage;

  /// No description provided for @ruffleDownloading.
  ///
  /// In fr, this message translates to:
  /// **'Ruffle n\'est pas encore installé — téléchargement en cours (peut prendre un instant selon ta connexion)...'**
  String get ruffleDownloading;

  /// No description provided for @ruffleInstallFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible d\'installer Ruffle automatiquement (pas de réseau ?). Installe-le manuellement depuis https://ruffle.rs puis réessaie.'**
  String get ruffleInstallFailed;

  /// No description provided for @swfDetected.
  ///
  /// In fr, this message translates to:
  /// **'Fichier Flash (.swf) détecté. Choisis sa catégorie et ses réglages Ruffle.'**
  String get swfDetected;

  /// No description provided for @appimageDetected.
  ///
  /// In fr, this message translates to:
  /// **'AppImage détectée — rendre exécutable et lancer ?'**
  String get appimageDetected;

  /// No description provided for @shDetected.
  ///
  /// In fr, this message translates to:
  /// **'Script (.sh) détecté. Choisis sa catégorie et comment le lancer.'**
  String get shDetected;

  /// No description provided for @exeDetected.
  ///
  /// In fr, this message translates to:
  /// **'Fichier Windows (.exe) détecté — ouvrir avec {handler} ?'**
  String exeDetected(String handler);

  /// No description provided for @handlerWine.
  ///
  /// In fr, this message translates to:
  /// **'Wine'**
  String get handlerWine;

  /// No description provided for @handlerCrossOver.
  ///
  /// In fr, this message translates to:
  /// **'CrossOver'**
  String get handlerCrossOver;

  /// No description provided for @handlerWineZGUI.
  ///
  /// In fr, this message translates to:
  /// **'WineZGUI'**
  String get handlerWineZGUI;

  /// No description provided for @directLaunch.
  ///
  /// In fr, this message translates to:
  /// **'Lancement direct'**
  String get directLaunch;

  /// No description provided for @alreadyInstalledOnSystem.
  ///
  /// In fr, this message translates to:
  /// **'Déjà installé sur ce système'**
  String get alreadyInstalledOnSystem;

  /// No description provided for @dedicatedPrefixGui.
  ///
  /// In fr, this message translates to:
  /// **'Préfixe dédié + interface graphique'**
  String get dedicatedPrefixGui;

  /// No description provided for @whichToolTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ouvrir avec quel outil ?'**
  String get whichToolTitle;

  /// No description provided for @wineHqNotYetAvailableTitle.
  ///
  /// In fr, this message translates to:
  /// **'Dépôt WineHQ pas encore disponible'**
  String get wineHqNotYetAvailableTitle;

  /// No description provided for @wineHqFallbackBody.
  ///
  /// In fr, this message translates to:
  /// **'WineHQ n\'a pas encore de dépôt pour ta version exacte.\n\nVersions disponibles chez WineHQ : {versions}\n\nUtiliser \"{target}\" à la place (peut fonctionner mais non garanti) ? Sinon annule et réessaie quand WineHQ aura publié la tienne.'**
  String wineHqFallbackBody(String versions, String target);

  /// No description provided for @cancelIWait.
  ///
  /// In fr, this message translates to:
  /// **'Annuler, j\'attends'**
  String get cancelIWait;

  /// No description provided for @useAnywayButton.
  ///
  /// In fr, this message translates to:
  /// **'Utiliser {target} quand même'**
  String useAnywayButton(String target);

  /// No description provided for @warningTitle.
  ///
  /// In fr, this message translates to:
  /// **'Avertissement'**
  String get warningTitle;

  /// No description provided for @wineRiskBody.
  ///
  /// In fr, this message translates to:
  /// **'L\'installation de WineHQ ajoute un dépôt tiers à votre système et installe des paquets qui ne sont pas fournis par Fedora. Dans de rares cas, cela peut entraîner des conflits de paquets ou de l\'instabilité.\n\nYalın exécute les commandes dans un terminal visible, sous ton propre mot de passe — mais cette installation se fait À TES RISQUES ET PÉRILS. Ni Yalın ni son auteur ne sont responsables d\'éventuels problèmes causés par WineHQ lui-même.'**
  String get wineRiskBody;

  /// No description provided for @understoodContinue.
  ///
  /// In fr, this message translates to:
  /// **'J\'ai compris, continuer'**
  String get understoodContinue;

  /// No description provided for @wineNotDetectedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Wine non détecté'**
  String get wineNotDetectedTitle;

  /// No description provided for @stableRecommended.
  ///
  /// In fr, this message translates to:
  /// **'Stable (recommandé)'**
  String get stableRecommended;

  /// No description provided for @nativePackageSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Paquet natif de ta distribution'**
  String get nativePackageSubtitle;

  /// No description provided for @stagingOption.
  ///
  /// In fr, this message translates to:
  /// **'Staging'**
  String get stagingOption;

  /// No description provided for @stagingSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Dépôt WineHQ, patchs supplémentaires'**
  String get stagingSubtitle;

  /// No description provided for @develOption.
  ///
  /// In fr, this message translates to:
  /// **'Devel'**
  String get develOption;

  /// No description provided for @develSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Dépôt WineHQ, version en développement'**
  String get develSubtitle;

  /// No description provided for @winezguiSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Wine + interface graphique, préfixe dédié par jeu'**
  String get winezguiSubtitle;

  /// No description provided for @wineInstallOpened.
  ///
  /// In fr, this message translates to:
  /// **'Terminal ouvert pour l\'installation. Une fois terminée, relance ce fichier .exe pour le lancer avec Wine.'**
  String get wineInstallOpened;

  /// No description provided for @wineNoRepoNetworkError.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de joindre le serveur WineHQ pour vérifier les versions disponibles (pas de réseau ?). Réessaie plus tard.'**
  String get wineNoRepoNetworkError;

  /// No description provided for @installWineZguiTitle.
  ///
  /// In fr, this message translates to:
  /// **'Installer WineZGUI'**
  String get installWineZguiTitle;

  /// No description provided for @classicInstallRecommended.
  ///
  /// In fr, this message translates to:
  /// **'Installation classique (recommandé)'**
  String get classicInstallRecommended;

  /// No description provided for @fromGithubSources.
  ///
  /// In fr, this message translates to:
  /// **'Depuis les sources GitHub — pas de Flatpak'**
  String get fromGithubSources;

  /// No description provided for @flatpakVersionOption.
  ///
  /// In fr, this message translates to:
  /// **'Version Flatpak'**
  String get flatpakVersionOption;

  /// No description provided for @viaFlathub.
  ///
  /// In fr, this message translates to:
  /// **'Via Flathub — runtime partagé avec d\'autres apps Flatpak'**
  String get viaFlathub;

  /// No description provided for @bothOption.
  ///
  /// In fr, this message translates to:
  /// **'Les deux'**
  String get bothOption;

  /// No description provided for @bothSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Installe les deux versions en parallèle'**
  String get bothSubtitle;

  /// No description provided for @wineZguiInstallOpened.
  ///
  /// In fr, this message translates to:
  /// **'Terminal ouvert pour l\'installation. Une fois terminée, relance ce fichier .exe.'**
  String get wineZguiInstallOpened;

  /// No description provided for @afterLaunchSection.
  ///
  /// In fr, this message translates to:
  /// **'APRÈS LE LANCEMENT D\'UNE APPLICATION'**
  String get afterLaunchSection;

  /// No description provided for @afterLaunchStay.
  ///
  /// In fr, this message translates to:
  /// **'Rester ouvert'**
  String get afterLaunchStay;

  /// No description provided for @afterLaunchHide.
  ///
  /// In fr, this message translates to:
  /// **'Masquer la fenêtre'**
  String get afterLaunchHide;

  /// No description provided for @afterLaunchQuit.
  ///
  /// In fr, this message translates to:
  /// **'Quitter Yalın'**
  String get afterLaunchQuit;

  /// No description provided for @afterLaunchHint.
  ///
  /// In fr, this message translates to:
  /// **'« Masquer » garde Yalın actif en arrière-plan : relance-le (menu ou raccourci) pour réafficher la fenêtre. Échap quitte Yalın, sauf en mode « Masquer ».'**
  String get afterLaunchHint;

  /// No description provided for @dosboxNotInstalledTitle.
  ///
  /// In fr, this message translates to:
  /// **'DOSBox non installé'**
  String get dosboxNotInstalledTitle;

  /// No description provided for @dosboxNotInstalledBody.
  ///
  /// In fr, this message translates to:
  /// **'DOSBox est nécessaire pour lancer les jeux MS-DOS. L\'installer maintenant (dans un terminal où tu verras chaque commande) ?'**
  String get dosboxNotInstalledBody;

  /// No description provided for @dosboxTerminalOpened.
  ///
  /// In fr, this message translates to:
  /// **'Terminal ouvert. Une fois DOSBox installé, relance l\'ajout du jeu.'**
  String get dosboxTerminalOpened;

  /// No description provided for @dosDetected.
  ///
  /// In fr, this message translates to:
  /// **'Jeu MS-DOS détecté — le lancer avec DOSBox ?'**
  String get dosDetected;

  /// No description provided for @dosSpeedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Vitesse du jeu'**
  String get dosSpeedTitle;

  /// No description provided for @dosSpeedAuto.
  ///
  /// In fr, this message translates to:
  /// **'Automatique'**
  String get dosSpeedAuto;

  /// No description provided for @dosSpeedSlow.
  ///
  /// In fr, this message translates to:
  /// **'Lent (≈ 286)'**
  String get dosSpeedSlow;

  /// No description provided for @dosSpeedNormal.
  ///
  /// In fr, this message translates to:
  /// **'Normal (≈ 386)'**
  String get dosSpeedNormal;

  /// No description provided for @dosSpeedFast.
  ///
  /// In fr, this message translates to:
  /// **'Rapide (≈ 486)'**
  String get dosSpeedFast;

  /// No description provided for @dosSpeedMax.
  ///
  /// In fr, this message translates to:
  /// **'Maximum'**
  String get dosSpeedMax;

  /// No description provided for @dosSpeedHint.
  ///
  /// In fr, this message translates to:
  /// **'En jeu : Ctrl+F11 ralentit, Ctrl+F12 accélère.'**
  String get dosSpeedHint;

  /// No description provided for @editEntryTitle.
  ///
  /// In fr, this message translates to:
  /// **'Modifier {name}'**
  String editEntryTitle(String name);

  /// No description provided for @editEntryTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Modifier (F2)'**
  String get editEntryTooltip;

  /// No description provided for @bannerSection.
  ///
  /// In fr, this message translates to:
  /// **'IMAGE / BANNIÈRE'**
  String get bannerSection;

  /// No description provided for @bannerNone.
  ///
  /// In fr, this message translates to:
  /// **'Aucune image'**
  String get bannerNone;

  /// No description provided for @bannerChange.
  ///
  /// In fr, this message translates to:
  /// **'Choisir une image…'**
  String get bannerChange;

  /// No description provided for @bannerAuto.
  ///
  /// In fr, this message translates to:
  /// **'Automatique (Steam)'**
  String get bannerAuto;

  /// No description provided for @bannerRemove.
  ///
  /// In fr, this message translates to:
  /// **'Retirer l\'image'**
  String get bannerRemove;

  /// No description provided for @bannerAutoNeedsKey.
  ///
  /// In fr, this message translates to:
  /// **'Ajoute d\'abord ta clé RAWG dans Paramètres.'**
  String get bannerAutoNeedsKey;

  /// No description provided for @bannerAutoNotFound.
  ///
  /// In fr, this message translates to:
  /// **'Aucune image trouvée pour ce nom.'**
  String get bannerAutoNotFound;

  /// No description provided for @speedSection.
  ///
  /// In fr, this message translates to:
  /// **'VITESSE (DOSBOX)'**
  String get speedSection;

  /// No description provided for @rawgCredit.
  ///
  /// In fr, this message translates to:
  /// **'Données et images : RAWG'**
  String get rawgCredit;

  /// No description provided for @isolateDataLabel.
  ///
  /// In fr, this message translates to:
  /// **'Garder les données dans le dossier de l\'application (pas sur le disque principal)'**
  String get isolateDataLabel;

  /// No description provided for @wineRunnersSection.
  ///
  /// In fr, this message translates to:
  /// **'VERSIONS DE WINE'**
  String get wineRunnersSection;

  /// No description provided for @wineRunnersManage.
  ///
  /// In fr, this message translates to:
  /// **'Gérer les versions de Wine…'**
  String get wineRunnersManage;

  /// No description provided for @wineRunnersTitle.
  ///
  /// In fr, this message translates to:
  /// **'Versions de Wine'**
  String get wineRunnersTitle;

  /// No description provided for @wineRunnersHint.
  ///
  /// In fr, this message translates to:
  /// **'Versions privées de Wine, installées sans droits root dans ~/.local/share/yalin/wine (plusieurs centaines de Mo chacune). Tu choisis laquelle utiliser pour chaque application.'**
  String get wineRunnersHint;

  /// No description provided for @wineRunnersInstalled.
  ///
  /// In fr, this message translates to:
  /// **'INSTALLÉES'**
  String get wineRunnersInstalled;

  /// No description provided for @wineRunnersAvailable.
  ///
  /// In fr, this message translates to:
  /// **'DISPONIBLES EN LIGNE'**
  String get wineRunnersAvailable;

  /// No description provided for @wineRunnersNoneInstalled.
  ///
  /// In fr, this message translates to:
  /// **'Aucune version privée installée.'**
  String get wineRunnersNoneInstalled;

  /// No description provided for @wineRunnersFetching.
  ///
  /// In fr, this message translates to:
  /// **'Recherche des versions disponibles...'**
  String get wineRunnersFetching;

  /// No description provided for @wineRunnersFetchFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de récupérer la liste (pas de réseau, ou limite GitHub atteinte). Réessaie plus tard.'**
  String get wineRunnersFetchFailed;

  /// No description provided for @wineRunnersInstalledBadge.
  ///
  /// In fr, this message translates to:
  /// **'Installée'**
  String get wineRunnersInstalledBadge;

  /// No description provided for @wineRunnersDownloading.
  ///
  /// In fr, this message translates to:
  /// **'Téléchargement… {percent} %'**
  String wineRunnersDownloading(int percent);

  /// No description provided for @wineRunnersVerifying.
  ///
  /// In fr, this message translates to:
  /// **'Vérification…'**
  String get wineRunnersVerifying;

  /// No description provided for @wineRunnersExtracting.
  ///
  /// In fr, this message translates to:
  /// **'Extraction…'**
  String get wineRunnersExtracting;

  /// No description provided for @wineRunnersInstallFailed.
  ///
  /// In fr, this message translates to:
  /// **'Échec de l\'installation de {name}.'**
  String wineRunnersInstallFailed(String name);

  /// No description provided for @wineRunnersDeleteTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer cette version'**
  String get wineRunnersDeleteTooltip;

  /// No description provided for @wineRunnersSystem.
  ///
  /// In fr, this message translates to:
  /// **'Wine du système'**
  String get wineRunnersSystem;

  /// No description provided for @wineRunnerChoiceSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Version privée de Yalın'**
  String get wineRunnerChoiceSubtitle;

  /// No description provided for @wineVersionSection.
  ///
  /// In fr, this message translates to:
  /// **'VERSION DE WINE'**
  String get wineVersionSection;

  /// No description provided for @makeExecOption.
  ///
  /// In fr, this message translates to:
  /// **'Rendre exécutables les fichiers d\'un dossier'**
  String get makeExecOption;

  /// No description provided for @makeExecSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Binaires et scripts d\'un jeu Linux décompressé'**
  String get makeExecSubtitle;

  /// No description provided for @makeExecNone.
  ///
  /// In fr, this message translates to:
  /// **'Aucun fichier à rendre exécutable dans ce dossier.'**
  String get makeExecNone;

  /// No description provided for @makeExecConfirmTitle.
  ///
  /// In fr, this message translates to:
  /// **'Rendre exécutables ?'**
  String get makeExecConfirmTitle;

  /// No description provided for @makeExecConfirmBody.
  ///
  /// In fr, this message translates to:
  /// **'{count} fichier(s) seront rendus exécutables (binaires et scripts) :\n\n{list}'**
  String makeExecConfirmBody(int count, String list);

  /// No description provided for @makeExecApply.
  ///
  /// In fr, this message translates to:
  /// **'Rendre exécutables'**
  String get makeExecApply;

  /// No description provided for @makeExecDone.
  ///
  /// In fr, this message translates to:
  /// **'{count} fichier(s) rendus exécutables.'**
  String makeExecDone(int count);

  /// No description provided for @pickFileTitle.
  ///
  /// In fr, this message translates to:
  /// **'Choisir un fichier'**
  String get pickFileTitle;

  /// No description provided for @pickFileAccept.
  ///
  /// In fr, this message translates to:
  /// **'Ouvrir'**
  String get pickFileAccept;

  /// No description provided for @pickFolderTitle.
  ///
  /// In fr, this message translates to:
  /// **'Choisir un dossier'**
  String get pickFolderTitle;

  /// No description provided for @pickFolderAccept.
  ///
  /// In fr, this message translates to:
  /// **'Choisir'**
  String get pickFolderAccept;

  /// No description provided for @windowMinimize.
  ///
  /// In fr, this message translates to:
  /// **'Réduire'**
  String get windowMinimize;

  /// No description provided for @windowMaximize.
  ///
  /// In fr, this message translates to:
  /// **'Agrandir / restaurer'**
  String get windowMaximize;

  /// No description provided for @launchingApp.
  ///
  /// In fr, this message translates to:
  /// **'Lancement de {name}…'**
  String launchingApp(String name);

  /// No description provided for @settingsSectionGeneral.
  ///
  /// In fr, this message translates to:
  /// **'Général'**
  String get settingsSectionGeneral;

  /// No description provided for @settingsSectionWindow.
  ///
  /// In fr, this message translates to:
  /// **'Fenêtre'**
  String get settingsSectionWindow;

  /// No description provided for @settingsSectionLibrary.
  ///
  /// In fr, this message translates to:
  /// **'Bibliothèque'**
  String get settingsSectionLibrary;

  /// No description provided for @settingsSectionWine.
  ///
  /// In fr, this message translates to:
  /// **'Wine'**
  String get settingsSectionWine;

  /// No description provided for @settingsSectionOnline.
  ///
  /// In fr, this message translates to:
  /// **'Catégorisation en ligne'**
  String get settingsSectionOnline;

  /// No description provided for @settingsSectionUpdates.
  ///
  /// In fr, this message translates to:
  /// **'Mises à jour'**
  String get settingsSectionUpdates;

  /// No description provided for @settingsSectionAbout.
  ///
  /// In fr, this message translates to:
  /// **'À propos'**
  String get settingsSectionAbout;

  /// No description provided for @languageLabel.
  ///
  /// In fr, this message translates to:
  /// **'Langue'**
  String get languageLabel;

  /// No description provided for @languageSystem.
  ///
  /// In fr, this message translates to:
  /// **'Langue du système'**
  String get languageSystem;

  /// No description provided for @windowStyleLabel.
  ///
  /// In fr, this message translates to:
  /// **'Style de fenêtre'**
  String get windowStyleLabel;

  /// No description provided for @windowStyleNormal.
  ///
  /// In fr, this message translates to:
  /// **'Fenêtre normale (barre de titre)'**
  String get windowStyleNormal;

  /// No description provided for @windowStyleFrameless.
  ///
  /// In fr, this message translates to:
  /// **'Sans bordure (style lanceur)'**
  String get windowStyleFrameless;

  /// No description provided for @windowStyleHint.
  ///
  /// In fr, this message translates to:
  /// **'La fenêtre normale se réduit, s\'agrandit, se ferme et se redimensionne comme n\'importe quelle application. Le mode sans bordure affiche ses propres boutons en haut à droite ; redimensionne-le en tirant sur ses bords.'**
  String get windowStyleHint;

  /// No description provided for @libraryManageButton.
  ///
  /// In fr, this message translates to:
  /// **'Gérer ma bibliothèque…'**
  String get libraryManageButton;

  /// No description provided for @libraryHint.
  ///
  /// In fr, this message translates to:
  /// **'Renomme, change de catégorie, modifie la commande de lancement ou supprime des applications et des jeux.'**
  String get libraryHint;

  /// No description provided for @openDataFolder.
  ///
  /// In fr, this message translates to:
  /// **'Ouvrir le dossier de données de Yalın'**
  String get openDataFolder;

  /// No description provided for @autoBannerToggle.
  ///
  /// In fr, this message translates to:
  /// **'Récupérer automatiquement les bannières'**
  String get autoBannerToggle;

  /// No description provided for @rawgKeySaved.
  ///
  /// In fr, this message translates to:
  /// **'Clé enregistrée.'**
  String get rawgKeySaved;

  /// No description provided for @checkUpdatesOnStart.
  ///
  /// In fr, this message translates to:
  /// **'Vérifier les mises à jour au démarrage'**
  String get checkUpdatesOnStart;

  /// No description provided for @libraryTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ma bibliothèque'**
  String get libraryTitle;

  /// No description provided for @librarySearchHint.
  ///
  /// In fr, this message translates to:
  /// **'Filtrer par nom ou catégorie...'**
  String get librarySearchHint;

  /// No description provided for @libraryEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Ta bibliothèque est vide. Ajoute des applications avec « + ».'**
  String get libraryEmpty;

  /// No description provided for @libraryCount.
  ///
  /// In fr, this message translates to:
  /// **'{count} élément(s)'**
  String libraryCount(int count);

  /// No description provided for @selectAll.
  ///
  /// In fr, this message translates to:
  /// **'Tout sélectionner'**
  String get selectAll;

  /// No description provided for @selectedCount.
  ///
  /// In fr, this message translates to:
  /// **'{count} sélectionné(s)'**
  String selectedCount(int count);

  /// No description provided for @bulkCategoryButton.
  ///
  /// In fr, this message translates to:
  /// **'Changer la catégorie…'**
  String get bulkCategoryButton;

  /// No description provided for @bulkCategoryTitle.
  ///
  /// In fr, this message translates to:
  /// **'Changer la catégorie de {count} élément(s)'**
  String bulkCategoryTitle(int count);

  /// No description provided for @deleteButton.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer'**
  String get deleteButton;

  /// No description provided for @deleteEntriesTitle.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer de la bibliothèque ?'**
  String get deleteEntriesTitle;

  /// No description provided for @deleteEntriesBody.
  ///
  /// In fr, this message translates to:
  /// **'{count} élément(s) seront retirés de Yalın. Les fichiers eux-mêmes ne sont pas supprimés.'**
  String deleteEntriesBody(int count);

  /// No description provided for @deleteOneBody.
  ///
  /// In fr, this message translates to:
  /// **'{name} sera retiré de Yalın. Les fichiers eux-mêmes ne sont pas supprimés.'**
  String deleteOneBody(String name);

  /// No description provided for @editNameLabel.
  ///
  /// In fr, this message translates to:
  /// **'Nom'**
  String get editNameLabel;

  /// No description provided for @editCommandLabel.
  ///
  /// In fr, this message translates to:
  /// **'Commande de lancement'**
  String get editCommandLabel;

  /// No description provided for @editCommandHint.
  ///
  /// In fr, this message translates to:
  /// **'Avancé : ne la modifie que si tu sais ce que tu fais.'**
  String get editCommandHint;

  /// No description provided for @openFolderButton.
  ///
  /// In fr, this message translates to:
  /// **'Ouvrir le dossier'**
  String get openFolderButton;

  /// No description provided for @editMenuItem.
  ///
  /// In fr, this message translates to:
  /// **'Modifier…'**
  String get editMenuItem;

  /// No description provided for @settingsSectionDos.
  ///
  /// In fr, this message translates to:
  /// **'DOS et QBasic'**
  String get settingsSectionDos;

  /// No description provided for @qbasicDetected.
  ///
  /// In fr, this message translates to:
  /// **'Programme QBasic (.bas) détecté — le lancer avec DOSBox ?'**
  String get qbasicDetected;

  /// No description provided for @qbasicNeedExeTitle.
  ///
  /// In fr, this message translates to:
  /// **'QBASIC.EXE requis'**
  String get qbasicNeedExeTitle;

  /// No description provided for @qbasicNeedExeBody.
  ///
  /// In fr, this message translates to:
  /// **'Pour lancer un programme QBasic, Yalın a besoin de ton exemplaire de QBASIC.EXE (fourni avec MS-DOS 5/6.22 et Windows 95/98). Il sera copié dans le dossier de données de Yalın, une seule fois.'**
  String get qbasicNeedExeBody;

  /// No description provided for @qbasicPickExe.
  ///
  /// In fr, this message translates to:
  /// **'Choisir QBASIC.EXE…'**
  String get qbasicPickExe;

  /// No description provided for @qbasicBadFile.
  ///
  /// In fr, this message translates to:
  /// **'Ce fichier n\'est pas QBASIC.EXE (ni QB.EXE).'**
  String get qbasicBadFile;

  /// No description provided for @qbasicShortName.
  ///
  /// In fr, this message translates to:
  /// **'Le nom « {name} » ne convient pas à DOS (8 caractères maximum avant l\'extension, sans espaces). Renomme le fichier (par exemple GORILLAS.BAS) puis réessaie.'**
  String qbasicShortName(String name);

  /// No description provided for @qbasicPathLabel.
  ///
  /// In fr, this message translates to:
  /// **'QBASIC.EXE utilisé'**
  String get qbasicPathLabel;

  /// No description provided for @qbasicNotSet.
  ///
  /// In fr, this message translates to:
  /// **'Non défini'**
  String get qbasicNotSet;

  /// No description provided for @qbasicRemove.
  ///
  /// In fr, this message translates to:
  /// **'Retirer'**
  String get qbasicRemove;

  /// No description provided for @qbasicHint.
  ///
  /// In fr, this message translates to:
  /// **'QBasic est l\'ancien langage de programmation de Microsoft pour MS-DOS. Pour lancer un jeu QBasic (fichier .bas), Yalın a besoin du programme QBASIC.EXE, que Microsoft ne permet pas de distribuer. Si tu en as un exemplaire (MS-DOS 5/6.22, Windows 95/98…), clique sur « Choisir QBASIC.EXE… » : Yalın le copie chez lui et s\'en servira pour tous tes jeux .bas. À la fin d\'un programme, QBasic revient à son éditeur : ferme alors la fenêtre DOSBox. Tu ne joues pas à des jeux QBasic ? Tu peux ignorer cette page.'**
  String get qbasicHint;

  /// No description provided for @installerMenuOption.
  ///
  /// In fr, this message translates to:
  /// **'Installer un programme Windows'**
  String get installerMenuOption;

  /// No description provided for @installerMenuSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Fichiers d\'installation .exe ou .msi (via Wine)'**
  String get installerMenuSubtitle;

  /// No description provided for @installerLooksTitle.
  ///
  /// In fr, this message translates to:
  /// **'Programme d\'installation ?'**
  String get installerLooksTitle;

  /// No description provided for @installerLooksBody.
  ///
  /// In fr, this message translates to:
  /// **'« {name} » ressemble à un programme d\'installation. Veux-tu l\'installer (Yalın retrouvera ensuite le programme installé pour l\'ajouter à ta bibliothèque) ou le lancer tel quel ?'**
  String installerLooksBody(String name);

  /// No description provided for @installerRunAsIs.
  ///
  /// In fr, this message translates to:
  /// **'Lancer tel quel'**
  String get installerRunAsIs;

  /// No description provided for @wineRequiredTitle.
  ///
  /// In fr, this message translates to:
  /// **'Wine requis'**
  String get wineRequiredTitle;

  /// No description provided for @wineRequiredBody.
  ///
  /// In fr, this message translates to:
  /// **'Wine est nécessaire pour installer des programmes Windows. Télécharge une version de Wine sans droits root (« Gérer les versions de Wine »), ou installe Wine avec le gestionnaire de paquets de ta distribution.'**
  String get wineRequiredBody;

  /// No description provided for @installerPrefixTitle.
  ///
  /// In fr, this message translates to:
  /// **'Où installer le programme ?'**
  String get installerPrefixTitle;

  /// No description provided for @installerPrefixBody.
  ///
  /// In fr, this message translates to:
  /// **'Yalın crée un environnement Wine dédié à ce programme (plusieurs centaines de Mo). Tu peux le placer sur un autre disque pour ne pas alourdir le disque principal.'**
  String get installerPrefixBody;

  /// No description provided for @installerPrefixDefault.
  ///
  /// In fr, this message translates to:
  /// **'Dossier par défaut de Yalın'**
  String get installerPrefixDefault;

  /// No description provided for @installerPrefixChoose.
  ///
  /// In fr, this message translates to:
  /// **'Choisir un autre dossier…'**
  String get installerPrefixChoose;

  /// No description provided for @installerWaitTitle.
  ///
  /// In fr, this message translates to:
  /// **'Installation en cours…'**
  String get installerWaitTitle;

  /// No description provided for @installerWaitBody.
  ///
  /// In fr, this message translates to:
  /// **'Termine l\'installation dans la fenêtre qui vient de s\'ouvrir. Yalın continue ensuite tout seul. (Le premier lancement peut prendre un moment : Wine prépare son environnement.)'**
  String get installerWaitBody;

  /// No description provided for @installerStopWaiting.
  ///
  /// In fr, this message translates to:
  /// **'Ne plus attendre'**
  String get installerStopWaiting;

  /// No description provided for @installerFoundTitle.
  ///
  /// In fr, this message translates to:
  /// **'Programmes installés'**
  String get installerFoundTitle;

  /// No description provided for @installerFoundBody.
  ///
  /// In fr, this message translates to:
  /// **'Choisis les programmes à ajouter à ta bibliothèque :'**
  String get installerFoundBody;

  /// No description provided for @installerNothingFound.
  ///
  /// In fr, this message translates to:
  /// **'Aucun nouveau programme détecté dans l\'environnement Wine :\n{path}\n\nSi l\'installation a réussi, ajoute son .exe avec « Parcourir un fichier ».'**
  String installerNothingFound(String path);

  /// No description provided for @installerAddSelected.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter'**
  String get installerAddSelected;

  /// No description provided for @installerAdded.
  ///
  /// In fr, this message translates to:
  /// **'{count} programme(s) ajouté(s).'**
  String installerAdded(int count);

  /// No description provided for @optShellSection.
  ///
  /// In fr, this message translates to:
  /// **'LANCEMENT DU SCRIPT'**
  String get optShellSection;

  /// No description provided for @optTerminalShow.
  ///
  /// In fr, this message translates to:
  /// **'Afficher un terminal'**
  String get optTerminalShow;

  /// No description provided for @optTerminalInDir.
  ///
  /// In fr, this message translates to:
  /// **'Ouvrir le terminal dans le dossier du programme'**
  String get optTerminalInDir;

  /// No description provided for @optRuffleSection.
  ///
  /// In fr, this message translates to:
  /// **'RÉGLAGES RUFFLE'**
  String get optRuffleSection;

  /// No description provided for @optQuality.
  ///
  /// In fr, this message translates to:
  /// **'Qualité d\'image'**
  String get optQuality;

  /// No description provided for @optQualityLow.
  ///
  /// In fr, this message translates to:
  /// **'Basse'**
  String get optQualityLow;

  /// No description provided for @optQualityMedium.
  ///
  /// In fr, this message translates to:
  /// **'Moyenne'**
  String get optQualityMedium;

  /// No description provided for @optQualityHigh.
  ///
  /// In fr, this message translates to:
  /// **'Haute'**
  String get optQualityHigh;

  /// No description provided for @optQualityBest.
  ///
  /// In fr, this message translates to:
  /// **'Maximale'**
  String get optQualityBest;

  /// No description provided for @optFullscreen.
  ///
  /// In fr, this message translates to:
  /// **'Plein écran'**
  String get optFullscreen;

  /// No description provided for @optNoGui.
  ///
  /// In fr, this message translates to:
  /// **'Masquer la barre de menus de Ruffle'**
  String get optNoGui;

  /// No description provided for @optGraphics.
  ///
  /// In fr, this message translates to:
  /// **'Rendu graphique'**
  String get optGraphics;

  /// No description provided for @optGraphicsHint.
  ///
  /// In fr, this message translates to:
  /// **'Si le jeu ne s\'ouvre pas, essaie « OpenGL ».'**
  String get optGraphicsHint;

  /// No description provided for @optFrameRate.
  ///
  /// In fr, this message translates to:
  /// **'Vitesse du jeu (images par seconde)'**
  String get optFrameRate;

  /// No description provided for @optFrameRateHint.
  ///
  /// In fr, this message translates to:
  /// **'Laisse vide pour garder la vitesse d\'origine du jeu. Plus le nombre est bas, plus le jeu est lent.'**
  String get optFrameRateHint;

  /// No description provided for @launchFailedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Le programme s\'est arrêté'**
  String get launchFailedTitle;

  /// No description provided for @launchFailedBody.
  ///
  /// In fr, this message translates to:
  /// **'{name} s\'est arrêté juste après son lancement (code {code}). Voici ce qu\'il a affiché :'**
  String launchFailedBody(String name, int code);

  /// No description provided for @launchNoOutput.
  ///
  /// In fr, this message translates to:
  /// **'(le programme n\'a affiché aucun message)'**
  String get launchNoOutput;

  /// No description provided for @settingsSectionLaunch.
  ///
  /// In fr, this message translates to:
  /// **'Lancement des programmes'**
  String get settingsSectionLaunch;

  /// No description provided for @shDefaultsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Scripts (.sh)'**
  String get shDefaultsTitle;

  /// No description provided for @shDefaultsHint.
  ///
  /// In fr, this message translates to:
  /// **'Réglages appliqués par défaut quand tu ajoutes un script. Tu peux aussi les choisir script par script, à l\'ajout ou plus tard avec « Modifier ».'**
  String get shDefaultsHint;

  /// No description provided for @askFileAtLaunch.
  ///
  /// In fr, this message translates to:
  /// **'Demander un fichier à chaque lancement'**
  String get askFileAtLaunch;

  /// No description provided for @askFileAtLaunchHint.
  ///
  /// In fr, this message translates to:
  /// **'Yalın ouvre une fenêtre pour choisir un fichier, puis lance le programme avec ce fichier en argument.'**
  String get askFileAtLaunchHint;

  /// No description provided for @battleNetSection.
  ///
  /// In fr, this message translates to:
  /// **'Battle.net (optionnel)'**
  String get battleNetSection;

  /// No description provided for @battleNetHint.
  ///
  /// In fr, this message translates to:
  /// **'Pour ouvrir directement un jeu installé par Battle.net, ajoute son code ci-dessous (ex. WoW pour World of Warcraft, D3 pour Diablo III). La commande garde le même dossier Wine.'**
  String get battleNetHint;

  /// No description provided for @battleNetGameLabel.
  ///
  /// In fr, this message translates to:
  /// **'Code du jeu (ex. WoW, D3)'**
  String get battleNetGameLabel;

  /// No description provided for @battleNetAddArg.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter l\'argument au lancement'**
  String get battleNetAddArg;

  /// No description provided for @lutrisOnlineSection.
  ///
  /// In fr, this message translates to:
  /// **'Lutris (en ligne)'**
  String get lutrisOnlineSection;

  /// No description provided for @lutrisOnlineSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Installer ou lancer via Lutris'**
  String get lutrisOnlineSubtitle;

  /// No description provided for @settingsSectionGog.
  ///
  /// In fr, this message translates to:
  /// **'GOG.com'**
  String get settingsSectionGog;

  /// No description provided for @gogHint.
  ///
  /// In fr, this message translates to:
  /// **'Connecte ton compte GOG pour voir tes jeux et les installer. Yalın télécharge et met à jour gogdl tout seul, sans paquet système.'**
  String get gogHint;

  /// No description provided for @gogLoginButton.
  ///
  /// In fr, this message translates to:
  /// **'Se connecter à GOG'**
  String get gogLoginButton;

  /// No description provided for @gogLogoutButton.
  ///
  /// In fr, this message translates to:
  /// **'Se déconnecter'**
  String get gogLogoutButton;

  /// No description provided for @gogLoggedIn.
  ///
  /// In fr, this message translates to:
  /// **'Connecté à GOG'**
  String get gogLoggedIn;

  /// No description provided for @gogNotLoggedIn.
  ///
  /// In fr, this message translates to:
  /// **'Non connecté à GOG'**
  String get gogNotLoggedIn;

  /// No description provided for @gogLoginTitle.
  ///
  /// In fr, this message translates to:
  /// **'Connexion à GOG'**
  String get gogLoginTitle;

  /// No description provided for @gogLoginBody.
  ///
  /// In fr, this message translates to:
  /// **'1. Ton navigateur s\'ouvre sur la page de connexion GOG.\n2. Après la connexion, copie l\'adresse de la page (elle contient code=...) ou seulement le code.\n3. Colle-la ci-dessous puis valide.'**
  String get gogLoginBody;

  /// No description provided for @gogLoginFieldLabel.
  ///
  /// In fr, this message translates to:
  /// **'Code ou adresse de retour'**
  String get gogLoginFieldLabel;

  /// No description provided for @gogLoginAction.
  ///
  /// In fr, this message translates to:
  /// **'Valider la connexion'**
  String get gogLoginAction;

  /// No description provided for @gogLoginFailed.
  ///
  /// In fr, this message translates to:
  /// **'Connexion GOG impossible. Vérifie le code et réessaie.'**
  String get gogLoginFailed;

  /// No description provided for @gogGamesButton.
  ///
  /// In fr, this message translates to:
  /// **'Mes jeux GOG'**
  String get gogGamesButton;

  /// No description provided for @gogGamesTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mes jeux GOG'**
  String get gogGamesTitle;

  /// No description provided for @gogGamesEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucun jeu trouvé sur ce compte GOG.'**
  String get gogGamesEmpty;

  /// No description provided for @gogGamesLoading.
  ///
  /// In fr, this message translates to:
  /// **'Chargement de tes jeux GOG…'**
  String get gogGamesLoading;

  /// No description provided for @gogGamesError.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de récupérer la liste des jeux GOG (connexion ou réseau).'**
  String get gogGamesError;

  /// No description provided for @gogRetry.
  ///
  /// In fr, this message translates to:
  /// **'Réessayer'**
  String get gogRetry;

  /// No description provided for @gogMenuOption.
  ///
  /// In fr, this message translates to:
  /// **'Jeu GOG.com'**
  String get gogMenuOption;

  /// No description provided for @gogMenuSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Télécharger et installer un jeu de ton compte GOG'**
  String get gogMenuSubtitle;

  /// No description provided for @gogInstallTitle.
  ///
  /// In fr, this message translates to:
  /// **'Installer {name}'**
  String gogInstallTitle(String name);

  /// No description provided for @gogInstallBody.
  ///
  /// In fr, this message translates to:
  /// **'Choisis où télécharger et installer le jeu.'**
  String get gogInstallBody;

  /// No description provided for @gogInstallDefault.
  ///
  /// In fr, this message translates to:
  /// **'Dossier par défaut de Yalın'**
  String get gogInstallDefault;

  /// No description provided for @gogInstallChoose.
  ///
  /// In fr, this message translates to:
  /// **'Choisir un autre dossier…'**
  String get gogInstallChoose;

  /// No description provided for @gogDownloading.
  ///
  /// In fr, this message translates to:
  /// **'Téléchargement et installation de {name}…'**
  String gogDownloading(String name);

  /// No description provided for @gogDownloadFailed.
  ///
  /// In fr, this message translates to:
  /// **'Échec du téléchargement de {name}.'**
  String gogDownloadFailed(String name);

  /// No description provided for @gogNoExe.
  ///
  /// In fr, this message translates to:
  /// **'Jeu téléchargé dans {path}, mais aucun programme .exe trouvé.'**
  String gogNoExe(String path);

  /// No description provided for @gogInstalled.
  ///
  /// In fr, this message translates to:
  /// **'{name} ajouté à la bibliothèque.'**
  String gogInstalled(String name);

  /// No description provided for @gogGogdlMissing.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de télécharger gogdl (pas de réseau ?).'**
  String get gogGogdlMissing;

  /// No description provided for @gogSearchHint.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher un jeu'**
  String get gogSearchHint;

  /// No description provided for @gogVersionLabel.
  ///
  /// In fr, this message translates to:
  /// **'gogdl {version}'**
  String gogVersionLabel(String version);

  /// No description provided for @yalinUpdateReady.
  ///
  /// In fr, this message translates to:
  /// **'Mise à jour {version} prête. Elle s\'installera toute seule au prochain lancement de Yalın.'**
  String yalinUpdateReady(String version);

  /// No description provided for @yalinAutoUpdateHint.
  ///
  /// In fr, this message translates to:
  /// **'Yalın se met à jour tout seul en arrière-plan, sans mot de passe. La nouvelle version s\'active au prochain lancement.'**
  String get yalinAutoUpdateHint;

  /// No description provided for @offlineImportButton.
  ///
  /// In fr, this message translates to:
  /// **'J\'ai déjà les fichiers d\'installation…'**
  String get offlineImportButton;

  /// No description provided for @offlineImportTitle.
  ///
  /// In fr, this message translates to:
  /// **'Installateur hors ligne'**
  String get offlineImportTitle;

  /// No description provided for @offlineImportFound.
  ///
  /// In fr, this message translates to:
  /// **'{count} fichier(s) .bin trouvé(s) à côté de l\'installateur. Yalın va lancer l\'installation avec Wine depuis ce dossier.'**
  String offlineImportFound(String count);

  /// No description provided for @offlineImportNoBin.
  ///
  /// In fr, this message translates to:
  /// **'Aucun fichier .bin trouvé à côté de l\'installateur. Continue si c\'est normal (par exemple pour un .msi).'**
  String get offlineImportNoBin;

  /// No description provided for @offlineMenuOption.
  ///
  /// In fr, this message translates to:
  /// **'Installateur hors ligne (GOG…)'**
  String get offlineMenuOption;

  /// No description provided for @offlineMenuSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Installer avec des fichiers .exe et .bin déjà téléchargés'**
  String get offlineMenuSubtitle;

  /// No description provided for @gogPlatformTitle.
  ///
  /// In fr, this message translates to:
  /// **'Choisir la version de {name}'**
  String gogPlatformTitle(String name);

  /// No description provided for @gogPlatformLinux.
  ///
  /// In fr, this message translates to:
  /// **'Version Linux native'**
  String get gogPlatformLinux;

  /// No description provided for @gogPlatformLinuxHint.
  ///
  /// In fr, this message translates to:
  /// **'Téléchargée pour Linux, lancée directement sans Wine.'**
  String get gogPlatformLinuxHint;

  /// No description provided for @gogPlatformWindows.
  ///
  /// In fr, this message translates to:
  /// **'Version Windows (Wine)'**
  String get gogPlatformWindows;

  /// No description provided for @gogPlatformWindowsHint.
  ///
  /// In fr, this message translates to:
  /// **'Téléchargée pour Windows, lancée avec Wine.'**
  String get gogPlatformWindowsHint;

  /// No description provided for @gogNoLinuxExe.
  ///
  /// In fr, this message translates to:
  /// **'Jeu téléchargé dans {path}, mais aucun programme Linux exécutable trouvé.'**
  String gogNoLinuxExe(String path);

  /// No description provided for @bannerFromFolder.
  ///
  /// In fr, this message translates to:
  /// **'Choisir dans le dossier…'**
  String get bannerFromFolder;

  /// No description provided for @bannerFromFolderTitle.
  ///
  /// In fr, this message translates to:
  /// **'Images trouvées dans le dossier'**
  String get bannerFromFolderTitle;

  /// No description provided for @optRunInDir.
  ///
  /// In fr, this message translates to:
  /// **'Lancer dans le dossier de l\'application'**
  String get optRunInDir;

  /// No description provided for @searchImagesLabel.
  ///
  /// In fr, this message translates to:
  /// **'Chercher des images dans le dossier'**
  String get searchImagesLabel;

  /// No description provided for @labelFileType.
  ///
  /// In fr, this message translates to:
  /// **'Type de fichier'**
  String get labelFileType;

  /// No description provided for @labelOrigin.
  ///
  /// In fr, this message translates to:
  /// **'Origine'**
  String get labelOrigin;

  /// No description provided for @typeShellScript.
  ///
  /// In fr, this message translates to:
  /// **'Script shell (.sh)'**
  String get typeShellScript;

  /// No description provided for @typeFlashSwf.
  ///
  /// In fr, this message translates to:
  /// **'Animation Flash (.swf)'**
  String get typeFlashSwf;

  /// No description provided for @typeAppImage.
  ///
  /// In fr, this message translates to:
  /// **'Application AppImage (.AppImage)'**
  String get typeAppImage;

  /// No description provided for @typeWindowsExe.
  ///
  /// In fr, this message translates to:
  /// **'Programme Windows (.exe)'**
  String get typeWindowsExe;

  /// No description provided for @typeDosProgram.
  ///
  /// In fr, this message translates to:
  /// **'Programme MS-DOS'**
  String get typeDosProgram;

  /// No description provided for @typeQBasic.
  ///
  /// In fr, this message translates to:
  /// **'Programme QBasic (.bas)'**
  String get typeQBasic;

  /// No description provided for @typeLinuxBinary.
  ///
  /// In fr, this message translates to:
  /// **'Binaire Linux'**
  String get typeLinuxBinary;

  /// No description provided for @typeLutrisGame.
  ///
  /// In fr, this message translates to:
  /// **'Jeu Lutris'**
  String get typeLutrisGame;

  /// No description provided for @typeScummVmGame.
  ///
  /// In fr, this message translates to:
  /// **'Jeu ScummVM'**
  String get typeScummVmGame;

  /// No description provided for @typeDesktopApp.
  ///
  /// In fr, this message translates to:
  /// **'Application Linux (.desktop)'**
  String get typeDesktopApp;

  /// No description provided for @typeUnknown.
  ///
  /// In fr, this message translates to:
  /// **'Fichier'**
  String get typeUnknown;

  /// No description provided for @originLocalFile.
  ///
  /// In fr, this message translates to:
  /// **'Fichier local'**
  String get originLocalFile;

  /// No description provided for @originLinux.
  ///
  /// In fr, this message translates to:
  /// **'Linux'**
  String get originLinux;

  /// No description provided for @originWindows.
  ///
  /// In fr, this message translates to:
  /// **'Windows'**
  String get originWindows;

  /// No description provided for @originWine.
  ///
  /// In fr, this message translates to:
  /// **'Wine'**
  String get originWine;

  /// No description provided for @originDos.
  ///
  /// In fr, this message translates to:
  /// **'MS-DOS'**
  String get originDos;

  /// No description provided for @originGogLinux.
  ///
  /// In fr, this message translates to:
  /// **'GOG · Linux natif'**
  String get originGogLinux;

  /// No description provided for @originGogWindows.
  ///
  /// In fr, this message translates to:
  /// **'GOG · Windows (Wine)'**
  String get originGogWindows;

  /// No description provided for @originUnknown.
  ///
  /// In fr, this message translates to:
  /// **'Inconnue'**
  String get originUnknown;

  /// No description provided for @launchTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Lancer'**
  String get launchTooltip;

  /// No description provided for @steamMenuOption.
  ///
  /// In fr, this message translates to:
  /// **'Jeu Steam'**
  String get steamMenuOption;

  /// No description provided for @steamMenuSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter un jeu Steam déjà installé'**
  String get steamMenuSubtitle;

  /// No description provided for @steamGamesTitle.
  ///
  /// In fr, this message translates to:
  /// **'Jeux Steam installés'**
  String get steamGamesTitle;

  /// No description provided for @steamGamesEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucun jeu Steam installé trouvé. Vérifie que Steam est installé.'**
  String get steamGamesEmpty;

  /// No description provided for @steamGamesLoading.
  ///
  /// In fr, this message translates to:
  /// **'Recherche des jeux Steam…'**
  String get steamGamesLoading;

  /// No description provided for @typeSteamGame.
  ///
  /// In fr, this message translates to:
  /// **'Jeu Steam'**
  String get typeSteamGame;

  /// No description provided for @battlenetMenuOption.
  ///
  /// In fr, this message translates to:
  /// **'Battle.net (Blizzard)'**
  String get battlenetMenuOption;

  /// No description provided for @battlenetMenuSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Installer ou ajouter le lanceur Battle.net'**
  String get battlenetMenuSubtitle;

  /// No description provided for @battlenetDownloadTitle.
  ///
  /// In fr, this message translates to:
  /// **'Installation de Battle.net'**
  String get battlenetDownloadTitle;

  /// No description provided for @battlenetDownloading.
  ///
  /// In fr, this message translates to:
  /// **'Téléchargement de l\'installeur Battle.net…'**
  String get battlenetDownloading;

  /// No description provided for @battlenetDownloadFailed.
  ///
  /// In fr, this message translates to:
  /// **'Le téléchargement de Battle.net a échoué.'**
  String get battlenetDownloadFailed;

  /// No description provided for @battlenetInstallTitle.
  ///
  /// In fr, this message translates to:
  /// **'Installation de Battle.net'**
  String get battlenetInstallTitle;

  /// No description provided for @battlenetInstalling.
  ///
  /// In fr, this message translates to:
  /// **'Installation du lanceur Battle.net avec Wine…'**
  String get battlenetInstalling;

  /// No description provided for @battlenetInstallFailed.
  ///
  /// In fr, this message translates to:
  /// **'Battle.net n\'a pas pu être installé (lanceur introuvable).'**
  String get battlenetInstallFailed;

  /// No description provided for @typeBattleNet.
  ///
  /// In fr, this message translates to:
  /// **'Lanceur Battle.net'**
  String get typeBattleNet;

  /// No description provided for @originBattleNet.
  ///
  /// In fr, this message translates to:
  /// **'Blizzard · Battle.net (Wine)'**
  String get originBattleNet;

  /// No description provided for @gogToolDownloading.
  ///
  /// In fr, this message translates to:
  /// **'Téléchargement de gogdl…'**
  String get gogToolDownloading;

  /// No description provided for @gogInstallFolderLabel.
  ///
  /// In fr, this message translates to:
  /// **'Dossier d\'installation'**
  String get gogInstallFolderLabel;

  /// No description provided for @gogInstallDlcs.
  ///
  /// In fr, this message translates to:
  /// **'Installer aussi les DLC'**
  String get gogInstallDlcs;

  /// No description provided for @gogInstallLanguage.
  ///
  /// In fr, this message translates to:
  /// **'Langue du jeu'**
  String get gogInstallLanguage;

  /// No description provided for @gogViewStore.
  ///
  /// In fr, this message translates to:
  /// **'Voir la fiche GOG (vidéos, images)'**
  String get gogViewStore;

  /// No description provided for @archiveMenuOption.
  ///
  /// In fr, this message translates to:
  /// **'Importer une archive compressée'**
  String get archiveMenuOption;

  /// No description provided for @archiveMenuSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'ZIP, 7Z, RAR, TAR… : décompresser et ajouter le jeu ou l\'utilitaire'**
  String get archiveMenuSubtitle;

  /// No description provided for @archiveDetected.
  ///
  /// In fr, this message translates to:
  /// **'Archive détectée : {name}'**
  String archiveDetected(String name);

  /// No description provided for @archiveBody.
  ///
  /// In fr, this message translates to:
  /// **'Yalın décompresse l\'archive dans ce dossier, puis cherche le programme à ajouter à la bibliothèque.'**
  String get archiveBody;

  /// No description provided for @archiveFolderLabel.
  ///
  /// In fr, this message translates to:
  /// **'Dossier d\'installation'**
  String get archiveFolderLabel;

  /// No description provided for @archiveExtract.
  ///
  /// In fr, this message translates to:
  /// **'Décompresser'**
  String get archiveExtract;

  /// No description provided for @archiveExtracting.
  ///
  /// In fr, this message translates to:
  /// **'Décompression de {name}…'**
  String archiveExtracting(String name);

  /// No description provided for @archiveExtractFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de décompresser l\'archive.'**
  String get archiveExtractFailed;

  /// No description provided for @archiveMissingTool.
  ///
  /// In fr, this message translates to:
  /// **'Installe un outil de décompression (unzip, 7zip/7z ou unrar), puis réessaie.'**
  String get archiveMissingTool;

  /// No description provided for @archiveNoProgram.
  ///
  /// In fr, this message translates to:
  /// **'Archive décompressée dans {folder}, mais aucun programme à lancer n\'a été trouvé.'**
  String archiveNoProgram(String folder);

  /// No description provided for @archiveChooseTitle.
  ///
  /// In fr, this message translates to:
  /// **'Choisis le programme à ajouter'**
  String get archiveChooseTitle;

  /// No description provided for @binaryDetected.
  ///
  /// In fr, this message translates to:
  /// **'Binaire Linux détecté'**
  String get binaryDetected;

  /// No description provided for @settingsSectionExport.
  ///
  /// In fr, this message translates to:
  /// **'Export et import'**
  String get settingsSectionExport;

  /// No description provided for @exportHint.
  ///
  /// In fr, this message translates to:
  /// **'Exporte tes applications et la configuration de Yalın vers un disque externe formaté en système de fichiers Linux (ext4, ext3, btrfs, xfs…). Les disques NTFS, exFAT et FAT ne sont pas acceptés.'**
  String get exportHint;

  /// No description provided for @exportAppsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Exporter les applications (jeux et utilitaires)'**
  String get exportAppsTitle;

  /// No description provided for @exportAppsSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Copie les fichiers des applications, la bibliothèque et les bannières vers un disque externe Linux.'**
  String get exportAppsSubtitle;

  /// No description provided for @exportAppsButton.
  ///
  /// In fr, this message translates to:
  /// **'Exporter les applications…'**
  String get exportAppsButton;

  /// No description provided for @exportConfigTitle.
  ///
  /// In fr, this message translates to:
  /// **'Exporter la configuration de Yalın'**
  String get exportConfigTitle;

  /// No description provided for @exportConfigSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Copie les réglages, la bibliothèque, les bannières, les scripts et la session GOG.'**
  String get exportConfigSubtitle;

  /// No description provided for @exportConfigButton.
  ///
  /// In fr, this message translates to:
  /// **'Exporter la configuration…'**
  String get exportConfigButton;

  /// No description provided for @exportConfigNote.
  ///
  /// In fr, this message translates to:
  /// **'Les jeux et les outils (Wine, Ruffle, GOG) ne sont pas inclus dans la configuration : exporte-les avec « Exporter les applications ».'**
  String get exportConfigNote;

  /// No description provided for @exportLinuxOnlyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Disque Linux requis'**
  String get exportLinuxOnlyTitle;

  /// No description provided for @exportLinuxOnlyBody.
  ///
  /// In fr, this message translates to:
  /// **'Le dossier choisi n\'est pas sur un disque Linux (ext4, ext3, btrfs, xfs…).\n\nChoisis un dossier sur un disque externe formaté en système de fichiers Linux. Les disques NTFS, exFAT et FAT ne sont pas acceptés.'**
  String get exportLinuxOnlyBody;

  /// No description provided for @exportEmptyLibrary.
  ///
  /// In fr, this message translates to:
  /// **'Ta bibliothèque est vide : il n\'y a aucune application à exporter.'**
  String get exportEmptyLibrary;

  /// No description provided for @exportAppsProgress.
  ///
  /// In fr, this message translates to:
  /// **'Export de {name}…'**
  String exportAppsProgress(String name);

  /// No description provided for @exportAppsDone.
  ///
  /// In fr, this message translates to:
  /// **'{count} application(s) exportée(s) dans {folder}.'**
  String exportAppsDone(int count, String folder);

  /// No description provided for @exportAppsDoneMissing.
  ///
  /// In fr, this message translates to:
  /// **'{count} application(s) exportée(s) dans {folder}.\n{missing} application(s) sans fichiers (application système ou fichier introuvable) : seule la fiche a été exportée.'**
  String exportAppsDoneMissing(int count, String folder, int missing);

  /// No description provided for @exportConfigProgress.
  ///
  /// In fr, this message translates to:
  /// **'Export de la configuration…'**
  String get exportConfigProgress;

  /// No description provided for @exportConfigDone.
  ///
  /// In fr, this message translates to:
  /// **'Configuration exportée dans {folder}.'**
  String exportConfigDone(String folder);

  /// No description provided for @exportFailed.
  ///
  /// In fr, this message translates to:
  /// **'L\'export a échoué : {error}'**
  String exportFailed(String error);

  /// No description provided for @settingsSectionAppearance.
  ///
  /// In fr, this message translates to:
  /// **'Apparence'**
  String get settingsSectionAppearance;

  /// No description provided for @appearanceHint.
  ///
  /// In fr, this message translates to:
  /// **'Personnalise l\'apparence de Yalın. Le thème choisi est enregistré et réappliqué au prochain lancement.'**
  String get appearanceHint;

  /// No description provided for @themeSectionPresets.
  ///
  /// In fr, this message translates to:
  /// **'THÈMES INTÉGRÉS'**
  String get themeSectionPresets;

  /// No description provided for @themeSectionCustom.
  ///
  /// In fr, this message translates to:
  /// **'MES THÈMES'**
  String get themeSectionCustom;

  /// No description provided for @themeCustomEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucun thème personnalisé pour l\'instant. Crée le tien avec tes propres couleurs.'**
  String get themeCustomEmpty;

  /// No description provided for @themeCreateButton.
  ///
  /// In fr, this message translates to:
  /// **'Créer un thème personnalisé…'**
  String get themeCreateButton;

  /// No description provided for @themeEditButton.
  ///
  /// In fr, this message translates to:
  /// **'Modifier'**
  String get themeEditButton;

  /// No description provided for @themeDeleteButton.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer'**
  String get themeDeleteButton;

  /// No description provided for @themeEditorTitleNew.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau thème personnalisé'**
  String get themeEditorTitleNew;

  /// No description provided for @themeEditorTitleEdit.
  ///
  /// In fr, this message translates to:
  /// **'Modifier le thème'**
  String get themeEditorTitleEdit;

  /// No description provided for @themeNameLabel.
  ///
  /// In fr, this message translates to:
  /// **'Nom du thème'**
  String get themeNameLabel;

  /// No description provided for @themeNameRequired.
  ///
  /// In fr, this message translates to:
  /// **'Donne un nom au thème.'**
  String get themeNameRequired;

  /// No description provided for @themeColorBackground.
  ///
  /// In fr, this message translates to:
  /// **'Arrière-plan'**
  String get themeColorBackground;

  /// No description provided for @themeColorContainer.
  ///
  /// In fr, this message translates to:
  /// **'Panneaux'**
  String get themeColorContainer;

  /// No description provided for @themeColorAccent.
  ///
  /// In fr, this message translates to:
  /// **'Couleur d\'accent'**
  String get themeColorAccent;

  /// No description provided for @themeColorText.
  ///
  /// In fr, this message translates to:
  /// **'Texte'**
  String get themeColorText;

  /// No description provided for @themePreview.
  ///
  /// In fr, this message translates to:
  /// **'Aperçu'**
  String get themePreview;

  /// No description provided for @themeHue.
  ///
  /// In fr, this message translates to:
  /// **'Teinte'**
  String get themeHue;

  /// No description provided for @themeSaturation.
  ///
  /// In fr, this message translates to:
  /// **'Saturation'**
  String get themeSaturation;

  /// No description provided for @themeBrightness.
  ///
  /// In fr, this message translates to:
  /// **'Luminosité'**
  String get themeBrightness;

  /// No description provided for @themeHexLabel.
  ///
  /// In fr, this message translates to:
  /// **'Code couleur (#RRGGBB)'**
  String get themeHexLabel;

  /// No description provided for @themeSaved.
  ///
  /// In fr, this message translates to:
  /// **'Thème « {name} » enregistré.'**
  String themeSaved(String name);

  /// No description provided for @themeDeleted.
  ///
  /// In fr, this message translates to:
  /// **'Thème supprimé.'**
  String get themeDeleted;

  /// No description provided for @themeDeleteConfirmTitle.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer ce thème ?'**
  String get themeDeleteConfirmTitle;

  /// No description provided for @themeDeleteConfirmBody.
  ///
  /// In fr, this message translates to:
  /// **'Le thème « {name} » sera supprimé de tes thèmes personnalisés.'**
  String themeDeleteConfirmBody(String name);

  /// No description provided for @clearSearch.
  ///
  /// In fr, this message translates to:
  /// **'Effacer la recherche'**
  String get clearSearch;

  /// No description provided for @themeNameTurquoise.
  ///
  /// In fr, this message translates to:
  /// **'Turquoise'**
  String get themeNameTurquoise;

  /// No description provided for @themeNameAquamarine.
  ///
  /// In fr, this message translates to:
  /// **'Aigue-marine'**
  String get themeNameAquamarine;

  /// No description provided for @themeNameBlack.
  ///
  /// In fr, this message translates to:
  /// **'Noir'**
  String get themeNameBlack;

  /// No description provided for @themeNameDark.
  ///
  /// In fr, this message translates to:
  /// **'Sombre'**
  String get themeNameDark;

  /// No description provided for @themeNameOcean.
  ///
  /// In fr, this message translates to:
  /// **'Océan'**
  String get themeNameOcean;

  /// No description provided for @themeNameEmerald.
  ///
  /// In fr, this message translates to:
  /// **'Émeraude'**
  String get themeNameEmerald;

  /// No description provided for @themeNameAmethyst.
  ///
  /// In fr, this message translates to:
  /// **'Améthyste'**
  String get themeNameAmethyst;

  /// No description provided for @themeNameAmber.
  ///
  /// In fr, this message translates to:
  /// **'Ambre'**
  String get themeNameAmber;

  /// No description provided for @themeNameRuby.
  ///
  /// In fr, this message translates to:
  /// **'Rubis'**
  String get themeNameRuby;

  /// No description provided for @themeNameRose.
  ///
  /// In fr, this message translates to:
  /// **'Rose'**
  String get themeNameRose;

  /// No description provided for @retry.
  ///
  /// In fr, this message translates to:
  /// **'Réessayer'**
  String get retry;

  /// No description provided for @settingsSectionSteam.
  ///
  /// In fr, this message translates to:
  /// **'Steam'**
  String get settingsSectionSteam;

  /// No description provided for @settingsSectionEpic.
  ///
  /// In fr, this message translates to:
  /// **'Epic Games'**
  String get settingsSectionEpic;

  /// No description provided for @settingsSectionEa.
  ///
  /// In fr, this message translates to:
  /// **'EA'**
  String get settingsSectionEa;

  /// No description provided for @typeEpicGame.
  ///
  /// In fr, this message translates to:
  /// **'Jeu Epic Games'**
  String get typeEpicGame;

  /// No description provided for @typeEaApp.
  ///
  /// In fr, this message translates to:
  /// **'EA App'**
  String get typeEaApp;

  /// No description provided for @originEpic.
  ///
  /// In fr, this message translates to:
  /// **'Epic Games'**
  String get originEpic;

  /// No description provided for @originEa.
  ///
  /// In fr, this message translates to:
  /// **'EA'**
  String get originEa;

  /// No description provided for @steamAccountMenuOption.
  ///
  /// In fr, this message translates to:
  /// **'Jeux de mon compte Steam'**
  String get steamAccountMenuOption;

  /// No description provided for @steamAccountMenuSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Voir et ajouter les jeux de ton compte Steam'**
  String get steamAccountMenuSubtitle;

  /// No description provided for @steamAccountHint.
  ///
  /// In fr, this message translates to:
  /// **'Entre ta clé API Steam et ton identifiant Steam (SteamID64, lien de profil ou nom personnalisé) pour retrouver les jeux de ton compte.'**
  String get steamAccountHint;

  /// No description provided for @steamApiKeyLabel.
  ///
  /// In fr, this message translates to:
  /// **'Clé API Steam'**
  String get steamApiKeyLabel;

  /// No description provided for @steamIdLabel.
  ///
  /// In fr, this message translates to:
  /// **'Identifiant Steam (SteamID64 ou lien de profil)'**
  String get steamIdLabel;

  /// No description provided for @steamOpenApiKey.
  ///
  /// In fr, this message translates to:
  /// **'Obtenir une clé API Steam'**
  String get steamOpenApiKey;

  /// No description provided for @steamProfilePublicHint.
  ///
  /// In fr, this message translates to:
  /// **'Ton profil Steam doit être public (Confidentialité → Jeux : Public) pour que Yalın puisse lire la liste des jeux.'**
  String get steamProfilePublicHint;

  /// No description provided for @steamConnectButton.
  ///
  /// In fr, this message translates to:
  /// **'Connecter le compte Steam'**
  String get steamConnectButton;

  /// No description provided for @steamDisconnectButton.
  ///
  /// In fr, this message translates to:
  /// **'Déconnecter'**
  String get steamDisconnectButton;

  /// No description provided for @steamAccountConnected.
  ///
  /// In fr, this message translates to:
  /// **'Compte Steam connecté : {name}'**
  String steamAccountConnected(String name);

  /// No description provided for @steamConnectedToast.
  ///
  /// In fr, this message translates to:
  /// **'Compte Steam connecté.'**
  String get steamConnectedToast;

  /// No description provided for @steamNotConnected.
  ///
  /// In fr, this message translates to:
  /// **'Aucun compte Steam connecté.'**
  String get steamNotConnected;

  /// No description provided for @steamAccountConnectFailed.
  ///
  /// In fr, this message translates to:
  /// **'Connexion Steam impossible. Vérifie la clé API et l\'identifiant.'**
  String get steamAccountConnectFailed;

  /// No description provided for @steamAccountEmptyFields.
  ///
  /// In fr, this message translates to:
  /// **'Renseigne la clé API et l\'identifiant Steam.'**
  String get steamAccountEmptyFields;

  /// No description provided for @steamAccountPrivate.
  ///
  /// In fr, this message translates to:
  /// **'La liste des jeux est masquée : rends ton profil Steam public (Jeux : Public).'**
  String get steamAccountPrivate;

  /// No description provided for @steamAccountGamesTitle.
  ///
  /// In fr, this message translates to:
  /// **'Jeux de mon compte Steam'**
  String get steamAccountGamesTitle;

  /// No description provided for @steamAccountGamesEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucun jeu trouvé sur ce compte Steam.'**
  String get steamAccountGamesEmpty;

  /// No description provided for @steamGamesSearchHint.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher un jeu'**
  String get steamGamesSearchHint;

  /// No description provided for @steamInstallOpened.
  ///
  /// In fr, this message translates to:
  /// **'Installation de « {name} » ouverte dans Steam.'**
  String steamInstallOpened(String name);

  /// No description provided for @steamMenuInAddHint.
  ///
  /// In fr, this message translates to:
  /// **'Retrouve aussi ces comptes dans le menu + de la bibliothèque.'**
  String get steamMenuInAddHint;

  /// No description provided for @epicMenuOption.
  ///
  /// In fr, this message translates to:
  /// **'Compte Epic Games'**
  String get epicMenuOption;

  /// No description provided for @epicMenuSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Se connecter et installer des jeux Epic Games'**
  String get epicMenuSubtitle;

  /// No description provided for @epicAccountHint.
  ///
  /// In fr, this message translates to:
  /// **'Connecte ton compte Epic Games avec Legendary (outil open source). Yalın télécharge Legendary automatiquement et installe les jeux avec Wine.'**
  String get epicAccountHint;

  /// No description provided for @epicConnected.
  ///
  /// In fr, this message translates to:
  /// **'Compte Epic connecté : {name}'**
  String epicConnected(String name);

  /// No description provided for @epicConnectedToast.
  ///
  /// In fr, this message translates to:
  /// **'Compte Epic Games connecté.'**
  String get epicConnectedToast;

  /// No description provided for @epicNotConnected.
  ///
  /// In fr, this message translates to:
  /// **'Aucun compte Epic Games connecté.'**
  String get epicNotConnected;

  /// No description provided for @epicLoginTitle.
  ///
  /// In fr, this message translates to:
  /// **'Compte Epic Games'**
  String get epicLoginTitle;

  /// No description provided for @epicLoginBody.
  ///
  /// In fr, this message translates to:
  /// **'Ouvre la page de connexion Epic, connecte-toi, puis copie la valeur de « authorizationCode » affichée et colle-la ici (le JSON complet est aussi accepté).'**
  String get epicLoginBody;

  /// No description provided for @epicLoginOpenPage.
  ///
  /// In fr, this message translates to:
  /// **'Ouvrir la page de connexion Epic'**
  String get epicLoginOpenPage;

  /// No description provided for @epicLoginFieldLabel.
  ///
  /// In fr, this message translates to:
  /// **'Code d\'autorisation Epic'**
  String get epicLoginFieldLabel;

  /// No description provided for @epicLoginAction.
  ///
  /// In fr, this message translates to:
  /// **'Se connecter'**
  String get epicLoginAction;

  /// No description provided for @epicLoginFailed.
  ///
  /// In fr, this message translates to:
  /// **'Connexion Epic impossible. Vérifie le code collé.'**
  String get epicLoginFailed;

  /// No description provided for @epicLogout.
  ///
  /// In fr, this message translates to:
  /// **'Déconnecter'**
  String get epicLogout;

  /// No description provided for @epicPreparing.
  ///
  /// In fr, this message translates to:
  /// **'Préparation de Legendary…'**
  String get epicPreparing;

  /// No description provided for @epicLegendaryDownloading.
  ///
  /// In fr, this message translates to:
  /// **'Téléchargement de Legendary (Epic Games)…'**
  String get epicLegendaryDownloading;

  /// No description provided for @epicLegendaryFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de télécharger Legendary pour Epic Games.'**
  String get epicLegendaryFailed;

  /// No description provided for @epicLoggingIn.
  ///
  /// In fr, this message translates to:
  /// **'Connexion au compte Epic…'**
  String get epicLoggingIn;

  /// No description provided for @epicGamesTitle.
  ///
  /// In fr, this message translates to:
  /// **'Jeux de mon compte Epic'**
  String get epicGamesTitle;

  /// No description provided for @epicGamesLoading.
  ///
  /// In fr, this message translates to:
  /// **'Chargement des jeux Epic…'**
  String get epicGamesLoading;

  /// No description provided for @epicGamesLoadFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de charger les jeux Epic. Vérifie ta connexion.'**
  String get epicGamesLoadFailed;

  /// No description provided for @epicGamesEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucun jeu trouvé sur ce compte Epic.'**
  String get epicGamesEmpty;

  /// No description provided for @epicInstalled.
  ///
  /// In fr, this message translates to:
  /// **'Installé'**
  String get epicInstalled;

  /// No description provided for @epicNotInstalled.
  ///
  /// In fr, this message translates to:
  /// **'Non installé'**
  String get epicNotInstalled;

  /// No description provided for @epicDownloading.
  ///
  /// In fr, this message translates to:
  /// **'Téléchargement de {name}…'**
  String epicDownloading(String name);

  /// No description provided for @epicInstallTitle.
  ///
  /// In fr, this message translates to:
  /// **'Installation de {name}'**
  String epicInstallTitle(String name);

  /// No description provided for @epicInstallFailed.
  ///
  /// In fr, this message translates to:
  /// **'L\'installation du jeu Epic a échoué.'**
  String get epicInstallFailed;

  /// No description provided for @epicInstalledMessage.
  ///
  /// In fr, this message translates to:
  /// **'Jeu Epic installé : {name}'**
  String epicInstalledMessage(String name);

  /// No description provided for @epicGamesButton.
  ///
  /// In fr, this message translates to:
  /// **'Voir mes jeux Epic'**
  String get epicGamesButton;

  /// No description provided for @eaMenuOption.
  ///
  /// In fr, this message translates to:
  /// **'EA App (EA)'**
  String get eaMenuOption;

  /// No description provided for @eaMenuSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Installer ou ajouter le lanceur EA App'**
  String get eaMenuSubtitle;

  /// No description provided for @eaInfoHint.
  ///
  /// In fr, this message translates to:
  /// **'La connexion à ton compte EA se fait dans l\'EA App. Yalın télécharge l\'installeur officiel, l\'installe avec Wine et ajoute le lanceur à la bibliothèque.'**
  String get eaInfoHint;

  /// No description provided for @eaInstalledStatus.
  ///
  /// In fr, this message translates to:
  /// **'EA App installée.'**
  String get eaInstalledStatus;

  /// No description provided for @eaNotInstalledStatus.
  ///
  /// In fr, this message translates to:
  /// **'EA App non installée.'**
  String get eaNotInstalledStatus;

  /// No description provided for @eaInstallButton.
  ///
  /// In fr, this message translates to:
  /// **'Installer l\'EA App'**
  String get eaInstallButton;

  /// No description provided for @eaAddButton.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter l\'EA App à la bibliothèque'**
  String get eaAddButton;

  /// No description provided for @eaWebsiteButton.
  ///
  /// In fr, this message translates to:
  /// **'Site officiel EA'**
  String get eaWebsiteButton;

  /// No description provided for @eaDownloadTitle.
  ///
  /// In fr, this message translates to:
  /// **'Téléchargement de l\'EA App'**
  String get eaDownloadTitle;

  /// No description provided for @eaDownloading.
  ///
  /// In fr, this message translates to:
  /// **'Téléchargement de l\'installateur EA App…'**
  String get eaDownloading;

  /// No description provided for @eaDownloadFailed.
  ///
  /// In fr, this message translates to:
  /// **'Téléchargement de l\'EA App impossible.'**
  String get eaDownloadFailed;

  /// No description provided for @eaInstallTitle.
  ///
  /// In fr, this message translates to:
  /// **'Installation de l\'EA App'**
  String get eaInstallTitle;

  /// No description provided for @eaInstalling.
  ///
  /// In fr, this message translates to:
  /// **'Installation de l\'EA App avec Wine…'**
  String get eaInstalling;

  /// No description provided for @eaInstallFailed.
  ///
  /// In fr, this message translates to:
  /// **'Installation de l\'EA App impossible.'**
  String get eaInstallFailed;

  /// No description provided for @eaAddedToLibrary.
  ///
  /// In fr, this message translates to:
  /// **'EA App ajoutée à la bibliothèque.'**
  String get eaAddedToLibrary;

  /// No description provided for @deleteForeverButton.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer définitivement'**
  String get deleteForeverButton;

  /// No description provided for @deleteForeverTitle.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer définitivement ?'**
  String get deleteForeverTitle;

  /// No description provided for @deleteForeverBody.
  ///
  /// In fr, this message translates to:
  /// **'« {name} » et ses fichiers seront effacés du disque. Cette action est irréversible.'**
  String deleteForeverBody(String name);

  /// No description provided for @deleteForeverBodyCount.
  ///
  /// In fr, this message translates to:
  /// **'{count} éléments et leurs fichiers seront effacés du disque. Cette action est irréversible.'**
  String deleteForeverBodyCount(int count);

  /// No description provided for @deleteForeverTargetsLabel.
  ///
  /// In fr, this message translates to:
  /// **'Seront supprimés :'**
  String get deleteForeverTargetsLabel;

  /// No description provided for @deleteForeverKindGame.
  ///
  /// In fr, this message translates to:
  /// **'Dossier du jeu / de l\'application'**
  String get deleteForeverKindGame;

  /// No description provided for @deleteForeverKindPrefix.
  ///
  /// In fr, this message translates to:
  /// **'Préfixe Wine'**
  String get deleteForeverKindPrefix;

  /// No description provided for @deleteForeverKindData.
  ///
  /// In fr, this message translates to:
  /// **'Dossier de données'**
  String get deleteForeverKindData;

  /// No description provided for @deleteForeverKindFile.
  ///
  /// In fr, this message translates to:
  /// **'Fichier'**
  String get deleteForeverKindFile;

  /// No description provided for @deleteForeverNoTargets.
  ///
  /// In fr, this message translates to:
  /// **'Aucun dossier de jeu ni préfixe Wine associé détecté : seule l\'entrée de la bibliothèque et sa bannière seront supprimées.'**
  String get deleteForeverNoTargets;

  /// No description provided for @deleteForeverFailedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Suppression incomplète'**
  String get deleteForeverFailedTitle;

  /// No description provided for @deleteForeverFailedBody.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de supprimer :\n{paths}\nL\'entrée est conservée dans la bibliothèque.'**
  String deleteForeverFailedBody(String paths);

  /// No description provided for @deleteForeverKindLauncher.
  ///
  /// In fr, this message translates to:
  /// **'Raccourci .desktop'**
  String get deleteForeverKindLauncher;

  /// No description provided for @deleteForeverCheckTitle.
  ///
  /// In fr, this message translates to:
  /// **'Contrôle après suppression'**
  String get deleteForeverCheckTitle;

  /// No description provided for @deleteForeverCheckBody.
  ///
  /// In fr, this message translates to:
  /// **'Ces fichiers ou préfixes liés à l\'entrée sont encore présents :'**
  String get deleteForeverCheckBody;

  /// No description provided for @deleteForeverCheckHint.
  ///
  /// In fr, this message translates to:
  /// **'Ils n\'ont pas été supprimés automatiquement (dossier partagé, hors du dossier personnel ou élément non géré par Yalın). Tu peux les supprimer manuellement si tu n\'en as plus besoin.'**
  String get deleteForeverCheckHint;

  /// No description provided for @deleteForeverCleanButton.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer les restes'**
  String get deleteForeverCleanButton;

  /// No description provided for @deleteForeverCleanTitle.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer les restes ?'**
  String get deleteForeverCleanTitle;

  /// No description provided for @deleteForeverCleanBody.
  ///
  /// In fr, this message translates to:
  /// **'{count} élément(s) restant(s) seront effacés définitivement. Cette action est irréversible.'**
  String deleteForeverCleanBody(int count);

  /// No description provided for @deleteForeverCleanDone.
  ///
  /// In fr, this message translates to:
  /// **'Les restes supprimés ont été effacés.'**
  String get deleteForeverCleanDone;

  /// No description provided for @deleteForeverCheckSafeHint.
  ///
  /// In fr, this message translates to:
  /// **'Seuls les restes supprimables sans risque peuvent être effacés avec le bouton ci-dessous ; les autres sont à supprimer manuellement si tu n\'en as plus besoin.'**
  String get deleteForeverCheckSafeHint;

  /// No description provided for @lutrisChooseVersionTitle.
  ///
  /// In fr, this message translates to:
  /// **'Choisir une version'**
  String get lutrisChooseVersionTitle;

  /// No description provided for @lutrisNoVersionFound.
  ///
  /// In fr, this message translates to:
  /// **'Aucune version trouvée'**
  String get lutrisNoVersionFound;

  /// No description provided for @lutrisUseDefaultVersion.
  ///
  /// In fr, this message translates to:
  /// **'Utiliser la version par défaut'**
  String get lutrisUseDefaultVersion;

  /// No description provided for @settingsSectionItch.
  ///
  /// In fr, this message translates to:
  /// **'itch.io'**
  String get settingsSectionItch;

  /// No description provided for @itchHint.
  ///
  /// In fr, this message translates to:
  /// **'Connecte ton compte itch.io avec une clé API pour voir tes jeux achetés et les installer.'**
  String get itchHint;

  /// No description provided for @itchApiKeyLabel.
  ///
  /// In fr, this message translates to:
  /// **'Clé API itch.io'**
  String get itchApiKeyLabel;

  /// No description provided for @itchOpenApiKey.
  ///
  /// In fr, this message translates to:
  /// **'Ouvrir la page des clés API itch.io'**
  String get itchOpenApiKey;

  /// No description provided for @itchConnectButton.
  ///
  /// In fr, this message translates to:
  /// **'Se connecter à itch.io'**
  String get itchConnectButton;

  /// No description provided for @itchConnectTitle.
  ///
  /// In fr, this message translates to:
  /// **'Connexion à itch.io'**
  String get itchConnectTitle;

  /// No description provided for @itchConnectFailed.
  ///
  /// In fr, this message translates to:
  /// **'Connexion itch.io impossible. Vérifie la clé API.'**
  String get itchConnectFailed;

  /// No description provided for @itchConnected.
  ///
  /// In fr, this message translates to:
  /// **'Connecté à itch.io : {name}'**
  String itchConnected(String name);

  /// No description provided for @itchNotConnected.
  ///
  /// In fr, this message translates to:
  /// **'Non connecté à itch.io'**
  String get itchNotConnected;

  /// No description provided for @itchLogoutButton.
  ///
  /// In fr, this message translates to:
  /// **'Se déconnecter'**
  String get itchLogoutButton;

  /// No description provided for @itchGamesButton.
  ///
  /// In fr, this message translates to:
  /// **'Mes jeux itch.io'**
  String get itchGamesButton;

  /// No description provided for @itchGamesTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mes jeux itch.io'**
  String get itchGamesTitle;

  /// No description provided for @itchGamesLoading.
  ///
  /// In fr, this message translates to:
  /// **'Chargement de tes jeux itch.io…'**
  String get itchGamesLoading;

  /// No description provided for @itchGamesEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucun jeu trouvé sur ce compte itch.io.'**
  String get itchGamesEmpty;

  /// No description provided for @itchGamesError.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de récupérer la liste des jeux itch.io (clé ou réseau).'**
  String get itchGamesError;

  /// No description provided for @itchConnectedToast.
  ///
  /// In fr, this message translates to:
  /// **'Connecté à itch.io'**
  String get itchConnectedToast;

  /// No description provided for @itchMenuOption.
  ///
  /// In fr, this message translates to:
  /// **'Jeu itch.io'**
  String get itchMenuOption;

  /// No description provided for @itchMenuSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Télécharger et installer un jeu de ton compte itch.io'**
  String get itchMenuSubtitle;

  /// No description provided for @itchChooseUploadTitle.
  ///
  /// In fr, this message translates to:
  /// **'Choisir un fichier'**
  String get itchChooseUploadTitle;

  /// No description provided for @itchNoUploads.
  ///
  /// In fr, this message translates to:
  /// **'Aucun fichier téléchargeable pour ce jeu.'**
  String get itchNoUploads;

  /// No description provided for @itchUploadsError.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de récupérer les fichiers du jeu.'**
  String get itchUploadsError;

  /// No description provided for @itchDownloading.
  ///
  /// In fr, this message translates to:
  /// **'Téléchargement de {name}…'**
  String itchDownloading(String name);

  /// No description provided for @itchDownloadFailed.
  ///
  /// In fr, this message translates to:
  /// **'Téléchargement de {name} impossible.'**
  String itchDownloadFailed(String name);

  /// No description provided for @itchExtracting.
  ///
  /// In fr, this message translates to:
  /// **'Installation de {name}…'**
  String itchExtracting(String name);

  /// No description provided for @itchExtractFailed.
  ///
  /// In fr, this message translates to:
  /// **'Décompression impossible.'**
  String get itchExtractFailed;

  /// No description provided for @itchMissingTool.
  ///
  /// In fr, this message translates to:
  /// **'Outil de décompression manquant (installe unzip, 7z ou bsdtar).'**
  String get itchMissingTool;

  /// No description provided for @itchNoProgram.
  ///
  /// In fr, this message translates to:
  /// **'Aucun programme lançable trouvé dans le fichier.'**
  String get itchNoProgram;

  /// No description provided for @itchInstalled.
  ///
  /// In fr, this message translates to:
  /// **'{name} ajouté à la bibliothèque.'**
  String itchInstalled(String name);

  /// No description provided for @itchNoFileUrl.
  ///
  /// In fr, this message translates to:
  /// **'Lien de téléchargement introuvable.'**
  String get itchNoFileUrl;

  /// No description provided for @settingsSectionUbisoft.
  ///
  /// In fr, this message translates to:
  /// **'Ubisoft'**
  String get settingsSectionUbisoft;

  /// No description provided for @ubisoftMenuOption.
  ///
  /// In fr, this message translates to:
  /// **'Ubisoft Connect'**
  String get ubisoftMenuOption;

  /// No description provided for @ubisoftMenuSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Installer ou ajouter le lanceur Ubisoft Connect'**
  String get ubisoftMenuSubtitle;

  /// No description provided for @ubisoftInfoHint.
  ///
  /// In fr, this message translates to:
  /// **'La connexion à ton compte Ubisoft se fait dans Ubisoft Connect. Yalın télécharge l\'installeur officiel, l\'installe avec Wine et ajoute le lanceur à la bibliothèque.'**
  String get ubisoftInfoHint;

  /// No description provided for @ubisoftInstalledStatus.
  ///
  /// In fr, this message translates to:
  /// **'Ubisoft Connect est installé.'**
  String get ubisoftInstalledStatus;

  /// No description provided for @ubisoftNotInstalledStatus.
  ///
  /// In fr, this message translates to:
  /// **'Ubisoft Connect n\'est pas installé.'**
  String get ubisoftNotInstalledStatus;

  /// No description provided for @ubisoftInstallButton.
  ///
  /// In fr, this message translates to:
  /// **'Installer Ubisoft Connect'**
  String get ubisoftInstallButton;

  /// No description provided for @ubisoftAddButton.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter Ubisoft Connect à la bibliothèque'**
  String get ubisoftAddButton;

  /// No description provided for @ubisoftWebsiteButton.
  ///
  /// In fr, this message translates to:
  /// **'Site officiel Ubisoft'**
  String get ubisoftWebsiteButton;

  /// No description provided for @ubisoftDownloading.
  ///
  /// In fr, this message translates to:
  /// **'Téléchargement d\'Ubisoft Connect…'**
  String get ubisoftDownloading;

  /// No description provided for @ubisoftDownloadTitle.
  ///
  /// In fr, this message translates to:
  /// **'Téléchargement d\'Ubisoft Connect'**
  String get ubisoftDownloadTitle;

  /// No description provided for @ubisoftInstalling.
  ///
  /// In fr, this message translates to:
  /// **'Installation d\'Ubisoft Connect…'**
  String get ubisoftInstalling;

  /// No description provided for @ubisoftInstallTitle.
  ///
  /// In fr, this message translates to:
  /// **'Installation d\'Ubisoft Connect'**
  String get ubisoftInstallTitle;

  /// No description provided for @ubisoftDownloadFailed.
  ///
  /// In fr, this message translates to:
  /// **'Téléchargement d\'Ubisoft Connect impossible.'**
  String get ubisoftDownloadFailed;

  /// No description provided for @ubisoftInstallFailed.
  ///
  /// In fr, this message translates to:
  /// **'Installation d\'Ubisoft Connect impossible.'**
  String get ubisoftInstallFailed;

  /// No description provided for @ubisoftAddedToLibrary.
  ///
  /// In fr, this message translates to:
  /// **'Ubisoft Connect ajouté à la bibliothèque.'**
  String get ubisoftAddedToLibrary;

  /// No description provided for @typeUbisoft.
  ///
  /// In fr, this message translates to:
  /// **'Ubisoft Connect'**
  String get typeUbisoft;

  /// No description provided for @originUbisoft.
  ///
  /// In fr, this message translates to:
  /// **'Ubisoft'**
  String get originUbisoft;

  /// No description provided for @settingsSectionExtras.
  ///
  /// In fr, this message translates to:
  /// **'Fonctions de jeu'**
  String get settingsSectionExtras;

  /// No description provided for @extrasHint.
  ///
  /// In fr, this message translates to:
  /// **'Active seulement les fonctions que tu veux utiliser. Elles sont désactivées par défaut.'**
  String get extrasHint;

  /// No description provided for @featurePlaytimeTitle.
  ///
  /// In fr, this message translates to:
  /// **'Suivi du temps de jeu'**
  String get featurePlaytimeTitle;

  /// No description provided for @featurePlaytimeHint.
  ///
  /// In fr, this message translates to:
  /// **'Enregistre la durée et la date du dernier lancement de chaque jeu.'**
  String get featurePlaytimeHint;

  /// No description provided for @featureSavesTitle.
  ///
  /// In fr, this message translates to:
  /// **'Sauvegardes'**
  String get featureSavesTitle;

  /// No description provided for @featureSavesHint.
  ///
  /// In fr, this message translates to:
  /// **'Sauvegarde et restaure les dossiers de sauvegarde des préfixes Wine.'**
  String get featureSavesHint;

  /// No description provided for @featureGamepadTitle.
  ///
  /// In fr, this message translates to:
  /// **'Manettes'**
  String get featureGamepadTitle;

  /// No description provided for @featureGamepadHint.
  ///
  /// In fr, this message translates to:
  /// **'Teste les boutons d\'une manette et choisis un profil par jeu.'**
  String get featureGamepadHint;

  /// No description provided for @featurePerformanceTitle.
  ///
  /// In fr, this message translates to:
  /// **'Performances'**
  String get featurePerformanceTitle;

  /// No description provided for @featurePerformanceHint.
  ///
  /// In fr, this message translates to:
  /// **'Affiche les options MangoHud et GameMode par jeu.'**
  String get featurePerformanceHint;

  /// No description provided for @featureGameUpdatesTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mises à jour des jeux'**
  String get featureGameUpdatesTitle;

  /// No description provided for @featureGameUpdatesHint.
  ///
  /// In fr, this message translates to:
  /// **'Vérifie au démarrage les mises à jour Steam et Epic et les signale dans la bibliothèque.'**
  String get featureGameUpdatesHint;

  /// No description provided for @featureSteamAutoTitle.
  ///
  /// In fr, this message translates to:
  /// **'Jeux Steam automatiques'**
  String get featureSteamAutoTitle;

  /// No description provided for @featureSteamAutoHint.
  ///
  /// In fr, this message translates to:
  /// **'Ajoute les jeux Steam installés à la bibliothèque.'**
  String get featureSteamAutoHint;

  /// No description provided for @featureEpicAutoTitle.
  ///
  /// In fr, this message translates to:
  /// **'Jeux Epic automatiques'**
  String get featureEpicAutoTitle;

  /// No description provided for @featureEpicAutoHint.
  ///
  /// In fr, this message translates to:
  /// **'Ajoute les jeux Epic installés à la bibliothèque.'**
  String get featureEpicAutoHint;

  /// No description provided for @featureSyncButton.
  ///
  /// In fr, this message translates to:
  /// **'Synchroniser maintenant'**
  String get featureSyncButton;

  /// No description provided for @featureSyncDone.
  ///
  /// In fr, this message translates to:
  /// **'{count} jeu(x) ajouté(s) à la bibliothèque.'**
  String featureSyncDone(int count);

  /// No description provided for @gameUpdateBadge.
  ///
  /// In fr, this message translates to:
  /// **'Mise à jour disponible'**
  String get gameUpdateBadge;

  /// No description provided for @checkGameUpdatesButton.
  ///
  /// In fr, this message translates to:
  /// **'Vérifier les mises à jour des jeux'**
  String get checkGameUpdatesButton;

  /// No description provided for @gameUpdatesNone.
  ///
  /// In fr, this message translates to:
  /// **'Aucune mise à jour de jeu détectée.'**
  String get gameUpdatesNone;

  /// No description provided for @gameUpdatesFound.
  ///
  /// In fr, this message translates to:
  /// **'{count} jeu(x) avec une mise à jour disponible.'**
  String gameUpdatesFound(int count);

  /// No description provided for @playtimeLabel.
  ///
  /// In fr, this message translates to:
  /// **'Temps de jeu'**
  String get playtimeLabel;

  /// No description provided for @playtimeNever.
  ///
  /// In fr, this message translates to:
  /// **'Jamais lancé'**
  String get playtimeNever;

  /// No description provided for @playtimeDuration.
  ///
  /// In fr, this message translates to:
  /// **'{hours} h {minutes} min'**
  String playtimeDuration(int hours, int minutes);

  /// No description provided for @playtimeLastLaunch.
  ///
  /// In fr, this message translates to:
  /// **'Dernier lancement : {date}'**
  String playtimeLastLaunch(String date);

  /// No description provided for @savesButton.
  ///
  /// In fr, this message translates to:
  /// **'Sauvegardes…'**
  String get savesButton;

  /// No description provided for @savesTitle.
  ///
  /// In fr, this message translates to:
  /// **'Sauvegardes — {name}'**
  String savesTitle(String name);

  /// No description provided for @savesIntro.
  ///
  /// In fr, this message translates to:
  /// **'Choisis les dossiers à sauvegarder, puis crée une sauvegarde. Restaurer remet les fichiers sauvegardés à leur place.'**
  String get savesIntro;

  /// No description provided for @savesNoPrefix.
  ///
  /// In fr, this message translates to:
  /// **'Aucun préfixe Wine trouvé pour ce jeu.'**
  String get savesNoPrefix;

  /// No description provided for @savesNoCandidates.
  ///
  /// In fr, this message translates to:
  /// **'Aucun dossier de sauvegarde trouvé dans ce préfixe.'**
  String get savesNoCandidates;

  /// No description provided for @savesSelectFolders.
  ///
  /// In fr, this message translates to:
  /// **'Dossiers à sauvegarder'**
  String get savesSelectFolders;

  /// No description provided for @savesCreateBackup.
  ///
  /// In fr, this message translates to:
  /// **'Créer une sauvegarde'**
  String get savesCreateBackup;

  /// No description provided for @savesBackupCreated.
  ///
  /// In fr, this message translates to:
  /// **'Sauvegarde créée.'**
  String get savesBackupCreated;

  /// No description provided for @savesBackupFailed.
  ///
  /// In fr, this message translates to:
  /// **'Sauvegarde impossible.'**
  String get savesBackupFailed;

  /// No description provided for @savesRestore.
  ///
  /// In fr, this message translates to:
  /// **'Restaurer'**
  String get savesRestore;

  /// No description provided for @savesRestoreConfirmTitle.
  ///
  /// In fr, this message translates to:
  /// **'Restaurer la sauvegarde ?'**
  String get savesRestoreConfirmTitle;

  /// No description provided for @savesRestoreConfirmBody.
  ///
  /// In fr, this message translates to:
  /// **'Les fichiers actuels de ce jeu seront remplacés par la sauvegarde du {date}.'**
  String savesRestoreConfirmBody(String date);

  /// No description provided for @savesRestored.
  ///
  /// In fr, this message translates to:
  /// **'Sauvegarde restaurée.'**
  String get savesRestored;

  /// No description provided for @savesRestoreFailed.
  ///
  /// In fr, this message translates to:
  /// **'Restauration impossible.'**
  String get savesRestoreFailed;

  /// No description provided for @savesDelete.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer'**
  String get savesDelete;

  /// No description provided for @savesDeleteConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer cette sauvegarde ?'**
  String get savesDeleteConfirm;

  /// No description provided for @savesNoBackups.
  ///
  /// In fr, this message translates to:
  /// **'Aucune sauvegarde pour ce jeu.'**
  String get savesNoBackups;

  /// No description provided for @savesBackupLabel.
  ///
  /// In fr, this message translates to:
  /// **'{date}'**
  String savesBackupLabel(String date);

  /// No description provided for @gamepadTestButton.
  ///
  /// In fr, this message translates to:
  /// **'Tester une manette'**
  String get gamepadTestButton;

  /// No description provided for @gamepadTestTitle.
  ///
  /// In fr, this message translates to:
  /// **'Test de manette'**
  String get gamepadTestTitle;

  /// No description provided for @gamepadNoDevice.
  ///
  /// In fr, this message translates to:
  /// **'Aucune manette détectée. Branche une manette et réessaie.'**
  String get gamepadNoDevice;

  /// No description provided for @gamepadPressButton.
  ///
  /// In fr, this message translates to:
  /// **'Appuie sur les boutons et bouge les sticks.'**
  String get gamepadPressButton;

  /// No description provided for @gamepadButtons.
  ///
  /// In fr, this message translates to:
  /// **'Boutons'**
  String get gamepadButtons;

  /// No description provided for @gamepadAxes.
  ///
  /// In fr, this message translates to:
  /// **'Axes'**
  String get gamepadAxes;

  /// No description provided for @gamepadProfileSection.
  ///
  /// In fr, this message translates to:
  /// **'Profil de manette'**
  String get gamepadProfileSection;

  /// No description provided for @gamepadProfileAuto.
  ///
  /// In fr, this message translates to:
  /// **'Automatique'**
  String get gamepadProfileAuto;

  /// No description provided for @gamepadProfileXbox.
  ///
  /// In fr, this message translates to:
  /// **'Xbox'**
  String get gamepadProfileXbox;

  /// No description provided for @gamepadProfilePlaystation.
  ///
  /// In fr, this message translates to:
  /// **'PlayStation'**
  String get gamepadProfilePlaystation;

  /// No description provided for @gamepadProfileNintendo.
  ///
  /// In fr, this message translates to:
  /// **'Nintendo'**
  String get gamepadProfileNintendo;

  /// No description provided for @gamepadProfileHint.
  ///
  /// In fr, this message translates to:
  /// **'Le profil Nintendo échange les libellés des boutons A/B et X/Y.'**
  String get gamepadProfileHint;

  /// No description provided for @perfMangoHud.
  ///
  /// In fr, this message translates to:
  /// **'Afficher les performances (MangoHud)'**
  String get perfMangoHud;

  /// No description provided for @perfGameMode.
  ///
  /// In fr, this message translates to:
  /// **'Activer GameMode'**
  String get perfGameMode;

  /// No description provided for @perfMissingTools.
  ///
  /// In fr, this message translates to:
  /// **'MangoHud ou GameMode n\'est pas installé. Installe-le pour que l\'option agisse.'**
  String get perfMissingTools;

  /// No description provided for @perfHint.
  ///
  /// In fr, this message translates to:
  /// **'Ces options sont appliquées au lancement du jeu.'**
  String get perfHint;

  /// No description provided for @themeNameLight.
  ///
  /// In fr, this message translates to:
  /// **'Clair'**
  String get themeNameLight;

  /// No description provided for @bannerSizeLabel.
  ///
  /// In fr, this message translates to:
  /// **'Taille des bannières'**
  String get bannerSizeLabel;

  /// No description provided for @bannerSizeSmall.
  ///
  /// In fr, this message translates to:
  /// **'Petite'**
  String get bannerSizeSmall;

  /// No description provided for @bannerSizeNormal.
  ///
  /// In fr, this message translates to:
  /// **'Normale'**
  String get bannerSizeNormal;

  /// No description provided for @bannerSizeLarge.
  ///
  /// In fr, this message translates to:
  /// **'Grande'**
  String get bannerSizeLarge;

  /// No description provided for @quickAccentLabel.
  ///
  /// In fr, this message translates to:
  /// **'Couleur d\'accent'**
  String get quickAccentLabel;

  /// No description provided for @quickAccentHint.
  ///
  /// In fr, this message translates to:
  /// **'Crée un thème personnalisé à partir du thème actuel avec cette couleur d\'accent.'**
  String get quickAccentHint;

  /// No description provided for @globalShortcutTitle.
  ///
  /// In fr, this message translates to:
  /// **'Raccourci clavier global'**
  String get globalShortcutTitle;

  /// No description provided for @globalShortcutHint.
  ///
  /// In fr, this message translates to:
  /// **'Ouvre Yalın avec une touche, même quand une autre fenêtre est active. Configuré automatiquement sur GNOME, KDE, XFCE, Cinnamon, MATE et LXQt.'**
  String get globalShortcutHint;

  /// No description provided for @globalShortcutEnable.
  ///
  /// In fr, this message translates to:
  /// **'Activer le raccourci clavier global'**
  String get globalShortcutEnable;

  /// No description provided for @globalShortcutKeyLabel.
  ///
  /// In fr, this message translates to:
  /// **'Touche'**
  String get globalShortcutKeyLabel;

  /// No description provided for @globalShortcutSaved.
  ///
  /// In fr, this message translates to:
  /// **'Raccourci clavier enregistré.'**
  String get globalShortcutSaved;

  /// No description provided for @globalShortcutFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible d\'enregistrer le raccourci automatiquement. Ajoute un raccourci vers yalin dans les paramètres de ton bureau.'**
  String get globalShortcutFailed;

  /// No description provided for @importAppsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Importer des applications'**
  String get importAppsTitle;

  /// No description provided for @importAppsSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Importer un dossier Yalin-Applications-… créé sur un autre PC.'**
  String get importAppsSubtitle;

  /// No description provided for @importAppsButton.
  ///
  /// In fr, this message translates to:
  /// **'Importer des applications'**
  String get importAppsButton;

  /// No description provided for @importAppsDone.
  ///
  /// In fr, this message translates to:
  /// **'{count} application(s) importée(s).'**
  String importAppsDone(int count);

  /// No description provided for @importAppsNone.
  ///
  /// In fr, this message translates to:
  /// **'Aucune application à importer dans ce dossier.'**
  String get importAppsNone;

  /// No description provided for @importAppsFailed.
  ///
  /// In fr, this message translates to:
  /// **'Import impossible : dossier d\'export invalide.'**
  String get importAppsFailed;

  /// No description provided for @importConfigTitle.
  ///
  /// In fr, this message translates to:
  /// **'Importer une configuration'**
  String get importConfigTitle;

  /// No description provided for @importConfigSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Importer un dossier Yalin-Config-… (réglages, bibliothèque).'**
  String get importConfigSubtitle;

  /// No description provided for @importConfigButton.
  ///
  /// In fr, this message translates to:
  /// **'Importer une configuration'**
  String get importConfigButton;

  /// No description provided for @importConfigConfirmTitle.
  ///
  /// In fr, this message translates to:
  /// **'Importer la configuration ?'**
  String get importConfigConfirmTitle;

  /// No description provided for @importConfigConfirmBody.
  ///
  /// In fr, this message translates to:
  /// **'Les réglages et les entrées absentes de la bibliothèque seront ajoutés. Tes entrées actuelles ne sont pas supprimées.'**
  String get importConfigConfirmBody;

  /// No description provided for @importConfigDone.
  ///
  /// In fr, this message translates to:
  /// **'Configuration importée : {count} entrée(s).'**
  String importConfigDone(int count);

  /// No description provided for @importConfigFailed.
  ///
  /// In fr, this message translates to:
  /// **'Import de la configuration impossible.'**
  String get importConfigFailed;

  /// No description provided for @featureGamepadNavTitle.
  ///
  /// In fr, this message translates to:
  /// **'Navigation au gamepad'**
  String get featureGamepadNavTitle;

  /// No description provided for @featureGamepadNavHint.
  ///
  /// In fr, this message translates to:
  /// **'Croix directionnelle ou stick pour te déplacer, A pour valider, B pour revenir en arrière.'**
  String get featureGamepadNavHint;

  /// No description provided for @dxvkSection.
  ///
  /// In fr, this message translates to:
  /// **'DXVK et VKD3D'**
  String get dxvkSection;

  /// No description provided for @dxvkHint.
  ///
  /// In fr, this message translates to:
  /// **'DXVK améliore les jeux Direct3D 9, 10 et 11. VKD3D améliore les jeux Direct3D 12. Ils sont copiés dans le préfixe Wine de ce jeu.'**
  String get dxvkHint;

  /// No description provided for @dxvkName.
  ///
  /// In fr, this message translates to:
  /// **'DXVK'**
  String get dxvkName;

  /// No description provided for @vkd3dName.
  ///
  /// In fr, this message translates to:
  /// **'VKD3D'**
  String get vkd3dName;

  /// No description provided for @dxvkInstalled.
  ///
  /// In fr, this message translates to:
  /// **'Installé : {version}'**
  String dxvkInstalled(String version);

  /// No description provided for @dxvkNotInstalled.
  ///
  /// In fr, this message translates to:
  /// **'Non installé'**
  String get dxvkNotInstalled;

  /// No description provided for @dxvkInstall.
  ///
  /// In fr, this message translates to:
  /// **'Installer'**
  String get dxvkInstall;

  /// No description provided for @dxvkUpdate.
  ///
  /// In fr, this message translates to:
  /// **'Mettre à jour'**
  String get dxvkUpdate;

  /// No description provided for @dxvkRemove.
  ///
  /// In fr, this message translates to:
  /// **'Désinstaller'**
  String get dxvkRemove;

  /// No description provided for @dxvkWorking.
  ///
  /// In fr, this message translates to:
  /// **'Installation en cours…'**
  String get dxvkWorking;

  /// No description provided for @dxvkFailed.
  ///
  /// In fr, this message translates to:
  /// **'Échec de l\'installation. Vérifie la connexion internet et le préfixe Wine.'**
  String get dxvkFailed;

  /// No description provided for @dxvkRemoved.
  ///
  /// In fr, this message translates to:
  /// **'DXVK et VKD3D retirés du préfixe.'**
  String get dxvkRemoved;

  /// No description provided for @dxvkNoPrefix.
  ///
  /// In fr, this message translates to:
  /// **'Préfixe Wine introuvable pour ce jeu.'**
  String get dxvkNoPrefix;

  /// No description provided for @gameUpdatesInstallButton.
  ///
  /// In fr, this message translates to:
  /// **'Installer les mises à jour'**
  String get gameUpdatesInstallButton;

  /// No description provided for @gameUpdatesNoneFound.
  ///
  /// In fr, this message translates to:
  /// **'Aucune mise à jour en attente.'**
  String get gameUpdatesNoneFound;

  /// No description provided for @gameUpdatesAll.
  ///
  /// In fr, this message translates to:
  /// **'Tout mettre à jour'**
  String get gameUpdatesAll;

  /// No description provided for @gameUpdateDone.
  ///
  /// In fr, this message translates to:
  /// **'{name} est à jour.'**
  String gameUpdateDone(String name);

  /// No description provided for @gameUpdateFailed.
  ///
  /// In fr, this message translates to:
  /// **'Échec de la mise à jour de {name}.'**
  String gameUpdateFailed(String name);

  /// No description provided for @gameUpdateNotSupported.
  ///
  /// In fr, this message translates to:
  /// **'Mise à jour automatique impossible pour {name}.'**
  String gameUpdateNotSupported(String name);

  /// No description provided for @gameUpdateSteam.
  ///
  /// In fr, this message translates to:
  /// **'Steam installe la mise à jour au prochain lancement.'**
  String get gameUpdateSteam;

  /// No description provided for @gameUpdateWorking.
  ///
  /// In fr, this message translates to:
  /// **'Mise à jour de {name}…'**
  String gameUpdateWorking(String name);

  /// No description provided for @settingsSectionEmulators.
  ///
  /// In fr, this message translates to:
  /// **'Émulateurs'**
  String get settingsSectionEmulators;

  /// No description provided for @emulatorsHint.
  ///
  /// In fr, this message translates to:
  /// **'Yalın détecte les émulateurs installés. Ajoute un dossier de jeux pour créer les entrées de la bibliothèque.'**
  String get emulatorsHint;

  /// No description provided for @emulatorsDetected.
  ///
  /// In fr, this message translates to:
  /// **'Émulateurs détectés'**
  String get emulatorsDetected;

  /// No description provided for @emulatorsNone.
  ///
  /// In fr, this message translates to:
  /// **'Aucun émulateur détecté.'**
  String get emulatorsNone;

  /// No description provided for @emulatorsAddFolder.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter un dossier de jeux'**
  String get emulatorsAddFolder;

  /// No description provided for @emulatorsScanDone.
  ///
  /// In fr, this message translates to:
  /// **'{count} jeu(x) ajouté(s).'**
  String emulatorsScanDone(int count);

  /// No description provided for @emulatorsScanNone.
  ///
  /// In fr, this message translates to:
  /// **'Aucun jeu compatible trouvé.'**
  String get emulatorsScanNone;

  /// No description provided for @emulatorNotInstalledTitle.
  ///
  /// In fr, this message translates to:
  /// **'Émulateur non installé'**
  String get emulatorNotInstalledTitle;

  /// No description provided for @emulatorNotInstalledBody.
  ///
  /// In fr, this message translates to:
  /// **'Installe un émulateur pour les fichiers .{ext} avec le gestionnaire de paquets de ta distribution, puis réessaie.'**
  String emulatorNotInstalledBody(String ext);

  /// No description provided for @originEmulator.
  ///
  /// In fr, this message translates to:
  /// **'Émulateur'**
  String get originEmulator;

  /// No description provided for @diagnosticsButton.
  ///
  /// In fr, this message translates to:
  /// **'Vérifier les prérequis'**
  String get diagnosticsButton;

  /// No description provided for @diagnosticsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Diagnostic des prérequis'**
  String get diagnosticsTitle;

  /// No description provided for @diagnosticsHint.
  ///
  /// In fr, this message translates to:
  /// **'Vérifie les outils utiles à Yalın et aux jeux.'**
  String get diagnosticsHint;

  /// No description provided for @diagnosticsOk.
  ///
  /// In fr, this message translates to:
  /// **'Prêt'**
  String get diagnosticsOk;

  /// No description provided for @diagnosticsMissing.
  ///
  /// In fr, this message translates to:
  /// **'Manquant'**
  String get diagnosticsMissing;

  /// No description provided for @diagnosticsCheckGtk.
  ///
  /// In fr, this message translates to:
  /// **'GTK 3'**
  String get diagnosticsCheckGtk;

  /// No description provided for @diagnosticsCheckSqlite.
  ///
  /// In fr, this message translates to:
  /// **'SQLite'**
  String get diagnosticsCheckSqlite;

  /// No description provided for @diagnosticsCheckXdg.
  ///
  /// In fr, this message translates to:
  /// **'xdg-open'**
  String get diagnosticsCheckXdg;

  /// No description provided for @diagnosticsCheckTerminal.
  ///
  /// In fr, this message translates to:
  /// **'Terminal'**
  String get diagnosticsCheckTerminal;

  /// No description provided for @diagnosticsCheckWine.
  ///
  /// In fr, this message translates to:
  /// **'Wine'**
  String get diagnosticsCheckWine;

  /// No description provided for @diagnosticsCheckVulkan.
  ///
  /// In fr, this message translates to:
  /// **'Vulkan'**
  String get diagnosticsCheckVulkan;

  /// No description provided for @diagnosticsCheckGpu.
  ///
  /// In fr, this message translates to:
  /// **'Carte graphique'**
  String get diagnosticsCheckGpu;

  /// No description provided for @diagnosticsInstallHint.
  ///
  /// In fr, this message translates to:
  /// **'Installe-le avec le gestionnaire de paquets de ta distribution.'**
  String get diagnosticsInstallHint;

  /// No description provided for @diagnosticsVulkanHint.
  ///
  /// In fr, this message translates to:
  /// **'Vulkan est nécessaire pour DXVK et VKD3D.'**
  String get diagnosticsVulkanHint;

  /// No description provided for @diagnosticsAllOk.
  ///
  /// In fr, this message translates to:
  /// **'Tous les prérequis principaux sont présents.'**
  String get diagnosticsAllOk;

  /// Préfixe Wine sans user.reg
  ///
  /// In fr, this message translates to:
  /// **'Préfixe Wine invalide : user.reg est absent. Lance le jeu une première fois pour créer le préfixe.'**
  String get dxvkInvalidPrefix;

  /// zstd absent pour extraire VKD3D
  ///
  /// In fr, this message translates to:
  /// **'zstd est nécessaire pour installer VKD3D. Installe-le avec le gestionnaire de paquets de ta distribution.'**
  String get dxvkZstdMissing;

  /// Titre du réglage des sons d'interface
  ///
  /// In fr, this message translates to:
  /// **'Sons de l\'interface'**
  String get uiSoundsTitle;

  /// Description des sons d'interface
  ///
  /// In fr, this message translates to:
  /// **'Sons courts et neutres pour les clics, la navigation, les bascules et les confirmations. Aucun son de jeu.'**
  String get uiSoundsHint;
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
        'ar',
        'en',
        'es',
        'fr',
        'it',
        'pt',
        'tr'
      ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'it':
      return AppLocalizationsIt();
    case 'pt':
      return AppLocalizationsPt();
    case 'tr':
      return AppLocalizationsTr();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
