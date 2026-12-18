part of 'main.dart';

// ---------------------------------------------------------------------------
// Options de performance par jeu : affichage MangoHud, GameMode et profil
// de manette. Elles sont lues dans les réglages de lancement (options JSON)
// et ajoutées à la commande au moment du lancement.
// ---------------------------------------------------------------------------

class PerfHelper {
  static const String mangohudKey = 'mangohud';
  static const String gamemodeKey = 'gamemode';
  static const String gamepadKey = 'gamepadProfile';

  static Future<bool> mangohudInstalled() =>
      SystemHelper.commandExists('mangohud');

  static Future<bool> gamemodeInstalled() =>
      SystemHelper.commandExists('gamemoderun');

  /// true si une option activée demande un outil qui n'est pas installé.
  static Future<bool> anyMissing(Map<String, Object?> options) async {
    if (options[mangohudKey] == true && !await mangohudInstalled()) return true;
    if (options[gamemodeKey] == true && !await gamemodeInstalled()) return true;
    return false;
  }

  /// Ajoute les variables et enveloppes (GameMode, MangoHud, profil de
  /// manette) devant [exec]. Sans option active, [exec] est inchangé.
  static String wrapExec(
    String exec,
    Map<String, Object?> options, {
    bool mangohudAvailable = true,
    bool gamemodeAvailable = true,
  }) {
    final mangohud = options[mangohudKey] == true;
    final gamemode = options[gamemodeKey] == true;
    final profile = options[gamepadKey];
    final env = <String>[];
    final profileEnv =
        profile is String ? GamepadProfile.envPrefix(profile) : '';
    if (profileEnv.isNotEmpty) env.add(profileEnv);
    if (mangohud) env.add('MANGOHUD=1');
    final wrappers = <String>[];
    if (gamemode && gamemodeAvailable) wrappers.add('gamemoderun');
    if (mangohud && mangohudAvailable) wrappers.add('mangohud');
    final prefix = [...env, ...wrappers].join(' ');
    if (prefix.isEmpty) return exec;
    return '$prefix $exec';
  }

  /// Comme [wrapExec], en vérifiant d'abord la présence des outils.
  static Future<String> wrapExecChecked(
    String exec,
    Map<String, Object?> options,
  ) async {
    final mangohud = options[mangohudKey] == true;
    final gamemode = options[gamemodeKey] == true;
    final mangohudOk = mangohud ? await mangohudInstalled() : true;
    final gamemodeOk = gamemode ? await gamemodeInstalled() : true;
    return wrapExec(
      exec,
      options,
      mangohudAvailable: mangohudOk,
      gamemodeAvailable: gamemodeOk,
    );
  }
}
