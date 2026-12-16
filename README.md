# Mako 6 website

A focused launcher landing page with the actual Mako logo, icon and sunset artwork. The old /builds/ route redirects to the install section. No version history, runtime binaries or private source is hosted here.

## Manage installation
The one Install action is gated by catalog.json. Keep exactly one current public release record. Distribution is paused until review is complete. To publish an approved installer after review, set distribution.state to active, build.status to approved, and set downloads to exactly one object with kind installer and its official release asset URL. The website independently checks the latest public release tag, timestamp and uploaded asset before enabling the button. A stale or failed verification leaves it disabled. No automatic installation is performed by the browser.

Preview with python -m http.server 8765. GitHub Pages publishes the gh-pages branch root.
