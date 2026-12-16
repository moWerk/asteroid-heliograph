# Changelog

What each SailfishOS version of Heliograph brought, newest first. The
AsteroidOS watch app it was ported from is on the `main` branch; the
`sailfishos` branch is the port. Tags are `sfos-v<version>`; versions
without a tag were not released.

## 1.4.1 (2026-12-16, sfos-v1.4.1)

- The app asks for camera access instead of Sensors: the Camera
  permission includes the motion sensors, and Sensors is not allowed in
  the Jolla Store. The camera is never used.
- A Jolla Store build (`mb2 build -- --with store`) without the brightness
  control, which the store does not allow; it installs `store/Brightness.qml`,
  an empty item, in place of `qml/pages/Brightness.qml`. The GitHub build
  still raises the brightness while the app runs.

## 1.4.0 (2026-12-16, sfos-v1.4.0)

On screen:
- The category and message pickers are Silica choice boxes: a tap opens
  the list, and press, hold, drag to a choice and release picks it, as in
  a list item's menu. The list always opens below the box, never as a page.
- The page fits the screen without scrolling. The banner square and the
  gaps share the height left by the header, the pickers and the buttons;
  the square shrinks on a short screen. It scrolls only while a picker's
  list is open.
- A double tap closes the full screen banner. A single tap did, and so did
  holding or turning the phone in the hand.

Under the hood:
- Blink mode and the small font are keyed on the position of the Emoji
  and Kaomoji categories, no longer on their English names, so a
  translation of those names cannot break them.
- The drag limits and the speed a pick sets are named properties; a
  label branch that could never show and an orphan comment are gone.
- The .desktop comment and the README say the brightness is raised while
  the app runs (it is, not only while a message is shown).
- `tests/test_static.py`: qmllint, the Qt 5.6 syntax traps, the
  translation file, licence headers, packaging names, the README's
  install line against the spec, and the built-in emoji against their
  Twemoji pictures (`python3 -m pytest -q tests/`).
- README Credits section, this changelog, and the review hints brought up
  to date.

## 1.3.1 (2026-10-17, not tagged)

- The picker's list opens below the text, so the picker no longer
  flashes while the list opens and closes (found in Benchymark first).

## 1.3.0 (2026-10-17, not tagged)

- A SailfishOS page with Silica's own controls instead of the watch
  interface: the ambience shows through, category and message are
  pickers that open their list below them, Add Message is a dialog and
  Remove uses the remorse countdown. Prompted by forum user nthn; layout
  set by the author.
- The home screen tile is the banner itself, scaled down, black.
- The six built-in emoji are Twemoji pictures in colour.
- The banner moves on the render thread, without the stutter of the
  timer that moved it before.
- custom.txt is no longer read; own messages are typed in the app.

## 1.2.0 (2026-10-06, sfos-v1.2.0)

- Pure QML: the system's `sailfish-qml` launcher runs the app, so one
  `noarch` package serves aarch64, 32 bit ARM and x86, SailfishOS 3.4 to
  5.1. Suggested by app developer poetaster.
- Messages typed in the app are kept in dconf, because QML cannot write
  files; a hand-written custom.txt is still read.
- xz payload, because rpm on SailfishOS 3.4 cannot unpack zstd.

## 1.1.0 (2026-10-06, not tagged)

- Type your own messages in the app; they go into the Custom category.
  Asked for in the forum and by the author.

## 1.0.1 (2026-10-05, sfos-v1.0.1)

- Arched launcher icon with the artwork centred.
- English for the Custom category, which would have shown its raw id.

## 1.0.0 (2026-10-05, sfos-v1.0.0)

- First SailfishOS build: the watch QML with versioned imports for
  Qt 5.6, stand-ins for the AsteroidOS controls, the banner turned
  level with the tilt (asks once for the Sensors permission), the
  brightness raised to maximum while the app runs.
- After the author's test: the full screen banner covers the whole
  screen at any tilt, the banner text is bold, and the scroll speed
  goes up to 2000 px/s.
