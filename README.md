# Nebula Lite OS

Distribution Debian Live personnalisée pour Toshiba Satellite avec AMD E1-1200 et 4 Go de RAM.

## Construction depuis Windows (sans Linux local)

Le dépôt utilise GitHub Actions : tout se compile sur un runner Ubuntu hébergé par GitHub. Sur Windows, il suffit d'utiliser le site GitHub.

1. Ouvrir l'onglet **Actions**.
2. Sélectionner **Build Nebula Lite ISO**.
3. Cliquer **Run workflow** puis confirmer.
4. À la fin, télécharger l'artefact `nebula-lite-0.1.0-amd64-iso`.
5. Extraire l'archive pour récupérer l'ISO et `SHA256SUMS`.

Un push sur `main` déclenche aussi une compilation.

## Architecture

- Debian 13 Trixie amd64 et noyau Debian maintenu.
- Openbox, Tint2, Rofi, PCManFM, LightDM.
- Pilote Radeon libre pour les GPU TeraScale comme la Radeon HD 7310 ; ne pas forcer AMDGPU.
- NetworkManager, PipeWire, UFW, unattended-upgrades, TLP, zram-tools.
- Calamares settings Debian pour installation graphique.
- Média hybride BIOS/UEFI via live-build.

## Limites et validation

L'ISO n'est considérée comme livrée qu'après une compilation GitHub Actions réussie. Le matériel Toshiba réel n'est pas accessible depuis GitHub Actions : Wi-Fi, veille, audio, touches Fn, Radeon et consommation RAM doivent être validés sur la machine. La cible de 500–700 Mo au repos est un objectif, pas une mesure garantie.

## Sécurité

Sauvegarder les données avant toute installation. L'installateur peut repartitionner/effacer le disque selon les choix. Tester d'abord le mode Live.
