# Changelog

All notable changes to this project are documented in this file. The format is based on
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

The library has no version file; versions are the git tags `vMAJOR.MINOR.PATCH` (see
[docs/RELEASING.md](docs/RELEASING.md)). Each script carries its own `version` header, and the app always reads
`index.json` from the `main` branch, so a release is a labelled snapshot rather than a distribution channel. `0.1.0`
is the first version, assigned retroactively to the initial import.

## [Unreleased]

### Added

- `CONTRIBUTING.md`, `docs/SCRIPT-FORMAT.md` and `docs/INDEX.md`.
- `tools/readme-table.mjs`, which generates the script table in the README from `index.json` and checks it in CI.
- `CHANGELOG.md`, a release workflow (`.github/workflows/release.yml`) and `docs/RELEASING.md`.

### Changed

- The README was rewritten: badges, features, a table of all scripts, usage, format, index, contribution steps and
  repository layout. The old script example, which called `crossover` with an index argument, was replaced by one that
  matches the engine.

## [0.1.0]

### Added

- 24 free scripts under `scripts/`: 10 indicators and 14 strategies in the categories trend, mean-reversion,
  momentum, breakout, volatility, volume, oscillators, overlays, scalping and swing.
- `tools/build-index.mjs`, which validates every script header and generates `index.json` (id, metadata, path,
  SHA-256, size and parameters), with a `--check` mode.
- CI workflow that runs `node tools/build-index.mjs --check` on every push and pull request.
- Apache-2.0 license and a README with contribution steps.

[Unreleased]: https://github.com/openwick-io/openwick-library/compare/v0.1.0...HEAD
[0.1.0]: https://github.com/openwick-io/openwick-library/commits/v0.1.0
