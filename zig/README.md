# BluefinPayconex Zig SDK



The Zig SDK for the BluefinPayconex API — an entity-oriented client following idiomatic Zig conventions.

The SDK exposes the API as semantic **Entities** — for example `client.account(h.vnull())` — each
carrying a small, uniform set of operations (`list`, `load`, `create`, `update`, `remove`) instead of raw URL
paths and query strings. You work with named resources and verbs, which
keeps the cognitive load low.

> Other languages, the CLI, and MCP server live alongside this one — see
> the [top-level README](../README.md).


## Install
Zig has no central package registry, so this package is distributed as a
git tag (`zig/vX.Y.Z`, see [Tags](https://github.com/voxgig-sdk/bluefin-payconex-sdk/tags)). Add it to
your `build.zig.zon` dependencies, or build from a source checkout:

```bash
cd zig && zig build
```

To depend on it from another project, add the tagged archive to
`build.zig.zon`:

```zig
.dependencies = .{
    .sdk = .{
        .url = "https://github.com/voxgig-sdk/bluefin-payconex-sdk/archive/refs/tags/zig/vX.Y.Z.tar.gz",
        // .hash = "...", // filled in by `zig fetch`
    },
},
```


### On Windows

The Makefile's `clean` and `test` recipes run Unix shell commands: on Windows, run
them from Git Bash or WSL. Its other recipes call the toolchain
directly and run from any shell, and each one names the command it runs.

## Set up with a coding agent

To add this SDK to a project with a coding agent, paste this prompt into
the agent in that project:

```text
Add the PayConex 4 SDK for Zig to this project.
Install it from the release tag at https://github.com/voxgig-sdk/bluefin-payconex-sdk/tags. Its test client is `sdk.test_sdk(h.vnull(), h.vnull())`.
Write one test that builds the test client, which answers from an
in-memory mock with no network or credentials, calls one entity
operation and checks the result. Entity operations return the entity,
not plain data. Run the test until it passes.
Then show me how to build the live client with my API key.
```


## Tutorial: your first API call

This tutorial walks through creating a client.

### 1. Create a client

```zig
const std = @import("std");
const sdk = @import("sdk");
const h = sdk.h;

// init is the std.process.Init that main receives.
const client = switch (sdk.BluefinPayconexSDK.new(h.jo(&.{
    .{ "apikey", h.vstr(init.environ_map.get("BLUEFIN_PAYCONEX_APIKEY") orelse "") },
    .{ "secret", h.vstr(init.environ_map.get("BLUEFIN_PAYCONEX_SECRET") orelse "") },
}))) {
    .ok => |c| c,
    .err => |e| std.debug.panic("{s}", .{e.msg}),
};
```

### 2. Load an apikey

ApiKey is nested under account, so provide the `account_id`.
`load()`'s `.ok` carries the entity; `asEntity().data(null)` reads its
record.

```zig
switch (client.api_key(h.vnull()).load(h.jo(&.{.{ "account_id", h.vstr("example_account_id") }, .{ "id", h.vstr("example_id") }}), h.vnull())) {
    .ok => |api_key| std.debug.print("{s}\n", .{h.stringify(api_key.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```


## Error handling

Entity operations return a union of `.ok` and `.err`, so `switch` on the result:

```zig
switch (client.iframe_instance(h.vnull()).load(h.jo(&.{.{ "account_id", h.vstr("example") }, .{ "id", h.vstr("example_id") }, .{ "payment_iframe_id", h.vstr("example") }}), h.vnull())) {
    .ok => |iframe_instance| std.debug.print("{s}\n", .{h.stringify(iframe_instance.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

An operation answered `401` or `403` fails with the code
`request_status` and that status. A client made with its
`apikey` or `secret` option unset is refused, so outside test mode the one ending the message can gain
is for a client with auth switched off:
`request: 401: Unauthorized: auth is switched off for this client`.
The ending states a fact about the client's options, not about what
reached the server, so a credential added another way, such as another
header, a cookie, a hook or the caller's own transport, does not change
it. A request gets no ending where it carries a header the caller set in
the `headers` option under the scheme's own header name.

`direct()` does **not** fail on an error response — it
returns the result map. Branch on `ok`; on failure `status` holds the HTTP
status (for error responses) and `err` holds a transport error:

```zig
const result = client.direct(h.jo(&.{
    .{ "path", h.vstr("/api/v4/accounts/{accountId}/account-updater/pan/subscribe") },
    .{ "method", h.vstr("POST") },
    .{ "params", h.jo(&.{.{ "accountId", h.vstr("example_id") }}) },
}));

if (!(h.get_bool(result, "ok") orelse false)) {
    std.debug.print("request failed: {d} {s}\n", .{
        h.to_int(h.getp(result, "status")), h.stringify(h.getp(result, "err")),
    });
}
```


## How-to guides

### Make a direct HTTP request

For endpoints not covered by entity methods:

```zig
const result = client.direct(h.jo(&.{
    .{ "path", h.vstr("/api/v4/accounts/{accountId}/account-updater/pan/subscribe") },
    .{ "method", h.vstr("POST") },
    .{ "params", h.jo(&.{.{ "accountId", h.vstr("example") }}) },
}));

if (h.get_bool(result, "ok") orelse false) {
    std.debug.print("{d}\n", .{h.to_int(h.getp(result, "status"))}); // 200
    std.debug.print("{s}\n", .{h.stringify(h.getp(result, "data"))}); // response body
} else {
    // A non-2xx response carries status + data (the error body); a
    // transport-level failure carries err instead. Only one is present.
    std.debug.print("{s}\n", .{h.get_str(result, "err") orelse ""});
}
```

### Prepare a request without sending it

```zig
// prepare() returns the fetch definition (an error union — use `catch`/`try`).
const fetchdef = client.prepare(h.jo(&.{
    .{ "path", h.vstr("/api/v4/accounts/{accountId}/account-updater/pan/subscribe") },
    .{ "method", h.vstr("POST") },
    .{ "params", h.jo(&.{.{ "accountId", h.vstr("example") }}) },
})) catch unreachable;

std.debug.print("{s}\n", .{h.get_str(fetchdef, "url") orelse ""});
std.debug.print("{s}\n", .{h.get_str(fetchdef, "method") orelse ""});
std.debug.print("{s}\n", .{h.stringify(h.getp(fetchdef, "headers"))});
```

### Use test mode

Create a mock client for unit testing — no server required:

```zig
const client = sdk.test_sdk(h.vnull(), h.vnull());

// Entity ops return a result union — .ok carries the entity, .err the error.
switch (client.iframe_instance(h.vnull()).load(h.jo(&.{.{ "id", h.vstr("test01") }, .{ "account_id", h.vstr("example") }, .{ "payment_iframe_id", h.vstr("example") }}), h.vnull())) {
    .ok => |iframe_instance| std.debug.print("{s}\n", .{h.stringify(iframe_instance.asEntity().data(null))}), // the mock record
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

### Point at a different server

Override the base URL to reach a local or staging server:

```zig
const client = switch (sdk.BluefinPayconexSDK.new(h.jo(&.{
    .{ "apikey", h.vstr(init.environ_map.get("BLUEFIN_PAYCONEX_APIKEY") orelse "") },
    .{ "secret", h.vstr(init.environ_map.get("BLUEFIN_PAYCONEX_SECRET") orelse "") },
    .{ "base", h.vstr("http://localhost:8080") },
}))) {
    .ok => |c| c,
    .err => |e| std.debug.panic("{s}", .{e.msg}),
};
```

### Run the test suite

The generated suite runs offline, against the mock transport. This SDK
has no live tests.

```bash
cd zig && zig build test
```


## Reference

### BluefinPayconexSDK

```zig
const std = @import("std");
const sdk = @import("sdk");
const h = sdk.h;

const client = switch (sdk.BluefinPayconexSDK.new(options)) {
    .ok => |c| c,
    .err => |e| std.debug.panic("{s}", .{e.msg}),
};
```

Creates a new SDK client. `options` is a `Value` map (`h.vnull()` for
none) carrying any of the following keys:

| Option | Value type | Description |
| --- | --- | --- |
| `apikey` | `string` | API key for authentication. |
| `secret` | `string` | API secret for authentication. |
| `base` | `string` | Base URL of the API server. |
| `prefix` | `string` | URL path prefix prepended to all requests. |
| `suffix` | `string` | URL path suffix appended to all requests. |
| `headers` | `map` | Headers sent with every request. |
| `params` | `map` | Defaults for the path and query parameters an operation declares, keyed by the model's name or the API's: used where the call and the entity give none, and for the placeholders of a direct request's path. A parameter no operation declares is never sent. |
| `feature` | `map` | Feature activation flags. |
| `system` | `map` | System overrides, such as a custom fetch function. |
| `tls` | `map` | Trust for the transport's TLS: `fingerprint`, the server certificate's SHA-256, bare or colon-paired, or `ca`, a PEM trusted as the authority. Verification stays on. |

### test_sdk

```zig
const client = sdk.test_sdk(testopts, sdkopts);
```

Creates a test-mode client with mock transport. Both arguments may be
`h.vnull()`.

### BluefinPayconexSDK methods

| Method | Signature | Description |
| --- | --- | --- |
| `options_map` | `() Value` | Deep copy of the current SDK options. |
| `get_utility` | `() *Utility` | Copy of the SDK utility object. |
| `prepare` | `(fetchargs: Value) E!Value` | Build an HTTP request definition without sending. |
| `direct` | `(fetchargs: Value) Value` | Build and send an HTTP request. Returns a result map (branch on `ok`). |
| `account` | `(entopts: Value) *AccountEntity` | Create an Account entity instance. |
| `account_updater_schedule_with_result` | `(entopts: Value) *AccountUpdaterScheduleWithResultEntity` | Create an AccountUpdaterScheduleWithResult entity instance. |
| `account_updater_subscription_with_result` | `(entopts: Value) *AccountUpdaterSubscriptionWithResultEntity` | Create an AccountUpdaterSubscriptionWithResult entity instance. |
| `account_updater_update` | `(entopts: Value) *AccountUpdaterUpdateEntity` | Create an AccountUpdaterUpdate entity instance. |
| `api_key` | `(entopts: Value) *ApiKeyEntity` | Create an ApiKey entity instance. |
| `api_key_scope` | `(entopts: Value) *ApiKeyScopeEntity` | Create an ApiKeyScope entity instance. |
| `apple_pay_merchant_detail` | `(entopts: Value) *ApplePayMerchantDetailEntity` | Create an ApplePayMerchantDetail entity instance. |
| `apple_pay_session` | `(entopts: Value) *ApplePaySessionEntity` | Create an ApplePaySession entity instance. |
| `dynamic_descriptor` | `(entopts: Value) *DynamicDescriptorEntity` | Create a DynamicDescriptor entity instance. |
| `iframe` | `(entopts: Value) *IframeEntity` | Create an Iframe entity instance. |
| `iframe_instance` | `(entopts: Value) *IframeInstanceEntity` | Create an IframeInstance entity instance. |
| `n3_d` | `(entopts: Value) *N3DEntity` | Create a N3D entity instance. |
| `record` | `(entopts: Value) *RecordEntity` | Create a Record entity instance. |
| `subscription` | `(entopts: Value) *SubscriptionEntity` | Create a Subscription entity instance. |
| `three_d_secure_browser_authenticate` | `(entopts: Value) *ThreeDSecureBrowserAuthenticateEntity` | Create a ThreeDSecureBrowserAuthenticate entity instance. |
| `three_d_secure_browser_init` | `(entopts: Value) *ThreeDSecureBrowserInitEntity` | Create a ThreeDSecureBrowserInit entity instance. |
| `transaction_detail` | `(entopts: Value) *TransactionDetailEntity` | Create a TransactionDetail entity instance. |
| `transaction_meta` | `(entopts: Value) *TransactionMetaEntity` | Create a TransactionMeta entity instance. |
| `webhook` | `(entopts: Value) *WebhookEntity` | Create a Webhook entity instance. |

### Entity interface

Each entity has only the operations its model declares; see its section below.

| Method | Signature | Description |
| --- | --- | --- |
| `load` | `(reqmatch: Value, ctrl: Value) EntResult` | Load a single entity by match criteria. |
| `list` | `(reqmatch: Value, ctrl: Value) EntListResult` | List entities matching the criteria (`.ok` is a slice of entities, one per record). |
| `create` | `(reqdata: Value, ctrl: Value) EntResult` | Create a new entity. |
| `update` | `(reqdata: Value, ctrl: Value) EntResult` | Update an existing entity. |
| `remove` | `(reqmatch: Value, ctrl: Value) EntResult` | Remove an entity, which is returned marked as deleted. |
| `stream` | `(action: []const u8, args: Value, callopts: Value) StreamResult` | Run an op through the pipeline: `.ok` with its result items, or `.err` with the error that failed it. |
| `data` | `(args: ?Value) Value` | Get entity data (pass a map to set). |
| `matchv` | `(args: ?Value) Value` | Get entity match criteria (pass a map to set). |
| `get_name` | `() []const u8` | Return the entity name. |

### Result shape

Entity operations return a result union — `switch` on it: `.ok` carries
the entity (`EntResult`), or for `list` a slice of entities, one per record
(`EntListResult`), and `asEntity().data(null)` reads an entity's record;
`.err` carries the branded error pointer.

The `direct()` escape hatch returns a result `Value` map directly (no
error union) — even on a non-2xx response — that you branch on via
`h.get_bool(result, "ok")`:

| Key | Type | Description |
| --- | --- | --- |
| `ok` | `bool` | `true` if the HTTP status is 2xx. |
| `status` | `number` | HTTP status code. |
| `headers` | `map` | Response headers. |
| `data` | `any` | Parsed JSON response body. |
| `text` | `string` | Response body as received, before parsing. |

`text` is empty when the response has no body, and absent when the body is
bytes rather than text or the client is in test mode.
On error, `ok` is `false` and `err` carries the error message.

### Entities

#### Account

| Field | Description |
| --- | --- |
| `id` |  |

API path: `/api/v4/accounts/{accountId}/account-updater/pan/subscribe`

#### AccountUpdaterScheduleWithResult

| Field | Description |
| --- | --- |
| `createdAt` | When this record was created |
| `enabled` | Whether this record is enabled or not |
| `expiry` | The card expiration of the record |
| `id` | The ID of this record |
| `mostRecentUpdate` |  |
| `token` | The token that can be used to fetch the real PAN to be updated |
| `type` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `updatedAt` | When this record was updated |

Operations: list.

API path: `/api/v4/accounts/{account}/account-updater/schedules/{scheduleId}/results`

#### AccountUpdaterSubscriptionWithResult

| Field | Description |
| --- | --- |
| `account_updater_pan_updates` | Details about the subscription to create |
| `createdAt` | When this schedule was created |
| `enabled` | Whether this schedule is enabled or not |
| `id` | The ID of the schedule |
| `periodDate` | The date that should be used to calculate when a schedule should run |
| `periodId` | How often a specified action should happen. |
| `records` |  |
| `responseFormat` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | The ShieldConex template reference |
| `updatedAt` | When this record was last updated |

Operations: create.

API path: `/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/pan`

#### AccountUpdaterUpdate

| Field | Description |
| --- | --- |
| `accountUpdaterScheduleRecordId` | The Account Updater Schedule record associated with this update |
| `format` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `id` | The ID of this specific update |
| `newExpiry` | The new expiry that was fetched from the Account Updater |
| `newToken` | The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, or a raw PAN, depending on the requested format) |
| `oldExpiry` | The old expiry from before the update happened |
| `oldToken` | The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, depending on how the schedule was created) |
| `recurringSchedules` | The list of PayConex recurring schedules associated with this update |
| `status` | The status that was returned for a specific update request from the AccountUpdater Service. |
| `updateId` | The ID linking updates together |
| `updatedAt` | The time that the record was updated at |

Operations: list.

API path: `/api/v4/accounts/{account}/account-updater/updates/{updateId}`

#### ApiKey

| Field | Description |
| --- | --- |
| `accounts` |  |
| `enabled` | Indicates if the key is enabled. |
| `expiresAt` | Timestamp at which point this API Key will expire. |
| `expiresIn` | How long this key should live for. |
| `id` | The ID of this APIKey |
| `label` | A word or short phrase that describes an API Key. |
| `methods` |  |
| `scopes` |  |
| `secret` | Secret Key. |

Operations: list, load, create, update, remove.

API path: `/api/v4/accounts/{accountId}/api-keys`

#### ApiKeyScope

| Field | Description |
| --- | --- |
| `category` | Scoped category |
| `description` | A short description for the scope |
| `enabled` | Indicates if the scope is enabled. |
| `level` | The scopes level. |
| `scope` | \| **Scope** \| **Description** \| \|---------------------------------------\|------------------------------------\| \| `pcx:account_updater:results:read` \|View Account Updater results \| \| `pcx:account_updater:schedules:create` \|Create an… |

Operations: list.

API path: `/api/v4/api-key-scopes`

#### ApplePayMerchantDetail

| Field | Description |
| --- | --- |
| `domains` | The list of domains registered with ApplePay |
| `merchantUrl` | The Merchant URL |
| `partnerMerchantName` | The display name of the merchant |
| `payconexAccountId` | The Account ID of the account that made the request |

Operations: load, create.

API path: `/api/v4/accounts/{accountId}/applePay/enrollment`

#### ApplePaySession

| Field | Description |
| --- | --- |
| `displayName` | The name that will be printed on the button |
| `display_name` | The name to be displayed on the payment sheet |
| `domainName` | The domain that requested the payment session |
| `epochTimestamp` | The timestamp for when the session was requested |
| `expiresAt` | When the session expires |
| `merchantIdentifier` | The Base64 representation of the merhchant identifier |
| `merchantSessionIdentifier` | The identifier for the current session |
| `nonce` | A unique nonce |
| `operationalAnalyticsIdentifier` | Identifier for Apple Analytics |
| `referrer` | The domain that the button will be loaded on |
| `retries` | The number of retries |
| `signature` | The signature returned by Apple |

Operations: create.

API path: `/api/v4/accounts/{accountId}/applePay/session`

#### DynamicDescriptor

| Field | Description |
| --- | --- |
| `city` | City for the dynamic descriptor |
| `descriptor` | Descriptor content |
| `id` | The Alphanumeric ID of the dynamic descriptor |
| `name` | Name of the dynamic descriptor |
| `state` |  |

Operations: list, load, create, update, remove.

API path: `/api/v4/accounts/{accountId}/dynamic_descriptors`

#### Iframe

| Field | Description |
| --- | --- |
| `achSettings` |  |
| `allowedParentDomains` | Only load the iframe if the parent page's domain matches one of the values. |
| `allowedPaymentMethods` |  |
| `cardSettings` |  |
| `clickToPaySettings` | Settings for Click to Pay |
| `currency` |  |
| `id` |  |
| `label` | A word or short phrase that describes the iframe instance. |
| `language` | The language to render the payment form in |
| `timeout` | timeout in seconds |

Operations: list, load, create, update, remove.

API path: `/api/v4/accounts/{accountId}/payment-iframe`

#### IframeInstance

| Field | Description |
| --- | --- |
| `amount` | The amount that the payment iFrame is for |
| `currency` |  |
| `customer` |  |
| `id` |  |
| `initializeTransaction` | Make a tranaction init in the background |
| `label` | A word or short phrase that describes the iframe instance. |
| `language` |  |
| `reference` | Merchant reference. |
| `timeout` | timeout in seconds |
| `tokens` |  |

Operations: load, create.

API path: `/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/{iframeInstanceId}`

#### N3D


API path: `/api/v4/accounts/{accountId}/3DS/{resourceId}/status`

#### Record

| Field | Description |
| --- | --- |
| `id` |  |

Operations: remove.

API path: `/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/records/{recordId}`

#### Subscription

| Field | Description |
| --- | --- |
| `createdAt` | When this schedule was created |
| `enabled` | Whether this schedule is enabled or not |
| `id` | The ID of the schedule |
| `periodDate` | The date that should be used to calculate when a schedule should run |
| `periodId` | How often a specified action should happen. |
| `records` |  |
| `responseFormat` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | The ShieldConex template reference |
| `updatedAt` | When this record was last updated |

Operations: load, update, remove.

API path: `/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}`

#### ThreeDSecureBrowserAuthenticate

| Field | Description |
| --- | --- |
| `browser` |  |
| `card` |  |
| `challenge` |  |
| `customer` |  |
| `purchase` |  |
| `serverTransactionID` | server transaction id |
| `shipping` |  |
| `status` | 3DS Internal status |
| `threeDSecureChallengeIndicator` |  |
| `threeDSecureId` | 3DSecure transaction id |
| `trace` |  |

Operations: create.

API path: `/api/v4/accounts/{accountId}/3DS/{resourceId}/browser-authenticate`

#### ThreeDSecureBrowserInit

| Field | Description |
| --- | --- |
| `acsResultUrl` | acs result checker url |
| `acsUrl` | acs url |
| `cvv` |  |
| `expiry` | The expiration date of the card |
| `pan` |  |
| `paymentDetailsReference` | This is a reference to your payment details, separate to your Bluefin Payment token reference |
| `serverTransactionID` | server transaction id |
| `status` | 3DS Internal status |
| `threeDSecureData` | Acs method base 64 encoded url and token |
| `threeDSecureId` | 3DSecure transaction id |

Operations: create.

API path: `/api/v4/accounts/{accountId}/3DS/init-card-details`

#### TransactionDetail

| Field | Description |
| --- | --- |
| `amounts` |  |
| `auth` |  |
| `card` | Details about the card used for the transaction |
| `customer` |  |
| `description` |  |
| `id` | Transaction id. |
| `items` |  |
| `level2` |  |
| `level3` |  |
| `overrides` |  |
| `shippingAddress` |  |
| `status` | The status of the transaction \| Status \| Description \| \| ------------- \| --------------------------------------------- \| \| `APPROVED` \| The transaction was approved \| \| `DECLINED` \| The transaction was declined \| \| `FAILED` \| ??? |
| `timestamp` |  |
| `trace` |  |

Operations: load, update.

API path: `/api/v4/accounts/{accountId}/payments/{transactionId}`

#### TransactionMeta

| Field | Description |
| --- | --- |
| `customer` |  |
| `description` |  |
| `items` |  |
| `level2` |  |
| `level3` |  |
| `shippingAddress` |  |
| `trace` |  |

Operations: create.

API path: `/api/v4/accounts/{accountId}/payments/init`

#### Webhook

| Field | Description |
| --- | --- |
| `event` |  |
| `id` |  |
| `url` | Where we should sent a notification about updates |

Operations: list, load, create, update, remove.

API path: `/api/v4/accounts/{accountId}/webhooks`



## Entities


### Account

Create an instance: `const account = client.account(h.vnull());`

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `id` | `[]const u8` |  |


### AccountUpdaterScheduleWithResult

Create an instance: `const account_updater_schedule_with_result = client.account_updater_schedule_with_result(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `list(reqmatch, ctrl)` | List entities, optionally matching the given criteria. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity (for `list`, a slice of entities, one per record), whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `createdAt` | `[]const u8` | When this record was created |
| `enabled` | `bool` | Whether this record is enabled or not |
| `expiry` | `[]const u8` | The card expiration of the record |
| `id` | `[]const u8` | The ID of this record |
| `mostRecentUpdate` | `Value (object)` |  |
| `token` | `[]const u8` | The token that can be used to fetch the real PAN to be updated |
| `type` | `[]const u8` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `updatedAt` | `[]const u8` | When this record was updated |

#### Example: List

```zig
switch (client.account_updater_schedule_with_result(h.vnull()).list(h.jo(&.{.{ "account_id", h.vstr("example") }, .{ "schedule_id", h.vstr("example") }}), h.vnull())) {
    .ok => |account_updater_schedule_with_result_list| {
        for (account_updater_schedule_with_result_list) |account_updater_schedule_with_result| {
            std.debug.print("{s}\n", .{h.stringify(account_updater_schedule_with_result.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```


### AccountUpdaterSubscriptionWithResult

Create an instance: `const account_updater_subscription_with_result = client.account_updater_subscription_with_result(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `create(reqdata, ctrl)` | Create a new entity with the given data. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity, whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `account_updater_pan_updates` | `Value (array)` | Details about the subscription to create |
| `createdAt` | `[]const u8` | When this schedule was created |
| `enabled` | `bool` | Whether this schedule is enabled or not |
| `id` | `[]const u8` | The ID of the schedule |
| `periodDate` | `[]const u8` | The date that should be used to calculate when a schedule should run |
| `periodId` | `[]const u8` | How often a specified action should happen. |
| `records` | `Value (array)` |  |
| `responseFormat` | `[]const u8` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `[]const u8` | The ShieldConex template reference |
| `updatedAt` | `[]const u8` | When this record was last updated |

#### Example: Create

```zig
switch (client.account_updater_subscription_with_result(h.vnull()).create(h.jo(&.{
    .{ "account_id", h.vstr("example_account_id") }, // []const u8
    .{ "subscription_id", h.vstr("example_subscription_id") }, // []const u8
}), h.vnull())) {
    .ok => |account_updater_subscription_with_result| std.debug.print("{s}\n", .{h.stringify(account_updater_subscription_with_result.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```


### AccountUpdaterUpdate

Create an instance: `const account_updater_update = client.account_updater_update(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `list(reqmatch, ctrl)` | List entities, optionally matching the given criteria. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity (for `list`, a slice of entities, one per record), whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `accountUpdaterScheduleRecordId` | `[]const u8` | The Account Updater Schedule record associated with this update |
| `format` | `[]const u8` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `id` | `[]const u8` | The ID of this specific update |
| `newExpiry` | `[]const u8` | The new expiry that was fetched from the Account Updater |
| `newToken` | `[]const u8` | The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, or a raw PAN, depending on the requested format) |
| `oldExpiry` | `[]const u8` | The old expiry from before the update happened |
| `oldToken` | `[]const u8` | The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, depending on how the schedule was created) |
| `recurringSchedules` | `Value (array)` | The list of PayConex recurring schedules associated with this update |
| `status` | `[]const u8` | The status that was returned for a specific update request from the AccountUpdater Service. |
| `updateId` | `[]const u8` | The ID linking updates together |
| `updatedAt` | `[]const u8` | The time that the record was updated at |

#### Example: List

```zig
switch (client.account_updater_update(h.vnull()).list(h.jo(&.{.{ "account_id", h.vstr("example") }, .{ "update_id", h.vstr("example") }}), h.vnull())) {
    .ok => |account_updater_update_list| {
        for (account_updater_update_list) |account_updater_update| {
            std.debug.print("{s}\n", .{h.stringify(account_updater_update.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```


### ApiKey

Create an instance: `const api_key = client.api_key(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `list(reqmatch, ctrl)` | List entities, optionally matching the given criteria. |
| `load(reqmatch, ctrl)` | Load a single entity by match criteria. |
| `create(reqdata, ctrl)` | Create a new entity with the given data. |
| `update(reqdata, ctrl)` | Update an existing entity. |
| `remove(reqmatch, ctrl)` | Remove the matching entity. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity (for `list`, a slice of entities, one per record), whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `accounts` | `Value (array)` |  |
| `enabled` | `bool` | Indicates if the key is enabled. |
| `expiresAt` | `[]const u8` | Timestamp at which point this API Key will expire. |
| `expiresIn` | `[]const u8` | How long this key should live for. |
| `id` | `[]const u8` | The ID of this APIKey |
| `label` | `[]const u8` | A word or short phrase that describes an API Key. |
| `methods` | `Value (array)` |  |
| `scopes` | `Value (array)` |  |
| `secret` | `[]const u8` | Secret Key. |

#### Example: Load

```zig
switch (client.api_key(h.vnull()).load(h.jo(&.{.{ "id", h.vstr("api_key_id") }, .{ "account_id", h.vstr("account_id") }}), h.vnull())) {
    .ok => |api_key| std.debug.print("{s}\n", .{h.stringify(api_key.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

#### Example: List

```zig
switch (client.api_key(h.vnull()).list(h.jo(&.{.{ "account_id", h.vstr("example") }}), h.vnull())) {
    .ok => |api_key_list| {
        for (api_key_list) |api_key| {
            std.debug.print("{s}\n", .{h.stringify(api_key.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```

#### Example: Create

```zig
switch (client.api_key(h.vnull()).create(h.jo(&.{
    .{ "account_id", h.vstr("example_account_id") }, // []const u8
    .{ "label", h.vstr("example_label") }, // []const u8
    .{ "scopes", h.olist() }, // Value (array)
}), h.vnull())) {
    .ok => |api_key| std.debug.print("{s}\n", .{h.stringify(api_key.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```


### ApiKeyScope

Create an instance: `const api_key_scope = client.api_key_scope(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `list(reqmatch, ctrl)` | List entities, optionally matching the given criteria. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity (for `list`, a slice of entities, one per record), whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `category` | `[]const u8` | Scoped category |
| `description` | `[]const u8` | A short description for the scope |
| `enabled` | `bool` | Indicates if the scope is enabled. |
| `level` | `i64` | The scopes level. |
| `scope` | `[]const u8` | \| **Scope** \| **Description** \| \|---------------------------------------\|------------------------------------\| \| `pcx:account_updater:results:read` \|View Account Updater results \| \| `pcx:account_updater:schedules:create` \|Create an… |

#### Example: List

```zig
switch (client.api_key_scope(h.vnull()).list(h.vnull(), h.vnull())) {
    .ok => |api_key_scope_list| {
        for (api_key_scope_list) |api_key_scope| {
            std.debug.print("{s}\n", .{h.stringify(api_key_scope.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```


### ApplePayMerchantDetail

Create an instance: `const apple_pay_merchant_detail = client.apple_pay_merchant_detail(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `load(reqmatch, ctrl)` | Load a single entity by match criteria. |
| `create(reqdata, ctrl)` | Create a new entity with the given data. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity, whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `domains` | `Value (array)` | The list of domains registered with ApplePay |
| `merchantUrl` | `[]const u8` | The Merchant URL |
| `partnerMerchantName` | `[]const u8` | The display name of the merchant |
| `payconexAccountId` | `[]const u8` | The Account ID of the account that made the request |

#### Example: Load

```zig
switch (client.apple_pay_merchant_detail(h.vnull()).load(h.jo(&.{.{ "account_id", h.vnum(1) }}), h.vnull())) {
    .ok => |apple_pay_merchant_detail| std.debug.print("{s}\n", .{h.stringify(apple_pay_merchant_detail.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

#### Example: Create

```zig
switch (client.apple_pay_merchant_detail(h.vnull()).create(h.jo(&.{
    .{ "account_id", h.vnum(1) }, // i64
    .{ "domains", h.olist() }, // Value (array)
}), h.vnull())) {
    .ok => |apple_pay_merchant_detail| std.debug.print("{s}\n", .{h.stringify(apple_pay_merchant_detail.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```


### ApplePaySession

Create an instance: `const apple_pay_session = client.apple_pay_session(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `create(reqdata, ctrl)` | Create a new entity with the given data. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity, whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `displayName` | `[]const u8` | The name that will be printed on the button |
| `display_name` | `[]const u8` | The name to be displayed on the payment sheet |
| `domainName` | `[]const u8` | The domain that requested the payment session |
| `epochTimestamp` | `i64` | The timestamp for when the session was requested |
| `expiresAt` | `i64` | When the session expires |
| `merchantIdentifier` | `[]const u8` | The Base64 representation of the merhchant identifier |
| `merchantSessionIdentifier` | `[]const u8` | The identifier for the current session |
| `nonce` | `i64` | A unique nonce |
| `operationalAnalyticsIdentifier` | `[]const u8` | Identifier for Apple Analytics |
| `referrer` | `[]const u8` | The domain that the button will be loaded on |
| `retries` | `i64` | The number of retries |
| `signature` | `[]const u8` | The signature returned by Apple |

#### Example: Create

```zig
switch (client.apple_pay_session(h.vnull()).create(h.jo(&.{
    .{ "account_id", h.vnum(1) }, // i64
    .{ "referrer", h.vstr("example_referrer") }, // []const u8
}), h.vnull())) {
    .ok => |apple_pay_session| std.debug.print("{s}\n", .{h.stringify(apple_pay_session.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```


### DynamicDescriptor

Create an instance: `const dynamic_descriptor = client.dynamic_descriptor(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `list(reqmatch, ctrl)` | List entities, optionally matching the given criteria. |
| `load(reqmatch, ctrl)` | Load a single entity by match criteria. |
| `create(reqdata, ctrl)` | Create a new entity with the given data. |
| `update(reqdata, ctrl)` | Update an existing entity. |
| `remove(reqmatch, ctrl)` | Remove the matching entity. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity (for `list`, a slice of entities, one per record), whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `city` | `[]const u8` | City for the dynamic descriptor |
| `descriptor` | `[]const u8` | Descriptor content |
| `id` | `[]const u8` | The Alphanumeric ID of the dynamic descriptor |
| `name` | `[]const u8` | Name of the dynamic descriptor |
| `state` | `[]const u8` |  |

#### Example: Load

```zig
switch (client.dynamic_descriptor(h.vnull()).load(h.jo(&.{.{ "id", h.vstr("dynamic_descriptor_id") }, .{ "account_id", h.vstr("account_id") }}), h.vnull())) {
    .ok => |dynamic_descriptor| std.debug.print("{s}\n", .{h.stringify(dynamic_descriptor.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

#### Example: List

```zig
switch (client.dynamic_descriptor(h.vnull()).list(h.jo(&.{.{ "account_id", h.vstr("example") }}), h.vnull())) {
    .ok => |dynamic_descriptor_list| {
        for (dynamic_descriptor_list) |dynamic_descriptor| {
            std.debug.print("{s}\n", .{h.stringify(dynamic_descriptor.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```

#### Example: Create

```zig
switch (client.dynamic_descriptor(h.vnull()).create(h.jo(&.{
    .{ "account_id", h.vstr("example_account_id") }, // []const u8
    .{ "city", h.vstr("example_city") }, // []const u8
    .{ "descriptor", h.vstr("example_descriptor") }, // []const u8
    .{ "name", h.vstr("example_name") }, // []const u8
    .{ "state", h.vstr("example_state") }, // []const u8
}), h.vnull())) {
    .ok => |dynamic_descriptor| std.debug.print("{s}\n", .{h.stringify(dynamic_descriptor.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```


### Iframe

Create an instance: `const iframe = client.iframe(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `list(reqmatch, ctrl)` | List entities, optionally matching the given criteria. |
| `load(reqmatch, ctrl)` | Load a single entity by match criteria. |
| `create(reqdata, ctrl)` | Create a new entity with the given data. |
| `update(reqdata, ctrl)` | Update an existing entity. |
| `remove(reqmatch, ctrl)` | Remove the matching entity. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity (for `list`, a slice of entities, one per record), whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `achSettings` | `Value (object)` |  |
| `allowedParentDomains` | `Value (array)` | Only load the iframe if the parent page's domain matches one of the values. |
| `allowedPaymentMethods` | `Value (array)` |  |
| `cardSettings` | `Value (object)` |  |
| `clickToPaySettings` | `Value (object)` | Settings for Click to Pay |
| `currency` | `[]const u8` |  |
| `id` | `[]const u8` |  |
| `label` | `[]const u8` | A word or short phrase that describes the iframe instance. |
| `language` | `[]const u8` | The language to render the payment form in |
| `timeout` | `f64` | timeout in seconds |

#### Example: Load

```zig
switch (client.iframe(h.vnull()).load(h.jo(&.{.{ "account_id", h.vstr("account_id") }, .{ "iframe_id", h.vstr("iframe_id") }}), h.vnull())) {
    .ok => |iframe| std.debug.print("{s}\n", .{h.stringify(iframe.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

#### Example: List

```zig
switch (client.iframe(h.vnull()).list(h.jo(&.{.{ "account_id", h.vstr("example") }}), h.vnull())) {
    .ok => |iframe_list| {
        for (iframe_list) |iframe| {
            std.debug.print("{s}\n", .{h.stringify(iframe.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```

#### Example: Create

```zig
switch (client.iframe(h.vnull()).create(h.jo(&.{
    .{ "account_id", h.vstr("example_account_id") }, // []const u8
    .{ "allowedParentDomains", h.olist() }, // Value (array)
    .{ "allowedPaymentMethods", h.olist() }, // Value (array)
    .{ "label", h.vstr("example_label") }, // []const u8
}), h.vnull())) {
    .ok => |iframe| std.debug.print("{s}\n", .{h.stringify(iframe.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```


### IframeInstance

Create an instance: `const iframe_instance = client.iframe_instance(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `load(reqmatch, ctrl)` | Load a single entity by match criteria. |
| `create(reqdata, ctrl)` | Create a new entity with the given data. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity, whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `amount` | `[]const u8` | The amount that the payment iFrame is for |
| `currency` | `[]const u8` |  |
| `customer` | `Value (object)` |  |
| `id` | `[]const u8` |  |
| `initializeTransaction` | `bool` | Make a tranaction init in the background |
| `label` | `[]const u8` | A word or short phrase that describes the iframe instance. |
| `language` | `[]const u8` |  |
| `reference` | `[]const u8` | Merchant reference. |
| `timeout` | `f64` | timeout in seconds |
| `tokens` | `Value (array)` |  |

#### Example: Load

```zig
switch (client.iframe_instance(h.vnull()).load(h.jo(&.{.{ "id", h.vstr("iframe_instance_id") }, .{ "account_id", h.vstr("account_id") }, .{ "payment_iframe_id", h.vstr("payment_iframe_id") }}), h.vnull())) {
    .ok => |iframe_instance| std.debug.print("{s}\n", .{h.stringify(iframe_instance.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

#### Example: Create

```zig
switch (client.iframe_instance(h.vnull()).create(h.jo(&.{
    .{ "account_id", h.vstr("example_account_id") }, // []const u8
    .{ "payment_iframe_id", h.vstr("example_payment_iframe_id") }, // []const u8
    .{ "label", h.vstr("example_label") }, // []const u8
}), h.vnull())) {
    .ok => |iframe_instance| std.debug.print("{s}\n", .{h.stringify(iframe_instance.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```


### N3D

Create an instance: `const n3_d = client.n3_d(h.vnull());`


### Record

Create an instance: `const record = client.record(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `remove(reqmatch, ctrl)` | Remove the matching entity. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity, whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `id` | `[]const u8` |  |


### Subscription

Create an instance: `const subscription = client.subscription(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `load(reqmatch, ctrl)` | Load a single entity by match criteria. |
| `update(reqdata, ctrl)` | Update an existing entity. |
| `remove(reqmatch, ctrl)` | Remove the matching entity. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity, whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `createdAt` | `[]const u8` | When this schedule was created |
| `enabled` | `bool` | Whether this schedule is enabled or not |
| `id` | `[]const u8` | The ID of the schedule |
| `periodDate` | `[]const u8` | The date that should be used to calculate when a schedule should run |
| `periodId` | `[]const u8` | How often a specified action should happen. |
| `records` | `Value (array)` |  |
| `responseFormat` | `[]const u8` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `[]const u8` | The ShieldConex template reference |
| `updatedAt` | `[]const u8` | When this record was last updated |

#### Example: Load

```zig
switch (client.subscription(h.vnull()).load(h.jo(&.{.{ "id", h.vstr("subscription_id") }, .{ "account_id", h.vstr("account_id") }}), h.vnull())) {
    .ok => |subscription| std.debug.print("{s}\n", .{h.stringify(subscription.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```


### ThreeDSecureBrowserAuthenticate

Create an instance: `const three_d_secure_browser_authenticate = client.three_d_secure_browser_authenticate(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `create(reqdata, ctrl)` | Create a new entity with the given data. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity, whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `browser` | `Value (object)` |  |
| `card` | `Value (object)` |  |
| `challenge` | `Value (object)` |  |
| `customer` | `Value` |  |
| `purchase` | `Value (object)` |  |
| `serverTransactionID` | `[]const u8` | server transaction id |
| `shipping` | `Value (object)` |  |
| `status` | `[]const u8` | 3DS Internal status |
| `threeDSecureChallengeIndicator` | `[]const u8` |  |
| `threeDSecureId` | `[]const u8` | 3DSecure transaction id |
| `trace` | `Value (object)` |  |

#### Example: Create

```zig
switch (client.three_d_secure_browser_authenticate(h.vnull()).create(h.jo(&.{
    .{ "account_id", h.vstr("example_account_id") }, // []const u8
    .{ "resource_id", h.vstr("example_resource_id") }, // []const u8
}), h.vnull())) {
    .ok => |three_d_secure_browser_authenticate| std.debug.print("{s}\n", .{h.stringify(three_d_secure_browser_authenticate.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```


### ThreeDSecureBrowserInit

Create an instance: `const three_d_secure_browser_init = client.three_d_secure_browser_init(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `create(reqdata, ctrl)` | Create a new entity with the given data. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity, whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `acsResultUrl` | `Value` | acs result checker url |
| `acsUrl` | `Value` | acs url |
| `cvv` | `[]const u8` |  |
| `expiry` | `[]const u8` | The expiration date of the card |
| `pan` | `[]const u8` |  |
| `paymentDetailsReference` | `[]const u8` | This is a reference to your payment details, separate to your Bluefin Payment token reference |
| `serverTransactionID` | `[]const u8` | server transaction id |
| `status` | `[]const u8` | 3DS Internal status |
| `threeDSecureData` | `[]const u8` | Acs method base 64 encoded url and token |
| `threeDSecureId` | `[]const u8` | 3DSecure transaction id |

#### Example: Create

```zig
switch (client.three_d_secure_browser_init(h.vnull()).create(h.jo(&.{
    .{ "account_id", h.vstr("example_account_id") }, // []const u8
    .{ "expiry", h.vstr("example_expiry") }, // []const u8
    .{ "pan", h.vstr("example_pan") }, // []const u8
}), h.vnull())) {
    .ok => |three_d_secure_browser_init| std.debug.print("{s}\n", .{h.stringify(three_d_secure_browser_init.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```


### TransactionDetail

Create an instance: `const transaction_detail = client.transaction_detail(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `load(reqmatch, ctrl)` | Load a single entity by match criteria. |
| `update(reqdata, ctrl)` | Update an existing entity. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity, whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `amounts` | `Value (object)` |  |
| `auth` | `Value (object)` |  |
| `card` | `Value (object)` | Details about the card used for the transaction |
| `customer` | `Value (object)` |  |
| `description` | `[]const u8` |  |
| `id` | `[]const u8` | Transaction id. |
| `items` | `Value (array)` |  |
| `level2` | `Value (object)` |  |
| `level3` | `Value (object)` |  |
| `overrides` | `Value (object)` |  |
| `shippingAddress` | `Value (object)` |  |
| `status` | `[]const u8` | The status of the transaction \| Status \| Description \| \| ------------- \| --------------------------------------------- \| \| `APPROVED` \| The transaction was approved \| \| `DECLINED` \| The transaction was declined \| \| `FAILED` \| ??? |
| `timestamp` | `[]const u8` |  |
| `trace` | `Value (object)` |  |

#### Example: Load

```zig
switch (client.transaction_detail(h.vnull()).load(h.jo(&.{.{ "account_id", h.vstr("account_id") }, .{ "transaction_id", h.vstr("transaction_id") }}), h.vnull())) {
    .ok => |transaction_detail| std.debug.print("{s}\n", .{h.stringify(transaction_detail.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```


### TransactionMeta

Create an instance: `const transaction_meta = client.transaction_meta(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `create(reqdata, ctrl)` | Create a new entity with the given data. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity, whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `customer` | `Value (object)` |  |
| `description` | `[]const u8` |  |
| `items` | `Value (array)` |  |
| `level2` | `Value (object)` |  |
| `level3` | `Value (object)` |  |
| `shippingAddress` | `Value (object)` |  |
| `trace` | `Value (object)` |  |

#### Example: Create

```zig
switch (client.transaction_meta(h.vnull()).create(h.jo(&.{
    .{ "account_id", h.vstr("example_account_id") }, // []const u8
}), h.vnull())) {
    .ok => |transaction_meta| std.debug.print("{s}\n", .{h.stringify(transaction_meta.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```


### Webhook

Create an instance: `const webhook = client.webhook(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `list(reqmatch, ctrl)` | List entities, optionally matching the given criteria. |
| `load(reqmatch, ctrl)` | Load a single entity by match criteria. |
| `create(reqdata, ctrl)` | Create a new entity with the given data. |
| `update(reqdata, ctrl)` | Update an existing entity. |
| `remove(reqmatch, ctrl)` | Remove the matching entity. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity (for `list`, a slice of entities, one per record), whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `event` | `[]const u8` |  |
| `id` | `[]const u8` |  |
| `url` | `[]const u8` | Where we should sent a notification about updates |

#### Example: Load

```zig
switch (client.webhook(h.vnull()).load(h.jo(&.{.{ "id", h.vstr("webhook_id") }, .{ "account_id", h.vstr("account_id") }}), h.vnull())) {
    .ok => |webhook| std.debug.print("{s}\n", .{h.stringify(webhook.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

#### Example: List

```zig
switch (client.webhook(h.vnull()).list(h.jo(&.{.{ "account_id", h.vstr("example") }}), h.vnull())) {
    .ok => |webhook_list| {
        for (webhook_list) |webhook| {
            std.debug.print("{s}\n", .{h.stringify(webhook.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```

#### Example: Create

```zig
switch (client.webhook(h.vnull()).create(h.jo(&.{
    .{ "account_id", h.vstr("example_account_id") }, // []const u8
    .{ "event", h.vstr("example_event") }, // []const u8
    .{ "url", h.vstr("example_url") }, // []const u8
}), h.vnull())) {
    .ok => |webhook| std.debug.print("{s}\n", .{h.stringify(webhook.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```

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

> **Order matters for `ratelimit`, `retry`, `timeout`.** These wrap the
> transport, so each one wraps whatever is already installed: the order you
> activate them in IS the nesting order. Activating them as an ordered list
> rather than a map is what fixes that order.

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

Features are the extension mechanism. A feature is a `Feature` whose
`dispatch` function receives each pipeline stage's name and the context.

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

Features are initialized in order. Hooks fire in the order features
were added, so later features can override earlier ones.

### Data as `Value`

The Zig SDK uses a single dynamic `Value` type throughout rather than a
typed struct per entity. `Value` is the vendored voxgig struct port's
`JsonValue` (a JSON-shaped tagged union: `.string`, `.integer`,
`.float`, `.bool`, `.array`, `.object`, `.null`). This mirrors the
dynamic nature of the API and keeps the SDK flexible — no code generation is
needed when the API schema changes.

Build request maps with the `h.jo` / `h.ja` helpers and read fields back
with `h.getp` (or the typed `h.get_str` / `h.get_bool` / `h.to_int`
accessors); use `h.to_map` to safely coerce a value to a map.

### Module structure

```
zig/
├── root.zig                     -- Module root (re-exports the public surface)
├── build.zig                    -- Build + test wiring
├── core/                        -- Pipeline types, config, client (sdk.zig)
├── entity/                      -- Per-entity clients (one file each)
├── feature/                     -- Feature implementations
├── utility/                     -- Utilities + the vendored voxgig struct port
└── test/                        -- Test suites
```

The public API is re-exported from `root.zig`, so `@import("sdk")` reaches
the SDK client, `Value`, and the `h` (helpers) namespace directly. Import
entity or utility modules only when needed.

### Entity state

Entity instances are stateful. After a successful `load`, the entity
stores the returned data and match criteria internally.

```zig
const iframe_instance = client.iframe_instance(h.vnull());
switch (iframe_instance.load(h.jo(&.{.{ "account_id", h.vstr("example") }, .{ "id", h.vstr("example_id") }, .{ "payment_iframe_id", h.vstr("example") }}), h.vnull())) {
    .ok => {},
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}

// iframe_instance.asEntity().data(null) now returns the iframe_instance data from the last load
// iframe_instance.asEntity().matchv(null) returns the last match criteria
```

Call `asEntity().makeEnt()` to create a fresh instance with the same configuration
but no stored state.

### Direct vs entity access

The entity interface handles URL construction, parameter placement,
and response parsing automatically. Use it for the operations each
entity declares.

`direct()` gives full control over the HTTP request. Use it for
non-standard endpoints, bulk operations, or any path not modelled as
an entity. `prepare()` builds the request without sending it — useful
for debugging or custom transport.


## Full Reference

See [REFERENCE.md](REFERENCE.md) for complete API reference
documentation including all method signatures, entity field schemas,
and detailed usage examples.
