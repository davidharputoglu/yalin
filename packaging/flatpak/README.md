# Yalın en Flatpak

Le manifeste `io.github.davidharputoglu.yalin.yaml` empaquette le bundle
Flutter précompilé de la release v0.1.19 (archive `yalin-linux-x64.tar.gz`,
empreinte SHA-256 vérifiée par `flatpak-builder`). Aucun SDK Flutter n'est
nécessaire pour construire le Flatpak.

## Construire et installer (utilisateur courant)

```bash
flatpak install --user flathub org.gnome.Platform//48 org.gnome.Sdk//48
./build-flatpak.sh
```

Lancer :

```bash
flatpak run io.github.davidharputoglu.yalin
```

Créer un fichier `.flatpak` à partager :

```bash
./build-flatpak.sh --bundle
```

## Permissions

- `--filesystem=host` et `--talk-name=org.freedesktop.Flatpak` : Yalın lance
  les jeux et applications de l'hôte avec `flatpak-spawn --host`.
- `--share=network` : téléchargements (Ruffle, gogdl, Legendary, bannières,
  mises à jour).
- `--device=dri` : accélération graphique.
- X11 et Wayland.

## Mettre à jour vers une nouvelle version

1. Changer l'URL `v0.1.19` et le `sha256` de la source dans le manifeste
   (`sha256sum yalin-linux-x64.tar.gz`).
2. Mettre à jour la version dans `io.github.davidharputoglu.yalin.metainfo.xml`.

Non testé dans cet environnement (flatpak-builder absent).
