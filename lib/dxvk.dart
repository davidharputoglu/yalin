part of 'main.dart';

// ---------------------------------------------------------------------------
// DXVK et VKD3D : traduction de Direct3D 9/10/11 (DXVK) et Direct3D 12
// (VKD3D) vers Vulkan dans le préfixe Wine d'un jeu. Les DLL officielles
// sont téléchargées depuis GitHub puis copiées dans system32/syswow64, avec
// les surcharges de DLL correspondantes dans user.reg.
// ---------------------------------------------------------------------------

enum DxvkKind { dxvk, vkd3d }

class DxvkRelease {
  final String tag;
  final String url;
  final bool zstd;
  const DxvkRelease(this.tag, this.url, {this.zstd = false});

  String get version {
    final m = RegExp(r'\d+(?:\.\d+)+').firstMatch(tag);
    return m?.group(0) ?? tag.replaceFirst(RegExp(r'^v'), '');
  }
}

enum DxvkInstallError { none, invalidPrefix, missingZstd, failed }

class DxvkHelper {
  static const String _dxvkRepo = 'doitsujin/dxvk';
  static const String _vkd3dRepo = 'HansKristian-Work/vkd3d-proton';

  static const List<String> _dxvkDlls = [
    'd3d9.dll',
    'd3d10core.dll',
    'd3d11.dll',
    'dxgi.dll',
  ];
  static const List<String> _vkd3dDlls = ['d3d12.dll', 'd3d12core.dll'];
  static const List<String> _dxvkOverrides = [
    'd3d9',
    'd3d10core',
    'd3d11',
    'dxgi',
  ];
  static const List<String> _vkd3dOverrides = ['d3d12', 'd3d12core'];

  static String _marker(String prefix, DxvkKind kind) => p.join(
        prefix,
        kind == DxvkKind.dxvk ? '.yalin_dxvk_version' : '.yalin_vkd3d_version',
      );

  /// Extrait le préfixe Wine d'une commande de lancement.
  ///
  /// Sans WINEPREFIX explicite, on retombe sur ~/.wine seulement pour un
  /// Wine système. Pour un runner privé (champ [runner] ou binaire Wine
  /// par chemin absolu), on refuse de deviner ~/.wine : cela créerait un
  /// faux préfixe au mauvais endroit.
  static Future<String?> prefixFromExec(String exec, {String? runner}) async {
    final m = RegExp(
      r"""WINEPREFIX=(?:'([^']*)'|"([^"]*)"|([^\s]+))""",
    ).firstMatch(exec);
    final explicit = m?.group(1) ?? m?.group(2) ?? m?.group(3);
    if (explicit != null && explicit.isNotEmpty) return explicit;
    if (runner != null && runner.isNotEmpty) return null;
    if (exec.contains(WineRunnerHelper.runnersPath)) return null;
    // Binaire Wine appelé par chemin absolu (runner privé ou chemin
    // personnalisé) : pas de repli sur ~/.wine.
    if (RegExp(r"""(?:^|\s|')(/[^'\s]*/bin/wine(?:64)?)(?:'|\s|$)""").hasMatch(exec)) {
      return null;
    }
    final home = Platform.environment['HOME'] ?? '';
    if (home.isEmpty) return null;
    return p.join(home, '.wine');
  }

  /// Un préfixe Wine valide existe déjà : dossier présent, `user.reg`
  /// présent et `drive_c/windows/system32` présent. On n'en crée jamais.
  static Future<bool> isValidPrefix(String prefix) async {
    try {
      if (!await Directory(prefix).exists()) return false;
      if (!await File(p.join(prefix, 'user.reg')).exists()) return false;
      if (!await Directory(p.join(prefix, 'drive_c', 'windows', 'system32')).exists()) {
        return false;
      }
      return true;
    } catch (_) {
      return false;
    }
  }

  static Future<String?> installedVersion(String prefix, DxvkKind kind) async {
    try {
      if (!await isValidPrefix(prefix)) return null;
      final f = File(_marker(prefix, kind));
      if (!await f.exists()) return null;
      final v = (await f.readAsString()).trim();
      return v.isEmpty ? null : v;
    } catch (_) {
      return null;
    }
  }

  /// true si au moins un préfixe connu contient DXVK ou VKD3D (diagnostic).
  static Future<bool> anyInstalled() async {
    try {
      final home = Platform.environment['HOME'] ?? '';
      if (home.isEmpty) return false;
      final roots = <String>[
        p.join(home, '.wine'),
        p.join(home, '.local', 'share', 'yalin', 'prefixes'),
      ];
      for (final root in roots) {
        final d = Directory(root);
        if (!await d.exists()) continue;
        if (root.endsWith('.wine')) {
          if (!await isValidPrefix(root)) continue;
          if (await File(_marker(root, DxvkKind.dxvk)).exists() ||
              await File(_marker(root, DxvkKind.vkd3d)).exists()) {
            return true;
          }
          continue;
        }
        await for (final e in d.list(followLinks: false)) {
          if (e is! Directory) continue;
          if (!await isValidPrefix(e.path)) continue;
          if (await File(_marker(e.path, DxvkKind.dxvk)).exists() ||
              await File(_marker(e.path, DxvkKind.vkd3d)).exists()) {
            return true;
          }
        }
      }
    } catch (_) {}
    return false;
  }

  /// Dernière version publiée sur GitHub pour DXVK ou VKD3D.
  static Future<DxvkRelease?> latest(DxvkKind kind) async {
    final client = newHttpClient();
    try {
      final repo = kind == DxvkKind.dxvk ? _dxvkRepo : _vkd3dRepo;
      final req = await client.getUrl(
        Uri.parse('https://api.github.com/repos/$repo/releases/latest'),
      );
      req.headers.set('User-Agent', 'Yalin-App');
      final resp = await req.close().timeout(_kHttpTimeout);
      if (resp.statusCode != 200) {
        await resp.drain<void>();
        return null;
      }
      final body =
          await resp.transform(utf8.decoder).join().timeout(_kHttpTimeout);
      final data = jsonDecode(body) as Map<String, dynamic>;
      final tag = (data['tag_name'] as String? ?? '').trim();
      final assets = (data['assets'] as List<dynamic>? ?? const [])
          .cast<Map<String, dynamic>>();
      String? url;
      var zstd = false;
      for (final a in assets) {
        final name = (a['name'] as String? ?? '').toLowerCase();
        final u = a['browser_download_url'] as String?;
        if (u == null) continue;
        if (kind == DxvkKind.dxvk) {
          if (name.endsWith('.tar.gz')) {
            url = u;
            break;
          }
        } else {
          if (name.endsWith('.tar.zst')) {
            url = u;
            zstd = true;
            break;
          }
          if (name.endsWith('.tar.gz')) {
            url = u;
          }
        }
      }
      if (tag.isEmpty || url == null) return null;
      return DxvkRelease(tag, url, zstd: zstd);
    } catch (_) {
      return null;
    } finally {
      client.close();
    }
  }

  /// Télécharge et installe DXVK ou VKD3D dans [prefix].
  /// Refuse un préfixe qui n'a pas de `user.reg` valide, sans rien créer.
  static Future<DxvkInstallError> install(
    String prefix,
    DxvkKind kind,
  ) async {
    // Vérifié avant tout téléchargement et sans créer de dossier.
    if (!await isValidPrefix(prefix)) {
      return DxvkInstallError.invalidPrefix;
    }
    final release = await latest(kind);
    if (release == null) return DxvkInstallError.failed;
    if (release.zstd && !await SystemHelper.commandExists('zstd')) {
      return DxvkInstallError.missingZstd;
    }
    final home = Platform.environment['HOME'] ?? '';
    final tmp = Directory(
      p.join(
        home,
        '.local',
        'share',
        'yalin',
        'tmp',
        'dxvk-${DateTime.now().millisecondsSinceEpoch}',
      ),
    );
    final client = newHttpClient();
    var wroteDlls = false;
    try {
      await tmp.create(recursive: true);
      final archive = File(p.join(tmp.path, 'archive'));
      final dl = await client.getUrl(Uri.parse(release.url));
      dl.headers.set('User-Agent', 'Yalin-App');
      final dlResp = await dl.close().timeout(_kHttpTimeout);
      if (dlResp.statusCode != 200) {
        await dlResp.drain<void>();
        return DxvkInstallError.failed;
      }
      final sink = archive.openWrite();
      await dlResp.pipe(sink);
      final extractDir = Directory(p.join(tmp.path, 'extracted'));
      await extractDir.create(recursive: true);
      final tarArgs = release.zstd
          ? ['--zstd', '-xf', archive.path, '-C', extractDir.path]
          : ['-xzf', archive.path, '-C', extractDir.path];
      final res = await SystemHelper.hostRun('tar', tarArgs);
      if (res.exitCode != 0) return DxvkInstallError.failed;

      final dlls = kind == DxvkKind.dxvk ? _dxvkDlls : _vkd3dDlls;
      final found = <String, Map<int, String>>{}; // dll -> {32/64: path}
      await for (final e in extractDir.list(recursive: true)) {
        if (e is! File) continue;
        final base = p.basename(e.path).toLowerCase();
        if (!dlls.contains(base)) continue;
        final norm = e.path.replaceAll('\\', '/').toLowerCase();
        final arch = RegExp(r'/(x32|syswow64)/').hasMatch(norm) ? 32 : 64;
        found.putIfAbsent(base, () => {})[arch] = e.path;
      }
      if (found.isEmpty) return DxvkInstallError.failed;

      final win = p.join(prefix, 'drive_c', 'windows');
      final sys32 = Directory(p.join(win, 'system32'));
      final syswow = Directory(p.join(win, 'syswow64'));
      if (!await sys32.exists()) return DxvkInstallError.invalidPrefix;
      // Préfixe 32 bits sans syswow64 : on ne crée pas de dossier, on
      // copie seulement les DLL correspondant aux dossiers présents.
      final hasWow64 = await syswow.exists();
      for (final entry in found.entries) {
        final x64 = entry.value[64];
        final x32 = entry.value[32];
        if (x64 != null) {
          await File(x64).copy(p.join(sys32.path, entry.key));
          wroteDlls = true;
        }
        if (x32 != null && hasWow64) {
          await File(x32).copy(p.join(syswow.path, entry.key));
          wroteDlls = true;
        }
      }
      final overrides =
          kind == DxvkKind.dxvk ? _dxvkOverrides : _vkd3dOverrides;
      final regOk = await _setOverrides(prefix, overrides, true);
      if (!regOk) {
        // user.reg illisible/absent : on annule les DLL copiées.
        await _deleteDlls(prefix, dlls);
        return DxvkInstallError.invalidPrefix;
      }
      await File(_marker(prefix, kind)).writeAsString(release.version);
      return DxvkInstallError.none;
    } catch (_) {
      if (wroteDlls) {
        try {
          await _deleteDlls(
            prefix,
            kind == DxvkKind.dxvk ? _dxvkDlls : _vkd3dDlls,
          );
        } catch (_) {}
      }
      return DxvkInstallError.failed;
    } finally {
      client.close();
      try {
        await tmp.delete(recursive: true);
      } catch (_) {}
    }
  }

  static Future<void> _deleteDlls(String prefix, List<String> dlls) async {
    final win = p.join(prefix, 'drive_c', 'windows');
    for (final sub in ['system32', 'syswow64']) {
      for (final dll in dlls) {
        final f = File(p.join(win, sub, dll));
        if (await f.exists()) {
          try {
            await f.delete();
          } catch (_) {}
        }
      }
    }
  }

  /// Retire les DLL copiées et les surcharges du préfixe. Retourne false
  /// si le préfixe est invalide (aucune écriture dans user.reg).
  static Future<bool> remove(String prefix, DxvkKind kind) async {
    if (!await isValidPrefix(prefix)) return false;
    try {
      await _deleteDlls(
        prefix,
        kind == DxvkKind.dxvk ? _dxvkDlls : _vkd3dDlls,
      );
      final overrides =
          kind == DxvkKind.dxvk ? _dxvkOverrides : _vkd3dOverrides;
      final ok = await _setOverrides(prefix, overrides, false);
      if (!ok) return false;
      final marker = File(_marker(prefix, kind));
      if (await marker.exists()) await marker.delete();
      return true;
    } catch (_) {
      return false;
    }
  }

  /// Ajoute ou retire les surcharges de DLL dans user.reg, sans lancer Wine.
  /// N'écrit que si `user.reg` existe déjà : retourne false sinon.
  static Future<bool> _setOverrides(
    String prefix,
    List<String> names,
    bool enabled,
  ) async {
    try {
      final f = File(p.join(prefix, 'user.reg'));
      if (!await f.exists()) return false;
      final content = await f.readAsString();
      final lines = content.split('\n');
      const section = '[Software\\\\Wine\\\\DllOverrides]';
      var start = -1;
      for (var i = 0; i < lines.length; i++) {
        if (lines[i].startsWith(section)) {
          start = i;
          break;
        }
      }
      final entries = <String>[
        if (enabled) for (final n in names) '"$n"="native,builtin"',
      ];
      if (start == -1) {
        if (!enabled) return true;
        final ts = DateTime.now().millisecondsSinceEpoch ~/ 1000;
        final buf = StringBuffer(content);
        if (!buf.toString().endsWith('\n')) buf.write('\n');
        buf.write('\n$section $ts\n');
        for (final e in entries) {
          buf.write('$e\n');
        }
        buf.write('\n');
        await f.writeAsString(buf.toString());
        return true;
      }
      var end = lines.length;
      for (var i = start + 1; i < lines.length; i++) {
        if (lines[i].startsWith('[')) {
          end = i;
          break;
        }
      }
      final kept = <String>[];
      for (var i = start + 1; i < end; i++) {
        final line = lines[i].trim();
        final remove = names.any(
          (n) => line.startsWith('"$n"=') || line.startsWith('"$n"="'),
        );
        if (!remove) kept.add(lines[i]);
      }
      // Retire les lignes vides de fin pour replacer proprement les entrées.
      while (kept.isNotEmpty && kept.last.trim().isEmpty) {
        kept.removeLast();
      }
      final rebuilt = <String>[
        ...lines.sublist(0, start + 1),
        ...kept,
        ...entries,
        '',
        ...lines.sublist(end),
      ];
      await f.writeAsString(rebuilt.join('\n'));
      return true;
    } catch (_) {
      return false;
    }
  }
}
