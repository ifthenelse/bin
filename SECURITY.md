# Security Policy

## Supported versions

Only the latest commit on `main` is supported. Scripts are versioned individually
(SemVer, see `VERSION` in each script) and fixes land on `main`.

## Reporting a vulnerability

Please do not open a public issue. Use GitHub's private vulnerability reporting:
**Security → Report a vulnerability** on this repository.

Include the script name and version (`<script> --version`), what you observed, and steps
to reproduce. You can expect an acknowledgement within a few days; this is a personal
project, so fixes are best-effort.

## Scope

These are personal command-line scripts. Hosts, users and other private settings are kept
out of the repository (git-ignored files or `~/.config`); if you spot a secret or personal
data committed here, please report it the same way.
