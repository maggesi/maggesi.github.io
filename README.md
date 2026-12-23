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
private export tool. `data/publications.bib` is currently an empty, identified
snapshot placeholder. Exported changes must be reviewed with Git before they
are committed; export never means publication approval.

## Clean-clone build

From a standalone clone of this repository:

```sh
make build
make check
```

`_site/` and Quarto caches are generated and ignored. Generated HTML is not
committed. The check walks the complete output, rejects symlinks and common
private/source files, and scans textual artifacts for local absolute paths.

## Prepared GitHub Pages deployment

`.github/workflows/publish.yml` uses the same `make build` and `make check`
commands on hosted Linux. Pull requests may validate the build, but artifact
upload and deployment are conditional on `refs/heads/main`; a manual run from
another branch cannot deploy. The deploy job alone receives `pages: write` and
`id-token: write` permissions.

The existing remote default branch was `master` when this prototype was
prepared. Therefore the workflow cannot deploy until the owner explicitly
approves a transition to stable `main`, pushes the reviewed changes, and selects
GitHub Actions as the Pages source. No remote setting or deployment is changed
by this repository tree.

## Licensing status

Earlier history contains a CC0 1.0 license. This prototype does not apply a new
blanket license. Removing the license from the current tree does not revoke
rights already granted for earlier versions. Prospective treatment of website
text, code, images, and third-party material requires an explicit owner decision
before content migration.
