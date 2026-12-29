# TRANSMIT Lab website

This is a Quarto website. Edit the source files, not the generated site in
`docs/`.

## Layout

- Root `.qmd` files: main website pages.
- `people/`: profiles, alumni data, and shared profile templates.
- `research/researchthemes/`: research-theme pages and images.
- `posts/`: news posts, one directory per post named `YYYYMMDD` followed by a
  descriptive handle (for example, `20260801pistarts`).
- `data/` and `publications.bib`: publication and research data.
- `scripts/`: scripts for building data and checking slides.
- `_freeze/`: Quarto's cached execution results; keep these for frozen renders.
- `docs/`: generated website output, committed for publication.

Publication entries in `publications.bib` use a `label` field for the
Publications page filter: `Journal Publication`, `Conference Proceeding`, or
`Meeting Abstract`. Re-render the Publications page and affected People profiles
after editing the bibliography.

External website links open in a new tab; internal and email links are unchanged.
The shared behavior is configured in `_quarto.yml` and `_external-links.html`.

## Rendering

Install Quarto, R, and Node.js. Rendering the R-powered pages requires the R
packages `knitr`, `rmarkdown`, `htmltools`, `tidyverse`, and `RefManageR`.
Then run:

```sh
quarto render
```

The post-render slide checker uses Chrome or Chromium when slide decks are
rendered. Set `CHROME` to the browser executable if it is not in a standard
location. A full render can clean `docs/`, including pages without source;
preserve any existing uncommitted output before running it.

To update the homepage publication ring, install the R package `jsonlite` and
the Python package `openpyxl`, then run:

```sh
Rscript scripts/bib2json.R
python3 scripts/build_ring.py
```
