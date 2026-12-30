# Way of the King

Source for [wayoftheking.com](https://wayoftheking.com), hosted on GitHub Pages.

**Goal:** a beautiful MkDocs site of Bible-based content that helps people on their path in following Jesus.

## How the site is built

Standard MkDocs 1.6 with the Material theme and the `mkdocs-static-i18n` plugin. **Keep it standard:** use documented settings, Markdown and `docs/stylesheets/extra.css`. No template overrides, hooks or custom JavaScript unless the owner agrees.

- `mkdocs.yml`: all configuration. `requirements.txt`: pinned versions.
- `docs/en/`, `docs/de/`: the content, with identical filenames in both. English is published at `/`, German at `/de/`.
- `docs/assets/`, `docs/stylesheets/`: shared by both languages.
- `docs/CNAME`: the custom domain. Must stay, or the domain stops working.
- `docs/sw.js`: removes the service worker that the pre-MkDocs site left in visitors' browsers. Must stay.
- `.github/workflows/deploy.yml`: on each push to `main`, checks that every page has its partner, then runs `mkdocs gh-deploy --strict`, which publishes to the `gh-pages` branch. GitHub Pages must be set to serve `gh-pages` from `/ (root)`.
- `.replit`, `replit.nix`, `cors_http_test_server.py`: unused leftovers.

Python 3.11 or newer is needed. Preview, then check before publishing:

```bash
.venv/bin/mkdocs serve
```

```bash
.venv/bin/mkdocs build --strict
```

**Adding a page:** create it in both language folders, add it to `nav` in `mkdocs.yml` (paths are relative to the language folder), and add its German menu title to `nav_translations`. Link within a language with relative `.md` links, and across languages with absolute URLs such as `/impressum/`. Never commit `site/`.

**Lifespan:** Material for MkDocs is supported until 5 May 2027, MkDocs 1.x is unmaintained, and the i18n plugin is frozen. The owner chose MkDocs knowing this. Staying close to standard Markdown and settings keeps a later move, for example to Zensical, simple.

**Impressum:** the site operates under German law. Keep it linked in the footer of every page, and don't change its wording unless asked. The terms exist only in English; the German page links to them.

**Search:** the plugin builds one search index for both languages, so results can come from either. This is a known limit; don't work around it with custom code.

`atheists.md` is unfinished: it is built but listed under `not_in_nav` and excluded from search.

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

On each page, use one `#` title, short sections, descriptive link text, and alt text for images. Where it fits, close with something to reflect on or do, and a link to the next page.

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

The palette is applied in `docs/stylesheets/extra.css`, mostly through Material's own colour variables. Write Scripture quotations as normal Markdown blockquotes; they are styled as stone panels.

**Logo:** the "Morning star": the bright morning star (Revelation 22:16) over a hill, with a path leading up to it. Files in `docs/assets/images/`:

- `logo.svg` for light backgrounds, `logo-on-dark.svg` for dark ones.
- `favicon.svg`, plus `/favicon.ico` (16, 32 and 48 px), use a bolder star so it stays clear when small.

Don't recolour or distort the logo.

**Fonts:** system font stacks, defined in `extra.css`, with `font: false` in `mkdocs.yml` so Material does not load Google Fonts, so headings vary a little between devices. If a web font is added, host it in this repo; loading it from Google's servers sends visitors' IP addresses there, which is a known GDPR problem in Germany.

`docs/assets/images/hero.svg` is the home page hero: the logo as a landscape at dawn. `home_jumbotron.svg` is the earlier hero and is no longer used.

## Working here

- Work on a branch, and don't push to `main` without the owner's go-ahead.
- Preview visual changes in a browser at phone and desktop widths.
- This repo is public: no secrets, private notes or personal details.
