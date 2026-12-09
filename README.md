# Game Vault

This repository contains the public Game Vault website and its game catalogue.

## Files
- `index.html`: website.
- `games.json`: game catalogue.
- `.github/ISSUE_TEMPLATE/broken-link.yml`: visitor report form.

## Add a game
Edit `games.json` and add an object inside the `games` array:
```json
{
  "id": "unique-game-id",
  "name": "Game name",
  "url": "https://example.com",
  "category": "Action",
  "description": "Short description",
  "status": "working"
}
```
Use valid JSON and commit the change to the main branch.

## Broken links
The Report link button opens a prefilled GitHub issue form. Visitors must sign in to GitHub to submit a report. Review reports in the Issues tab.

## Hosting
GitHub Pages should publish from the `main` branch and root folder. The site uses no external database or JavaScript CDN.

## Limitations
GitHub Pages is static hosting. There is no in-page admin panel. Only repository collaborators can edit the game list. Never put a GitHub token in the website.
