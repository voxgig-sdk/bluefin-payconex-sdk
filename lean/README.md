# BluefinPayconex Lean SDK



The Lean SDK for the BluefinPayconex API — an entity-oriented client
for Lean 4. The API is surfaced as capitalised Entities with a small, uniform
verb set (`list`, `load`, `create`, `update`, `remove`); every operation is
driven by the embedded config through the dependency-free vendored voxgig
`Value` struct model, and runs in struct's `SIO` monad.

> Other languages, the CLI, and MCP server live alongside this one — see
> the [top-level README](../README.md).


## Install
This package is not yet published to [Reservoir](https://reservoir.lean-lang.org).
Install it from the GitHub release tag (`lean/vX.Y.Z`, see
[Tags](https://github.com/voxgig-sdk/bluefin-payconex-sdk/tags)) or from a source checkout. The runtime is
dependency-free (only the Lean 4 prelude + Std; the HTTP transport shells out
to `curl`), so a plain Lake build is all that is needed:

```bash
cd lean && lake build
```

Run the offline struct-corpus test (no server needed) and the live entity
tests (point them at a server with `SDK_TEST_BASE`):

```bash
lake exe omnismoke
lake exe structcorpus
SDK_TEST_BASE=http://localhost:8901 lake exe runner
```


## Set up with a coding agent

To add this SDK to a project with a coding agent, paste this prompt into
the agent in that project:

```text
Add the PayConex 4 SDK for Lean to this project.
Install it from the release tag at https://github.com/voxgig-sdk/bluefin-payconex-sdk/tags. Its test client is its test-mode constructor, as its README shows.
Write one test that builds the test client, which answers from an
in-memory mock with no network or credentials, calls one entity
operation and checks the result. Entity operations return their result
as a plain value, not an entity instance. Run the test until it passes.
Then show me how to build the live client with my API key.
```


## Tutorial: your first API call

This tutorial walks through creating a client.

Construct a client with `Sdk.newSdk` and call an entity op. Everything runs
in struct's `SIO` monad, so wrap your calls and `.run` them on a fresh `mkCtx`:

```lean
import SdkClient

open VoxgigStruct

def main : IO Unit := do
  let ctx ← mkCtx
  (do
    let sdk ← Sdk.newSdk (← newMap #[("apikey", .str ((← IO.getEnv "BLUEFIN_PAYCONEX_APIKEY").getD "")), ("secret", .str ((← IO.getEnv "BLUEFIN_PAYCONEX_SECRET").getD ""))])
    let result ← Account_updater_schedule_with_result.list sdk (← emptyMap) (← emptyMap)
    IO.println s!"result: {← stringify result}"
  ).run ctx
```


## Error handling

Entity operations throw an `IO.userError` on failure, so wrap them in
`try` / `catch`:

```lean
import SdkClient

open VoxgigStruct

def main : IO Unit := do
  let ctx ← mkCtx
  (do
    let sdk ← Sdk.newSdk (← newMap #[("apikey", .str ((← IO.getEnv "BLUEFIN_PAYCONEX_APIKEY").getD "")), ("secret", .str ((← IO.getEnv "BLUEFIN_PAYCONEX_SECRET").getD ""))])
    try
      let result ← Iframe_instance.load sdk (← newMap #[("account_id", .str "example"), ("id", .str "example_id"), ("payment_iframe_id", .str "example")]) (← emptyMap)
      IO.println s!"result: {← stringify result}"
    catch err =>
      IO.eprintln s!"load failed: {err}"
  ).run ctx
```

With `throw` set to `false` in the control map the operation returns
instead, and the map's `err` holds the error:

```lean
    let ctrl ← newMap #[("throw", .bool false)]
    let _ ← Iframe_instance.load sdk (← newMap #[("account_id", .str "example"), ("id", .str "example_id"), ("payment_iframe_id", .str "example")]) ctrl
    let err ← getprop ctrl (.str "err") .noval
    if !(isNullish err) then
      IO.eprintln s!"load failed: {← stringify err}"
```


## How-to guides

**Handle a missing record.** A `load` that finds nothing yields a
non-map value, so match on it:

```lean
match (← Api_key.load sdk m (← emptyMap)) with
| .map _ => IO.println "found"
| _ => IO.println "not found"
```

**Test without a server.** `Sdk.testSdk0` takes seed data (the shape of the
generated test data) and answers operations from an in-memory store, so entity
behaviour can be exercised offline:

```lean
let seed ← SdkJson.jsonRead (← IO.FS.readFile "../.sdk/test/entity/account/AccountTestData.json")
let sdk ← Sdk.testSdk0 seed
```


## Reference

Every value crossing the SDK boundary — options, request payloads,
responses and results — is a vendored voxgig `Value` (see `VoxgigStruct.lean`):
a JSON-shaped, heap-backed node. Operations run in struct's `SIO` monad
(`ReaderT Ctx IO`), so a single `mkCtx` is threaded through a run:

```lean
let ctx ← mkCtx
(do
  let sdk ← Sdk.newSdk (← emptyMap)
  ...
).run ctx
```

Build values with `newMap` / `newList`, read them with `getprop` / `getpath`,
and render them with `stringify` (debug) or `jsonify` (strict JSON).

### Client options

`Sdk.newSdk` takes its options as a `Value` map:

| Option | Type | Description |
| --- | --- | --- |
| `apikey` | `String` | API key for authentication. |
| `secret` | `String` | API secret for authentication. |
| `base` | `String` | Base URL of the API server. |
| `prefix` | `String` | URL path prefix prepended to all requests. |
| `suffix` | `String` | URL path suffix appended to all requests. |
| `headers` | `Value` | Headers sent with every request. |
| `feature` | `Value` | Feature activation flags. |



## Entities

### Account_updater_schedule_with_result

Operations are in the `Account_updater_schedule_with_result` namespace; each takes the client first
and per-call options last.

| Op | Call |
| --- | --- |
| `list` | `Account_updater_schedule_with_result.list sdk match (← emptyMap)` |

### Account_updater_subscription_with_result

Operations are in the `Account_updater_subscription_with_result` namespace; each takes the client first
and per-call options last.

| Op | Call |
| --- | --- |
| `create` | `Account_updater_subscription_with_result.create sdk data (← emptyMap)` |

### Account_updater_update

Operations are in the `Account_updater_update` namespace; each takes the client first
and per-call options last.

| Op | Call |
| --- | --- |
| `list` | `Account_updater_update.list sdk match (← emptyMap)` |

### Api_key

Operations are in the `Api_key` namespace; each takes the client first
and per-call options last.

| Op | Call |
| --- | --- |
| `list` | `Api_key.list sdk match (← emptyMap)` |
| `load` | `Api_key.load sdk match (← emptyMap)` |
| `create` | `Api_key.create sdk data (← emptyMap)` |
| `update` | `Api_key.update sdk match data (← emptyMap)` |
| `remove` | `Api_key.remove sdk match (← emptyMap)` |

### Api_key_scope

Operations are in the `Api_key_scope` namespace; each takes the client first
and per-call options last.

| Op | Call |
| --- | --- |
| `list` | `Api_key_scope.list sdk match (← emptyMap)` |

### Apple_pay_merchant_detail

Operations are in the `Apple_pay_merchant_detail` namespace; each takes the client first
and per-call options last.

| Op | Call |
| --- | --- |
| `load` | `Apple_pay_merchant_detail.load sdk match (← emptyMap)` |
| `create` | `Apple_pay_merchant_detail.create sdk data (← emptyMap)` |

### Apple_pay_session

Operations are in the `Apple_pay_session` namespace; each takes the client first
and per-call options last.

| Op | Call |
| --- | --- |
| `create` | `Apple_pay_session.create sdk data (← emptyMap)` |

### Dynamic_descriptor

Operations are in the `Dynamic_descriptor` namespace; each takes the client first
and per-call options last.

| Op | Call |
| --- | --- |
| `list` | `Dynamic_descriptor.list sdk match (← emptyMap)` |
| `load` | `Dynamic_descriptor.load sdk match (← emptyMap)` |
| `create` | `Dynamic_descriptor.create sdk data (← emptyMap)` |
| `update` | `Dynamic_descriptor.update sdk match data (← emptyMap)` |
| `remove` | `Dynamic_descriptor.remove sdk match (← emptyMap)` |

### Iframe

Operations are in the `Iframe` namespace; each takes the client first
and per-call options last.

| Op | Call |
| --- | --- |
| `list` | `Iframe.list sdk match (← emptyMap)` |
| `load` | `Iframe.load sdk match (← emptyMap)` |
| `create` | `Iframe.create sdk data (← emptyMap)` |
| `update` | `Iframe.update sdk match data (← emptyMap)` |
| `remove` | `Iframe.remove sdk match (← emptyMap)` |

### Iframe_instance

Operations are in the `Iframe_instance` namespace; each takes the client first
and per-call options last.

| Op | Call |
| --- | --- |
| `load` | `Iframe_instance.load sdk match (← emptyMap)` |
| `create` | `Iframe_instance.create sdk data (← emptyMap)` |

### Record

Operations are in the `Record` namespace; each takes the client first
and per-call options last.

| Op | Call |
| --- | --- |
| `remove` | `Record.remove sdk match (← emptyMap)` |

### Subscription

Operations are in the `Subscription` namespace; each takes the client first
and per-call options last.

| Op | Call |
| --- | --- |
| `load` | `Subscription.load sdk match (← emptyMap)` |
| `update` | `Subscription.update sdk match data (← emptyMap)` |
| `remove` | `Subscription.remove sdk match (← emptyMap)` |

### Three_d_secure_browser_authenticate

Operations are in the `Three_d_secure_browser_authenticate` namespace; each takes the client first
and per-call options last.

| Op | Call |
| --- | --- |
| `create` | `Three_d_secure_browser_authenticate.create sdk data (← emptyMap)` |

### Three_d_secure_browser_init

Operations are in the `Three_d_secure_browser_init` namespace; each takes the client first
and per-call options last.

| Op | Call |
| --- | --- |
| `create` | `Three_d_secure_browser_init.create sdk data (← emptyMap)` |

### Transaction_detail

Operations are in the `Transaction_detail` namespace; each takes the client first
and per-call options last.

| Op | Call |
| --- | --- |
| `load` | `Transaction_detail.load sdk match (← emptyMap)` |
| `update` | `Transaction_detail.update sdk match data (← emptyMap)` |

### Transaction_meta

Operations are in the `Transaction_meta` namespace; each takes the client first
and per-call options last.

| Op | Call |
| --- | --- |
| `create` | `Transaction_meta.create sdk data (← emptyMap)` |

### Webhook

Operations are in the `Webhook` namespace; each takes the client first
and per-call options last.

| Op | Call |
| --- | --- |
| `list` | `Webhook.list sdk match (← emptyMap)` |
| `load` | `Webhook.load sdk match (← emptyMap)` |
| `create` | `Webhook.create sdk data (← emptyMap)` |
| `update` | `Webhook.update sdk match data (← emptyMap)` |
| `remove` | `Webhook.remove sdk match (← emptyMap)` |

## Features

This SDK ships 12 optional features.
Each is **inactive until you switch it on**, so an SDK you have not
configured behaves exactly as if none of them existed, with no measurable overhead.

Activate a feature by name in the `feature` client option:

| Feature | What it does |
|---|---|
| [`audit`](#audit) | Audit trail |
| [`clienttrack`](#clienttrack) | Client tracking |
| [`debug`](#debug) | Debug capture |
| [`idempotency`](#idempotency) | Idempotency |
| [`log`](#log) | Logging |
| [`metrics`](#metrics) | Metrics |
| [`paging`](#paging) | Paging |
| [`ratelimit`](#ratelimit) | Rate limiting |
| [`retry`](#retry) | Retry |
| [`telemetry`](#telemetry) | Telemetry |
| [`test`](#test) | Test transport |
| [`timeout`](#timeout) | Timeout |

> **`ratelimit`, `retry`, `timeout` wrap the transport**, so each one wraps
> whatever is already installed. This SDK composes them in a fixed catalog
> order, not the order you activate them in, and takes `feature` as a map.

### audit

Audit trail.

| Option | Default |
|---|---|
| `active` | `false` |
| `actor` | `'anonymous'` |
| `max` | `1000` |

| Option | Type |
|---|---|
| `now` | function |
| `sink` | function |

Set `feature.audit.active` to enable it, then override any of the options above.

### clienttrack

Client tracking.

| Option | Default |
|---|---|
| `active` | `false` |
| `clientVersion` | `'0.0.1'` |

| Option | Type |
|---|---|
| `clientName` | string |
| `headers` | map |
| `idgen` | function |
| `sessionId` | string |

Set `feature.clienttrack.active` to enable it, then override any of the options above.

### debug

Debug capture.

| Option | Default |
|---|---|
| `active` | `false` |
| `max` | `100` |
| `redact` | `['authorization', 'cookie', 'set-cookie', 'api-key', 'apikey', 'x-api-key', 'idempotency-key']` |
| `trace` | `false` |

| Option | Type |
|---|---|
| `now` | function |
| `onEntry` | function |

Set `feature.debug.active` to enable it, then override any of the options above.

### idempotency

Idempotency.

| Option | Default |
|---|---|
| `active` | `false` |
| `header` | `'Idempotency-Key'` |
| `methods` | `['POST', 'PUT', 'PATCH', 'DELETE']` |
| `ops` | `['create', 'update', 'remove']` |

| Option | Type |
|---|---|
| `keygen` | function |

Set `feature.idempotency.active` to enable it, then override any of the options above.

### log

Logging.

| Option | Default |
|---|---|
| `active` | `false` |

| Option | Type |
|---|---|
| `level` | string |
| `logger` | any |

Set `feature.log.active` to enable it, then override any of the options above.

### metrics

Metrics.

| Option | Default |
|---|---|
| `active` | `false` |

| Option | Type |
|---|---|
| `now` | function |
| `sink` | function |

Set `feature.metrics.active` to enable it, then override any of the options above.

### paging

Paging.

| Option | Default |
|---|---|
| `active` | `false` |
| `afterVar` | `'after'` |
| `cursorParam` | `'cursor'` |
| `firstVar` | `'first'` |
| `limitParam` | `'limit'` |
| `next` | `'auto'` |
| `pageParam` | `'page'` |
| `startPage` | `1` |

| Option | Type |
|---|---|
| `limit` | number |
| `ops` | list |

Set `feature.paging.active` to enable it, then override any of the options above.

### ratelimit

Rate limiting.

| Option | Default |
|---|---|
| `active` | `false` |
| `rate` | `5` |

| Option | Type |
|---|---|
| `burst` | number |
| `now` | function |
| `sleep` | function |

Set `feature.ratelimit.active` to enable it, then override any of the options above.

`ratelimit` wraps the transport, so its position among the other
transport features decides what it sees. A feature activated later wraps one
activated earlier.

### retry

Retry.

| Option | Default |
|---|---|
| `active` | `false` |
| `factor` | `2` |
| `maxDelay` | `2000` |
| `minDelay` | `50` |
| `retries` | `2` |
| `statuses` | `[408, 425, 429, 500, 502, 503, 504]` |

| Option | Type |
|---|---|
| `jitter` | boolean |
| `sleep` | function |

Set `feature.retry.active` to enable it, then override any of the options above.

`retry` wraps the transport, so its position among the other
transport features decides what it sees. A feature activated later wraps one
activated earlier.

### telemetry

Telemetry.

| Option | Default |
|---|---|
| `active` | `false` |

| Option | Type |
|---|---|
| `exporter` | function |
| `headers` | map |
| `idgen` | function |
| `now` | function |

Set `feature.telemetry.active` to enable it, then override any of the options above.

### test

Test transport.

| Option | Default |
|---|---|
| `active` | `false` |

| Option | Type |
|---|---|
| `binary` | map |
| `entity` | map |
| `net` | map |

Set `feature.test.active` to enable it, then override any of the options above.

### timeout

Timeout.

| Option | Default |
|---|---|
| `active` | `false` |
| `ms` | `30000` |

| Option | Type |
|---|---|
| `clearTimer` | function |
| `now` | function |
| `setTimer` | function |

Set `feature.timeout.active` to enable it, then override any of the options above.

`timeout` wraps the transport, so its position among the other
transport features decides what it sees. A feature activated later wraps one
activated earlier.


## Advanced

> The sections above cover everyday use. The material below explains the
> SDK's internals — useful when extending it with custom features, but not
> needed for normal use.

### The operation pipeline

Every entity operation follows a six-stage pipeline. Each stage fires a
feature hook before executing:

```
PrePoint → PreSpec → PreRequest → PreResponse → PreResult → PreDone
```

- **PrePoint**: Resolves which API endpoint to call based on the operation name and entity configuration.
- **PreSpec**: Builds the HTTP spec — URL, method, headers, body — from the resolved point and the caller's parameters.
- **PreRequest**: Sends the HTTP request. Features can intercept here to replace the transport.
- **PreResponse**: Parses the raw HTTP response.
- **PreResult**: Extracts the business data from the parsed response.
- **PreDone**: Final stage before returning to the caller. Entity state (match, data) is updated here.

If any stage errors, the pipeline short-circuits and the error surfaces
to the caller — see [Error handling](#error-handling) for how that looks
in this language.

### Features and hooks

Features are the extension mechanism. A feature implements hooks named
after the pipeline stages, and each hook receives the context.

The SDK ships with built-in features:

- **AuditFeature**: Audit trail
- **ClienttrackFeature**: Client tracking
- **DebugFeature**: Debug capture
- **IdempotencyFeature**: Idempotency
- **LogFeature**: Logging
- **MetricsFeature**: Metrics
- **PagingFeature**: Paging
- **RatelimitFeature**: Rate limiting
- **RetryFeature**: Retry
- **TelemetryFeature**: Telemetry
- **TestFeature**: Test transport
- **TimeoutFeature**: Timeout

Features are initialized in a fixed catalog order, whatever order they
were added in.

The SDK is **config-driven**: the API model is embedded as JSON in
`SdkConfig.lean` and parsed into a `Value` when a client is constructed. An
operation looks up its entity and op in that model, selects the matching
endpoint (a point whose `select.exist` keys are satisfied), builds the URL from
the point's path parts, applies the request transform, performs the call, then
applies the response transform. Because the pipeline is data-driven rather than
generated per entity, every entity and every API follow exactly the same path.

The HTTP transport shells out to `curl` via `IO.Process` — Lean 4 has no HTTP
library in its standard distribution, and this keeps the package free of Lake
dependencies.

### Entity access

The entity interface handles URL construction, parameter placement,
and response parsing automatically. Use it for the operations each
entity declares.

This SDK has no `direct` or `prepare` method: every call is an
entity operation, so a route that no entity declares is out of its
reach.


## Full Reference

See [REFERENCE.md](REFERENCE.md) for complete API reference
documentation including all method signatures, entity field schemas,
and detailed usage examples.
