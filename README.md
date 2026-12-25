# Academic website prototype

This repository contains the source for Marco Maggesi's personal academic
website. The current tree is a deliberately minimal Quarto infrastructure
prototype; it is not the finished scientific site and contains no migrated
academic content.

Everything in this repository is public. Reviewed snapshots may be exported
from the private authoritative repository into designated paths, but this
repository builds entirely on its own and has no access to private sources or
credentials.

## Requirements

- Quarto `1.10.18` (the version used for initial verification; compatible
  releases may also work)
- GNU Make
- Python 3.9 or newer, using only the standard library

Install Quarto from its official distribution, then verify it with
`quarto --version`. No GitHub service, AI service, database, Docker runtime, or
JavaScript package installation is required for local rendering.

## Local commands

```sh
make preview  # interactive local preview; stop with Ctrl-C
make build    # clean and render the complete static site into _site/
make check    # inspect the built artifact; run after make build
make clean    # remove only known generated Quarto paths
```

For owner-side visual verification, run `make preview`, open the printed local
URL, and inspect the home page at desktop and narrow viewport widths. A local
build and artifact check do not publish anything.

The public checkout includes `.public-export-target`, a fixed guard used by the
private export tool. The files in `data/`
are snapshots written by that tool. Exported changes must be reviewed with Git before they
are committed; export never means publication approval.

## Clean-clone build

Quarto formats the publications list and offers `data/publications.bib` as a
download. If `data/publication-details.json` is present, a pre-render script
generates the matching pages in `papers/` from that file and the BibTeX snapshot.
The detail records use BibTeX keys and may include a `summary` or an approved
`abstract` with an `abstract_source` link naming its source and license. The
`preprints`, `access`, and `catalogs` lists hold separate links to public
preprints, open-access versions, and confirmed database or repository records.
Each link has `label` and `url` fields.
The generated `papers/` directory is reserved for the script. Keep the approved
snapshots as the inputs to this build.

The Talks page reads the optional `data/talks.json` snapshot. It uses stable
talk IDs and an optional `publications` mapping from BibTeX keys to `presented`
or `discussed`. The build generates the links in both directions. It fails on
unknown publication keys so a talk cannot silently link to a missing record.
Talks are listed by year, newest first, with their event, place, date, and
category.

The Curriculum page reads the optional `data/cv.json` snapshot: a list of
sections, each with dated entries.

From a standalone clone of this repository:

```sh
make build
make check
```

`_site/` and Quarto caches are generated and ignored. Generated HTML is not
committed. The check walks the complete output, rejects symlinks and common
private/source files, and scans textual artifacts for local absolute paths.

## GitHub Pages deployment

`.github/workflows/publish.yml` uses the same `make build` and `make check`
commands on hosted Linux. Pull requests may validate the build, but artifact
upload and deployment are conditional on `refs/heads/main`; a manual run from
another branch cannot deploy. The deploy job alone receives `pages: write` and
`id-token: write` permissions.

GitHub Pages uses GitHub Actions as its publishing source. Approved updates
pushed to `main` trigger a build and deployment to <https://maggesi.github.io/>.

## Licensing

The [BSD 3-Clause License](LICENSE-BSD-3-Clause) applies to the original code
and configuration in `Makefile`, `_quarto.yml`, `theme.scss`, `styles.css`,
`scripts/check_site.py`, `scripts/clean.py`, and `.github/workflows/publish.yml`.

Website text, photographs, CVs, publications, data, and third-party materials
are governed by their applicable rights and any notices accompanying them. There
is no general reuse license for those materials. Earlier versions retain any
permissions already granted under CC0 1.0.
