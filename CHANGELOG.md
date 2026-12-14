# Changelog

All notable changes to this tap are documented here.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

Note: this version tracks the **tap**, not OpSentry itself. The OpSentry version a
given formula installs is recorded in each entry below and lives in
[`Formula/opsentry.rb`](Formula/opsentry.rb).

## [Unreleased]

## [0.3.1] - 2026-12-14

### Changed

- Formula points at opsentry v1.9.1 (escape-built filenames blocked, block-log audit reports incomplete lines and a missing log).

## [0.3.0] - 2026-12-14

### Changed

- Formula points at opsentry v1.9.0 (block-log PII masking and escape-sequence hardening).
- End-to-end bump tests target a far-future tag, so they keep passing once the formula reaches a release.

### Fixed
- `opsentry update` works for Homebrew installs. It ran the repository's `update.sh`, which does `git pull` and
  fails because the Cellar's `libexec` is not a git checkout. It now runs `brew upgrade opsentry` and then
  `opsentry install`; the help text and README say so, and the formula test checks it.
- The formula's header comments describe what it installs (the public opsentry repository), not a vague
  "community repo". (The tap had no `ai-guardrails` reference left; that stale name was in opsentry's own scripts
  and is fixed there.)
- CHANGELOG compare links include 0.2.3 and 0.2.4.

### Added
- `SECURITY.md`, `.claude/harness.json`; `.loop/` is ignored. CI runs with a read-only `permissions` block.

## [0.2.4] - 2026-11-17

### Added
- `LICENSE`: the tap is Apache-2.0, the same licence and text as OpSentry itself; until now
  it carried none.
- `.github/CODEOWNERS` naming the maintainer as owner of every path.

## [0.2.3] - 2026-10-01

### Fixed
- Bumped the formula to OpSentry `v1.8.9` with a recomputed `sha256`, so `brew install opsentry` serves the current release.
  Opened automatically by the `bump-formula` workflow.

## [0.2.2] - 2026-09-30

### Changed
- CONTRIBUTING describes the tap as it works: what `bump_formula.py` does and does not
  do, that every packaged upstream release is a patch, how to test through the tap,
  and the fast-forward release flow. `## [Unreleased]` is back at the top and every
  release has its compare link.

## [0.2.1] - 2026-09-17

### Fixed
- Bumped the formula to OpSentry `v1.8.7` with a recomputed `sha256`, so `brew install opsentry` serves the current release.
  Opened automatically by the `bump-formula` workflow.

## [0.2.0] - 2026-08-03

### Added
- **Automated formula bumps.** A scheduled `bump-formula` workflow compares the
  newest OpSentry tag against the version the formula pins and, when they
  differ, recomputes the tarball `sha256` and opens a pull request. Releasing
  OpSentry does not touch this repository, so the formula was bumped by hand and
  twice went stale — once by three releases, and once within the hour of being
  corrected. It opens a PR rather than pushing, because merging one changes what
  every `brew install opsentry` downloads.
- **CI.** This tap had none. Every pull request now checks that the formula
  parses as Ruby, that the bump script's tests pass, that lint is clean, and
  that the pinned `sha256` matches the tarball the pinned `url` actually serves
  — the last being the failure that breaks installation for every user at once.
- `scripts/bump_formula.py`, the formula/version/changelog edits as pure,
  tested functions rather than `sed` buried in a workflow file.

### Fixed
- `README.md` documented `opsentry init` and `opsentry status`. Neither
  subcommand exists — the wrapper dispatches `install`, `verify`, `update`,
  `patrol` and `test` — so both were replaced with the real command list.

## [0.1.3] - 2026-08-03

### Fixed
- Bumped to OpSentry `v1.8.4`. The formula went stale again within the hour of
  being fixed, because releasing the source repository does not touch this tap —
  which is precisely the gap 0.1.2 described. Until the bump is automated in the
  OpSentry release flow, every release needs a matching PR here.

## [0.1.2] - 2026-08-03

### Fixed
- **Formula pinned to a two-release-old tarball.** `url` fetched
  `v1.8.0` while the source repository had shipped v1.8.1, v1.8.2 and v1.8.3, so
  `brew install opsentry` served older guardrails than `git clone` did. Nothing
  updates this formula when OpSentry releases; that is now tracked as a gap in
  the release process rather than left to be noticed by a user.
- Bumped to `v1.8.3` with a recomputed `sha256`
  (`c196f6cd...`, verified against the tarball GitHub serves).

## [0.1.1] - 2026-08-01
### Added
- `CHANGELOG.md` and `CONTRIBUTING.md` establishing the Git Flow, semantic versioning,
  changelog, and documentation policy for this tap.

### Changed
- `README.md` gains Versioning and Contributing sections.

## [0.1.0] - 2026-06-11
### Added
- `VERSION` file, establishing semantic versioning for the tap itself independently of
  the OpSentry release it packages.

### Fixed
- **`Formula/opsentry.rb`:** rewritten for the community repo layout. The formula now
  installs the full repo tree into `libexec` and ships a thin `bin/opsentry` wrapper
  that dispatches to `install`, `verify`, `update`, `patrol`, and `test`.
- **`Formula/opsentry.rb`:** refreshed the PyYAML, Jinja2, and MarkupSafe resources to
  current stable versions.

## [0.0.2] - 2026-04-11
### Changed
- Formula bumped to package OpSentry 1.8.0.

## [0.0.1] - 2026-04-09
### Added
- Initial Homebrew formula packaging OpSentry 1.7.0.

[Unreleased]: https://github.com/opsight-intelligence/homebrew-opsentry/compare/v0.2.4...HEAD
[0.2.4]: https://github.com/opsight-intelligence/homebrew-opsentry/compare/v0.2.3...v0.2.4
[0.2.3]: https://github.com/opsight-intelligence/homebrew-opsentry/compare/v0.2.2...v0.2.3
[0.2.2]: https://github.com/opsight-intelligence/homebrew-opsentry/compare/v0.2.1...v0.2.2
[0.2.1]: https://github.com/opsight-intelligence/homebrew-opsentry/compare/v0.2.0...v0.2.1
[0.2.0]: https://github.com/opsight-intelligence/homebrew-opsentry/compare/v0.1.3...v0.2.0
[0.1.3]: https://github.com/opsight-intelligence/homebrew-opsentry/compare/v0.1.2...v0.1.3
[0.1.2]: https://github.com/opsight-intelligence/homebrew-opsentry/compare/v0.1.1...v0.1.2
[0.1.1]: https://github.com/opsight-intelligence/homebrew-opsentry/compare/v0.1.0...v0.1.1
[0.1.0]: https://github.com/opsight-intelligence/homebrew-opsentry/releases/tag/v0.1.0
