# Releasing

The library has no version file. A release is a git tag `vMAJOR.MINOR.PATCH` (the first is `v0.1.0`) with a GitHub
Release whose notes are the matching section of [CHANGELOG.md](../CHANGELOG.md). The app reads `index.json` from the
`main` branch, so tagging does not change what users get; it marks a snapshot.

Use a minor bump for new scripts, a patch bump for fixes to existing scripts, and a major bump if the `index.json`
format (`"format"`) changes incompatibly.

## Steps

1. Make sure `main` is green and up to date, and run the checks locally:

   ```sh
   node tools/build-index.mjs --check
   node tools/readme-table.mjs --check
   ```

2. In `CHANGELOG.md`, rename `## [Unreleased]` to `## [X.Y.Z]`, add a fresh empty `## [Unreleased]` above it, and
   update the compare links at the bottom of the file. Commit and push to `main`.
3. Tag that commit and push the tag:

   ```sh
   git tag -a vX.Y.Z -m "vX.Y.Z"
   git push origin vX.Y.Z
   ```

4. The `release` workflow (`.github/workflows/release.yml`) re-runs the checks, extracts the `X.Y.Z` section from
   `CHANGELOG.md` and creates the GitHub Release with the repository's `GITHUB_TOKEN`. It fails if the section is
   missing or empty, in which case fix the changelog, delete the tag (`git push --delete origin vX.Y.Z`) and tag again.

The workflow uses no secrets other than the automatic `GITHUB_TOKEN`.
