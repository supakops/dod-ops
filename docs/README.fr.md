# Day of Defeat: OPS (DoD:OPS)

> Un Day of Defeat 1.3 modernisé, basé sur Xash3D FWGS, par l'auteur de [CS:OPS](https://github.com/supakops/cs-ops). Projet de fans gratuit, **sans lien avec Valve**. Il faut posséder Day of Defeat sur Steam : aucun fichier du jeu de Valve n'est fourni, ils sont copiés depuis votre propre installation Steam.

[English version](../README.md)

## Jouer (bêta)

1. Téléchargez **DODOPS.exe** depuis la [dernière version](https://github.com/supakops/dod-ops/releases/latest) et placez-le dans un dossier vide (pas dans votre dossier Steam).
2. Lancez-le. La première fois, il copie Day of Defeat depuis Steam dans un sous-dossier `game` (environ 1 Go ; votre dossier Steam n'est jamais modifié), puis télécharge le client DoD:OPS (environ 20 Mo).
3. Cliquez sur **JOUER** (les drapeaux en haut à droite changent la langue).

Il faut Windows 10 ou 11, Steam ouvert et connecté, et Day of Defeat installé depuis votre bibliothèque Steam.

Le lanceur se met à jour, et met le jeu à jour, à chaque démarrage. Si un fichier manque ou est abîmé, cliquez sur **Vérifier et réparer**. En cas de problème, cliquez sur **Logs pour signaler un bug** : un fichier `.zip` est créé sur votre bureau ; postez-le sur le [Discord](https://discord.gg/crHBr2Bgfw) ou dans une [issue](https://github.com/supakops/dod-ops/issues) avec une courte description.

`DODOPS.exe` n'est pas signé : Windows SmartScreen peut afficher un avertissement au premier lancement. Pour désinstaller, supprimez le dossier qui contient `DODOPS.exe`.

## Ce que ça apporte

- **Des FPS élevés sans casser la physique** : jouez à 240, 360 FPS ou plus. Les déplacements sont toujours calculés comme à 100 FPS dans le jeu d'origine : vitesse, sauts et friction restent les mêmes à tous les FPS.
- Un nouveau menu en français et en anglais : navigateur de serveurs avec filtres et favoris Steam, recherche dans les paramètres, visite au premier lancement.
- HUD : celui d'origine, inchangé, ou un HUD personnalisé avec votre couleur et votre opacité, et un éditeur par-dessus le vrai jeu.
- Viseur avec taille, écart, couleur, contour et un code pour le partager ; position de l'arme et champ de vision ; panneau FPS et ping.
- Des bots sur les cartes du jeu.
- Le gameplay de Day of Defeat ne change pas.

Les matchs classés ne sont pas encore disponibles.

## Serveurs et plugins

DoD:OPS tourne sur le moteur Xash3D FWGS, pas sur GoldSrc. Ce que ça change pour les admins de serveurs :

- **Rejoindre un serveur HLDS classique** (Steam, ReHLDS) : Metamod et AMX Mod X tournent sur le serveur, les plugins marchent comme d'habitude. Seul ce que le jeu dessine à l'écran du joueur peut différer du client d'origine.
- **Parties hébergées avec DoD:OPS** (Créer un serveur) : le serveur est Xash3D FWGS en 32 bits. Metamod-R et AMX Mod X se chargent sous Windows, mais les modules qui ont besoin de ReHLDS, comme ReAPI, ne marchent pas. Pour les serveurs 64 bits et ARM, voir [metamod-fwgs](https://github.com/FWGS/metamod-fwgs).

Signalez un plugin qui se comporte autrement avec DoD:OPS sur le Discord ou dans une [issue](https://github.com/supakops/dod-ops/issues), si possible avec une courte vidéo.

Code source, licences et crédits : voir le [README en anglais](../README.md#credits). Les textes des licences sont livrés avec le jeu, dans le dossier `licenses`.