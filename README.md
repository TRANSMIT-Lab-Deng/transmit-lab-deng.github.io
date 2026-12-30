# TRANSMIT Lab website

This is a Quarto website. Edit the source files, not the generated site in
`docs/`.

## Layout

- Root `.qmd` files: main website pages.
- `people/`: profiles, alumni data, and shared profile templates.
- `research/`: research-theme pages; `research/images/` contains their illustrations.
- `posts/`: news posts, one directory per post named `YYYYMMDD_` followed by a
  descriptive handle (for example, `20260801_PIStarts`).
- `publications.bib`: publication data.
- `scripts/`: the slide checker.
- `_freeze/`: Quarto's cached execution results; keep these for frozen renders.
- `docs/`: generated website output, committed for publication.

People profiles can set `program_newline: true` to place the program on a new
line in the profile header.

Publication entries in `publications.bib` use a `label` field for the
Publications page filter: `Journal Publication`, `Conference Proceeding`, or
`Meeting Abstract`. Re-render the Publications page and affected People profiles
after editing the bibliography. Re-render the Publications page after changing
`website.site-url` as well, so its structured data uses the current address.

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

## Publishing

The site is configured for https://transmit-lab-deng.github.io. In the GitHub
repository's Pages settings, select **Deploy from a branch**, branch **main**,
and folder **/docs**. Commit and push the rendered `docs/` output to publish it.

