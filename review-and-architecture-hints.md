# Review and architecture hints: Heliograph for SailfishOS

For anyone reviewing the `sailfishos` branch: where the code comes from, how it is laid out, what is worth reading and what is boilerplate.

## Where the code comes from

The app is the AsteroidOS watch app on `main`. This branch forks from it at `612fd6b`, and its commits are the SailfishOS port. The reliable view of what the port changed:

    git diff 612fd6b sailfishos -- qml src rpm '*.pro' '*.desktop'

Some port edits carry a `SailfishOS:` comment (`MessagePage.qml`, `MessageStore.qml`), most do not. Each commit message says what changed, why, and what was not checked, and ends with an LLMGD line grading it.

Up to 1.2.0 the watch QML ran inside a Silica page through small stand-ins for the AsteroidOS controls; 1.3.0 replaced them with Silica's own components.

The port was written by an LLM (Claude), directed and tested by the author, who has not read the code. Everything here is a prototype until a reviewer owns it. That is the point of this file.

## Architecture

- `qml/harbour-asteroid-heliograph.qml`: the Silica `ApplicationWindow` and the cover, which shows the banner itself (`BannerView`), scaled down.
- `qml/pages/MessagePage.qml` (about 480 lines): a Silica `Page` in a `SilicaFlickable`. Categories and messages, the preview that grows into the full-screen banner turned level by the accelerometer (a square of the screen's diagonal, so it covers the screen at any angle), drag to adjust speed, Add / Remove, the display kept on while the banner shows.
- `qml/pages/BannerView.qml`: the banner content, used by page and cover: scrolling text, or a blinking emoji (Twemoji SVG for the six built-in ones).
- `qml/pages/BannerScroll.qml`: the scrolling text, moved by an `XAnimator` on the render thread.
- `qml/pages/Picker.qml`: Silica's `ComboBox` with press-and-drag (Rustrx's `HoldComboBox`): a tap opens the list, a long press opens it and follows the finger, release picks. The list always opens inline (`menu.open`), never as Silica's separate page. BeatFork's `TunePicker.qml` is still the old two-line picker.
- `qml/pages/Brightness.qml`: full brightness while the app runs, restored on close (`org.nemomobile.systemsettings`). The Jolla Store build (`mb2 build -- --with store`) installs `store/Brightness.qml`, an empty item, in its place and drops the systemsettings requirement, because the store refuses that import.
- `qml/pages/AddMessageDialog.qml`: the Silica `Dialog` for an own message.
- `qml/pages/MessageStore.qml`: QML singleton for own messages, a JSON list in dconf (`/apps/harbour-asteroid-heliograph/typed`).
- Packaging: pure QML, no binary. `Exec=sailfish-qml harbour-asteroid-heliograph` (package `libsailfishapp-launcher`), the `.pro` is `TEMPLATE = aux` with plain `INSTALLS`, and the spec is `BuildArch: noarch` with an xz payload (rpm 4.14 on SailfishOS 3.4 can not unpack the zstd of newer SDKs).

## Read these first

1. `BannerScroll.qml`: the Animator restarts (an Animator writes `x` back only when it stops, so the position for a speed change is computed from the start time).
2. `MessagePage.qml`, `reload()` and `showCustom()`: the lists are rebuilt from untouched base lists after every edit.
3. The banner rotation and the drag handling (the axis decision against the tilt angle).

## Skim

Twemoji files, translations, packaging.

- The six built-in emoji are written twice: as code points in `MessagePage.qml` and as Twemoji file names in `BannerView.qml`. `tests/test_static.py` checks that they agree and that each picture exists.
- `translations/harbour-asteroid-heliograph.ts` is the id based source of the English texts (34 ids). The category names "Emoji" and "Kaomoji" and the units (" bpm", " px/s") are plain strings; blink mode is keyed on the position of the last two categories, not on those names.
- `i18n/asteroid-heliograph.{de,fr,nl_NL}.ts` are the watch app's translations. They are not in `TRANSLATIONS` and are not installed; 25 of their ids match the current ones, and nobody has read them against the SailfishOS texts.

## Worth questioning

- Brightness as in Pulsar: raised for the whole run, restored only on a clean exit (`Component.onDestruction`), so a killed app leaves it at maximum. Restoring it whenever the app leaves the screen would change what the user sees, so it waits for the author's decision. `org.nemomobile.systemsettings` keeps the app out of the Jolla Store; the author plans a store build without the brightness control.
- `Permissions=Sensors` is refused by the Jolla Store; its only use is turning the banner level. Camera would cover it at the cost of a camera prompt; the author decides.
- The banner starts at 300 px/s (`userPixelsPerSecond`), while every pick of a category or message sets 900 (`pickSpeed`), as does the cover's default. The first banner after a start is slower; a change would be visible, so it waits for the author.

## How it was tested

The author tested 1.4.0 on the Jolla Phone 2026 (5.2.0.22): the page fitting the screen, the double tap and the pickers with press and drag. The author used 1.3.0 on a Jolla C2 (SailfishOS 5.1) and set the layout there; it was not checked on the Jolla Tablet (4.6) or the Jolla 1 (3.4). 1.3.1 was installed on the C2 and the Tablet, the fix itself not yet seen on a device. 1.2.0, the same app with the watch interface, was installed and started on all three, adding and removing typed messages not tried. The checks of each version are in its commit message and README section.

`tests/test_static.py` reads the sources without building: qmllint, the Qt 5.6 syntax traps, the `.ts` against the `qsTrId` calls, licence headers, the packaging names, the README's install line against the spec, and the built-in emoji against their pictures. Run it with `python3 -m pytest -q tests/`.
