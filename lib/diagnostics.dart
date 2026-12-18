part of 'main.dart';

// ---------------------------------------------------------------------------
// Diagnostic des prérequis : vérifie les outils utiles à Yalın et aux jeux
// (GTK, SQLite, xdg-open, terminal, Wine, Vulkan, carte graphique, DXVK)
// et affiche un bilan clair dans un dialogue.
// ---------------------------------------------------------------------------

class DiagnosticItem {
  final String key;
  final bool ok;
  final String? detail;
  final bool required;
  const DiagnosticItem(
    this.key, {
    required this.ok,
    this.detail,
    this.required = true,
  });
}

class DiagnosticsHelper {
  static Future<String?> _firstOutput(String cmd, List<String> args) async {
    try {
      final r = await SystemHelper.hostRun(cmd, args);
      if (r.exitCode != 0) return null;
      final out = (r.stdout as String? ?? '').trim();
      return out.isEmpty ? null : out;
    } catch (_) {
      return null;
    }
  }

  static Future<String?> _gpuName() async {
    final lspci = await _firstOutput('sh', [
      '-c',
      r'''lspci 2>/dev/null | grep -Ei "vga|3d|display" | head -n 1''',
    ]);
    if (lspci != null) {
      final m = RegExp(r':\s*(.+)$').firstMatch(lspci);
      return (m?.group(1) ?? lspci).trim();
    }
    final drm = await _firstOutput('sh', [
      '-c',
      r'''for d in /sys/class/drm/card*/device; do [ -r "$d/vendor" ] && echo "$(cat "$d/vendor"):$(cat "$d/device" 2>/dev/null)"; done | head -n 1''',
    ]);
    return drm;
  }

  static Future<bool> _vulkanPresent() async {
    if (await SystemHelper.commandExists('vulkaninfo')) {
      final r = await _firstOutput('vulkaninfo', ['--summary']);
      if (r != null) return true;
    }
    try {
      final r = await SystemHelper.hostRun('sh', [
        '-c',
        'ls /usr/lib/x86_64-linux-gnu/libvulkan.so* /usr/lib64/libvulkan.so* '
            '/usr/lib/libvulkan.so* /run/opengl-driver/lib/libvulkan.so* '
            '2>/dev/null | head -n 1',
      ]);
      return r.exitCode == 0 && (r.stdout as String? ?? '').trim().isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  static Future<List<DiagnosticItem>> run() async {
    final items = <DiagnosticItem>[];
    // GTK : si Yalın affiche cette fenêtre, GTK fonctionne.
    items.add(const DiagnosticItem('gtk', ok: true));

    var sqliteOk = false;
    try {
      await AppDatabase.instance.getSetting('diagnostics_probe');
      sqliteOk = true;
    } catch (_) {}
    items.add(DiagnosticItem('sqlite', ok: sqliteOk));

    items.add(DiagnosticItem(
      'xdg',
      ok: await SystemHelper.commandExists('xdg-open'),
      required: false,
    ));

    final terminal = await SystemHelper.findTerminalEmulator();
    items.add(DiagnosticItem(
      'terminal',
      ok: terminal != null,
      detail: terminal,
      required: false,
    ));

    final runners = await WineRunnerHelper.listInstalled();
    final wineOk = await WineHelper.isWineInstalled() || runners.isNotEmpty;
    items.add(DiagnosticItem('wine', ok: wineOk, required: false));

    final vulkanOk = await _vulkanPresent();
    items.add(DiagnosticItem('vulkan', ok: vulkanOk));

    final gpu = await _gpuName();
    items.add(DiagnosticItem('gpu', ok: gpu != null, detail: gpu));

    final dxvkOk = await DxvkHelper.anyInstalled();
    items.add(DiagnosticItem('dxvk', ok: dxvkOk, required: false));

    return items;
  }
}

Future<void> showDiagnosticsDialog(BuildContext context) {
  return showDialog<void>(
    context: context,
    builder: (_) => const _DiagnosticsDialog(),
  );
}

class _DiagnosticsDialog extends StatefulWidget {
  const _DiagnosticsDialog();

  @override
  State<_DiagnosticsDialog> createState() => _DiagnosticsDialogState();
}

class _DiagnosticsDialogState extends State<_DiagnosticsDialog> {
  bool _loading = true;
  List<DiagnosticItem> _items = const [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final items = await DiagnosticsHelper.run();
    if (!mounted) return;
    setState(() {
      _items = items;
      _loading = false;
    });
  }

  String _label(AppLocalizations l, String key) {
    switch (key) {
      case 'gtk':
        return l.diagnosticsCheckGtk;
      case 'sqlite':
        return l.diagnosticsCheckSqlite;
      case 'xdg':
        return l.diagnosticsCheckXdg;
      case 'terminal':
        return l.diagnosticsCheckTerminal;
      case 'wine':
        return l.diagnosticsCheckWine;
      case 'vulkan':
        return l.diagnosticsCheckVulkan;
      case 'gpu':
        return l.diagnosticsCheckGpu;
      case 'dxvk':
        return l.dxvkSection;
      default:
        return key;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final allRequiredOk = _items
        .where((i) => i.required && !i.ok)
        .isEmpty;

    Widget body;
    if (_loading) {
      body = Center(
        child: CircularProgressIndicator(color: YalinColors.accent),
      );
    } else {
      body = Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l.diagnosticsHint,
            style: TextStyle(color: YalinColors.textSecondary, fontSize: 12.5),
          ),
          const SizedBox(height: 10),
          for (final item in _items)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    item.ok ? Icons.check_circle_outline : Icons.error_outline,
                    size: 18,
                    color: item.ok ? YalinColors.accent : YalinColors.warning,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _label(l, item.key),
                          style: TextStyle(
                            color: YalinColors.textPrimary,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          item.detail ??
                              (item.ok
                                  ? l.diagnosticsOk
                                  : item.required
                                      ? '${l.diagnosticsMissing} · ${l.diagnosticsInstallHint}'
                                      : l.diagnosticsMissing),
                          style: TextStyle(
                            color: YalinColors.textSecondary,
                            fontSize: 11.5,
                          ),
                        ),
                        if (!item.ok && item.key == 'vulkan')
                          Padding(
                            padding: const EdgeInsets.only(top: 2),
                            child: Text(
                              l.diagnosticsVulkanHint,
                              style: TextStyle(
                                color: YalinColors.textSecondary,
                                fontSize: 11.5,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          if (allRequiredOk) ...[
            const SizedBox(height: 4),
            Text(
              l.diagnosticsAllOk,
              style: TextStyle(
                color: YalinColors.accent,
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ],
      );
    }

    return AlertDialog(
      backgroundColor: YalinColors.container,
      scrollable: true,
      title: Row(
        children: [
          Icon(Icons.fact_check_outlined, color: YalinColors.accent),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              l.diagnosticsTitle,
              style: TextStyle(color: YalinColors.textPrimary, fontSize: 16),
            ),
          ),
        ],
      ),
      content: SizedBox(width: 440, child: body),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l.close),
        ),
      ],
    );
  }
}
