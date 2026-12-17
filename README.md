# Mako 6 website

The public launcher landing page uses the desktop launcher logo, icon, sunset artwork and animated glow separator. The old /builds/ route redirects to the Install section.

## Shared release channel

The launcher checks the official public release repository, validates release version, asset size and SHA-256, then uses its existing replacement/rollback helper. The website checks the same latest stable release and requires an exact match against the approved catalog, including asset digest and size.

Release candidates do not become public downloads until package, dependency and licensing review is complete. Draft releases are not available to the launcher or website Install action.

For a reviewed public release, publish a stable vX.Y.Z release containing Mako6Launcher.exe, Mako6Launcher.sha256, and the byte-identical legacy executable alias plus SHA256SUMS.txt. Each checksum file is one line with the executable SHA-256, two spaces, and its corresponding filename. Retain the Windows product identity required by older clients until their migration is complete. The website always uses the canonical Mako6Launcher.exe. Use the local synchronization utility:
 
    powershell -NoProfile -File tools/Sync-ApprovedRelease.ps1 -Tag vX.Y.Z -Preview
    powershell -NoProfile -File tools/Sync-ApprovedRelease.ps1 -Tag vX.Y.Z -ReviewCompleted -Push

The script only accepts the current published stable tag and the canonical executable. It updates the single-release catalog and pushes only that file. The website fails closed on stale or unavailable release data. Never list a package before review.

Preview with python -m http.server 8765. GitHub Pages publishes the gh-pages branch root.
