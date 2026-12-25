# linkwarden-obsidian-sync

[![CI](https://github.com/alrayyes/linkwarden-obsidian-sync/actions/workflows/ci.yml/badge.svg)](https://github.com/alrayyes/linkwarden-obsidian-sync/actions/workflows/ci.yml)
[![Codecov](https://codecov.io/gh/alrayyes/linkwarden-obsidian-sync/graph/badge.svg)](https://codecov.io/gh/alrayyes/linkwarden-obsidian-sync)
[![release](https://img.shields.io/github/v/release/alrayyes/linkwarden-obsidian-sync)](https://github.com/alrayyes/linkwarden-obsidian-sync/releases)
[![Go Reference](https://pkg.go.dev/badge/github.com/alrayyes/linkwarden-obsidian-sync.svg)](https://pkg.go.dev/github.com/alrayyes/linkwarden-obsidian-sync)
[![license](https://img.shields.io/github/license/alrayyes/linkwarden-obsidian-sync)](LICENSE)

Keeps a directory of Obsidian notes in sync with your saved
[Linkwarden](https://linkwarden.app) links: one note per link, added,
updated or removed to match Linkwarden's current state exactly. No LLM in
the loop — everything here is a deterministic API call and a file write,
meant to run unattended on a schedule (a `systemd --user` timer). It
doesn't touch git; reviewing and committing whatever changed is your own
workflow from here.

## Quick start

```shell
go install github.com/alrayyes/linkwarden-obsidian-sync/cmd/linkwarden-obsidian-sync@latest
linkwarden-obsidian-sync init   # writes a config template and tells you where
# edit it: set linkwarden_url and linkwarden_token
linkwarden-obsidian-sync
```

See **[docs/INSTALL.md](docs/INSTALL.md)** for every other way to get the
binary: a prebuilt release archive, `.deb`, `.rpm`, the AUR, or Docker.

See **[docs/USAGE.md](docs/USAGE.md)** for exactly what gets added,
updated, and removed on a run (with examples), the full configuration
reference, and the state file's shape.

## Testing

```shell
go build ./... && go vet ./... && go test ./... -race -cover
go run golang.org/x/vuln/cmd/govulncheck@v1.8.0 ./...
```

See [CONTRIBUTING.md](CONTRIBUTING.md) for testing against a real
Linkwarden instance via `compose.yaml`.

## Reports

Every push to `main` publishes the latest results:

- Test results, as JUnit XML: [unit.xml](https://apis.ryankes.eu/linkwarden-obsidian-sync/reports/tests/unit.xml)
- HTML view of the coverage, built by `ReportGenerator` (a summary and a sortable
  table): [coverage](https://apis.ryankes.eu/linkwarden-obsidian-sync/reports/coverage/)
- Cobertura XML: [coverage.xml](https://apis.ryankes.eu/linkwarden-obsidian-sync/reports/coverage/coverage.xml)

The [index](https://apis.ryankes.eu/linkwarden-obsidian-sync/reports/) lists
them with the commit and date.

## Go patch releases

A daily job opens a pull request when a Go patch release ships, moving
`go.mod` and the Go image pins. A new minor is moved by hand. The job needs the
`RELEASE_TOKEN` secret.
