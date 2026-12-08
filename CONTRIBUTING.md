# Contributing

Contributions of new indicators and strategies, and fixes to existing ones, are welcome.

1. Fork the repository and add `scripts/indicators/<name>.star` or `scripts/strategies/<name>.star`
   (lowercase-kebab-case; the file name is the script id). Follow [docs/SCRIPT-FORMAT.md](docs/SCRIPT-FORMAT.md).
2. Bump `version` in the header when you change an existing script.
3. Run `node tools/build-index.mjs` and commit the regenerated `index.json` together with your script, then run
   `node tools/readme-table.mjs` and commit the updated README table.
4. Open a pull request. CI runs `node tools/build-index.mjs --check` and `node tools/readme-table.mjs --check`. A
   maintainer reviews every script before it is merged.

A script must do what its description says, with no misleading names or claims and no performance promises. The
`license` header must name an OSI-approved license. By contributing you agree that your contribution is licensed
under the license in its header (Apache-2.0 recommended).

See [docs/INDEX.md](docs/INDEX.md) for how the index works.
