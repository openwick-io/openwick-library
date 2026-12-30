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
`license` header must name an OSI-approved license. Apache-2.0 is recommended.

By opening a pull request you agree that:

- you wrote the contribution yourself, or have the right to submit it,
- a script is licensed under the license in its header, and everything else under the
  [GNU AGPL, version 3 only](LICENSE),
- Elias Gottsbacher, the owner of Openwick, may also use it and license it to others under different terms, including
  commercial ones. This right is worldwide, free of charge, permanent and covers copyright and your patents that the
  contribution uses.

You keep the copyright to your work.


See [docs/INDEX.md](docs/INDEX.md) for how the index works.
