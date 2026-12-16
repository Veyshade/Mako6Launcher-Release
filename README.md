# Mako 6 website

Static project and build hub. No private launcher source or game/runtime binaries are included.

Manage the site by editing catalog.json. Use unique tags, real publication timestamps and documented review status. Distribution is paused; links appear only when distribution is active, the build is approved, and the link is an HTTPS release asset path in the official public repository. Do not mark packages approved without completing review. The browser verifies catalog tags/dates against the public GitHub API; it does not import unknown releases or assets. A saved catalog works if the API is unavailable. The initial five records are a historical snapshot, not a complete archive.

Publish the gh-pages branch root with GitHub Pages. Preview with python -m http.server 8765 and visit http://localhost:8765/builds/. The geometric mark is original temporary branding, not the Mako character.
