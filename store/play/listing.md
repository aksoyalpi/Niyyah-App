# Google Play Store Listing — Niyyah

Copy-paste source for the Play Console. All assets in this folder are ready to upload.

## Store listing

**App name** (max 30 chars)
```
Niyyah
```

**Short description** (max 80 chars)
```
Read a Quran verse or hadith before opening distracting apps.
```

**Full description** (max 4000 chars)
```
Niyyah adds a moment of intention between you and the apps that steal your focus.

When you open an app on your block list, Niyyah shows a Quran verse or hadith first. Take a moment to read it, then decide deliberately whether to continue. No shame, no streaks — just a pause.

HOW IT WORKS
1. Choose the apps you want to block.
2. Open one of them: a verse or hadith appears with a short 10-second pause before you can continue.
3. After that, the app is available for a session (5, 10, 15 or 30 minutes). When the session ends, the pause returns.
4. Leave the app early and the next opening starts fresh with a pause.

FEATURES
- Quran verses and hadiths in Arabic with English translation, stored offline
- Choose what to show: Quran only, Hadith only, or Mixed
- Choose the content style: Arabic only, English only, or Arabic + English
- Choose your session length: 5, 10, 15 or 30 minutes
- Flip through the sequence with Previous / Next
- Minimal dashboard: minutes read today, verses & hadiths shown today, and a 7-day chart
- Light, calm design

PRIVATE BY DESIGN
- 100% offline: all verses, hadiths and fonts are bundled with the app
- No account, no sign-up, no email
- No ads, no subscriptions, no in-app purchases
- No analytics, no tracking, no third-party SDKs
- The release app does not even request the Internet permission
- Everything (block list, settings, stats) stays on your device

PERMISSIONS AND WHY THEY ARE NEEDED
- Accessibility: Niyyah uses the Accessibility service only to detect when you open an app on your block list, so it can show the verse or hadith overlay. It does not read the content of your screen, your keystrokes, or any personal data.
- Display over other apps: needed to show the verse/hadith overlay on top of a blocked app.
- Ignore battery optimization (optional): helps the blocker keep running reliably; the app still works without it.

WHAT NIYYAH IS NOT
Niyyah does not collect your data, does not lock your phone, and does not require a connection. It is a small, focused tool: read a verse, confirm, and carry on.

Read our privacy policy: https://niyyah-app.alaksoftware.workers.dev/privacy-app
```

**App category:** Productivity (alternative: Lifestyle)
**Tags (max 5, from Google Play's fixed list):** Religious text, Self-help, Productivity, Lifestyle, Privacy & security
**Contact email:** kontakt@alperenaksoy.de
**Website:** https://niyyah-app.alaksoftware.workers.dev/
**Privacy policy URL:** https://niyyah-app.alaksoftware.workers.dev/privacy-app

## Graphics (ready in this folder)

| Asset | File | Spec |
| --- | --- | --- |
| App icon | `store/play/graphics/icon_512.png` | 512×512 PNG |
| Feature graphic | `store/play/graphics/feature_graphic_1024x500.png` | 1024×500 PNG |
| Phone screenshots | `store/play/screenshots_9x16/01..04_*.png` | 4 × 1080×1920 PNG, 9:16, minimalist branded frames (generator: `store/play/screenshot_kit/render.py`) |
| Raw phone captures | `store/play/screenshots/*.png` | 1084×2412 source captures (keep for reference) |

Screenshot order for the listing:
1. `01_dashboard.png` — dashboard + verse preview
2. `02_overlay.png` — the blocking overlay with hadith
3. `03_block_apps.png` — app block list with social apps blocked (Facebook, Instagram, LinkedIn, Pinterest, Snapchat, Telegram, TikTok, WhatsApp Business, YouTube)
4. `04_settings.png` — content and session settings

## Play Console declarations

### Data safety
- Does your app collect or share any of the required user data types? **No**
- Is all of the user data collected by your app encrypted in transit? **N/A — no data collected**
- Do you provide a way for users to request that their data be deleted? **No data collected** (all app data can be deleted locally by clearing storage/uninstalling)
- Data types: none selected (no location, personal info, financial, health, messages, photos, files, contacts, calendar, app activity, web browsing, app info, device IDs)

### Accessibility API declaration (required)
Niyyah uses the Android AccessibilityService for its core function: detecting when a blocked app is opened.

Suggested declaration text:

```
Niyyah is a digital wellbeing app that helps users reduce distracting app usage. The AccessibilityService is used solely to detect when the user opens an app they explicitly added to their block list (window state changes, TYPE_WINDOW_STATE_CHANGED), so that Niyyah can show a Quran verse or hadith overlay. The service does not retrieve window content (android:canRetrieveWindowContent="false"), does not read screen text, keystrokes, passwords, or personal data, and does not collect or transmit any data. No information leaves the device. The user grants the permission explicitly after an in-app disclosure explaining this use. Without this permission, the app's core app-blocking feature cannot function.
```

Play Console may ask for a short video demonstrating the flow:
1. Install/open Niyyah → Block Apps → tap Enable next to Accessibility → in-app disclosure appears → Continue → system settings → enable "Niyyah App Blocker".
2. Return to Niyyah → enable a blocked app (e.g. Instagram).
3. Open Instagram → the verse/hadith overlay appears → tap "I've read it" after the countdown → Instagram becomes accessible.

Record the demo on the connected phone (e.g. `adb shell screenrecord /sdcard/niyyah_demo.mp4`).

### App content
- **Ads:** No ads
- **In-app purchases:** No
- **Content rating:** Everyone / PEGI 3 (no violence, sex, profanity, drugs, gambling, or user interaction)
- **Target audience:** 13+ or 18+ — not directed at children
- **Government app:** No
- **Financial features:** None
- **Health:** Not a medical app
- **App access:** All functionality available without login; no credentials needed for review
- **News:** Not a news app

### Permission notes for the review team
- `SYSTEM_ALERT_WINDOW` — show the reading overlay on top of blocked apps.
- `REQUEST_IGNORE_BATTERY_OPTIMIZATIONS` — optional reliability for the background blocker; prompted from the app's permission banner with a fallback to the system settings list.
- `BIND_ACCESSIBILITY_SERVICE` — core blocking mechanism; see declaration above.
- No `INTERNET` permission in the release build.
