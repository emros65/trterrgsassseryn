# Game Vault

Game Vault is a static, responsive game library with a real-time Three.js view of a Greek coastal village. The site keeps the existing catalogue files and can be published from the repository root with GitHub Pages.

## Catalogue

The catalogue is loaded from `games.json`, `games-stash-1.json`, and `games-stash-2.json`. Each game entry has an ID, name, URL, category, description, and status. The site combines the files and skips duplicate IDs/URLs.

To add or change a game for every visitor, edit one of those JSON files and commit the change. Use valid `http` or `https` URLs. Entries marked `untested` are not verified links; some hosted HTML files may open a preview or download instead of running in the browser.

## Visitor features

- Search by game name and category, or filter by category.
- Explore the 3D scene with drag/touch controls and scroll or the zoom buttons.
- Open a game in a new tab; play counts are stored in the current browser only.
- Save sound, camera, motion, and graphics preferences in the current browser.
- Report an issue through a pre-filled GitHub Issue. GitHub sign-in is required to submit it.

Games, reports, settings, and play counts are not backed by a shared database in this static build.

## Administration and security

The Island Office panel links to the repository and open reports and lets you export the catalogue or manage additions stored on the current device. It is not an authenticated admin system. Device-only additions and counts do not affect other visitors.

GitHub Pages cannot securely authenticate administrators or store shared reports and play counts. To enable shared admin editing, report management, status updates, and accurate global play counts, connect a server-side API and an authentication provider with database access rules. Keep privileged keys on the server; never put them in the browser.

## Hosting

Publish the repository root with GitHub Pages. Serve the site over HTTP(S) because the 3D engine is loaded as ES modules. Three.js is loaded from jsDelivr.
