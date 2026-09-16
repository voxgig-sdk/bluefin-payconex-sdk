# BluefinPayconex Zig SDK



The Zig SDK for the BluefinPayconex API — an entity-oriented client following idiomatic Zig conventions.

The SDK exposes the API as capitalised, semantic **Entities** — for example `client.account_updater(h.vnull())` — each
carrying a small, uniform set of operations (`list`, `load`, `create`, `update`, `remove`) instead of raw URL
paths and query strings. You work with named resources and verbs, which
keeps the cognitive load low.

> Other languages, the CLI, and MCP server live alongside this one — see
> the [top-level README](../README.md).


## Install
Zig has no central package registry, so this package is distributed as a
git tag (`zig/vX.Y.Z`, see [Releases](https://github.com/voxgig-sdk/bluefin-payconex-sdk/releases)). Add it to
your `build.zig.zon` dependencies, or build from a source checkout:

```bash
cd zig && zig build
```

To depend on it from another project, add the tagged archive to
`build.zig.zon`:

```zig
.dependencies = .{
    .sdk = .{
        .url = "<repo-url>/archive/refs/tags/zig/vX.Y.Z.tar.gz",
        // .hash = "...", // filled in by `zig fetch`
    },
},
```


## Tutorial: your first API call

This tutorial walks through creating a client, listing entities, and
loading a specific record.

### 1. Create a client

```zig
const std = @import("std");
const sdk = @import("sdk");
const h = sdk.h;

const client = sdk.BluefinPayconexSDK.new(h.jo(&.{
    .{ "apikey", h.vstr(std.posix.getenv("BLUEFIN_PAYCONEX_APIKEY") orelse "") },
}));
```

### 3. Load an accountupdatersubscriptionwithresult

AccountUpdaterSubscriptionWithResult is nested under account, so provide the `account_id`.
`load()`'s `.ok` carries the bare record.

```zig
switch (client.account_updater_subscription_with_result(h.vnull()).load(h.jo(&.{.{ "account_id", h.vstr("example_account_id") }, .{ "subscription_id", h.vstr("example_subscription_id") }}), h.vnull())) {
    .ok => |account_updater_subscription_with_result| std.debug.print("{s}\n", .{h.stringify(account_updater_subscription_with_result)}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

### 4. Create, update, and remove

```zig
// Remove
switch (client.account_updater(h.vnull()).remove(h.jo(&.{.{ "account_id", h.vstr("example_account_id") }, .{ "subscription_id", h.vstr("example_subscription_id") }}), h.vnull())) {
    .ok => |_| std.debug.print("removed\n", .{}),
    .err => |e| std.debug.print("remove failed: {s}\n", .{e.msg}),
}
```


## Error handling

Entity operations reject on failure, so wrap them in `try` / `catch`:

```ts
try {
  const threedsecurestatus = await client.ThreeDSecureStatus().load({ '3_d_id': "example", account_id: "example" })
  console.log(threedsecurestatus)
} catch (err) {
  console.error('load failed:', err)
}
```

The low-level `direct()` method does **not** throw — it returns the
value or an `Error`, so check the result before using it:

```ts
const result = await client.direct({
  path: '/api/resource/{id}',
  method: 'GET',
  params: { id: 'example_id' },
})

if (result instanceof Error) {
  throw result
}
```


## How-to guides

### Make a direct HTTP request

For endpoints not covered by entity methods:

```zig
const result = client.direct(h.jo(&.{
    .{ "path", h.vstr("/api/resource/{id}") },
    .{ "method", h.vstr("GET") },
    .{ "params", h.jo(&.{.{ "id", h.vstr("example") }}) },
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
    .{ "path", h.vstr("/api/resource/{id}") },
    .{ "method", h.vstr("DELETE") },
    .{ "params", h.jo(&.{.{ "id", h.vstr("example") }}) },
})) catch unreachable;

std.debug.print("{s}\n", .{h.get_str(fetchdef, "url") orelse ""});
std.debug.print("{s}\n", .{h.get_str(fetchdef, "method") orelse ""});
std.debug.print("{s}\n", .{h.stringify(h.getp(fetchdef, "headers"))});
```

### Use test mode

Create a mock client for unit testing — no server required:

```zig
const client = sdk.test_sdk(h.vnull(), h.vnull());

// Entity ops return an OpResult — .ok carries the record, .err the error.
switch (client.three_d_secure_status(h.vnull()).load(h.vnull(), h.vnull())) {
    .ok => |three_d_secure_status| std.debug.print("{s}\n", .{h.stringify(three_d_secure_status)}), // the mock record
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

### Point at a different server

Override the base URL to reach a local or staging server:

```zig
const client = sdk.BluefinPayconexSDK.new(h.jo(&.{
    .{ "base", h.vstr("http://localhost:8080") },
}));
```

### Run live tests

Create a `.env.local` file at the project root:

```
BLUEFIN_PAYCONEX_TEST_LIVE=TRUE
BLUEFIN_PAYCONEX_APIKEY=<your-key>
```

Then run:

```bash
cd zig && zig build test
```


## Reference

### BluefinPayconexSDK

```zig
const sdk = @import("sdk");
const h = sdk.h;

const client = sdk.BluefinPayconexSDK.new(options);
```

Creates a new SDK client. `options` is a `Value` map (`h.vnull()` for
none) carrying any of the following keys:

| Option | Value type | Description |
| --- | --- | --- |
| `apikey` | `string` | API key for authentication. |
| `base` | `string` | Base URL of the API server. |
| `prefix` | `string` | URL path prefix prepended to all requests. |
| `suffix` | `string` | URL path suffix appended to all requests. |
| `feature` | `map` | Feature activation flags. |
| `system` | `map` | System overrides (e.g. a custom fetcher). |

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
| `account_updater` | `(entopts: Value) *AccountUpdaterEntity` | Create an AccountUpdater entity instance. |
| `account_updater_schedule` | `(entopts: Value) *AccountUpdaterScheduleEntity` | Create an AccountUpdaterSchedule entity instance. |
| `account_updater_schedule_with_result` | `(entopts: Value) *AccountUpdaterScheduleWithResultEntity` | Create an AccountUpdaterScheduleWithResult entity instance. |
| `account_updater_subscription_with_result` | `(entopts: Value) *AccountUpdaterSubscriptionWithResultEntity` | Create an AccountUpdaterSubscriptionWithResult entity instance. |
| `account_updater_update` | `(entopts: Value) *AccountUpdaterUpdateEntity` | Create an AccountUpdaterUpdate entity instance. |
| `api_key` | `(entopts: Value) *ApiKeyEntity` | Create an ApiKey entity instance. |
| `apple_pay_merchant_detail` | `(entopts: Value) *ApplePayMerchantDetailEntity` | Create an ApplePayMerchantDetail entity instance. |
| `apple_pay_session` | `(entopts: Value) *ApplePaySessionEntity` | Create an ApplePaySession entity instance. |
| `dynamic_descriptor` | `(entopts: Value) *DynamicDescriptorEntity` | Create a DynamicDescriptor entity instance. |
| `i_frame_create_instance` | `(entopts: Value) *IFrameCreateInstanceEntity` | Create an IFrameCreateInstance entity instance. |
| `i_frame_instance` | `(entopts: Value) *IFrameInstanceEntity` | Create an IFrameInstance entity instance. |
| `iframe` | `(entopts: Value) *IframeEntity` | Create an Iframe entity instance. |
| `init` | `(entopts: Value) *InitEntity` | Create an Init entity instance. |
| `list_api_key_scopes_entry` | `(entopts: Value) *ListApiKeyScopesEntryEntity` | Create a ListApiKeyScopesEntry entity instance. |
| `payment_iframe` | `(entopts: Value) *PaymentIframeEntity` | Create a PaymentIframe entity instance. |
| `three_d_secure_auth` | `(entopts: Value) *ThreeDSecureAuthEntity` | Create a ThreeDSecureAuth entity instance. |
| `three_d_secure_browser_init` | `(entopts: Value) *ThreeDSecureBrowserInitEntity` | Create a ThreeDSecureBrowserInit entity instance. |
| `three_d_secure_status` | `(entopts: Value) *ThreeDSecureStatusEntity` | Create a ThreeDSecureStatus entity instance. |
| `transaction_detail` | `(entopts: Value) *TransactionDetailEntity` | Create a TransactionDetail entity instance. |
| `webhook` | `(entopts: Value) *WebhookEntity` | Create a Webhook entity instance. |

### Entity interface

All entities share the same interface.

| Method | Signature | Description |
| --- | --- | --- |
| `load` | `(reqmatch: Value, ctrl: Value) OpResult` | Load a single entity by match criteria. |
| `list` | `(reqmatch: Value, ctrl: Value) OpResult` | List entities matching the criteria (`.ok` is a `Value` array). |
| `create` | `(reqdata: Value, ctrl: Value) OpResult` | Create a new entity. |
| `update` | `(reqdata: Value, ctrl: Value) OpResult` | Update an existing entity. |
| `remove` | `(reqmatch: Value, ctrl: Value) OpResult` | Remove an entity. |
| `stream` | `(action: []const u8, args: Value, callopts: Value) []Value` | Run an op through the pipeline and materialise its result items. |
| `data` | `(args: ?Value) Value` | Get entity data (pass a map to set). |
| `matchv` | `(args: ?Value) Value` | Get entity match criteria (pass a map to set). |
| `get_name` | `() []const u8` | Return the entity name. |

### Result shape

Entity operations return an `OpResult` union — `switch` on it: `.ok`
carries the bare result data (a `Value` object for single-entity ops, a
`Value` array for `list`), `.err` carries the branded error pointer.

The `direct()` escape hatch returns a result `Value` map directly (no
error union) — even on a non-2xx response — that you branch on via
`h.get_bool(result, "ok")`:

| Key | Type | Description |
| --- | --- | --- |
| `ok` | `bool` | `true` if the HTTP status is 2xx. |
| `status` | `number` | HTTP status code. |
| `headers` | `map` | Response headers. |
| `data` | `any` | Parsed JSON response body. |

On error, `ok` is `false` and `err` carries the error message.

### Entities

#### AccountUpdater

| Field | Description |
| --- | --- |

Operations: Remove.

API path: `/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/records/{recordId}`

#### AccountUpdaterSchedule

| Field | Description |
| --- | --- |
| `enabled` | Whether the schedule is enabled or disabled |
| `periodDate` | The date that should be used for calculating when a token should be sent to card_sync |
| `periodId` | How often a specified action should happen. |
| `responseFormat` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `tokens` |  |

Operations: Create.

API path: `/api/v4/accounts/{accountId}/account-updater/payconex/subscribe`

#### AccountUpdaterScheduleWithResult

| Field | Description |
| --- | --- |
| `cards` |  |
| `createdAt` | When this record was created |
| `enabled` | Whether the schedule is enabled or disabled |
| `expiry` | The card expiration of the record |
| `id` | The ID of this record |
| `mostRecentUpdate` |  |
| `periodDate` | The date that should be used for calculating when a token should be sent to card_sync |
| `periodId` | How often a specified action should happen. |
| `responseFormat` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `token` | The token that can be used to fetch the real PAN to be updated |
| `tokens` |  |
| `type` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `updatedAt` | When this record was updated |

Operations: Create, List.

API path: `/api/v4/accounts/{accountId}/account-updater/pan/subscribe`

#### AccountUpdaterSubscriptionWithResult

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

Operations: Create, Load, Update.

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

Operations: Load.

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

Operations: Create, List, Load, Remove, Update.

API path: `/api/v4/accounts/{accountId}/api-keys`

#### ApplePayMerchantDetail

| Field | Description |
| --- | --- |
| `domains` | The list of domains registered with ApplePay |
| `merchantUrl` | The Merchant URL |
| `partnerMerchantName` | The display name of the merchant |
| `payconexAccountId` | The Account ID of the account that made the request |

Operations: Create, List.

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

Operations: Create.

API path: `/api/v4/accounts/{accountId}/applePay/session`

#### DynamicDescriptor

| Field | Description |
| --- | --- |
| `city` | City for the dynamic descriptor |
| `descriptor` | Descriptor content |
| `id` | The Alphanumeric ID of the dynamic descriptor |
| `name` | Name of the dynamic descriptor |
| `state` |  |

Operations: Create, List, Load, Remove, Update.

API path: `/api/v4/accounts/{accountId}/dynamic_descriptors`

#### IFrameCreateInstance

| Field | Description |
| --- | --- |
| `amount` | The amount that the payment iFrame is for |
| `currency` |  |
| `customer` |  |
| `initializeTransaction` | Make a tranaction init in the background |
| `label` | A word or short phrase that describes the iframe instance. |
| `language` |  |
| `reference` | Merchant reference. |
| `timeout` | timeout in seconds |
| `tokens` |  |

Operations: Create.

API path: `/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/init`

#### IFrameInstance

| Field | Description |
| --- | --- |
| `id` |  |

Operations: Load.

API path: `/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/{iframeInstanceId}`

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

Operations: Create, List, Load, Update.

API path: `/api/v4/accounts/{accountId}/payment-iframe`

#### Init

| Field | Description |
| --- | --- |
| `customer` |  |
| `description` |  |
| `items` |  |
| `level2` |  |
| `level3` |  |
| `shippingAddress` |  |
| `trace` |  |

Operations: Create.

API path: `/api/v4/accounts/{accountId}/payments/init`

#### ListApiKeyScopesEntry

| Field | Description |
| --- | --- |
| `category` | Scoped category |
| `description` | A short description for the scope |
| `enabled` | Indicates if the scope is enabled. |
| `level` | The scopes level. |
| `scope` | | **Scope** | **Description** | |---------------------------------------|------------------------------------| | `pcx:account_updater:results:read` |View Account Updater results | | `pcx:account_updater:schedules:create` |Create an Account… |

Operations: List.

API path: `/api/v4/api-key-scopes`

#### PaymentIframe

| Field | Description |
| --- | --- |
| `id` |  |

Operations: Remove.

API path: `/api/v4/accounts/{accountId}/payment-iframe/{iframeId}`

#### ThreeDSecureAuth

| Field | Description |
| --- | --- |
| `browser` |  |
| `card` |  |
| `customer` |  |
| `form` |  |
| `purchase` |  |
| `responseCode` | Response code |
| `responseMessage` | Response Message |
| `shipping` |  |
| `threeDSecureChallengeIndicator` |  |
| `trace` |  |
| `transactionID` | 3D Secure Id |

Operations: Create.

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

Operations: Create.

API path: `/api/v4/accounts/{accountId}/3DS/init-card-details`

#### ThreeDSecureStatus

| Field | Description |
| --- | --- |
| `error` |  |
| `info` |  |
| `serverTransactionID` | server transaction id |
| `status` | 3DS Internal status |
| `threeDSecure` |  |
| `threeDSecureId` | 3DSecure transaction id |

Operations: Load.

API path: `/api/v4/accounts/{accountId}/3DS/{resourceId}/status`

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
| `status` | The status of the transaction | Status | Description | | ------------- | --------------------------------------------- | | `APPROVED` | The transaction was approved | | `DECLINED` | The transaction was declined | | `FAILED` | ??? |
| `timestamp` |  |
| `trace` |  |

Operations: Load, Update.

API path: `/api/v4/accounts/{accountId}/payments/{transactionId}`

#### Webhook

| Field | Description |
| --- | --- |
| `event` |  |
| `id` |  |
| `url` | Where we should sent a notification about updates |

Operations: Create, List, Load, Remove, Update.

API path: `/api/v4/accounts/{accountId}/webhooks`



## Entities


### AccountUpdater

Create an instance: `const account_updater = client.account_updater(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `remove(reqmatch, ctrl)` | Remove the matching entity. |

Each operation returns an `OpResult` — `switch` on it: `.ok => |data|`
carries the result `Value`, `.err => |e|` carries the branded error.


### AccountUpdaterSchedule

Create an instance: `const account_updater_schedule = client.account_updater_schedule(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `create(reqdata, ctrl)` | Create a new entity with the given data. |

Each operation returns an `OpResult` — `switch` on it: `.ok => |data|`
carries the result `Value`, `.err => |e|` carries the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `enabled` | `bool` | Whether the schedule is enabled or disabled |
| `periodDate` | `[]const u8` | The date that should be used for calculating when a token should be sent to card_sync |
| `periodId` | `[]const u8` | How often a specified action should happen. |
| `responseFormat` | `[]const u8` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `tokens` | `Value (array)` |  |

#### Example: Create

```zig
switch (client.account_updater_schedule(h.vnull()).create(h.jo(&.{
    .{ "account_id", h.vstr("example_account_id") }, // []const u8
    .{ "periodId", h.vstr("example_periodId") }, // []const u8
    .{ "tokens", h.olist() }, // Value (array)
}), h.vnull())) {
    .ok => |account_updater_schedule| std.debug.print("{s}\n", .{h.stringify(account_updater_schedule)}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```


### AccountUpdaterScheduleWithResult

Create an instance: `const account_updater_schedule_with_result = client.account_updater_schedule_with_result(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `create(reqdata, ctrl)` | Create a new entity with the given data. |
| `list(reqmatch, ctrl)` | List entities, optionally matching the given criteria. |

Each operation returns an `OpResult` — `switch` on it: `.ok => |data|`
carries the result `Value`, `.err => |e|` carries the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `cards` | `Value (array)` |  |
| `createdAt` | `[]const u8` | When this record was created |
| `enabled` | `bool` | Whether the schedule is enabled or disabled |
| `expiry` | `[]const u8` | The card expiration of the record |
| `id` | `[]const u8` | The ID of this record |
| `mostRecentUpdate` | `Value (object)` |  |
| `periodDate` | `[]const u8` | The date that should be used for calculating when a token should be sent to card_sync |
| `periodId` | `[]const u8` | How often a specified action should happen. |
| `responseFormat` | `[]const u8` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `token` | `[]const u8` | The token that can be used to fetch the real PAN to be updated |
| `tokens` | `Value (array)` |  |
| `type` | `[]const u8` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `updatedAt` | `[]const u8` | When this record was updated |

#### Example: List

```zig
switch (client.account_updater_schedule_with_result(h.vnull()).list(h.vnull(), h.vnull())) {
    .ok => |account_updater_schedule_with_results| std.debug.print("{s}\n", .{h.stringify(account_updater_schedule_with_results)}),
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```

#### Example: Create

```zig
switch (client.account_updater_schedule_with_result(h.vnull()).create(h.jo(&.{
    .{ "account_id", h.vstr("example_account_id") }, // []const u8
    .{ "cards", h.olist() }, // Value (array)
    .{ "createdAt", h.vstr("example_createdAt") }, // []const u8
    .{ "id", h.vstr("example_id") }, // []const u8
    .{ "periodId", h.vstr("example_periodId") }, // []const u8
    .{ "token", h.vstr("example_token") }, // []const u8
    .{ "tokens", h.olist() }, // Value (array)
    .{ "type", h.vstr("example_type") }, // []const u8
    .{ "updatedAt", h.vstr("example_updatedAt") }, // []const u8
}), h.vnull())) {
    .ok => |account_updater_schedule_with_result| std.debug.print("{s}\n", .{h.stringify(account_updater_schedule_with_result)}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```


### AccountUpdaterSubscriptionWithResult

Create an instance: `const account_updater_subscription_with_result = client.account_updater_subscription_with_result(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `create(reqdata, ctrl)` | Create a new entity with the given data. |
| `load(reqmatch, ctrl)` | Load a single entity by match criteria. |
| `update(reqdata, ctrl)` | Update an existing entity. |

Each operation returns an `OpResult` — `switch` on it: `.ok => |data|`
carries the result `Value`, `.err => |e|` carries the branded error.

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
switch (client.account_updater_subscription_with_result(h.vnull()).load(h.jo(&.{.{ "account_id", h.vstr("account_id") }, .{ "subscription_id", h.vstr("subscription_id") }}), h.vnull())) {
    .ok => |account_updater_subscription_with_result| std.debug.print("{s}\n", .{h.stringify(account_updater_subscription_with_result)}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

#### Example: Create

```zig
switch (client.account_updater_subscription_with_result(h.vnull()).create(h.jo(&.{
    .{ "account_id", h.vstr("example_account_id") }, // []const u8
    .{ "subscription_id", h.vstr("example_subscription_id") }, // []const u8
}), h.vnull())) {
    .ok => |account_updater_subscription_with_result| std.debug.print("{s}\n", .{h.stringify(account_updater_subscription_with_result)}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```


### AccountUpdaterUpdate

Create an instance: `const account_updater_update = client.account_updater_update(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `load(reqmatch, ctrl)` | Load a single entity by match criteria. |

Each operation returns an `OpResult` — `switch` on it: `.ok => |data|`
carries the result `Value`, `.err => |e|` carries the branded error.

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

#### Example: Load

```zig
switch (client.account_updater_update(h.vnull()).load(h.jo(&.{.{ "id", h.vstr("account_updater_update_id") }, .{ "account_id", h.vstr("account_id") }}), h.vnull())) {
    .ok => |account_updater_update| std.debug.print("{s}\n", .{h.stringify(account_updater_update)}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```


### ApiKey

Create an instance: `const api_key = client.api_key(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `create(reqdata, ctrl)` | Create a new entity with the given data. |
| `list(reqmatch, ctrl)` | List entities, optionally matching the given criteria. |
| `load(reqmatch, ctrl)` | Load a single entity by match criteria. |
| `remove(reqmatch, ctrl)` | Remove the matching entity. |
| `update(reqdata, ctrl)` | Update an existing entity. |

Each operation returns an `OpResult` — `switch` on it: `.ok => |data|`
carries the result `Value`, `.err => |e|` carries the branded error.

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
    .ok => |api_key| std.debug.print("{s}\n", .{h.stringify(api_key)}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

#### Example: List

```zig
switch (client.api_key(h.vnull()).list(h.vnull(), h.vnull())) {
    .ok => |api_keys| std.debug.print("{s}\n", .{h.stringify(api_keys)}),
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```

#### Example: Create

```zig
switch (client.api_key(h.vnull()).create(h.jo(&.{
    .{ "account_id", h.vstr("example_account_id") }, // []const u8
}), h.vnull())) {
    .ok => |api_key| std.debug.print("{s}\n", .{h.stringify(api_key)}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```


### ApplePayMerchantDetail

Create an instance: `const apple_pay_merchant_detail = client.apple_pay_merchant_detail(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `create(reqdata, ctrl)` | Create a new entity with the given data. |
| `list(reqmatch, ctrl)` | List entities, optionally matching the given criteria. |

Each operation returns an `OpResult` — `switch` on it: `.ok => |data|`
carries the result `Value`, `.err => |e|` carries the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `domains` | `Value (array)` | The list of domains registered with ApplePay |
| `merchantUrl` | `[]const u8` | The Merchant URL |
| `partnerMerchantName` | `[]const u8` | The display name of the merchant |
| `payconexAccountId` | `[]const u8` | The Account ID of the account that made the request |

#### Example: List

```zig
switch (client.apple_pay_merchant_detail(h.vnull()).list(h.vnull(), h.vnull())) {
    .ok => |apple_pay_merchant_details| std.debug.print("{s}\n", .{h.stringify(apple_pay_merchant_details)}),
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```

#### Example: Create

```zig
switch (client.apple_pay_merchant_detail(h.vnull()).create(h.jo(&.{
    .{ "account_id", h.vnum(1) }, // i64
    .{ "domains", h.olist() }, // Value (array)
    .{ "merchantUrl", h.vstr("example_merchantUrl") }, // []const u8
    .{ "payconexAccountId", h.vstr("example_payconexAccountId") }, // []const u8
}), h.vnull())) {
    .ok => |apple_pay_merchant_detail| std.debug.print("{s}\n", .{h.stringify(apple_pay_merchant_detail)}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```


### ApplePaySession

Create an instance: `const apple_pay_session = client.apple_pay_session(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `create(reqdata, ctrl)` | Create a new entity with the given data. |

Each operation returns an `OpResult` — `switch` on it: `.ok => |data|`
carries the result `Value`, `.err => |e|` carries the branded error.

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
    .ok => |apple_pay_session| std.debug.print("{s}\n", .{h.stringify(apple_pay_session)}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```


### DynamicDescriptor

Create an instance: `const dynamic_descriptor = client.dynamic_descriptor(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `create(reqdata, ctrl)` | Create a new entity with the given data. |
| `list(reqmatch, ctrl)` | List entities, optionally matching the given criteria. |
| `load(reqmatch, ctrl)` | Load a single entity by match criteria. |
| `remove(reqmatch, ctrl)` | Remove the matching entity. |
| `update(reqdata, ctrl)` | Update an existing entity. |

Each operation returns an `OpResult` — `switch` on it: `.ok => |data|`
carries the result `Value`, `.err => |e|` carries the branded error.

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
    .ok => |dynamic_descriptor| std.debug.print("{s}\n", .{h.stringify(dynamic_descriptor)}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

#### Example: List

```zig
switch (client.dynamic_descriptor(h.vnull()).list(h.vnull(), h.vnull())) {
    .ok => |dynamic_descriptors| std.debug.print("{s}\n", .{h.stringify(dynamic_descriptors)}),
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```

#### Example: Create

```zig
switch (client.dynamic_descriptor(h.vnull()).create(h.jo(&.{
    .{ "account_id", h.vstr("example_account_id") }, // []const u8
}), h.vnull())) {
    .ok => |dynamic_descriptor| std.debug.print("{s}\n", .{h.stringify(dynamic_descriptor)}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```


### IFrameCreateInstance

Create an instance: `const i_frame_create_instance = client.i_frame_create_instance(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `create(reqdata, ctrl)` | Create a new entity with the given data. |

Each operation returns an `OpResult` — `switch` on it: `.ok => |data|`
carries the result `Value`, `.err => |e|` carries the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `amount` | `[]const u8` | The amount that the payment iFrame is for |
| `currency` | `[]const u8` |  |
| `customer` | `Value (object)` |  |
| `initializeTransaction` | `bool` | Make a tranaction init in the background |
| `label` | `[]const u8` | A word or short phrase that describes the iframe instance. |
| `language` | `[]const u8` |  |
| `reference` | `[]const u8` | Merchant reference. |
| `timeout` | `f64` | timeout in seconds |
| `tokens` | `Value (array)` |  |

#### Example: Create

```zig
switch (client.i_frame_create_instance(h.vnull()).create(h.jo(&.{
    .{ "account_id", h.vstr("example_account_id") }, // []const u8
    .{ "payment_iframe_id", h.vstr("example_payment_iframe_id") }, // []const u8
    .{ "label", h.vstr("example_label") }, // []const u8
}), h.vnull())) {
    .ok => |i_frame_create_instance| std.debug.print("{s}\n", .{h.stringify(i_frame_create_instance)}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```


### IFrameInstance

Create an instance: `const i_frame_instance = client.i_frame_instance(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `load(reqmatch, ctrl)` | Load a single entity by match criteria. |

Each operation returns an `OpResult` — `switch` on it: `.ok => |data|`
carries the result `Value`, `.err => |e|` carries the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `id` | `[]const u8` |  |

#### Example: Load

```zig
switch (client.i_frame_instance(h.vnull()).load(h.jo(&.{.{ "id", h.vstr("i_frame_instance_id") }, .{ "account_id", h.vstr("account_id") }, .{ "payment_iframe_id", h.vstr("payment_iframe_id") }}), h.vnull())) {
    .ok => |i_frame_instance| std.debug.print("{s}\n", .{h.stringify(i_frame_instance)}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```


### Iframe

Create an instance: `const iframe = client.iframe(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `create(reqdata, ctrl)` | Create a new entity with the given data. |
| `list(reqmatch, ctrl)` | List entities, optionally matching the given criteria. |
| `load(reqmatch, ctrl)` | Load a single entity by match criteria. |
| `update(reqdata, ctrl)` | Update an existing entity. |

Each operation returns an `OpResult` — `switch` on it: `.ok => |data|`
carries the result `Value`, `.err => |e|` carries the branded error.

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
    .ok => |iframe| std.debug.print("{s}\n", .{h.stringify(iframe)}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

#### Example: List

```zig
switch (client.iframe(h.vnull()).list(h.vnull(), h.vnull())) {
    .ok => |iframes| std.debug.print("{s}\n", .{h.stringify(iframes)}),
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
    .ok => |iframe| std.debug.print("{s}\n", .{h.stringify(iframe)}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```


### Init

Create an instance: `const init = client.init(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `create(reqdata, ctrl)` | Create a new entity with the given data. |

Each operation returns an `OpResult` — `switch` on it: `.ok => |data|`
carries the result `Value`, `.err => |e|` carries the branded error.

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
switch (client.init(h.vnull()).create(h.jo(&.{
    .{ "account_id", h.vstr("example_account_id") }, // []const u8
    .{ "shippingAddress", h.omap() }, // Value (object)
}), h.vnull())) {
    .ok => |init| std.debug.print("{s}\n", .{h.stringify(init)}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```


### ListApiKeyScopesEntry

Create an instance: `const list_api_key_scopes_entry = client.list_api_key_scopes_entry(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `list(reqmatch, ctrl)` | List entities, optionally matching the given criteria. |

Each operation returns an `OpResult` — `switch` on it: `.ok => |data|`
carries the result `Value`, `.err => |e|` carries the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `category` | `[]const u8` | Scoped category |
| `description` | `[]const u8` | A short description for the scope |
| `enabled` | `bool` | Indicates if the scope is enabled. |
| `level` | `i64` | The scopes level. |
| `scope` | `[]const u8` | | **Scope** | **Description** | |---------------------------------------|------------------------------------| | `pcx:account_updater:results:read` |View Account Updater results | | `pcx:account_updater:schedules:create` |Create an Account… |

#### Example: List

```zig
switch (client.list_api_key_scopes_entry(h.vnull()).list(h.vnull(), h.vnull())) {
    .ok => |list_api_key_scopes_entrys| std.debug.print("{s}\n", .{h.stringify(list_api_key_scopes_entrys)}),
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```


### PaymentIframe

Create an instance: `const payment_iframe = client.payment_iframe(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `remove(reqmatch, ctrl)` | Remove the matching entity. |

Each operation returns an `OpResult` — `switch` on it: `.ok => |data|`
carries the result `Value`, `.err => |e|` carries the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `id` | `[]const u8` |  |


### ThreeDSecureAuth

Create an instance: `const three_d_secure_auth = client.three_d_secure_auth(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `create(reqdata, ctrl)` | Create a new entity with the given data. |

Each operation returns an `OpResult` — `switch` on it: `.ok => |data|`
carries the result `Value`, `.err => |e|` carries the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `browser` | `Value (object)` |  |
| `card` | `Value (object)` |  |
| `customer` | `Value (object)` |  |
| `form` | `Value` |  |
| `purchase` | `Value (object)` |  |
| `responseCode` | `[]const u8` | Response code |
| `responseMessage` | `[]const u8` | Response Message |
| `shipping` | `Value (object)` |  |
| `threeDSecureChallengeIndicator` | `[]const u8` |  |
| `trace` | `Value (object)` |  |
| `transactionID` | `[]const u8` | 3D Secure Id |

#### Example: Create

```zig
switch (client.three_d_secure_auth(h.vnull()).create(h.jo(&.{
    .{ "3_d_id", h.vstr("example_3_d_id") }, // []const u8
    .{ "account_id", h.vstr("example_account_id") }, // []const u8
    .{ "browser", h.omap() }, // Value (object)
    .{ "card", h.omap() }, // Value (object)
    .{ "purchase", h.omap() }, // Value (object)
    .{ "shipping", h.omap() }, // Value (object)
}), h.vnull())) {
    .ok => |three_d_secure_auth| std.debug.print("{s}\n", .{h.stringify(three_d_secure_auth)}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```


### ThreeDSecureBrowserInit

Create an instance: `const three_d_secure_browser_init = client.three_d_secure_browser_init(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `create(reqdata, ctrl)` | Create a new entity with the given data. |

Each operation returns an `OpResult` — `switch` on it: `.ok => |data|`
carries the result `Value`, `.err => |e|` carries the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `acsResultUrl` | `[]const u8` | acs result checker url |
| `acsUrl` | `[]const u8` | acs url |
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
    .ok => |three_d_secure_browser_init| std.debug.print("{s}\n", .{h.stringify(three_d_secure_browser_init)}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```


### ThreeDSecureStatus

Create an instance: `const three_d_secure_status = client.three_d_secure_status(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `load(reqmatch, ctrl)` | Load a single entity by match criteria. |

Each operation returns an `OpResult` — `switch` on it: `.ok => |data|`
carries the result `Value`, `.err => |e|` carries the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `error` | `Value (object)` |  |
| `info` | `Value (object)` |  |
| `serverTransactionID` | `[]const u8` | server transaction id |
| `status` | `[]const u8` | 3DS Internal status |
| `threeDSecure` | `Value (object)` |  |
| `threeDSecureId` | `[]const u8` | 3DSecure transaction id |

#### Example: Load

```zig
switch (client.three_d_secure_status(h.vnull()).load(h.jo(&.{.{ "3_d_id", h.vstr("3_d_id") }, .{ "account_id", h.vstr("account_id") }}), h.vnull())) {
    .ok => |three_d_secure_status| std.debug.print("{s}\n", .{h.stringify(three_d_secure_status)}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```


### TransactionDetail

Create an instance: `const transaction_detail = client.transaction_detail(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `load(reqmatch, ctrl)` | Load a single entity by match criteria. |
| `update(reqdata, ctrl)` | Update an existing entity. |

Each operation returns an `OpResult` — `switch` on it: `.ok => |data|`
carries the result `Value`, `.err => |e|` carries the branded error.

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
| `status` | `[]const u8` | The status of the transaction | Status | Description | | ------------- | --------------------------------------------- | | `APPROVED` | The transaction was approved | | `DECLINED` | The transaction was declined | | `FAILED` | ??? |
| `timestamp` | `[]const u8` |  |
| `trace` | `Value (object)` |  |

#### Example: Load

```zig
switch (client.transaction_detail(h.vnull()).load(h.jo(&.{.{ "account_id", h.vstr("account_id") }, .{ "transaction_id", h.vstr("transaction_id") }}), h.vnull())) {
    .ok => |transaction_detail| std.debug.print("{s}\n", .{h.stringify(transaction_detail)}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```


### Webhook

Create an instance: `const webhook = client.webhook(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `create(reqdata, ctrl)` | Create a new entity with the given data. |
| `list(reqmatch, ctrl)` | List entities, optionally matching the given criteria. |
| `load(reqmatch, ctrl)` | Load a single entity by match criteria. |
| `remove(reqmatch, ctrl)` | Remove the matching entity. |
| `update(reqdata, ctrl)` | Update an existing entity. |

Each operation returns an `OpResult` — `switch` on it: `.ok => |data|`
carries the result `Value`, `.err => |e|` carries the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `event` | `[]const u8` |  |
| `id` | `[]const u8` |  |
| `url` | `[]const u8` | Where we should sent a notification about updates |

#### Example: Load

```zig
switch (client.webhook(h.vnull()).load(h.jo(&.{.{ "id", h.vstr("webhook_id") }, .{ "account_id", h.vstr("account_id") }}), h.vnull())) {
    .ok => |webhook| std.debug.print("{s}\n", .{h.stringify(webhook)}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

#### Example: List

```zig
switch (client.webhook(h.vnull()).list(h.vnull(), h.vnull())) {
    .ok => |webhooks| std.debug.print("{s}\n", .{h.stringify(webhooks)}),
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
    .ok => |webhook| std.debug.print("{s}\n", .{h.stringify(webhook)}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```

## Features

This SDK ships 12 optional features. Each is **inactive until you
switch it on**, so an SDK you have not configured behaves exactly as if none of
them existed — no retries, no cache, no logging, no measurable overhead.

Activate a feature by name in the client options, alongside the options shown
above:

| Feature | What it does |
|---|---|
| [`audit`](#audit) | Structured audit trail of operations |
| [`clienttrack`](#clienttrack) | Client identity and per-request correlation headers |
| [`debug`](#debug) | Request/response capture ring buffer for debugging |
| [`idempotency`](#idempotency) | Idempotency keys for safe retries of mutating operations |
| [`log`](#log) | Structured request and response logging |
| [`metrics`](#metrics) | Statistics capture: per-operation counters and latency |
| [`paging`](#paging) | Pagination signals for list operations |
| [`ratelimit`](#ratelimit) | Client-side rate limiting via a token bucket |
| [`retry`](#retry) | Automatic retry of transient failures with exponential backoff |
| [`telemetry`](#telemetry) | Distributed tracing spans with W3C trace-context propagation |
| [`test`](#test) | In-memory mock transport for testing without a live server |
| [`timeout`](#timeout) | Per-request timeout with transport abort |

> **Order matters for `ratelimit`, `retry`, `timeout`.** These wrap the
> transport, so each one wraps whatever is already installed: the order you
> activate them in IS the nesting order. Activating them as an ordered list
> rather than a map is what fixes that order.

### audit

Structured audit trail of operations.

| Option | Default |
|---|---|
| `active` | `false` |
| `actor` | `'anonymous'` |
| `max` | `1000` |

Set `feature.audit.active` to enable it, then override any of the options above.

### clienttrack

Client identity and per-request correlation headers.

| Option | Default |
|---|---|
| `active` | `false` |
| `clientVersion` | `'0.0.1'` |

Set `feature.clienttrack.active` to enable it, then override any of the options above.

### debug

Request/response capture ring buffer for debugging.

| Option | Default |
|---|---|
| `active` | `false` |
| `max` | `100` |
| `redact` | `['authorization', 'cookie', 'set-cookie', 'api-key', 'apikey', 'x-api-key', 'idempotency-key']` |

Set `feature.debug.active` to enable it, then override any of the options above.

### idempotency

Idempotency keys for safe retries of mutating operations.

| Option | Default |
|---|---|
| `active` | `false` |
| `header` | `'Idempotency-Key'` |
| `methods` | `['POST', 'PUT', 'PATCH', 'DELETE']` |
| `ops` | `['create', 'update', 'remove']` |

Set `feature.idempotency.active` to enable it, then override any of the options above.

### log

Structured request and response logging.

| Option | Default |
|---|---|
| `active` | `true` |

Set `feature.log.active` to enable it, then override any of the options above.

### metrics

Statistics capture: per-operation counters and latency.

| Option | Default |
|---|---|
| `active` | `false` |

Set `feature.metrics.active` to enable it, then override any of the options above.

### paging

Pagination signals for list operations.

| Option | Default |
|---|---|
| `active` | `false` |
| `afterVar` | `'after'` |
| `cursorParam` | `'cursor'` |
| `firstVar` | `'first'` |
| `limitParam` | `'limit'` |
| `pageParam` | `'page'` |
| `startPage` | `1` |

Set `feature.paging.active` to enable it, then override any of the options above.

### ratelimit

Client-side rate limiting via a token bucket.

| Option | Default |
|---|---|
| `active` | `false` |
| `burst` | `5` |
| `rate` | `5` |

Set `feature.ratelimit.active` to enable it, then override any of the options above.

`ratelimit` wraps the transport, so its position among the other
transport features decides what it sees. A feature activated later wraps one
activated earlier.

### retry

Automatic retry of transient failures with exponential backoff.

| Option | Default |
|---|---|
| `active` | `false` |
| `factor` | `2` |
| `maxDelay` | `2000` |
| `minDelay` | `50` |
| `retries` | `2` |
| `statuses` | `[408, 425, 429, 500, 502, 503, 504]` |

Set `feature.retry.active` to enable it, then override any of the options above.

`retry` wraps the transport, so its position among the other
transport features decides what it sees. A feature activated later wraps one
activated earlier.

### telemetry

Distributed tracing spans with W3C trace-context propagation.

| Option | Default |
|---|---|
| `active` | `false` |

Set `feature.telemetry.active` to enable it, then override any of the options above.

### test

In-memory mock transport for testing without a live server.

| Option | Default |
|---|---|
| `active` | `false` |

Set `feature.test.active` to enable it, then override any of the options above.

### timeout

Per-request timeout with transport abort.

| Option | Default |
|---|---|
| `active` | `false` |
| `ms` | `30000` |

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

- **PrePoint**: Resolves which API endpoint to call based on the
  operation name and entity configuration.
- **PreSpec**: Builds the HTTP spec — URL, method, headers, body —
  from the resolved point and the caller's parameters.
- **PreRequest**: Sends the HTTP request. Features can intercept here
  to replace the transport (as TestFeature does with mocks).
- **PreResponse**: Parses the raw HTTP response.
- **PreResult**: Extracts the business data from the parsed response.
- **PreDone**: Final stage before returning to the caller. Entity
  state (match, data) is updated here.

If any stage errors, the pipeline short-circuits and the error surfaces
to the caller — see [Error handling](#error-handling) for how that looks
in this language.

### Features and hooks

Features are the extension mechanism. A feature is an object with a
`hooks` map. Each hook key is a pipeline stage name, and the value is
a function that receives the context.

The SDK ships with built-in features:

- **AuditFeature**: Structured audit trail of operations
- **ClienttrackFeature**: Client identity and per-request correlation headers
- **DebugFeature**: Request/response capture ring buffer for debugging
- **IdempotencyFeature**: Idempotency keys for safe retries of mutating operations
- **LogFeature**: Structured request and response logging
- **MetricsFeature**: Statistics capture: per-operation counters and latency
- **PagingFeature**: Pagination signals for list operations
- **RatelimitFeature**: Client-side rate limiting via a token bucket
- **RetryFeature**: Automatic retry of transient failures with exponential backoff
- **TelemetryFeature**: Distributed tracing spans with W3C trace-context propagation
- **TestFeature**: In-memory mock transport for testing without a live server
- **TimeoutFeature**: Per-request timeout with transport abort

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
├── feature/                     -- Built-in features (base, test, log)
├── utility/                     -- Utilities + the vendored voxgig struct port
└── test/                        -- Test suites
```

The public API is re-exported from `root.zig`, so `@import("sdk")` reaches
the SDK client, `Value`, and the `h` (helpers) namespace directly. Import
entity or utility modules only when needed.

### Entity state

Entity instances are stateful. After a successful `load`, the entity
stores the returned data and match criteria internally. Subsequent
calls on the same instance can rely on this state.

```ts
const threedsecurestatus = client.ThreeDSecureStatus()
await threedsecurestatus.load({ '3_d_id': "example", account_id: "example" })

// threedsecurestatus.data() now returns the threedsecurestatus data from the last `load`
// threedsecurestatus.match() returns the last match criteria
```

Call `make()` to create a fresh instance with the same configuration
but no stored state.

### Direct vs entity access

The entity interface handles URL construction, parameter placement,
and response parsing automatically. Use it for standard CRUD operations.

The `direct` method gives full control over the HTTP request. Use it
for non-standard endpoints, bulk operations, or any path not modelled
as an entity. The `prepare` method is useful for debugging — it
shows exactly what `direct` would send.


## Full Reference

See [REFERENCE.md](REFERENCE.md) for complete API reference
documentation including all method signatures, entity field schemas,
and detailed usage examples.
