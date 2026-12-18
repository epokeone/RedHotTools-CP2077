# RedHotTools-CP2077

[English](README.md) · [Installation](docs/INSTALLATION.md) · [Compilation](docs/BUILD.md) · [Problèmes connus](docs/KNOWN_ISSUES.md)

## Présentation et origine

RedHotTools-CP2077 est une **continuation communautaire non officielle** de [Red Hot Tools de Pavel Siberx](https://github.com/psiberx/cp2077-red-hot-tools). Le Build 07 vise Cyberpunk 2077 2.51 et ajoute l'inspection directe des PNJ à World Inspector. Le nom interne du module reste `RedHotTools`.

## NPC Inspector — Aperçu en jeu

![Inspecteur de PNJ - Build 07](docs/screenshots/NPC-Inspector-Build07.webp)

Inspection d'un PNJ dans Cyberpunk 2077 2.51,
avec identification, filtrage des composants
et fonctionnalités d'exportation.

## Téléchargement

- [RedHotTools-CP2077-2.51-Build07.zip](https://github.com/epokeone/RedHotTools-CP2077/releases/download/v1.3.0-build07/RedHotTools-CP2077-2.51-Build07.zip)
- [Page de la release Build 07](https://github.com/epokeone/RedHotTools-CP2077/releases/tag/v1.3.0-build07)
- [SHA256SUMS.txt](https://github.com/epokeone/RedHotTools-CP2077/releases/download/v1.3.0-build07/SHA256SUMS.txt)

## Fonctionnalités

Les onglets Inspect, Scan, Watch, Lookup, Streaming, Settings et Hotkeys de World Inspector sont conservés. Le nouvel onglet NPC Inspector lit directement EntityID, RecordID, apparence, composants, chemins des meshes, Mesh Appearance et Chunk Mask via CET. Il propose neuf filtres, une recherche dynamique, des composants repliables, Expand All/Collapse All, Refresh, Clear et la copie dans le presse-papiers. La sélection est conservée lorsque le joueur regarde ailleurs, tant que l'entité existe.

## Compatibilité et dépendances

Environnement de référence : Cyberpunk 2077 **2.51**, Cyber Engine Tweaks **1.39.0**, RED4ext **1.32.0**, Codeware **1.22.1**, Windows **11 x64**. Ce sont les versions utilisées, **pas des versions minimales vérifiées**. Les autres versions du jeu ne sont pas validées. Installer RED4ext et CET avant ce package; Codeware était présent dans l'environnement de référence. Voir [compatibilité](docs/COMPATIBILITY.md).

## Installation et désinstallation

Télécharger la préversion [RedHotTools-CP2077-2.51-Build07.zip](https://github.com/epokeone/RedHotTools-CP2077/releases/download/v1.3.0-build07/RedHotTools-CP2077-2.51-Build07.zip), sauvegarder l'installation RedHotTools existante, puis extraire l'archive à la racine du jeu. Elle fournit `red4ext/plugins/RedHotTools/RedHotTools.dll` et `bin/x64/plugins/cyber_engine_tweaks/mods/RedHotTools/`. Pour désinstaller, supprimer seulement ces chemins RedHotTools après vérification, en conservant ses exports. Voir [les étapes détaillées](docs/INSTALLATION.md).

## World Inspector et NPC Inspector

Ouvrir World Inspector depuis l'overlay CET. Les onglets historiques servent à examiner les World Nodes et leurs données. Dans **NPC Inspector**, viser un PNJ puis utiliser **Inspect Targeted NPC**. Refresh relit l'entité sélectionnée, Clear efface la sélection. Les composants se déplient; une propriété inaccessible affiche `N/A`.

## Filtres et recherche

Filtres : All Components, Meshes Only, Clothing Only, Body Components, Accessories, Animations, Effects, Non-zero Chunk Mask et Zero Chunk Mask. La recherche, insensible à la casse, porte sur le nom, la classe, le chemin du mesh et son apparence. Les catégories sont déduites des noms, classes et chemins. Un Chunk Mask non nul ne prouve **pas** la visibilité du composant.

## Exports JSON, CSV, TXT et chemins Mesh

Les exports JSON complet ou filtré, CSV, TXT et Mesh List sont disponibles. Mesh List élimine les doublons. Les EntityID et Chunk Mask 64 bits sont enregistrés comme chaînes. Les fichiers vont par défaut dans `RedHotTools/Exports/` sous le mod CET; l'interface accepte un autre dossier existant et accessible en écriture. Un suffixe empêche l'écrasement silencieux. Voir [le format des données](docs/NPC_INSPECTOR.md).

## WolvenKit

**Export for WolvenKit** crée un manifeste JSON pour retrouver les ressources et les instances de composants dans WolvenKit. Ce n'est **pas un format d'importation WolvenKit natif**.

## Captures d'écran

La [capture du NPC Inspector Build 07](docs/screenshots/NPC-Inspector-Build07.webp) montre l'identification du PNJ, les filtres et les commandes d'exportation. D'autres captures vérifiées pourront être ajoutées pour les autres vues.

## Limitations, compilation et bugs

La nouvelle interface et les exports Build 07 ont passé des tests statiques et simulés, mais **pas encore de validation en jeu**. Le Build 06 précédent a été validé en jeu par l'utilisateur. INK, Widget Picker et Pointer Override restent désactivés; le scan général des PNJ proches n'est pas implémenté. Voir [les limites](docs/KNOWN_ISSUES.md), [la compilation](docs/BUILD.md) et [CONTRIBUTING.md](CONTRIBUTING.md) pour signaler un bug avec des journaux expurgés.

## Crédits et licence MIT

Projet original : **Pavel Siberx**, Copyright (c) 2022. Modifications communautaires : Copyright (c) 2026 epokeone. Cette continuation n'est approuvée ni par l'auteur original ni par CD PROJEKT RED. Le code du projet est sous [licence MIT](LICENSE); les dépendances conservent leurs propres licences.
