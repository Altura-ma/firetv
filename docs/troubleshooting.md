# Troubleshooting

### Home button opens Amazon's Home and stays there
The redirect service got turned off. Force-stopping the launcher turns it off too. Turn it back on:
```bash
adb shell settings put secure enabled_accessibility_services com.gathin.tvhome/.HomeKeyService
adb shell settings put secure accessibility_enabled 1
```

### Home button takes about 5 s
That's expected on Fire OS 7. Use the Live TV button instead: see [live-tv-button.md](live-tv-button.md).

### Volume + / − does nothing
The remote drives your **TV's** volume over IR or HDMI-CEC. It doesn't go through the Fire TV.
Go to **Settings → Equipment Control → Manage Equipment → TV → Change TV**, pick your brand and run the test.
If no code works, turn on HDMI-CEC on the TV (Anynet+, Bravia Sync, SimpLink, EasyLink…).

### AirPlay shrinks into a corner window
`scripts/06-airplay.sh` blocks picture-in-picture for AirPlay Server. To set it again by hand:
```bash
adb shell cmd appops set io.github.jqssun.airplay PICTURE_IN_PICTURE ignore
```
Netflix and Disney+ block screen mirroring, which is normal. Open them on the TV instead.

### Something broke after a Fire OS update
Run `scripts/restore.sh` and reboot. Then apply the lists again one by one.

### Weather line missing on the screensaver
It needs internet and refreshes every 30 minutes. To change the city, set `WEATHER_CITY`, `WEATHER_LAT` and `WEATHER_LON`, then run `scripts/04-install-launcher.sh` again.

### Last resort
Factory reset: hold **Back + Right** for 10 s, or go to Settings → My Fire TV → Reset.
