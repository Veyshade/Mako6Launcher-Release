# Mako 6 website

Static public project hub styled using the desktop launcher palette and original Mako artwork. Only the most recent public launcher release is listed. No game files, private launcher source, or third-party runtime binaries are hosted here.

Manage the site by editing catalog.json. Keep exactly one release record with a unique tag and correct publication timestamp. Distribution remains paused pending review. Downloads require active distribution, explicit build approval, and a successful match against the latest public GitHub release endpoint. If the API fails or the catalog is outdated, download links remain unavailable. Only HTTPS asset URLs from the matching release in the official public repository are permitted.

Publish the gh-pages branch root with GitHub Pages. Preview with python -m http.server 8765 and visit http://localhost:8765/builds/.