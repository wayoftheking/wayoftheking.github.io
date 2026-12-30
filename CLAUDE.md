# Way of the King

Source for [wayoftheking.com](https://wayoftheking.com), hosted on GitHub Pages.

**Goal:** a beautiful MkDocs site of Bible-based content that helps people on their path in following Jesus.

## Current state

MkDocs is **not set up yet**. The live site is still hand-written static HTML with no build step, served from the repo root. Update this file when that changes.

- `index.html`: the shell (navbar, footer, all CSS). Its inline JS loads page fragments into `<main id="content">` using hash routes, so `#home` loads `home.html`.
- `home.html`, `impressum.html`, `atheists.html`: fragments, not full documents. `atheists.html` (videos for atheists) is unfinished work: its nav link is commented out.
- `manifest.json`, `sw.js`: PWA support, with app icons in `assets/images/`.
- `.replit`, `replit.nix`: left over from earlier development on Replit.

Preview the current site at http://localhost:8000 (fragments are fetched, so opening `index.html` from disk won't work):

```bash
python3 -m http.server 8000
```

`cors_http_test_server.py` does the same on port 5000 with CORS headers. On macOS, AirPlay Receiver may already hold that port.

## Moving to MkDocs

Intended layout: `mkdocs.yml` at the root, Markdown in `docs/`, images in `docs/assets/images/`, pinned Python dependencies in `requirements.txt`. The built `site/` directory is never committed.

The theme, the deployment method and how the two languages are organised (URLs, default language, plugin) are undecided. Ask before choosing any of them. The theme must support a language switcher, translated navigation and search in both languages.

Things that will break if missed:

- **Deployment:** a push to `main` is assumed to publish the live site. Check the Pages source setting before restructuring, and keep the current site working until the new one is ready to replace it.
- **Custom domain:** `CNAME` must survive. If deploying from a branch, it has to be in the built output, so put it in `docs/`.
- **Service worker:** `sw.js` is network first, with a cache for offline use, and deletes old caches when it activates. Bump `CACHE_NAME` when the cached file list changes. When MkDocs replaces the site, ship a `/sw.js` that deletes the caches and unregisters itself; just removing the file would leave the old one running for returning visitors.
- **Impressum:** the site operates under German law. Keep the Impressum and terms reachable from every page, and don't change their wording unless asked.
- **Old links:** `/#impressum` and similar hash URLs may be bookmarked.

Once set up, `mkdocs serve` previews the site and `mkdocs build --strict` must pass before publishing.

## Content

Readers range from people exploring faith, including sceptics, to committed followers of Jesus. Write for someone reading on their own, without church background.

- **Scripture comes first.** Build each page on the biblical text, in context, and give a reference for every claim about what the Bible says.
- **Never quote Scripture from memory.** Check wording and reference against a published source. If you can't, leave a visible TODO and say so.
- **In English, quote from the World English Bible (WEB).** It is in the public domain. Name the translation with each quotation, e.g. "John 14:6 (WEB)". Ask before using another one: many modern translations (NIV, ESV and others) have copyright limits on quoting. If you change the wording of a quotation, don't label it WEB.
- **In German, quote from the Elberfelder 1905.** It is in the public domain. Use German book names and references, e.g. "Johannes 14,6 (Elberfelder 1905)". Don't substitute the later revisions (Revidierte Elberfelder, Elberfelder Bibel, CSV Elberfelder), which are under copyright; check which edition a source actually contains.
- **Separate text from interpretation.** Where Christians disagree, say so fairly. Ask the site owner for their position on doctrine instead of assuming one.
- **Don't invent** testimonies, quotes, statistics or historical claims. Attribute and link sources.
- **Tone:** warm, plain and invitational. Explain church vocabulary, avoid pressure or guilt, and treat other beliefs with respect.
- **Names:** the home page uses "Yeshua" while the project goal says "Jesus". Follow the page you're editing, and don't change one to the other across the site unasked.
- **Fully bilingual:** every page needs an English and a German version. Add, change or remove both together, and link each to the other. If one can't be finished, say so instead of publishing half a pair. The existing pages are English only, apart from the Impressum, which mixes both.
- **Translate meaning, not words.** The German should read naturally. Take Bible quotations from the translation for that language; never translate a verse yourself. Where WEB and the Elberfelder differ in a way that affects the point, adjust the surrounding text.

On each page, use one `#` title, short sections, descriptive link text, and alt text for images. Where it fits, close with something to reflect on or do, and a link to the next page.

## Design

Majestic but calm: uncluttered and easy to read, on phones first.

The official palette is "Throne of glory", drawn from how Scripture describes Jesus enthroned. It is a design interpretation; don't present it as something the Bible prescribes.

| Colour | Hex | Use | Basis |
| --- | --- | --- | --- |
| Throne sapphire | `#1F3A8A` | Lead colour: hero areas, headings, links | Ezekiel 1:26, Exodus 24:10 |
| Glory gold | `#D4A53A` | Main buttons, fine lines, logo | Revelation 1:13, 1 Kings 10:18 |
| Fine linen | `#FBF8F1` | Page background, text on dark colours | Revelation 1:14, 19:14 |
| Night sapphire | `#101B3D` | Body text, navbar, footer | Darker shade of the throne colour |
| Jerusalem stone | `#E8D8B9` | Scripture panels, secondary sections | The city he reigns from |
| Robe crimson | `#8E1B2C` | Rare accent: the cross, redemption, verse references | Revelation 19:13 |
| Mount olive | `#5C6B33` | Next steps, growth | Zechariah 14:4 |

- **Proportions:** roughly 55% linen, 25% sapphire and night, 10% stone, 5% gold, and very little olive or crimson. Too much gold looks like luxury branding.
- **Contrast:** never put gold text on linen or stone, or linen text on gold (about 2:1 on linen). On gold, use night sapphire text. Gold text belongs on night sapphire. Olive text on stone is only for large text (4.2:1).
- **No purple as a brand colour:** it is the colour Jesus was mocked in (John 19:2).

The palette is applied to the static site as CSS variables in `index.html`. Carry it over to MkDocs.

**Logo:** the "Morning star": the bright morning star (Revelation 22:16) over a hill, with a path leading up to it. Files in `assets/images/`:

- `logo.svg` for light backgrounds, `logo-on-dark.svg` for dark ones.
- `favicon.svg`, plus `/favicon.ico` (16, 32 and 48 px), use a bolder star so it stays clear when small.
- `icon-192.png` and `icon-512.png` are the app icons.

Don't recolour or distort the logo. Fonts and image style are undecided.

`assets/images/home_jumbotron.svg` is the home page hero image. Prefer theme settings and a small `docs/stylesheets/extra.css` over overriding templates.

## Working here

- Work on a branch, and don't push to `main` without the owner's go-ahead.
- Preview visual changes in a browser at phone and desktop widths.
- This repo is public: no secrets, private notes or personal details.
