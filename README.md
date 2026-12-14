# Fire TV Stick Debloat + Apple TV-style Launcher (No Root, Fire OS 7)

**Remove ads and tracking from your Amazon Fire TV Stick, replace Amazon's Home with a clean Apple TV-style launcher, add a clock + weather screensaver and AirPlay. No root, and one command undoes it all.**

[![Fire OS 7](https://img.shields.io/badge/Fire%20OS-7.7-orange)](#compatibility)
[![No root](https://img.shields.io/badge/root-not%20needed-brightgreen)](#how-it-works)
[![Reversible](https://img.shields.io/badge/undo-one%20command-blue)](#undo-everything)
[![License: MIT](https://img.shields.io/badge/license-MIT-lightgrey)](LICENSE)
[![shellcheck](https://github.com/Altura-ma/firetv/actions/workflows/shellcheck.yml/badge.svg)](https://github.com/Altura-ma/firetv/actions/workflows/shellcheck.yml)

🇫🇷 [Lire en français](README.fr.md)

![Custom Apple TV-style home screen on a Fire TV Stick](docs/img/home.jpg)

> ⭐ If this saved you from Amazon's ad-filled home screen, **star the repo** so other Fire TV owners can find it.

## What you get

| | Before (stock Fire TV) | After |
|---|---|---|
| Home screen | Ads, sponsored rows, autoplay trailers | Your wallpaper, your apps, a clock. Nothing else |
| Tracking | Ad ID, ACR (what's on screen), telemetry, **Wi-Fi password upload** | Off |
| Screensaver | Amazon ambient ads | Your photo + clock + date + local temperature |
| Home button | — | Opens your launcher (about 5 s, a Fire OS 7 limit) |
| **Live TV button** | Opens an empty guide | **Opens your launcher instantly** ([how](docs/live-tv-button.md)) |
| iPhone → TV | Third-party app needed on the iPhone | Native **AirPlay** screen mirroring |
| Undo | — | `scripts/restore.sh` |

## Compatibility

Tested on **Fire TV Stick (3rd gen) AFTSS, Fire OS 7.7.1.8**. It should work on other Fire OS 7 sticks (Lite, 4K 2018) since the lists come from [Clean Your TV](https://github.com/Gathin23/cleanyourtv)'s tested lists, but they're unverified here. Not for Vega OS devices.

## Requirements

- A Mac or Linux computer on the same Wi-Fi as the Fire TV (Windows: use WSL)
- `adb`. On macOS: `brew install android-platform-tools`
- Launcher only: JDK 17 + Android SDK 34. On macOS:
  ```bash
  brew install openjdk@17 android-commandlinetools
  sdkmanager "platforms;android-34" "build-tools;34.0.0"
  export JAVA_HOME=$(brew --prefix openjdk@17)/libexec/openjdk.jdk/Contents/Home
  export ANDROID_HOME=$(brew --prefix)/share/android-commandlinetools
  ```

## 30-second version (ads & tracking only)

No launcher and nothing to build. You only need `adb`:

```bash
git clone https://github.com/Altura-ma/firetv.git && cd firetv
TV_HOST=192.168.1.50 scripts/quick-clean.sh      # undo: TV_HOST=... scripts/restore.sh
```

## Quick start (full setup)

**On the Fire TV:**
1. Go to **Settings → My Fire TV → About** and click the device name **7 times**.
2. Go to **Developer Options → ADB debugging → ON**.
3. Write down the IP from **About → Network**.

**On your computer:**
```bash
git clone https://github.com/Altura-ma/firetv.git && cd firetv
export TV_HOST=192.168.1.50            # your Fire TV IP. Accept the prompt on the TV the first time

scripts/01-backup.sh                   # snapshot (stays on your computer)
scripts/02-privacy.sh                  # ad tracking + usage uploads off
scripts/03-debloat.sh lists/privacy.txt lists/ads-content.txt
# optional, only if you have no Echo speakers:  scripts/03-debloat.sh lists/no-echo.txt
adb -s $TV_HOST:5555 reboot

WEATHER_CITY="Paris" WEATHER_LAT=48.85 WEATHER_LON=2.35 scripts/04-install-launcher.sh
scripts/05-theme.sh                    # add wallpaper.jpg + clock.jpg to theme/example first
scripts/06-airplay.sh                  # optional
```

Do each step separately. After each one, check that Netflix, YouTube and your other apps still open.

## Customize

Edit `theme/example/config.json`:
- `dock_apps`: the apps pinned in the dock, as package names (`adb shell pm list packages -3`)
- `wallpaper.jpg`: Home background, 1920×1080
- `clock.jpg`: screensaver background, 1920×1080
- `home_idle_clock_minutes`: minutes before the clock screensaver starts

Upstream docs list every option: [Clean Your TV themes](https://github.com/Gathin23/cleanyourtv/tree/main/themes).

## How it works

- **Debloat**: `pm disable-user` only. Nothing is uninstalled, so everything can be re-enabled. [`lists/KEEP.md`](lists/KEEP.md) lists what is never touched (Alexa, Silk, casting, updates, Prime Video).
- **Launcher**: [Clean Your TV](https://github.com/Gathin23/cleanyourtv) (MIT), built from source at a pinned commit, plus [`patches/cleanyourtv-fireos7.patch`](patches/cleanyourtv-fireos7.patch):
  - Fire OS 7 home redirect: the launcher starts as an app instead of fighting Amazon's Home for the Home slot. That fixes duplicate instances and saves about 1 s.
  - The Live TV button opens the launcher instantly ([explained](docs/live-tv-button.md)).
  - The screensaver has its own picture (`clock.jpg`) and shows the temperature from [Open-Meteo](https://open-meteo.com) (no account, no key).
- **AirPlay**: [AirPlay Server](https://github.com/jqssun/android-airplay-server) (GPL-3.0, UxPlay). Picture-in-picture is disabled so it doesn't float over your apps.

## Undo everything

`restore.sh` only undoes what these scripts did. It uses the state saved in `~/firetv-backup/` (`STATE_DIR`): packages they disabled, settings they changed (old values saved), and apps they installed.

```bash
scripts/restore.sh && adb -s $TV_HOST:5555 reboot
```
Last resort: factory reset (hold **Back + Right** for 10 s).

## FAQ

**Does this need root?** No. Everything runs over ADB.

**Will it void my warranty or brick the stick?** Nothing is uninstalled and nothing is flashed. Packages Amazon protects can't be disabled, and the script skips them.

**Why does the Home button take 5 s?** Android 9 holds app launches for up to 5 s after a Home press, for every app except the official Home. You can't remove that without root. Press the **Live TV** button instead: it's instant.

**Does Alexa still work?** Yes. Alexa, smart-home control, timers and voice search are kept.

**Volume buttons don't work?** That's remote pairing, not this repo: Settings → Equipment Control. See [troubleshooting](docs/troubleshooting.md).

## Help other Fire TV owners

Tried it on another model? Open a [device report](https://github.com/Altura-ma/firetv/issues/new?template=device-report.yml). It takes 1 minute and tells others it's safe on their stick.

## Credits

- [Clean Your TV](https://github.com/Gathin23/cleanyourtv) by Gathin (MIT): launcher, theme engine, Fire OS lists
- [AirPlay Server](https://github.com/jqssun/android-airplay-server) by jqssun (GPL-3.0)
- [Home on Fire](https://github.com/toolicious/home-on-fire): documents the Fire OS 7 app-switch lock
- Weather: [Open-Meteo](https://open-meteo.com)

Not affiliated with Amazon or Apple. Fire TV is a trademark of Amazon.com, Inc. Use at your own risk.

---

<sub>Keywords: fire tv stick debloat, fire tv custom launcher without root, remove ads fire tv, fire os 7 launcher, apple tv launcher for fire tv, fire tv airplay, fire tv screensaver weather, firestick privacy, disable amazon telemetry, adb fire tv</sub>
