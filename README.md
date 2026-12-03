# Today – Day & Date

A classic desk-calendar display for Niblet. The day number is the focal point, with the weekday above and the month and optional year below.

## Display

- Date only — no clock or time display
- Large central day number
- Weekday, month, and optional year in normal-sized text
- Black background
- Separate color pickers for weekday, day number, month, and year
- Optional year visibility
- Optional location setting so the date follows the selected local timezone
- Static display; no unnecessary animation

## Build locally

In Ubuntu/WSL, install the official Niblet CLI and clone this project:

```sh
curl -fsSL https://cdn.heyniblet.com/install.sh | sh
git clone https://github.com/Dendrdd/12-3-2026-niblet.git
cd 12-3-2026-niblet
niblet apps validate .
niblet serve .
```

Open `http://localhost:8080` to inspect the live preview. In a second terminal, save a preview image:

```sh
niblet apps preview . -o preview.webp
```

Inspect the preview at its native 64×32 size and on a physical display before uploading.

## Submit to the public catalog

After local validation and preview:

```sh
niblet auth login
niblet apps push .
niblet apps submit . --public
niblet apps status .
```

The public catalog listing is published only after Niblet approves the submitted revision. A public GitHub repository alone does not publish the app.

## Project files

- `manifest.yaml` — Niblet app metadata
- `main.star` — rendering and configuration schema
