# Yalın sur openSUSE Build Service (OBS)

Le fichier `yalin.spec` empaquette le bundle Flutter précompilé de la release
GitHub (archive `yalin-linux-x64.tar.gz`, fichier desktop et icône récupérés
depuis le tag `v0.1.19`). Il construit un RPM installable sur openSUSE
Leap/Tumbleweed et Fedora (x86_64).

## Créer le paquet dans OBS

```bash
# 1. Paquet local lié à ton compte OBS
osc mkpac home:<utilisateur>:yalin

# 2. Copier le spec et demander à OBS de récupérer les sources
cp packaging/obs/yalin.spec home:<utilisateur>:yalin/
cd home:<utilisateur>:yalin
osc add yalin.spec
osc commit -m "Yalın 0.1.19"
```

`Source0`, `Source1` et `Source2` sont des URL : OBS télécharge
automatiquement les fichiers correspondants. Ajouter ensuite le dépôt dans
« Repositories » du projet OBS pour openSUSE Leap 15.6, Tumbleweed et/ou
Fedora, puis publier.

## Mettre à jour vers une nouvelle version

Changer `Version:` dans `yalin.spec` (les URL utilisent `%{version}`), puis
`osc commit`.

## Construire localement (facultatif)

```bash
rpmbuild -bb --define "_topdir $PWD/rpmbuild" packaging/obs/yalin.spec
```

Le spec n'a pas été testé avec `rpmbuild`/`osc` dans cet environnement
(openSUSE Build Service non disponible ici).
