# Contributing

- `cmd/linkwarden-obsidian-sync/main.go` — the composition root: the cobra
  command tree (`init`, and the root command's sync) and the top-level sync
  loop.
- `internal/config` — loading and validating the TOML config file, its
  environment-variable overrides, and writing `init`'s template.
- `internal/linkwarden` — the Linkwarden API client and pagination logic.
- `internal/note` — turning a link into a markdown note, writing it, and
  removing it.
- `internal/state` — the on-disk marker of every currently known link and
  its note's filename.
- `internal/reconcile` — the add/update/remove diff between what
  Linkwarden has now and what the vault had last run.
- `packaging/aur` — the AUR `PKGBUILD`, built and pushed by hand
  (`makepkg -si` to verify, then `git push` to the AUR git repo) rather
  than from CI, since publishing there needs an AUR account's own SSH key.

## Running tests

```shell
go build ./... && go vet ./... && gofmt -l . && go mod tidy -diff && go test ./... -race -cover
```

`gofmt -l .` should print nothing; a non-empty result means a file isn't
formatted. `go mod tidy -diff` should print nothing too; a non-empty result
means `go.mod`/`go.sum` have drifted from what `go mod tidy` would produce.

Lint with golangci-lint, configured in `.golangci.yml`:

```shell
./scripts/hook-tool.sh golangci-lint golangci-lint run ./...
```

CI runs the same checks and separately lints and builds the `Dockerfile`:

```shell
./scripts/hook-tool.sh hadolint hadolint - < Dockerfile
CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -o linkwarden-obsidian-sync ./cmd/linkwarden-obsidian-sync
docker build -t linkwarden-obsidian-sync:local .
```

hadolint reads the Dockerfile as text; the actual `docker build` is what
proves it still works, which hadolint alone never checks.

The `pre-commit` hook checks only what you staged (formatting, hadolint,
markdown and prose style). The whole-tree checks, including the `go build`,
`docker build` and `goreleaser check` above, run at `pre-push` and in CI.

CI also audits dependencies with `govulncheck` and `bun audit`. Those jobs fail
a pull request only for advisories it adds over its base. What is already on
`main` is tracked by `advisory-scan.yml`, which keeps one open `Dependency
advisories` issue and closes it when the audits are clean. Nothing is ignored.

## Getting set up

- **Go**, version matching the `go` directive in `go.mod`.
- **[bun](https://bun.sh)**, for the tooling that isn't Go — commitlint,
  [Biome](https://biome.io) and
  [markdownlint-cli2](https://github.com/DavidAnson/markdownlint-cli2), and
  the [lefthook](https://lefthook.dev) that runs the git hooks. There's a
  `package.json`, but nothing here is JavaScript; it exists only so those
  tools resolve and stay pinned.
- **[Docker](https://docker.com)**, which the hooks and CI use, through
  `scripts/hook-tool.sh`, to run `gofmt`, `golangci-lint`, `go test`, hadolint
  and `goreleaser check` from the images `.github/golang`,
  `.github/golangci-lint`, `.github/hadolint` and `.github/goreleaser` pin,
  rather than whatever the host toolchain happens to have, and to build the
  `Dockerfile` itself.
- **[Vale](https://vale.sh)** needs nothing installed: `scripts/vale.sh` runs
  it under docker from a
  [container image](https://github.com/alrayyes/vale) that carries both style
  packages. `.github/vale/Dockerfile` is the one place the image is pinned, and
  Dependabot bumps it there.

One command installs the tooling and the git hooks:

```shell
bun install
```

An uninstalled hook silently does nothing, which is worse than not having
one, so the `prepare` script runs `lefthook install` for you. You find out
at the pipeline otherwise, not at the commit.

### Prose and docs linting

README.md, CONTRIBUTING.md, SECURITY.md, docs/USAGE.md and docs/INSTALL.md
are linted the same way the code is, across four tiers: Biome (layout),
markdownlint-cli2 (structure), Vale (style — a warning, never a hook
failure) and ltex-cli-plus (grammar and spelling — a real failure, exit
code 3). `scripts/lint-prose.sh` and `scripts/lint-mechanics.sh` are what
the hooks and CI both actually run, so there's one place to look, not two
that can drift.

The first `pre-push` (or `bun run lint:mechanics`) pulls the grammar checker
image that `.github/ltex/Dockerfile` pins, once per machine. A run over this
repo's docs takes about ten seconds after that.

The pre-push hook checks only the Markdown in your push, and every document when
`.ltex.json` or `scripts/lint-mechanics.sh` changed. CI, and
`bun run lint:mechanics` by hand, check every document.
`scripts/test-lint-mechanics.sh` tests that behaviour with a fake
`ltex-cli-plus`.

This repo's own jargon — product names, tool names, words spell-checkers
don't know — lives in two places, and a new term usually needs both:
`styles/config/vocabularies/House/accept.txt` for Vale,
`.ltex.json`'s `ltex.dictionary.en-GB` for LTeX. Each tool keeps its own
dictionary and neither reads the other's, so a term missing from one still
fails the tier that doesn't know it.

## Testing against a real Linkwarden instance

`internal/linkwarden`'s tests run against a fake, built on Go's `httptest`
package, modelling Linkwarden's actual `/api/v1/search` contract — but a
fake can drift from
the real thing (it happened once already: the response shape and cursor
pagination scheme were both wrong until a real instance caught it). To
check the fake — or a suspected API-shape bug — against reality:

```shell
docker compose up -d
```

brings up Postgres and Linkwarden (`compose.yaml`; deliberately no
Meilisearch — see the file's own comment for why). Once
`curl -s http://localhost:3000/api/v1/auth/csrf` returns `200`, register a
user, log in through NextAuth's credentials flow, and mint an access
token:

```shell
curl -s -X POST http://localhost:3000/api/v1/users \
  -H "Content-Type: application/json" \
  -d '{"name":"Test User","username":"testuser","password":"testpassword123","email":""}'

COOKIES=$(mktemp)
CSRF=$(curl -s -c "$COOKIES" http://localhost:3000/api/v1/auth/csrf | jq -r .csrfToken)
curl -s -b "$COOKIES" -c "$COOKIES" -X POST http://localhost:3000/api/v1/auth/callback/credentials \
  -H "Content-Type: application/x-www-form-urlencoded" \
  --data-urlencode "username=testuser" \
  --data-urlencode "password=testpassword123" \
  --data-urlencode "csrfToken=$CSRF" \
  --data-urlencode "json=true"

TOKEN=$(curl -s -b "$COOKIES" -X POST http://localhost:3000/api/v1/tokens \
  -H "Content-Type: application/json" \
  -d '{"name":"sync-test","expires":4}' | jq -r .response.secretKey)
```

(`expires: 4` is Linkwarden's `TokenExpiry.never` — see
`packages/types/global.ts` upstream; the API takes that enum, not a day
count.) Save a link or two through the UI at <http://localhost:3000>, then
point the binary at it:

```shell
LINKWARDEN_URL=http://localhost:3000 LINKWARDEN_TOKEN="$TOKEN" \
VAULT_PATH=/tmp/test-vault \
go run ./cmd/linkwarden-obsidian-sync
```

Rename or delete a link through the UI and run it again to exercise the
update/rename/delete paths, not just add — that's most of what
`internal/reconcile` actually does.

`docker compose down -v` tears it down. This isn't wired into CI — minting
a token needs the full login flow above, not a single request a workflow
step could make on its own — so it's a manual check, reached for when a
fake's fidelity to the real API is actually in question.

## Adding a change

Small, atomic commits — one logical change each, building and passing tests
on its own. [Conventional Commits](https://www.conventionalcommits.org/) for
the message: `type(scope): description`, types `feat`/`fix`/`docs`/`style`/
`refactor`/`perf`/`test`/`build`/`ci`/`chore`/`revert`. Subject under 50
characters, lowercase, no trailing full stop. commitlint enforces the shape
at `commit-msg` and again in CI; the length and case rules are tighter than
what it checks, so hold to them anyway.

Work lands through a pull request against `main`. The pull request **title**
has to be a valid Conventional Commit too — `pr-title.yml` checks it.
commitlint only ever reads commit objects, and this repo merges via squash,
which defaults the squash commit's message to the pull request title — so
the title check is the only thing standing between a badly titled pull
request and a bad message on `main`.

## Dead code

[`deadcode`](https://pkg.go.dev/golang.org/x/tools/cmd/deadcode) reports
functions no `main` can reach, including exported ones. Tests don't count as
callers. It's pinned as a tool in `go.mod` and is report-only: CI runs
`scripts/deadcode-report`, which prints what's new and passes either way. It
runs once for each of `linux` and `darwin`, and reports a function only if it's
dead in all of them.

```sh
scripts/deadcode-report        # what's new, report-only
scripts/test-deadcode-report   # the report's own cases
```

`.deadcode-allow` lists the findings to keep quiet about, one `<package>
<function>` per line. Rewrite it with `scripts/deadcode-report --list`,
redirected into the file.
