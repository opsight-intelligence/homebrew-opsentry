# Security Policy

## Reporting a vulnerability

Do not open a public issue for a security problem. Email **utku@opsightintel.com**
with a description, steps to reproduce and the impact. We acknowledge reports
within 48 hours and aim to fix critical issues within 14 days.

Problems in the guardrails themselves (hooks, rules, install scripts) belong to
[opsentry](https://github.com/opsight-intelligence/opsentry/blob/main/SECURITY.md);
this policy covers the tap: `Formula/opsentry.rb`, the `opsentry` wrapper it
generates, and the `bump-formula` workflow.

## Supported versions

Only the newest formula on the default branch is supported. Run
`brew update && brew upgrade opsentry` to get it.

## What protects the formula

- The formula pins the release tarball by URL and `sha256`; CI checks that the
  two match before a change can merge.
- `bump-formula` opens a pull request for each OpSentry release instead of
  pushing, so a person reviews every change to what `brew install` downloads.
