# Nebula Lite OS

Distribution Debian Live personnalisée pour Toshiba Satellite avec AMD E1-1200, 4 Go de RAM et Radeon HD 7310.

## Construction depuis Windows (sans Linux local)

Le dépôt utilise GitHub Actions : le système est compilé dans un conteneur Debian 13 Trixie hébergé par GitHub. Le PC Windows n'a besoin ni de Linux, ni de WSL, ni de Docker.

1. Ouvrir l'onglet **Actions**.
2. Sélectionner **Build Nebula Lite ISO**.
3. Cliquer **Run workflow** puis confirmer, ou laisser le push sur `main` démarrer le build.
4. Attendre une exécution verte.
5. Dans cette exécution, télécharger l'artefact `nebula-lite-0.1.0-amd64-iso`.

L'archive contient l'ISO, son fichier SHA-256 et les rapports de vérification des entrées BIOS/UEFI.

## Architecture prévue

- Debian 13 Trixie amd64 et noyau Debian.
- Openbox, Tint2, Rofi, PCManFM et LightDM.
- Pilote noyau `radeon` et Mesa pour les GPU Radeon TeraScale ; ne pas forcer AMDGPU sur la HD 7310.
- NetworkManager et firmwares Debian pour plusieurs familles Wi-Fi.
- PipeWire, UFW, unattended-upgrades, TLP et zram-tools.
- Calamares via les paquets de configuration Debian.
- Image ISO hybride avec démarrage BIOS et UEFI.

## Session Live

Le compte Live est configuré avec le nom `nebula`. Le mot de passe Live standard de Debian Live est `live`. Il ne faut pas réutiliser ce mot de passe pour un compte installé ; l'installateur doit définir le compte du système installé.

## Limites et validation

L'ISO n'est considérée comme produite qu'après une compilation GitHub Actions réussie et la présence de l'artefact. Les contrôles automatiques vérifient la structure ISO, le catalogue El Torito, l'entrée EFI et le SHA-256.

Le démarrage réel sur Toshiba, le Wi-Fi exact de la machine, l'audio, la veille, les touches Fn, l'accélération Radeon, l'installation sur disque et la consommation RAM doivent encore être vérifiés. La cible de 500–700 Mo au repos est un objectif, pas une mesure garantie.

## Sécurité

Sauvegarder les données avant toute installation. L'installateur peut repartitionner ou effacer le disque selon les choix. Tester le mode Live avant toute installation et ne jamais choisir l'effacement du disque sans avoir vérifié les sauvegardes.
