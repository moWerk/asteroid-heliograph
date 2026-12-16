# Jolla Store listing: Heliograph

In the order of the Harbour form (as of 2026-10-07). Text fields are plain text.

## Title (10/30)

Heliograph

## Description (DRAFT, the author edits)

A big scrolling message banner, held up to be read across a room, a street or a stadium. Ported from the AsteroidOS smartwatch app.

Pick a category and a message, tap the preview, and the banner fills the screen. It stays level as you tilt the phone, so you can hold it at any angle. Drag along the banner to change the speed. A double tap closes it.

Ready-made messages for emergencies, navigation, social and fun moments, plus emoji that blink in rhythm and kaomoji. Add your own messages in the app.

The app asks for camera access only because that permission includes the motion sensors on SailfishOS; the camera is never used.

Open source (GPL-3.0): github.com/moWerk/asteroid-heliograph
The SailfishOS port was written with an AI assistant, directed and tested by the author. Details in the repository.

## Summary (DRAFT)

A scrolling message banner that stays level as you tilt the phone. Own messages and blinking emoji.

## Recent changes (DRAFT)

First release in the Jolla Store.

## Category

Utilities

## Binaries

The store build, not the GitHub release asset (that one also sets the brightness, which the
store refuses): /srv/build/sailfish-sdk/out/keep/heliograph-store-1.4.1/harbour-asteroid-heliograph-1.4.1-1.noarch.rpm
(built with `mb2 -t SailfishOS-5.1.0.11-aarch64 build -- --with store` from sfos-v1.4.1;
passed rpmvalidation on the SailfishOS-5.1.0.11-aarch64 target, 2026-12-16)

## Device type

Phone (tested on the Jolla Phone 2026)

## Icon (172x172 png)

https://raw.githubusercontent.com/moWerk/asteroid-heliograph/sailfishos/store/icon-172x172.png

## Screenshots (1 to 3, at least 1080 px wide)

1. https://raw.githubusercontent.com/moWerk/asteroid-heliograph/sailfishos/store/screenshot-picker-1080x2378.jpg
2. https://raw.githubusercontent.com/moWerk/asteroid-heliograph/sailfishos/store/screenshot-banner-1080x2378.jpg
3. https://raw.githubusercontent.com/moWerk/asteroid-heliograph/sailfishos/store/screenshot-custom-1080x2378.jpg

Taken by the author on the Jolla Phone 2026 (1032 x 2272, 2026-12-16): the Social category
with "Taxi!", the banner full screen and tilted, the Custom category with an own message.
Scaled by 1.047 to the 1080 px width the form asks for.

## Cover image (1080x540)

https://raw.githubusercontent.com/moWerk/asteroid-heliograph/sailfishos/store/cover-1080x540.jpg

The author's choice: the full screen "TAXI!" banner screenshot, turned a quarter so the word
reads across, scaled to 540 px high and cut to 1080 x 540 at the centre.
