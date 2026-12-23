# Public website instructions

This repository is public. Assume every file, branch, commit, workflow log, and
generated Pages artifact is visible to anyone. Include no private data,
credentials, sensitive metadata, internal notes, or machine-specific paths.

This is a standalone Quarto website. It must build without the private sibling
repository. Use `make preview`, `make build`, `make check`, and `make clean`;
keep portable logic in the Makefile or `scripts/`, not in the Pages workflow.

Files under `data/` that originate in the private repository are reviewed public
snapshots, not authoritative sources. Do not edit them as a competing source of
truth. Cross-repository exports are owner-reviewed preparation only and do not
authorize commits, pushes, or publication.

When adding material raises a meaningful rights question, remind the owner
before it goes into the public tree. For example, check permission to publish
third-party or coauthored work, photos, and publisher PDFs. Record the source
and any applicable license, attribution, or version restrictions. The BSD
3-Clause License covers only the files listed in `LICENSE-BSD-3-Clause`.

Inspect the final `_site/` artifact for unintended resources. Preserve Git
history and unrelated work. Do not push, publish, change repository or Pages
settings, modify a stable branch, or make licensing decisions without explicit
owner authorization. Do not assume legacy public material is cleared for reuse.
