# Changelog

All notable changes to this project are documented in this file. The format is based on
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

The library has no version file; versions are the git tags `vMAJOR.MINOR.PATCH` (see
[docs/RELEASING.md](docs/RELEASING.md)). Each script carries its own `version` header, and the app always reads
`index.json` from the `main` branch, so a release is a labelled snapshot rather than a distribution channel. `0.1.0`
is the first version, assigned retroactively to the initial import.

## [Unreleased]

### Added

- 14 indicators: ADX and DMI, Aroon, Chaikin Money Flow, Choppiness Index, Commodity Channel Index, Hull Moving Average,
  Ichimoku Cloud, Keltner Channels, Money Flow Index, Parabolic SAR, Previous Day High and Low, Realized Volatility,
  Relative Volume and Williams %R.
- 8 strategies: ADX Trend Filter, Hull MA Turn, Ichimoku Cloud Breakout, Inside Bar Breakout, NR7 Breakout, Opening Range
  Breakout, Time-Series Momentum and Z-Score Reversion.
- `CONTRIBUTING.md`, `docs/SCRIPT-FORMAT.md` and `docs/INDEX.md`.
- `tools/readme-table.mjs`, which generates the script table in the README from `index.json` and checks it in CI.
- `CHANGELOG.md`, a release workflow (`.github/workflows/release.yml`) and `docs/RELEASING.md`.

### Changed

- The README was rewritten: badges, features, a table of all scripts, usage, format, index, contribution steps and
  repository layout. The old script example, which called `crossover` with an index argument, was replaced by one that
  matches the engine.

## [0.1.0]

The first labelled snapshot of the Openwick library: 24 free, open-source scripts (10 indicators and 14 strategies) that
the Openwick app loads straight from GitHub and runs on your own device. Every script is one readable `.star` file with
its own license header, a SHA-256 in `index.json` that the app verifies before it runs a download, and `param()` settings
that become inputs in the app.

### Added

- 24 free scripts under `scripts/`: 10 indicators and 14 strategies in the categories trend, mean-reversion,
  momentum, breakout, volatility, volume, oscillators, overlays, scalping and swing.
- `tools/build-index.mjs`, which validates every script header and generates `index.json` (id, metadata, path,
  SHA-256, size and parameters), with a `--check` mode.
- CI workflow that runs `node tools/build-index.mjs --check` on every push and pull request.
- Apache-2.0 license and a README with contribution steps.

[Unreleased]: https://github.com/openwick-io/openwick-library/compare/v0.1.0...HEAD
[0.1.0]: https://github.com/openwick-io/openwick-library/commits/v0.1.0
