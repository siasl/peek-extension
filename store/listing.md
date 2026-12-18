# Chrome Web Store listing: copy and paste

## Package
Upload `peek-store.zip` (build with `./scripts/build-store-zip.sh`).

## Store listing tab

**Name:** Peek: Link Preview & Summaries

**Summary (max 132 chars):**
Preview any link in an overlay without leaving the page, and get a private on-device summary when you hover one.

**Category:** Productivity

**Language:** English

**Description:**
Peek lets you look at a link without leaving the page you're on.

PEEK AT LINKS
• Hold Shift and click any link, or right-click and choose "Peek link".
• The page opens in an overlay on top of what you're reading. Press Esc to close it.
• Press ⌘O (Ctrl+O on Windows/Linux) to open the peeked page in a new tab.
• Dragging a link never opens a peek.
• Works on sites that normally refuse to be shown inside other pages, and keeps you signed in.
• Your scroll position is kept when you close a peek.

SUMMARIZE ON HOVER
• On search pages, hover a link for a moment and a short summary appears.
• On any other site, hold Shift while hovering.
• Choose Short, Standard or Detailed summaries, or write your own instructions.

PRIVATE BY DESIGN
Summaries are written by an AI model that runs on your own computer, never a Peek server. Pick what you already use:
• Chrome's built-in on-device model (Chrome 138+)
• Ollama or LM Studio
• Apple Intelligence on a Mac, through the free apfel helper

Peek has no accounts, no analytics and no remote servers.

SETTINGS
Click the toolbar icon to choose your shortcut key, sites that should open in a new tab (Instagram and X by default), sites where Peek is turned off, and your summary engine.

Setup help for each summary option: https://github.com/siasl/peek-extension

Open source (MIT): https://github.com/siasl/peek-extension

**Graphics**
- Icon (128x128): `extension/icons/icon128.png`
- Screenshots (1280x800): `store/screenshots/1-peek-overlay.png`, `store/screenshots/2-peek-any-site.png`
- Small promo tile (440x280): `store/promo-tile-440x280.png`
- Video: optional, skip

**Official URL / Homepage / Support URL:** https://github.com/siasl/peek-extension

## Privacy tab

**Single purpose:**
Preview links in an overlay on the current page and show short summaries of linked pages.

**Permission justifications**
- `declarativeNetRequest`: Removes X-Frame-Options and Content-Security-Policy frame restrictions, only for the tab showing a peek, so the previewed page can be displayed in the overlay. The rules are temporary and removed when the peek closes.
- `contextMenus`: Adds the "Peek link" item to the right-click menu on links.
- `storage`: Saves the user's settings (shortcut key, site lists, summary options) with Chrome sync.
- Host permissions (`<all_urls>`): Needed so the overlay and hover summaries can work on any site the user visits, and so the extension can fetch the text of a hovered link to summarize it.
- Remote code: No. All code ships in the package.

**Data usage:** Check none of the collection categories. (Page text of a hovered link is sent only to the summary engine the user chose, such as a server on their own computer or Chrome's on-device model. It is not sent to the developer or any third party.)
Certify all three developer-program policy statements (no sale of data, no unrelated use, no creditworthiness use).

**Privacy policy URL:** https://github.com/siasl/peek-extension#privacy
(The dashboard may require a policy URL because the extension reads page content. The README's Privacy section works for that.)

## After approval
The store assigns a new extension ID. Re-run apfel's service with it:
`./apfel/install-service.sh <store-extension-id>`
