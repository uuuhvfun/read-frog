# Read Frog on iOS Safari

This folder wraps the built Safari web extension (`pnpm build:safari` → `.output/safari-mv3`)
into a minimal iOS host app so it can run in Safari on iPhone/iPad.

Apple does not allow loading a bare browser extension on iOS: the extension must be
embedded in an iOS app and code-signed. This project produces that app.

## Requirements

- **iOS 18 or newer.** The extension manifest uses `content_scripts[].world = "MAIN"`
  (needed for the YouTube / Netflix / Bilibili interceptors), which Safari only honors
  from Safari 18.
- A way to build and sign the app:
  - a Mac with Xcode + [XcodeGen](https://github.com/yonaskolb/XcodeGen) (`brew install xcodegen`), or
  - the GitHub Actions workflow `.github/workflows/ios-unsigned-ipa.yml`, which builds an
    unsigned `.ipa` on a macOS runner for you to sign (Sideloadly, AltStore, Xcode, ...).

## Build

```sh
pnpm install
pnpm run build:safari          # produces .output/safari-mv3
brew install xcodegen         # once
xcodegen generate --spec ios/project.yml --project ios
open ios/ReadFrog.xcodeproj
```

In Xcode select your team under *Signing & Capabilities* for both targets
(`ReadFrog` and `ReadFrogExtension`), pick your iPhone, and run.
The `ReadFrogExtension` target copies `.output/safari-mv3` into the `.appex`
resources at build time, so always rebuild the extension after changing its code.

If you only need the unsigned IPA (for Sideloadly / AltStore), run the
`iOS unsigned IPA` workflow from the Actions tab and download the artifact.

## Enable on the iPhone

1. Install and open the Read Frog app once.
2. Settings → Apps → Safari → **Extensions** → Read Frog → enable.
3. Tap Read Frog → **Allow** website access (or ask per site).
4. In Safari, tap the extensions toolbar button and open Read Frog.

## Notes and known limitations

- Bundle identifiers in `project.yml` (`app.readfrog.ReadFrog` and
  `app.readfrog.ReadFrog.Extension`) must be changed to something unique to your
  Apple ID if signing complains about a conflict.
- iOS Safari implements the same WebExtension APIs as macOS Safari, but with more
  limits: no side panel, no offscreen document, and app/tab APIs are restricted in
  extension contexts. Read Frog already ships Safari fallbacks for these; edge cases
  (e.g. TTS playback) may still behave differently on iPhone.
- Free Apple ID signing expires after 7 days; a paid developer account lasts a year.
- iOS may kill long-running extension background work. If a translation stops,
  re-open Read Frog from the toolbar.

# retry trigger
