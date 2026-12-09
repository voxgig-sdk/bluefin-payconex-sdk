# bluefin-payconex-mcp

[MCP](https://modelcontextprotocol.io) server exposing the BluefinPayconex SDK as
2 agent tools, `bluefin-payconex_list` and `bluefin-payconex_load`, built on the
[official Go MCP SDK](https://github.com/modelcontextprotocol/go-sdk) and
the sibling Go SDK at `../go`. Runs over **stdio** (default, for spawnable installs)
or **streamable HTTP** (one shared server for several agents).

The server only reads. Create, update and remove become tools too when the
SDK's own model sets `main: kit: target: 'go-mcp': tool: write: true`; they are off by default, as an agent calling
them changes the API's data.

## Examples

```sh
# 1. Build a native binary (-> dist/<os>-<arch>/bluefin-payconex-mcp)
make build

# 2. Provide credentials via the environment
export BLUEFIN_PAYCONEX_APIKEY=apikey_xxx
export BLUEFIN_PAYCONEX_SECRET=secret_xxx

# 3a. Install into Claude Code over stdio (most common)
claude mcp add --scope user bluefin-payconex \
  -- /absolute/path/to/bluefin-payconex-mcp -transport stdio

# 3b. …or run a shared HTTP server instead
./bluefin-payconex-mcp -transport http -addr :8080
```

Tool-call arguments (what an agent sends):

```jsonc
// bluefin-payconex_list: first page of records
{ "entity": "account_updater_schedule_with_result", "query": { "account_id": "example", "schedule_id": "example" } }

// bluefin-payconex_load: one record
{ "entity": "api_key", "query": { "account_id": "example", "id": "example_id" } }
```

> The rest of this guide follows the [Diátaxis](https://diataxis.fr) framework:
> a hands-on **Tutorial**, task-focused **How-to guides**, a factual
> **Reference**, and background **Explanation**.

## Tutorial: install and call a tool

1. **Build** the server from this `go-mcp/` directory:

   ```sh
   make build          # -> dist/<os>-<arch>/bluefin-payconex-mcp
   ```

2. **Set your API key and secret:**

   ```sh
   export BLUEFIN_PAYCONEX_APIKEY=apikey_xxx
   export BLUEFIN_PAYCONEX_SECRET=secret_xxx
   ```

3. **Install it into Claude Code** (stdio transport):

   ```sh
   claude mcp add --scope user bluefin-payconex \
     -- "$PWD"/dist/*/bluefin-payconex-mcp -transport stdio
   ```

4. **Restart Claude Code.** The `bluefin-payconex_list` and `bluefin-payconex_load` tools now appear in new
   sessions. Ask the agent to *"list account_updater_schedule_with_result using bluefin-payconex"*
   and it calls `bluefin-payconex_list` with `{"entity":"account_updater_schedule_with_result","query":{"account_id":"example","schedule_id":"example"}}`.

## How-to guides

### Authenticate and choose an environment

Configuration is read from the environment — nothing is written to disk:

```sh
export BLUEFIN_PAYCONEX_APIKEY=apikey_xxx             # API key
export BLUEFIN_PAYCONEX_SECRET=secret_xxx             # API secret
export BLUEFIN_PAYCONEX_BASE=https://api.example.com  # optional: override the API base URL
```

Set these in the shell that launches the server (or in the `claude mcp add`
environment) so every tool call is authenticated.

### Run as a shared HTTP server

```sh
./bluefin-payconex-mcp -transport http -addr :8080
```

Streamable HTTP lets several agents share one running process; stdio (the
default) spawns a fresh process per client.

### Call the `bluefin-payconex_list` tool

Args: `entity` (required), `query` (optional: filter map; account_updater_schedule_with_result, account_updater_update, api_key, dynamic_descriptor, iframe and webhook need one naming the parent, and for the others omit it for the first page).
Returns the first page of records under `items` as JSON:

```jsonc
{ "entity": "account_updater_schedule_with_result", "query": { "account_id": "example", "schedule_id": "example" } }
```

### Call the `bluefin-payconex_load` tool

Args: `entity` (required), `query` (required: match map naming the record by its identifying fields).
Returns the record as JSON:

```jsonc
{ "entity": "api_key", "query": { "account_id": "example", "id": "example_id" } }
```

### Turn on the write tools

In the SDK's own model (`.sdk/model/sdk.aontu`), then regenerate:

```
main: kit: target: 'go-mcp': tool: write: true
```

### Cross-compile release binaries

```sh
make build       # native binary for this machine
make build-all   # linux/darwin/windows x amd64/arm64, under dist/<os>-<arch>/
```

### Install with go install

Once this module's release tag is on its repository, Go builds and installs the
binary without a clone:

```sh
go install github.com/voxgig-sdk/bluefin-payconex-sdk/go-mcp@latest   # -> $(go env GOPATH)/bin/go-mcp
```

The binary takes the module's last path element as its name, `go-mcp`.

## Reference

### Tools

| Tool | Args | Returns | MCP hints |
|------|------|---------|-----------|
| `bluefin-payconex_list` | `entity`, `query` (optional map) | The first page of records under `items` as JSON | read-only |
| `bluefin-payconex_load` | `entity`, `query` (required map) | The record as JSON | read-only |

A list tool returns an object, `{ "items": [...] }`, as MCP requires a tool's
`structuredContent` to be a JSON object; every other tool returns the record
itself. The same JSON is the result's text content.

On error, a tool returns an MCP error result (`isError: true`) whose text is the
failure message (e.g. unknown entity, or an API error).

### Entities

Each tool takes as its `entity` argument one of the entities that has its
operation, of the 19 the SDK has:

| Tool | Entities |
|------|----------|
| `bluefin-payconex_list` | account_updater_schedule_with_result, account_updater_update, api_key, api_key_scope, dynamic_descriptor, iframe, webhook |
| `bluefin-payconex_load` | api_key, apple_pay_merchant_detail, dynamic_descriptor, iframe, iframe_instance, subscription, transaction_detail, webhook |

JSON schemas are emitted by the SDK from each tool's argument struct's
`json` / `jsonschema` tags — no schema is hand-written. Each tool's
`entity` is an `enum` of the entities in its row, so the server refuses
any other before it runs a call.

### Transports & flags

| Flag | Default | Purpose |
|------|---------|---------|
| `-transport` | `stdio` | `stdio` (spawnable) or `http` (streamable HTTP). |
| `-addr` | `:8080` | Listen address for the `http` transport. |

### Environment variables

| Variable | Purpose |
|----------|---------|
| `BLUEFIN_PAYCONEX_APIKEY` | API key sent with every request. |
| `BLUEFIN_PAYCONEX_SECRET` | Secret sent with the API key, as HTTP Basic credentials. |
| `BLUEFIN_PAYCONEX_BASE` | Optional override of the API base URL. |

With `BLUEFIN_PAYCONEX_APIKEY` or `BLUEFIN_PAYCONEX_SECRET` unset, the client is
refused before any request is sent, and the server logs the SDK's error, then `BLUEFIN_PAYCONEX_APIKEY and BLUEFIN_PAYCONEX_SECRET are not set`, or names only the one that is unset, and exits. The SDK's own message is unchanged.

### Smoke test via HTTP (raw JSON-RPC)

```sh
./bluefin-payconex-mcp -transport http -addr :18080 &

# initialize, grab the session id
curl -sN -X POST http://localhost:18080 \
  -H 'Content-Type: application/json' \
  -H 'Accept: application/json, text/event-stream' \
  -D headers \
  -d '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2025-06-18","capabilities":{},"clientInfo":{"name":"smoke","version":"0"}}}'

SESSION=$(awk '/Mcp-Session-Id/ {print $2}' headers | tr -d '\r')

curl -sN -X POST http://localhost:18080 \
  -H 'Content-Type: application/json' \
  -H 'Accept: application/json, text/event-stream' \
  -H "Mcp-Session-Id: $SESSION" \
  -d '{"jsonrpc":"2.0","id":2,"method":"tools/call","params":{"name":"bluefin-payconex_list","arguments":{"entity":"account_updater_schedule_with_result","query":{"account_id":"example","schedule_id":"example"}}}}'
```

## Explanation

### How tools map to the SDK

`main.go` builds the SDK client (configured from the environment) and registers
one tool per operation the SDK's entities have. Each dispatches on the
`entity` argument to the matching entity in the sibling Go SDK at `../go`,
calls its operation, unwraps the `Entity` wrappers to plain data, and returns
it as pretty-printed JSON, a list under `items`.

### How the SDK is resolved

`go.mod` requires `github.com/voxgig-sdk/bluefin-payconex-sdk/go` at `v0.1.1`, the SDK's own release
tag, with no `replace`, so `go install` and the Go module proxy can resolve it.
`make build` first writes a `go.work`, which git ignores, that replaces the SDK
with the sibling Go SDK at `../go`, so a local build reads the SDK
checkout instead of the release. The release tag of this module is cut
only once the SDK's own `v0.1.1` tag is on the repository.

### Why two transports

**stdio** is the standard for agent hosts that spawn a server per client
(Claude Code's `claude mcp add`). **streamable HTTP** keeps one process running
that many agents can share — handy for a long-lived deployment.

### Schema generation

The input schema is derived from each tool's argument struct's `json` /
`jsonschema` tags at registration time, so the advertised tool schema can
never drift from the code that consumes it. The `entity` enum comes from the
same list the tool is registered for.

## Generated by

sdkgen `go-mcp` target. See the target source under `.sdk/src/cmp/go-mcp/` in
this repo, or upstream at
`github.com/voxgig/sdkgen/project/.sdk/src/cmp/go-mcp/`.
