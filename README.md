# wayoftheking.com

Bible-based content to help people follow Jesus, in English and German. Built with [Starlight](https://starlight.astro.build/).

## Preview locally

Needs [Node.js](https://nodejs.org/) 22.23.4 or newer (24 recommended).

```bash
npm install
npm run dev
```

Then open http://localhost:4321.

## Add a page

1. Create the page with the same filename in `src/content/docs/en/` and `src/content/docs/de/`.
2. Add it to `sidebar` in `astro.config.mjs`, with its German label under `translations`.

See `CLAUDE.md` for content and design guidelines.

## License

[Creative Commons Zero (CC0) 1.0 Universal](LICENSE): you may copy, change and share everything in this repository, for any purpose, without asking.
