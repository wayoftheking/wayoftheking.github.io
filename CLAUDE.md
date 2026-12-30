# Way of the King

Source for [wayoftheking.com](https://wayoftheking.com), hosted on GitHub Pages.

**Goal:** a beautiful site of Bible-based content that helps people on their path in following Jesus.

## How the site is built

[Starlight](https://starlight.astro.build/), on Astro. **Keep it standard:** use documented settings, Markdown and `src/styles/custom.css`. Ask the owner before adding component overrides, plugins or custom scripts beyond what is listed here.

- `astro.config.mjs`: all configuration, including languages and the sidebar.
- `src/content/docs/en/`, `src/content/docs/de/`: the content, with identical filenames in both. Published at `/en/` and `/de/`; `/` redirects to `/en/`.
- `design/hero/`: the source of the home page pictures; not part of the site.
- `src/styles/custom.css`: the corporate identity. `src/assets/`: images processed by the build. `public/`: files copied as they are.
- `src/components/`: the only two component overrides. `SiteTitle.astro` adds the "Docs" button to the header (same label in German), which opens the Bible Notes. `Footer.astro` extends Starlight's footer with the Impressum link, which must be on every page, and a language link, because the home page has no menu on phones.
- `public/CNAME`: the custom domain, `wayoftheking.com`.
- `public/sw.js`: removes the service worker that the pre-Starlight site left in visitors' browsers. Must stay.
- `.github/workflows/deploy.yml`: on each push to `main`, checks that every page has its partner, then builds and deploys. GitHub Pages must have its source set to "GitHub Actions".
- `LICENSE`: Creative Commons Zero (CC0 1.0), for the whole repository. Only add material that can be released under it.
- `package-lock.json`: must be committed; the deploy action needs it.
- `.replit`, `replit.nix`, `cors_http_test_server.py`: unused leftovers.

Needs Node.js 22.23.4 or newer. Preview, then build before publishing:

```bash
npm run dev
```

```bash
npm run build
```

**Adding a page:** create it in both language folders with a `title` in its frontmatter (Starlight shows that as the heading, so don't add a `#` heading). Add it to `sidebar`, with its German label under `translations`. Links start with the language: `/en/...` or `/de/...`. Starlight would show the English page with a notice if a German one were missing; don't rely on that.

**Bible Notes** (German: "Bibelnotizen"): all Bible content goes in this section, in `bible-notes/`, with one folder per book (`genesis/`, `ecclesiastes/` ...), and in the "Bible Notes" group of the sidebar. Each study is titled "Book chapter:verses – Title" and starts with `## Notes` (German: `## Notizen`). After a `---` line come up to seven areas of life, always in this order: Elohim, Personal Development, Family, Qahal (Church), Work, Government, Universe. In German: Elohim, Persönliche Entwicklung, Familie, Qahal (Gemeinde), Arbeit, Regierung, Universum. Leave out areas that have no content; don't invent notes to fill them. `bible-notes/index.md` lists the books and explains the areas to readers. When you add a book, add it there and on the home page. The `moved` list in `astro.config.mjs` redirects old addresses; new pages don't need it. The owner's drafts are in `tmp/`, which is not in the repo; leave out anything there that only serves PDF building (`\newpage`, `theme.tex`, `build.sh`, `metadata.yaml`).

**DM** (short for "disciple making"; "DM" in German too, explained as "Menschen zu Jüngern machen"): practical pages on making disciples, in `dm/`. They don't use the Bible Notes structure. Support figures with a linked source. Downloads such as slides are described on a page in `dm/resources/` (menu: "Resources", German: "Materialien"). The files themselves go in `public/en/dm/resources/` and `public/de/dm/resources/`, because Starlight doesn't publish them from the content folder.

**Impressum:** the site operates under German law. Keep it linked in the footer of every page, and don't change its wording unless asked. The terms exist only in English; the German page links to them.

`atheists.md` is unfinished: it is built, but not in the sidebar and excluded from search (`pagefind: false`).

## Content

Readers range from people exploring faith, including sceptics, to committed followers of Jesus. Write for someone reading on their own, without church background.

- **Scripture comes first.** Build each page on the biblical text, in context, and give a reference for every claim about what the Bible says.
- **Never quote Scripture from memory.** Check wording and reference against a published source. If you can't, leave a visible TODO and say so.
- **In English, quote from the World English Bible (WEB).** It is in the public domain. Name the translation with each quotation, e.g. "John 14:6 (WEB)". Ask before using another one: many modern translations (NIV, ESV and others) have copyright limits on quoting. If you change the wording of a quotation, don't label it WEB.
- **In German, quote from the Elberfelder 1905.** It is in the public domain. Use German book names and references, e.g. "Johannes 14,6 (Elberfelder 1905)". Don't substitute the later revisions (Revidierte Elberfelder, Elberfelder Bibel, CSV Elberfelder), which are under copyright; check which edition a source actually contains.
- **Separate text from interpretation.** Where Christians disagree, say so fairly. Ask the site owner for their position on doctrine instead of assuming one.
- **Don't invent** testimonies, quotes, statistics or historical claims. Attribute and link sources.
- **Tone:** warm, plain and invitational. Explain church vocabulary, avoid pressure or guilt, and treat other beliefs with respect.
- **Names:** the home page uses "Yeshua" (German: "Jeschua") while the project goal says "Jesus". Follow the page you're editing, and don't change one to the other across the site unasked.
- **Fully bilingual:** every page needs an English and a German version. Add, change or remove both together, and link each to the other. If one can't be finished, say so instead of publishing half a pair.
- **Translate meaning, not words.** The German should read naturally. Take Bible quotations from the translation for that language; never translate a verse yourself. Where WEB and the Elberfelder differ in a way that affects the point, adjust the surrounding text.

On each page, use short sections with `##` headings, descriptive link text, and alt text for images. Where it fits, close with something to reflect on or do, and a link to the next page.

## Design

Majestic but calm, and contemporary: easy to read, on phones first.

- One strong image or idea per screen, with generous space around it. Large serif headings, plain sans-serif body text, reading width about 46rem.
- Avoid what made earlier versions look dated: flat blocks of navy, mustard and olive side by side, clip-art shapes, banded beige gradients, and default Bootstrap styling.
- Gradients belong in the hero sky, not on buttons or panels.

The official palette is "Throne of glory", drawn from how Scripture describes Jesus enthroned. It is a design interpretation; don't present it as something the Bible prescribes.

| Colour | Hex | Use | Basis |
| --- | --- | --- | --- |
| Throne sapphire | `#2746C7` | Lead colour: hero, links | Ezekiel 1:26, Exodus 24:10 |
| Glory gold | `#F2C14E` | Logo, fine lines, hover and focus states | Revelation 1:13, 1 Kings 10:18 |
| Fine linen | `#FAFAF7` | Page background, main button on dark areas, text on dark colours | Revelation 1:14, 19:14 |
| Night sapphire | `#0B1230` | Text, header, footer | Darker shade of the throne colour |
| Jerusalem stone | `#F1ECE2` | Scripture panels, secondary sections | The city he reigns from |
| Robe crimson | `#B3263A` | Rare accent: the cross, redemption, verse references | Revelation 19:13 |
| Mount olive | `#5F6F3A` | Next steps, growth | Zechariah 14:4 |

- **Proportions:** roughly 55% linen, 25% sapphire and night, 10% stone, 5% gold, and very little olive or crimson. Too much gold looks like luxury branding.
- **Contrast:** never put gold text on linen or stone, or linen text on gold (1.6:1). On gold, use night sapphire text. Gold text belongs on night sapphire.
- **No purple as a brand colour:** it is the colour Jesus was mocked in (John 19:2).

The palette is applied in `src/styles/custom.css`, mostly through Starlight's own colour variables, for light and dark mode. The header stays night sapphire in both. Write Scripture quotations as normal Markdown blockquotes; they are styled as stone panels.

**Logo:** the "Morning star": the bright morning star (Revelation 22:16) over a hill, with a path leading up to it. Files:

- `src/assets/logo.svg` for light backgrounds, `src/assets/logo-on-dark.svg` for dark ones.
- `public/favicon.svg` and `public/favicon.ico` (16, 32 and 48 px) use a bolder star so it stays clear when small.

Don't recolour or distort the logo.

**Fonts:** system fonts only, so headings vary a little between devices. If a web font is added, host it in this repo; loading it from Google's servers sends visitors' IP addresses there, which is a known GDPR problem in Germany.

The home page hero is the logo as a realistic landscape: the shining star over a hill, with a path leading up to it. Light mode shows a sunny day (`src/assets/hero-day.webp`), dark mode a starry night (`src/assets/hero-night.webp`). The star has the logo's shape and must always stand out clearly: keep clouds and text away from it. It is a light source inside the scene (soft edges, light and shadows on the hill), never a flat shape added on top. Text on both is linen. Both pictures are rendered from one 3D scene in `design/hero/`: run `python3 serve.py` there, open `http://localhost:4555`, run `await both(2880, 1800, 2)` in the browser console, then convert the two PNGs to WebP.

## Working here

- Work on a branch, and don't push to `main` without the owner's go-ahead.
- Preview visual changes in a browser at phone and desktop widths.
- This repo is public: no secrets, private notes or personal details.
