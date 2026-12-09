# bluefin-payconex-cli

boru-driven command-line client **and** interactive REPL for the BluefinPayconex
SDK. Each command line is parsed as a single [boru](https://github.com/boru-lang/boru)
expression and evaluated against the live API; run it with no arguments to drop
into a REPL. Built on `github.com/boru-lang/boru/eng/go` and
the sibling Go SDK at `../go`.

## Examples

```sh
# 1. Build a native binary (-> dist/<os>-<arch>/bluefin-payconex-cli)
make build

# 2. See usage (words, entities, env vars)
./bluefin-payconex-cli --help

# 3. Provide credentials once, via the environment
export BLUEFIN_PAYCONEX_APIKEY=apikey_xxx
export BLUEFIN_PAYCONEX_SECRET=secret_xxx

# 4. Each command line is ONE boru expression, run against the API:
./bluefin-payconex-cli list '{account_id:"example",schedule_id:"example"}' account_updater_schedule_with_result

# 5. Override the API base URL for a single call
BLUEFIN_PAYCONEX_BASE=https://api.example.com ./bluefin-payconex-cli --help

# 6. No arguments -> interactive REPL
./bluefin-payconex-cli
bluefin-payconex> /help
bluefin-payconex> /quit
```

> The rest of this guide follows the [Diátaxis](https://diataxis.fr) framework:
> a hands-on **Tutorial**, task-focused **How-to guides**, a factual
> **Reference**, and background **Explanation**.

## Tutorial: your first query in under a minute

1. **Build the binary.** From this `go-cli/` directory:

   ```sh
   make build          # -> dist/<os>-<arch>/bluefin-payconex-cli
   ```

2. **Set your API key and secret** (read from the environment):

   ```sh
   export BLUEFIN_PAYCONEX_APIKEY=apikey_xxx
   export BLUEFIN_PAYCONEX_SECRET=secret_xxx
   ```

3. **Run a query.** Evaluate an boru expression against the API (or run with no
   arguments to open the REPL):

   ```sh
   ./dist/*/bluefin-payconex-cli --help
   ```

4. **Go interactive.** Run the binary with no arguments to open the REPL, then
   type `/help` for the word and entity lists and `/quit` to leave.

That is the whole loop: *build → set key → evaluate boru expressions*.

## How-to guides

### Authenticate and choose an environment

Configuration is read from the environment — nothing is written to disk:

```sh
export BLUEFIN_PAYCONEX_APIKEY=apikey_xxx             # API key
export BLUEFIN_PAYCONEX_SECRET=secret_xxx             # API secret
export BLUEFIN_PAYCONEX_BASE=https://api.example.com  # optional: override the API base URL
./bluefin-payconex-cli --help
```

Each is injectable by a secrets vault, so the key never has to be typed inline.

### Explore interactively with the REPL

Run with no arguments to open a REPL (prompt `bluefin-payconex>`). Each line is
evaluated as its own boru expression:

```text
$ ./bluefin-payconex-cli
bluefin-payconex> /help
bluefin-payconex> /quit
```

### Cross-compile release binaries

```sh
make build       # native binary for this machine
make build-all   # linux/darwin/windows x amd64/arm64, under dist/<os>-<arch>/
```

### Discover the available entities

`/help` in the REPL lists the entities a word runs on, as [Entities](#entities)
below does — this SDK exposes 19 entities.

### Install with go install

Once this module's release tag is on its repository, Go builds and installs the
binary without a clone:

```sh
go install github.com/voxgig-sdk/bluefin-payconex-sdk/go-cli@latest   # -> $(go env GOPATH)/bin/go-cli
```

The binary takes the module's last path element as its name, `go-cli`.

## Reference

### Words

The CLI registers these boru words, each bound to the SDK:

| Word     | Signatures                                    | Returns                        |
|----------|-----------------------------------------------|--------------------------------|
| `list`   | `list <entity>` · `list <query> <entity>`     | First page of records          |
| `load`   | `load <entity>` · `load <query> <entity>`     | A single record                |
| `update` | `update <query> <entity>`                     | Update a record, return it     |

- `<entity>` is a bareword, auto-quoted as an boru atom (e.g. `account`).
- `<query>` is either a **Map** naming the record, or a **Scalar**, which is
  always wrapped as `{id:<value>}`.

### Environment variables

| Variable | Purpose |
|----------|---------|
| `BLUEFIN_PAYCONEX_APIKEY` | API key sent with every request. |
| `BLUEFIN_PAYCONEX_SECRET` | Secret sent with the API key, as HTTP Basic credentials. |
| `BLUEFIN_PAYCONEX_BASE` | Optional override of the API base URL. |

Unset variables fall back to the SDK's built-in defaults.

With `BLUEFIN_PAYCONEX_APIKEY` or `BLUEFIN_PAYCONEX_SECRET` unset, the client is
refused before any request is sent, and the CLI prints `BLUEFIN_PAYCONEX_APIKEY and BLUEFIN_PAYCONEX_SECRET are not set`, or names only the one that is unset, on its own line after the SDK's error. The SDK's own message is unchanged.

### CLI flags

- `--help` / `-h` — print usage (words, entities, env vars) and exit.

### REPL commands

Meta-commands use the `/` prefix (everything else on a line is evaluated as boru):

- `/quit` / `/q` / `/exit` — exit the REPL
- `/help` / `/h` / `/?`     — show the word list, entity list and meta commands

### Exit codes

| Code | Meaning |
|------|---------|
| `0` | Success (also the normal REPL exit). |
| `1` | Parse error, word-registration error, or an API/evaluation error. |

### Build targets

| Target | Result |
|--------|--------|
| `make build` | Native binary at `dist/<os>-<arch>/bluefin-payconex-cli`. |
| `make build-all` | linux/darwin/windows x amd64/arm64, each under its own `dist/<os>-<arch>/`. |
| `make clean` | Remove `dist/` and any stray binaries. |

### Entities

The entities a word runs on, each with its words:

| Entity | Words |
|--------|-------|
| `account_updater_schedule_with_result` | `list` |
| `account_updater_update` | `list` |
| `api_key` | `list`, `load`, `update` |
| `api_key_scope` | `list` |
| `apple_pay_merchant_detail` | `load` |
| `dynamic_descriptor` | `list`, `load`, `update` |
| `iframe` | `list`, `load`, `update` |
| `iframe_instance` | `load` |
| `subscription` | `load`, `update` |
| `transaction_detail` | `load`, `update` |
| `webhook` | `list`, `load`, `update` |

The SDK's other entities, `account`, `account_updater_subscription_with_result`, `apple_pay_session`, `n3_d`, `record`, `three_d_secure_browser_authenticate`, `three_d_secure_browser_init` and `transaction_meta`, have no list, load or update.

## Explanation

### Why boru?

The whole command line is one [boru](https://github.com/boru-lang/boru) expression,
not a fixed `verb --flag` grammar. That means the same binary works one-shot
(`./bluefin-payconex-cli <expr>`) and interactively (the REPL), and expressions compose the
same way in both. `list` / `load` / `update` are ordinary boru *words* bound to
the SDK — adding SDK operations is adding words, not re-parsing flags.

### How it is wired

`main.go` builds the SDK client (configured from the environment), creates an
boru registry, and `words.go` registers `list` / `load` / `update` as native
words that dispatch on the entity atom and call the sibling Go SDK at `../go`.
Results are unwrapped from their `Entity` wrappers to plain data before being
printed.

### How the SDK is resolved

`go.mod` requires `github.com/voxgig-sdk/bluefin-payconex-sdk/go` at `v0.1.1`, the SDK's own release
tag, with no `replace`, so `go install` and the Go module proxy can resolve it.
`make build` first writes a `go.work`, which git ignores, that replaces the SDK
with the sibling Go SDK at `../go`, so a local build reads the SDK
checkout instead of the release. The release tag of this module is cut
only once the SDK's own `v0.1.1` tag is on the repository.

### Output format

Each result value is printed as its boru string form (a JSON-like rendering of
the record or list of records). One-shot mode prints to stdout; errors go to
stderr with a non-zero exit code.

## Generated by

sdkgen `go-cli` target. See the target source under `.sdk/src/cmp/go-cli/` in
this repo, or upstream at
`github.com/voxgig/sdkgen/project/.sdk/src/cmp/go-cli/`.
