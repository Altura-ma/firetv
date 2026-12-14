# Fire TV Stick sans pub + accueil style Apple TV (sans root, Fire OS 7)

**Enlève les pubs et le pistage de ta Fire TV Stick, remplace l'accueil Amazon par un accueil épuré style Apple TV, ajoute un écran de veille horloge + météo et AirPlay. Sans root, et une seule commande annule tout.**

🇬🇧 [English version](README.md)

![Accueil style Apple TV sur Fire TV Stick](docs/img/home.jpg)

> ⭐ Si ça t'a débarrassé de l'accueil Amazon plein de pubs, **mets une étoile** : ça aide les autres à trouver le projet.

## Ce que ça change

- **Accueil** : ton fond d'écran, tes applis, l'heure. Plus de pubs ni de bandes-annonces automatiques.
- **Vie privée** : identifiant publicitaire, reconnaissance de l'écran (ACR), télémétrie et **envoi de ton mot de passe wifi à Amazon** sont coupés.
- **Écran de veille** : ta photo, avec l'heure, la date et la température de ta ville.
- **Bouton 📺 Live TV** : ouvre ton accueil **instantanément** ([pourquoi](docs/live-tv-button.md)).
- **Bouton Accueil** : ouvre ton accueil en environ 5 s. C'est une limite de Fire OS 7, impossible à contourner sans root.
- **AirPlay** : recopie l'écran de ton iPhone sur la télé, sans appli à installer sur l'iPhone.
- **Réversible** : `scripts/restore.sh` remet tout comme avant.

## Version express (pubs et pistage seulement)

Pas d'accueil à compiler, il suffit d'`adb` :
```bash
git clone https://github.com/Altura-ma/firetv.git && cd firetv
TV_HOST=192.168.1.50 scripts/quick-clean.sh      # annuler : TV_HOST=... scripts/restore.sh
```

## Installation complète

**Sur la Fire TV :**
1. Va dans **Paramètres → Ma Fire TV → À propos** et clique **7 fois** sur le nom de l'appareil.
2. Va dans **Options pour les développeurs → Débogage ADB → ON**.
3. Note l'adresse IP, dans **À propos → Réseau**.

**Sur ton ordinateur** (Mac ou Linux, sur le même wifi) :
```bash
brew install android-platform-tools
git clone https://github.com/Altura-ma/firetv.git && cd firetv
export TV_HOST=192.168.1.50      # l'IP de ta Fire TV. Accepte l'autorisation affichée sur la télé

scripts/01-backup.sh
scripts/02-privacy.sh
scripts/03-debloat.sh lists/privacy.txt lists/ads-content.txt
# seulement si tu n'as pas d'enceinte Echo :  scripts/03-debloat.sh lists/no-echo.txt
adb -s $TV_HOST:5555 reboot

WEATHER_CITY="Lyon" WEATHER_LAT=45.76 WEATHER_LON=4.84 scripts/04-install-launcher.sh
scripts/05-theme.sh              # mets d'abord wallpaper.jpg et clock.jpg dans theme/example
scripts/06-airplay.sh            # optionnel
```

Le script 04 compile l'accueil : il lui faut Java 17 et le SDK Android 34 (voir [Requirements](README.md#requirements)).

## Ce qui n'est jamais touché

Alexa (voix, minuteurs, maison connectée), le navigateur Silk, Prime Video, le Cast et les mises à jour de sécurité. La liste complète est dans [`lists/KEEP.md`](lists/KEEP.md).

## Problèmes fréquents

- **Les boutons + et − ne marchent pas** : va dans Paramètres → Contrôle de l'équipement → TV, et choisis la marque de ta télé.
- **Le bouton Accueil reste sur l'accueil Amazon** : voir [troubleshooting](docs/troubleshooting.md).
- **Tout annuler** : `scripts/restore.sh`. En dernier recours : réinitialisation d'usine (Retour + flèche droite pendant 10 s).

## Crédits

[Clean Your TV](https://github.com/Gathin23/cleanyourtv) (MIT) · [AirPlay Server](https://github.com/jqssun/android-airplay-server) (GPL-3.0) · [Home on Fire](https://github.com/toolicious/home-on-fire) · [Open-Meteo](https://open-meteo.com)

Projet non affilié à Amazon ni à Apple. À utiliser à tes risques.
