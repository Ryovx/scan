# Ryovx Scan

Ryovx Scan reads QR codes and barcodes with the phone's camera and keeps every result on the phone. No ads, no account, no network access.

It is built for the everyday case: a code on a poster, a router, a parcel, a business card, a screenshot someone sent you.

## What it does

- Reads QR, Micro QR, Data Matrix, Aztec, PDF417, EAN-13, EAN-8, UPC-A, UPC-E, Code 128, Code 39, Code 93 and ITF-14.
- Scans live through the viewfinder, or from an image already on the phone. The image picker is the Android system picker, which needs no storage permission.
- Turns a symbol into something usable instead of printing the raw string:

| Symbol | What you get |
| --- | --- |
| Link | The real address and its host, with a confirmation before the browser opens. Unencrypted addresses are marked as such. |
| Wi-Fi | Network name, security type and password, with a copy button and a link to the system Wi-Fi screen. |
| Contact | Name, organisation, title, phone numbers, emails, websites and note, each with its own copy button. |
| Phone, message, email | The number or address, and a button that opens the dialer, the messaging app or the mail client. |
| Location | Coordinates, plus a label if the code carried one, and a button that opens the map. |
| Product code | The number and its symbology. |
| Text | The text, selectable. |

- Creates codes as well as reading them, and creation is split in two because the two are different jobs. QR is its own screen with a content type: link, text, Wi-Fi network, contact, email, phone number, text message, WhatsApp message, location, calendar event, one-time password or Bitcoin address, each with its own form and its own validation. Barcode is the symbologies: Data Matrix, Aztec, PDF417, Code 128, Code 39, Code 93, EAN-13, EAN-8, UPC-A, ITF-14 and ITF. The code is drawn on the phone and leaves it only through the system share sheet.
- Styles a QR code when the plain one is not what you want: module shape (squares, rounded, dots, diamonds), a foreground colour or a gradient, and a logo in the middle. Styling is off by default and the app says why on the styling panel, because black on white is what reads at every till. Every style the app offers is rendered and decoded back by ZXing in the test suite, logo included, and the three finder patterns stay solid squares so a reader can find the code before it reads a single module.
- Keeps a history of what was scanned, on the device, and makes it work for you: search it, filter it by what the code was (link, Wi-Fi, contact, product and so on), select several at once and delete them, or export the lot as CSV or JSON through the share sheet. Swipe an entry away to delete it, and undo from the bar that appears.
- Shares a scanned code back out as an image: any result can be drawn as a fresh QR and sent on, without a screenshot.
- Scans without the camera: the image button on the scanner opens the system file picker, so a code on a screenshot or a photo can be read with the camera closed. Results are announced to a screen reader, and every control carries a label.
- Speaks English, Arabic, Japanese and Chinese, with full right-to-left layout, and lets you pick the language in Settings instead of following the phone. Appearance is light, dark or the system's.

## What it does not do

- No advertising, no analytics, no crash reporting, no account, no onboarding, no rating prompt. It opens on the viewfinder.
- It does not look up product data. There is no network connection to look it up with, and saying so is more useful than pretending.
- It does not record or store the camera image. Frames are read for symbols and dropped.

## Permissions

One permission, and nothing else.

| Permission | Why |
| --- | --- |
| `android.permission.CAMERA` | The viewfinder. Symbols are read from the camera frames in memory. |

The release APK's merged manifest, taken from the artifact published with this release:

```
package: com.ryovx.scan
uses-permission: name='android.permission.CAMERA'
permission: com.ryovx.scan.DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION
uses-permission: name='com.ryovx.scan.DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION'
```

`aapt2 dump permissions` on the signed APK, in full. The third and fourth lines are one self-declared signature permission that AndroidX adds for its own internal broadcast receivers: the app defines it for itself, the system never shows it, and no other app can hold it. There is no user-facing permission other than the camera.

The things that are deliberately absent: `INTERNET`, `ACCESS_NETWORK_STATE`, `READ_EXTERNAL_STORAGE`, `WRITE_EXTERNAL_STORAGE`, `READ_CONTACTS`, `WRITE_CONTACTS`, `ACCESS_FINE_LOCATION`, `ACCESS_COARSE_LOCATION`, `VIBRATE`, `WAKE_LOCK`, `POST_NOTIFICATIONS`.

Three consequences are designed in, so that none of them creeps back:

- A contact code is presented as fields with copy buttons rather than written into the address book, because writing to contacts needs a permission we do not want.
- A Wi-Fi code cannot join the network for you: Android reserves that for device owners. The app shows the details and opens the system Wi-Fi screen.
- Haptics use the view's own feedback, which needs no permission.

`android:allowBackup` is off and the data extraction rules exclude everything, so the scan history is not copied into a cloud backup either.

### Building it yourself

Flutter adds `INTERNET` to **debug and profile** builds, because the hot reload socket needs it. Release builds do not get it, and `android/app/src/release/AndroidManifest.xml` removes it explicitly so that a dependency cannot quietly add it back. If you build a debug APK to try the app, expect to see `INTERNET` in that APK's manifest. The release artifact is the one that matters.

## Generated codes are tested, not eyeballed

Every symbology the app offers is generated and then decoded back by an independent ZXing implementation in the test suite (`test/generate/roundtrip_test.dart`). A type that cannot be read back is not offered: UPC-E and Codabar are absent for exactly that reason, not because the encoder lacks them.

## Other apps can call it

Ryovx Scan is also a service. Two ways in, because the two callers are different:

| Entry point | Pattern | Who it is for |
| --- | --- | --- |
| Bound service, AIDL | Shizuku and Play Services shape: bind, check `apiVersion()`, call, unbind | An app that holds a connection and may call more than once: a till, a warehouse tool, a notes app that keeps a scanner open |
| Intents | ZXing shape: start an activity, read the result in `onActivityResult` | An app that wants one scan or one code and cannot hold a binder |

The service is `com.ryovx.scan.api.ScanApiService`, action `com.ryovx.scan.api.IScanService`, guarded by the permission `com.ryovx.scan.permission.API` that a caller declares in its own manifest. The intents are `com.ryovx.scan.action.SCAN` and `com.ryovx.scan.action.ENCODE`.

### What Scan asks for, and what it defines

Scan asks the user for the camera and nothing else. It defines one permission, `com.ryovx.scan.permission.API`, which is not a permission the user is ever shown: it exists so that another app has to declare that it is a caller. `aapt2 dump permissions` on the release APK shows the camera, that defined permission, and the AndroidX marker the framework adds for its own receivers.

### The contract

`apiVersion()` returns 1. Every call answers with a status code and never throws across the binder:

| Code | Name | When |
| --- | --- | --- |
| 0 | `OK` | the call did what was asked |
| 1 | `NOT_RECOGNISED` | the image held no code Scan can read |
| 2 | `PERMISSION_DENIED` | the camera permission is not granted, so a scan cannot open |
| 3 | `NO_CAMERA` | the device has no camera |
| 4 | `CANCELLED` | the user closed the scanner, or the caller cancelled the request |
| 5 | `BUSY` | another scan is already open; a second caller is turned away rather than queued |
| 6 | `BAD_REQUEST` | empty content, bytes that are not an image, an unknown type |
| 7 | `TIMEOUT` | the engine did not answer in time |

A caller that dies mid-scan gets nothing back, because there is no one to answer; the scanner closes, the pending request is cleared, and the next caller finds the service free.

### What has been proven, and what has not

The service compiles, its decision logic is covered by unit tests that fail if a status code moves, and the decode and generate paths are covered by Dart tests that draw a code and read it back. What has not been proven is a second app binding to the service on a real device: that needs a phone, a caller app declaring `com.ryovx.scan.permission.API`, and a scan coming back with a result. If you integrate against this and something does not bind, that is the part that has not been walked yet.

### Versioning

`apiVersion()` is the only compatibility promise. A field added to a request or a result is not a new version; a removed field, a changed meaning, or a new status code is, and the number goes up. A caller that needs a newer API than the one installed gets a number lower than it expects and should say so rather than guess.

## Privacy

The app reads codes and stores them locally. Nothing is transmitted, because the app has no way to transmit anything. There is no server, no SDK that phones home, and no identifier of any kind. The full statement is inside the app, under Settings, Privacy.

## Supported Android versions

Android 7.0 (API 24) and newer, on phones with a camera. The interface follows the system text size, and the system language unless you choose one of the four in Settings.

## Building

Requires Flutter 3.50 (Dart 3.14), JDK 17 and Android SDK 36.

```sh
flutter pub get
flutter build apk --release
```

The release build is signed from `android/key.properties`, which is not in the repository:

```properties
storeFile=/path/to/ryovx-scan-release.jks
storePassword=...
keyAlias=ryovx-scan
keyPassword=...
```

Without that file Gradle produces an unsigned APK, which is what a contributor without the key should expect.

## Layout

```
lib/
  app/            the shell, the theme, the objects every screen shares
  core/barcode/   payload models and the parsers that build them
  core/data/      the on-device stores
  core/format/    labels for symbologies and times
  core/platform/  the bridge to Android
  features/       scan, result, generate (qr and barcode), history, settings, legal, about
```

The payload parsers are pure functions over strings, so every symbol type can be tested without a camera.

## Fonts

IBM Plex Sans Arabic and IBM Plex Mono, bundled under the SIL Open Font License (`assets/fonts/OFL.txt`). Bundling them means Arabic shaping does not depend on the device's fonts.

Japanese and Chinese use Noto Sans subsets cut to the characters the app actually carries, so the download stays small without leaving a missing glyph behind. `tool/build_font_subsets.py` rebuilds them from the strings and the licence text, and takes the full fonts as arguments:

```sh
python3 tool/build_font_subsets.py --ja-source /path/NotoSansJP.ttf --sc-source /path/NotoSansSC.ttf
```

Run it whenever a new string is added, or the new character will render as an empty box.

## Licence

GNU General Public License v3.0. See [LICENSE](LICENSE).

## Ryovx

Release Your Own Vision. eXcel.
