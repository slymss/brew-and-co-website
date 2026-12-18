# Brew & Co.

A responsive, single-page coffee shop concept built with HTML, CSS and vanilla JavaScript. The page includes a café introduction, a food and drink menu, visit information and mobile navigation.

## Run locally

Open `index.html` in a browser. No installation or build step is required.

For a local HTTP server, run the following command from this folder if Python is installed.

```sh
python -m http.server 8000 --bind 127.0.0.1
```

Then open `http://127.0.0.1:8000`. Stop the server with Ctrl+C.

## Project files

- `index.html` contains the page content and navigation.
- `styles.css` contains the layout, typography and responsive styles.
- `script.js` controls mobile navigation and the footer year.
- `assets/` contains the local photographs.
- `upwork-preview.png` is a promotional cover.
- `UPWORK_DESCRIPTION.md` contains English portfolio copy.

## Checks

With Node.js installed, run `node --check script.js` and `node verify.js` to check JavaScript syntax, local references and anchor targets.

The optional Google Fonts stylesheet requires an internet connection. Georgia and Arial are used as fallbacks. The café, prices, location and hours are fictional sample content.
