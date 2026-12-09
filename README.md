# Game Vault — Spiral Gallery

Game Vault is a responsive game collection presented as a light, interactive 3D spiral gallery. The new gallery uses the reference palette: Yale Blue (`#133C55`), Pacific Cyan (`#5291A6`), Golden Chestnut (`#DD7E31`), and Frosted Blue (`#91E5F6`). Game frames use generated abstract artwork so the collection does not depend on game logos or remote cover images.

## Run

Serve the repository root over HTTP(S), then open `index.html`. The gallery loads Three.js `0.170.0` and OrbitControls as ES modules from jsDelivr. If WebGL or the CDN is unavailable, the page falls back to an accessible card list.

## Catalogue

The site combines `games.json`, `games-stash-1.json`, and `games-stash-2.json`, removes duplicate IDs/URLs, and keeps each entry's ID, title, URL, category, description, and status. Search and category tabs filter the full catalogue; page controls browse the spiral in groups of 36.

Edit the JSON files to publish shared catalogue changes. Use valid HTTP or HTTPS links. Imported entries marked `untested` have not been verified; hosted HTML files may open a preview or download instead of playing in the browser.

## Visitor features

- Drag or touch the scene to rotate, and scroll or pinch to zoom.
- Search titles and categories; browse category tabs and page through the catalogue.
- Open games in a new tab and submit reports through a pre-filled GitHub Issue.
- Save camera, graphics, motion, and sound preferences in the current browser.
- Store local play counts and optional local additions in the current browser.

## Administration and security

The Island Office links to the repository and issue tracker and can export the library or manage additions on the current device. It is not an authenticated admin service. This static GitHub Pages site has no shared database, secure administrator login, shared reports API, or global play-count service. Those features need a server-side API and authentication with database access rules. Never put privileged keys in frontend code.

The supplied geospatial ZIP is a GIS toolkit with a separate build setup, while the liquid-logo ZIP is a Next.js demo with additional dependencies. Neither framework is imported into this static site; the gallery keeps its existing, pinned Three.js runtime and adds no build dependency. The motion reference archive informed animation/performance choices; its scripts were not run.
