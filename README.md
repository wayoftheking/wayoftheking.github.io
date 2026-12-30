# wayoftheking.com

Bible-based content to help people follow Jesus, in English and German. Built with [MkDocs](https://www.mkdocs.org/) and [Material for MkDocs](https://squidfunk.github.io/mkdocs-material/).

## Preview locally

Needs Python 3.11 or newer.

```bash
python3 -m venv .venv
.venv/bin/pip install -r requirements.txt
.venv/bin/mkdocs serve
```

Then open http://localhost:8000.

## Add a page

1. Create the page with the same filename in `docs/en/` and `docs/de/`.
2. Add it to `nav` in `mkdocs.yml`, and its German menu title to `nav_translations`.

See `CLAUDE.md` for content and design guidelines.
