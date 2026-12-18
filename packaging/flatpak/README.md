# Flatpak

Construit un Flatpak local de Yalın à partir du manifeste
`com.github.harputoglu.Yalin.yml`.

## Prérequis

- Flutter (pour compiler l'application)
- `flatpak-builder` et le runtime `org.freedesktop.Platform//23.08`
  avec son SDK

## Construction

Depuis la racine du projet :

```bash
flutter build linux --release
flatpak-builder --force-clean build/flatpak packaging/flatpak/com.github.harputoglu.Yalin.yml
```

Le manifeste copie le dossier `build/linux/x64/release/bundle` produit par
Flutter. Pour installer le résultat :

```bash
flatpak-builder --user --install --force-clean build/flatpak packaging/flatpak/com.github.harputoglu.Yalin.yml
flatpak run com.github.harputoglu.Yalin
```

## Notes

- Le code Dart détecte le bac à sable Flatpak (`/.flatpak-info`) et exécute
  les commandes système de l'hôte (paquets, Wine, terminaux, lancement
  d'applications) avec `flatpak-spawn --host`. Le manifeste autorise cela via
  `--talk-name=org.freedesktop.Flatpak`.
- L'accès large au système de fichiers (`--filesystem=host`) est nécessaire
  pour lancer les fichiers choisis par l'utilisateur et exécuter Wine.
- Signaler un problème : vous pouvez utiliser le portail de partage de
  fichiers à la place, mais Wine a besoin d'accéder aux préfixes sur l'hôte.
