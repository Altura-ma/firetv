# Instant Home on Fire OS 7: the Live TV button trick

## The problem

On Fire OS 7 (Fire TV Stick 3rd gen, Lite, 4K 2018), a custom launcher can't replace Amazon's Home. Launchers that redirect the **Home** button (this repo, Launcher Manager, Home on Fire) all wait **about 5 seconds**.

That is Android 9's *app-switch lock*: after a Home press, only the official Home app (Amazon's) can open an activity right away. Every other app's launch is held back up to 5 s. You can't remove it without root. We measured it on a Fire TV Stick (AFTSS, Fire OS 7.7.1.8):

| Path | Time to custom Home |
|---|---|
| Launcher started directly (no Home press) | 0.4 – 1 s |
| Home button → Amazon Home → redirect | 5 – 7 s |
| **Live TV button (this trick)** | **instant** |

## The trick

The remote's **Live TV** button (TV icon, code `297`) never reaches accessibility services. Amazon's `com.amazon.tv.devicecontrol` turns it into a system intent:

```
VIEW  livetv://showGuideButtonContent
```

A Stick has no TV tuner. Once `com.amazon.tv.livetv` is disabled (`lists/ads-content.txt`), nothing handles that link. The patched launcher declares:

```xml
<intent-filter>
    <action android:name="android.intent.action.VIEW" />
    <category android:name="android.intent.category.DEFAULT" />
    <data android:scheme="livetv" />
</intent-filter>
```

The **system** sends the intent, not a background app, so the app-switch lock doesn't apply. The launcher opens immediately.

## Check it on your device

```bash
adb shell cmd package resolve-activity --brief -a android.intent.action.VIEW -d "livetv://showGuideButtonContent"
# expected: com.gathin.tvhome/.MainActivity
```

If it still shows `com.amazon.tv.livetv/...`, the Live TV app is still enabled.

## Remotes without a Live TV button

Older remotes have no TV button. Your options:
- Use the Home button (about 5 s).
- Say "Alexa, open Clean Your TV".
- Map a key-code button with [Home on Fire](https://github.com/toolicious/home-on-fire). Its README covers which buttons work.
