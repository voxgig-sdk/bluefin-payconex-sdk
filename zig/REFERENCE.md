# BluefinPayconex Zig SDK Reference

Complete API reference for the BluefinPayconex Zig SDK.


## BluefinPayconexSDK

### Constructor

```zig
const std = @import("std");
const sdk = @import("sdk");
const h = sdk.h;

const client = switch (sdk.BluefinPayconexSDK.new(options)) {
    .ok => |c| c,
    .err => |e| std.debug.panic("{s}", .{e.msg}),
};
```

Create a new SDK client instance. `options` is a `Value` map
(`h.vnull()` for none).

**Parameters:**

| Key | Value type | Description |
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


### Servers

The API declares these servers. Pass a name from the table as the `server`
option to send each request to that server's URL. A `base` option wins over
it, and with neither the client uses the first server.

| Name | URL |
| --- | --- |
| `prod` | `https://api.payconex.net/` |
| `cert` | `https://api-cert.payconex.net` |


### Static Functions

#### `test_sdk(testopts: Value, sdkopts: Value) *BluefinPayconexSDK`

Create a test client with mock features active. Both arguments may be
`h.vnull()`.

```zig
const client = sdk.test_sdk(h.vnull(), h.vnull());
```


### Instance Methods

#### `account(entopts: Value) *AccountEntity`

Create a new `AccountEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `account_updater_schedule_with_result(entopts: Value) *AccountUpdaterScheduleWithResultEntity`

Create a new `AccountUpdaterScheduleWithResultEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `account_updater_subscription_with_result(entopts: Value) *AccountUpdaterSubscriptionWithResultEntity`

Create a new `AccountUpdaterSubscriptionWithResultEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `account_updater_update(entopts: Value) *AccountUpdaterUpdateEntity`

Create a new `AccountUpdaterUpdateEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `api_key(entopts: Value) *ApiKeyEntity`

Create a new `ApiKeyEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `api_key_scope(entopts: Value) *ApiKeyScopeEntity`

Create a new `ApiKeyScopeEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `apple_pay_merchant_detail(entopts: Value) *ApplePayMerchantDetailEntity`

Create a new `ApplePayMerchantDetailEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `apple_pay_session(entopts: Value) *ApplePaySessionEntity`

Create a new `ApplePaySessionEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `dynamic_descriptor(entopts: Value) *DynamicDescriptorEntity`

Create a new `DynamicDescriptorEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `iframe(entopts: Value) *IframeEntity`

Create a new `IframeEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `iframe_instance(entopts: Value) *IframeInstanceEntity`

Create a new `IframeInstanceEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `n3_d(entopts: Value) *N3DEntity`

Create a new `N3DEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `record(entopts: Value) *RecordEntity`

Create a new `RecordEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `subscription(entopts: Value) *SubscriptionEntity`

Create a new `SubscriptionEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `three_d_secure_browser_authenticate(entopts: Value) *ThreeDSecureBrowserAuthenticateEntity`

Create a new `ThreeDSecureBrowserAuthenticateEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `three_d_secure_browser_init(entopts: Value) *ThreeDSecureBrowserInitEntity`

Create a new `ThreeDSecureBrowserInitEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `transaction_detail(entopts: Value) *TransactionDetailEntity`

Create a new `TransactionDetailEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `transaction_meta(entopts: Value) *TransactionMetaEntity`

Create a new `TransactionMetaEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `webhook(entopts: Value) *WebhookEntity`

Create a new `WebhookEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `options_map() Value`

Return a deep copy of the current SDK options.

#### `get_utility() *Utility`

Return a copy of the SDK utility object.

#### `direct(fetchargs: Value) Value`

Make a direct HTTP request to any API endpoint. Returns a result `Value`
map with `ok`, `status`, `headers`, `data`, and `text` (or `err` on failure).
This escape hatch returns a map even on a non-2xx response — branch on
`h.get_bool(result, "ok")`.

**Parameters (`fetchargs` map keys):**

| Key | Value type | Description |
| --- | --- | --- |
| `path` | `string` | URL path with optional `{param}` placeholders. |
| `method` | `string` | HTTP method (default: `"GET"`). |
| `params` | `map` | Path parameter values. |
| `query` | `map` | Query string parameters. |
| `headers` | `map` | Request headers (merged with defaults). |
| `body` | `any` | Request body (maps are JSON-serialized). |

#### `prepare(fetchargs: Value) E!Value`

Prepare a fetch definition without sending. Returns the fetchdef (use
`catch`/`try` to handle the error union).


---

## AccountEntity

```zig
const account = client.account(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `[]const u8` | No |  |

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## AccountUpdaterScheduleWithResultEntity

```zig
const account_updater_schedule_with_result = client.account_updater_schedule_with_result(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `createdAt` | `[]const u8` | Yes | When this record was created |
| `enabled` | `bool` | Yes | Whether this record is enabled or not |
| `expiry` | `[]const u8` | No | The card expiration of the record |
| `id` | `[]const u8` | Yes | The ID of this record |
| `mostRecentUpdate` | `Value (object)` | No |  |
| `token` | `[]const u8` | Yes | The token that can be used to fetch the real PAN to be updated |
| `type` | `[]const u8` | Yes | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `updatedAt` | `[]const u8` | Yes | When this record was updated |

### Operations

#### `list(reqmatch: Value, ctrl: Value) EntListResult`

List entities matching the given criteria. The match must include `account_id`, `schedule_id`. `.ok` is a slice of entities, one per record.

```zig
switch (client.account_updater_schedule_with_result(h.vnull()).list(h.jo(&.{.{ "account_id", h.vstr("example") }, .{ "schedule_id", h.vstr("example") }}), h.vnull())) {
    .ok => |results| {
        for (results) |result| {
            std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## AccountUpdaterSubscriptionWithResultEntity

```zig
const account_updater_subscription_with_result = client.account_updater_subscription_with_result(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `account_updater_pan_updates` | `Value (array)` | No | Details about the subscription to create |
| `createdAt` | `[]const u8` | No | When this schedule was created |
| `enabled` | `bool` | No | Whether this schedule is enabled or not |
| `id` | `[]const u8` | No | The ID of the schedule |
| `periodDate` | `[]const u8` | No | The date that should be used to calculate when a schedule should run |
| `periodId` | `[]const u8` | No | How often a specified action should happen. |
| `records` | `Value (array)` | No |  |
| `responseFormat` | `[]const u8` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `[]const u8` | No | The ShieldConex template reference |
| `updatedAt` | `[]const u8` | No | When this record was last updated |

### Operations

#### `create(reqdata: Value, ctrl: Value) EntResult`

Create a new entity with the given data. `.ok` carries the created entity.

```zig
switch (client.account_updater_subscription_with_result(h.vnull()).create(h.jo(&.{
    .{ "account_id", h.vstr("example_account_id") }, // []const u8
    .{ "subscription_id", h.vstr("example_subscription_id") }, // []const u8
}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## AccountUpdaterUpdateEntity

```zig
const account_updater_update = client.account_updater_update(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `accountUpdaterScheduleRecordId` | `[]const u8` | No | The Account Updater Schedule record associated with this update |
| `format` | `[]const u8` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `id` | `[]const u8` | No | The ID of this specific update |
| `newExpiry` | `[]const u8` | No | The new expiry that was fetched from the Account Updater |
| `newToken` | `[]const u8` | No | The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, or a raw PAN, depending on the requested format) |
| `oldExpiry` | `[]const u8` | No | The old expiry from before the update happened |
| `oldToken` | `[]const u8` | No | The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, depending on how the schedule was created) |
| `recurringSchedules` | `Value (array)` | No | The list of PayConex recurring schedules associated with this update |
| `status` | `[]const u8` | No | The status that was returned for a specific update request from the AccountUpdater Service. |
| `updateId` | `[]const u8` | No | The ID linking updates together |
| `updatedAt` | `[]const u8` | No | The time that the record was updated at |

### Operations

#### `list(reqmatch: Value, ctrl: Value) EntListResult`

List entities matching the given criteria. The match must include `account_id`, `update_id`. `.ok` is a slice of entities, one per record.

```zig
switch (client.account_updater_update(h.vnull()).list(h.jo(&.{.{ "account_id", h.vstr("example") }, .{ "update_id", h.vstr("example") }}), h.vnull())) {
    .ok => |results| {
        for (results) |result| {
            std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## ApiKeyEntity

```zig
const api_key = client.api_key(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `accounts` | `Value (array)` | No |  |
| `enabled` | `bool` | No | Indicates if the key is enabled. |
| `expiresAt` | `[]const u8` | No | Timestamp at which point this API Key will expire. |
| `expiresIn` | `[]const u8` | No | How long this key should live for. |
| `id` | `[]const u8` | No | The ID of this APIKey |
| `label` | `[]const u8` | No | A word or short phrase that describes an API Key. |
| `methods` | `Value (array)` | No |  |
| `scopes` | `Value (array)` | No |  |
| `secret` | `[]const u8` | No | Secret Key. |

### Field Usage by Operation

| Field | load | list | create | update | remove |
| --- | --- | --- | --- | --- | --- |
| `accounts` | - | - | - | - | - |
| `enabled` | - | - | - | - | - |
| `expiresAt` | - | - | - | - | - |
| `expiresIn` | - | - | - | - | - |
| `id` | - | - | - | - | - |
| `label` | - | - | Yes | - | - |
| `methods` | - | - | - | - | - |
| `scopes` | - | - | Yes | - | - |
| `secret` | - | - | - | - | - |

### Operations

#### `list(reqmatch: Value, ctrl: Value) EntListResult`

List entities matching the given criteria. The match must include `account_id`. `.ok` is a slice of entities, one per record.

```zig
switch (client.api_key(h.vnull()).list(h.jo(&.{.{ "account_id", h.vstr("example") }}), h.vnull())) {
    .ok => |results| {
        for (results) |result| {
            std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```

#### `load(reqmatch: Value, ctrl: Value) EntResult`

Load a single entity matching the given criteria. `.ok` carries the entity, whose record `asEntity().data(null)` reads, and `.err` the branded error.

```zig
switch (client.api_key(h.vnull()).load(h.jo(&.{.{ "id", h.vstr("api_key_id") }, .{ "account_id", h.vstr("account_id") }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

#### `create(reqdata: Value, ctrl: Value) EntResult`

Create a new entity with the given data. `.ok` carries the created entity.

```zig
switch (client.api_key(h.vnull()).create(h.jo(&.{
    .{ "account_id", h.vstr("example_account_id") }, // []const u8
    .{ "label", h.vstr("example_label") }, // []const u8
    .{ "scopes", h.olist() }, // Value (array)
}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```

#### `update(reqdata: Value, ctrl: Value) EntResult`

Update an existing entity. The data must include the entity `id`. `.ok` carries the updated entity.

```zig
switch (client.api_key(h.vnull()).update(h.jo(&.{
    .{ "id", h.vstr("api_key_id") },
    .{ "account_id", h.vstr("account_id") },
    // Fields to update
}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("update failed: {s}\n", .{e.msg}),
}
```

#### `remove(reqmatch: Value, ctrl: Value) EntResult`

Remove the entity matching the given criteria. `.ok` carries the entity, marked as deleted, and `.err` the branded error.

```zig
switch (client.api_key(h.vnull()).remove(h.jo(&.{.{ "id", h.vstr("api_key_id") }, .{ "account_id", h.vstr("account_id") }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("remove failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## ApiKeyScopeEntity

```zig
const api_key_scope = client.api_key_scope(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `category` | `[]const u8` | No | Scoped category |
| `description` | `[]const u8` | No | A short description for the scope |
| `enabled` | `bool` | No | Indicates if the scope is enabled. |
| `level` | `i64` | No | The scopes level. |
| `scope` | `[]const u8` | No | \| **Scope** \| **Description** \| \|---------------------------------------\|------------------------------------\| \| `pcx:account_updater:results:read` \|View Account Updater results \| \| `pcx:account_updater:schedules:create` \|Create an… |

### Operations

#### `list(reqmatch: Value, ctrl: Value) EntListResult`

List entities matching the given criteria. The match is optional — pass `h.vnull()` to list all records. `.ok` is a slice of entities, one per record.

```zig
switch (client.api_key_scope(h.vnull()).list(h.vnull(), h.vnull())) {
    .ok => |results| {
        for (results) |result| {
            std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## ApplePayMerchantDetailEntity

```zig
const apple_pay_merchant_detail = client.apple_pay_merchant_detail(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `domains` | `Value (array)` | Yes | The list of domains registered with ApplePay |
| `merchantUrl` | `[]const u8` | Yes | The Merchant URL |
| `partnerMerchantName` | `[]const u8` | No | The display name of the merchant |
| `payconexAccountId` | `[]const u8` | Yes | The Account ID of the account that made the request |

### Field Usage by Operation

| Field | load | create |
| --- | --- | --- |
| `domains` | - | - |
| `merchantUrl` | - | Yes |
| `partnerMerchantName` | - | - |
| `payconexAccountId` | - | - |

### Operations

#### `load(reqmatch: Value, ctrl: Value) EntResult`

Load a single entity matching the given criteria. `.ok` carries the entity, whose record `asEntity().data(null)` reads, and `.err` the branded error.

```zig
switch (client.apple_pay_merchant_detail(h.vnull()).load(h.jo(&.{.{ "account_id", h.vnum(1) }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

#### `create(reqdata: Value, ctrl: Value) EntResult`

Create a new entity with the given data. `.ok` carries the created entity.

```zig
switch (client.apple_pay_merchant_detail(h.vnull()).create(h.jo(&.{
    .{ "account_id", h.vnum(1) }, // i64
    .{ "domains", h.olist() }, // Value (array)
}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## ApplePaySessionEntity

```zig
const apple_pay_session = client.apple_pay_session(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `displayName` | `[]const u8` | No | The name that will be printed on the button |
| `display_name` | `[]const u8` | No | The name to be displayed on the payment sheet |
| `domainName` | `[]const u8` | No | The domain that requested the payment session |
| `epochTimestamp` | `i64` | No | The timestamp for when the session was requested |
| `expiresAt` | `i64` | No | When the session expires |
| `merchantIdentifier` | `[]const u8` | No | The Base64 representation of the merhchant identifier |
| `merchantSessionIdentifier` | `[]const u8` | No | The identifier for the current session |
| `nonce` | `i64` | No | A unique nonce |
| `operationalAnalyticsIdentifier` | `[]const u8` | No | Identifier for Apple Analytics |
| `referrer` | `[]const u8` | Yes | The domain that the button will be loaded on |
| `retries` | `i64` | No | The number of retries |
| `signature` | `[]const u8` | No | The signature returned by Apple |

### Operations

#### `create(reqdata: Value, ctrl: Value) EntResult`

Create a new entity with the given data. `.ok` carries the created entity.

```zig
switch (client.apple_pay_session(h.vnull()).create(h.jo(&.{
    .{ "account_id", h.vnum(1) }, // i64
    .{ "referrer", h.vstr("example_referrer") }, // []const u8
}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## DynamicDescriptorEntity

```zig
const dynamic_descriptor = client.dynamic_descriptor(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `city` | `[]const u8` | No | City for the dynamic descriptor |
| `descriptor` | `[]const u8` | No | Descriptor content |
| `id` | `[]const u8` | No | The Alphanumeric ID of the dynamic descriptor |
| `name` | `[]const u8` | No | Name of the dynamic descriptor |
| `state` | `[]const u8` | No |  |

### Field Usage by Operation

| Field | load | list | create | update | remove |
| --- | --- | --- | --- | --- | --- |
| `city` | - | - | Yes | - | - |
| `descriptor` | - | - | Yes | - | - |
| `id` | - | - | - | - | - |
| `name` | - | - | Yes | - | - |
| `state` | - | - | Yes | - | - |

### Operations

#### `list(reqmatch: Value, ctrl: Value) EntListResult`

List entities matching the given criteria. The match must include `account_id`. `.ok` is a slice of entities, one per record.

```zig
switch (client.dynamic_descriptor(h.vnull()).list(h.jo(&.{.{ "account_id", h.vstr("example") }}), h.vnull())) {
    .ok => |results| {
        for (results) |result| {
            std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```

#### `load(reqmatch: Value, ctrl: Value) EntResult`

Load a single entity matching the given criteria. `.ok` carries the entity, whose record `asEntity().data(null)` reads, and `.err` the branded error.

```zig
switch (client.dynamic_descriptor(h.vnull()).load(h.jo(&.{.{ "id", h.vstr("dynamic_descriptor_id") }, .{ "account_id", h.vstr("account_id") }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

#### `create(reqdata: Value, ctrl: Value) EntResult`

Create a new entity with the given data. `.ok` carries the created entity.

```zig
switch (client.dynamic_descriptor(h.vnull()).create(h.jo(&.{
    .{ "account_id", h.vstr("example_account_id") }, // []const u8
    .{ "city", h.vstr("example_city") }, // []const u8
    .{ "descriptor", h.vstr("example_descriptor") }, // []const u8
    .{ "name", h.vstr("example_name") }, // []const u8
    .{ "state", h.vstr("example_state") }, // []const u8
}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```

#### `update(reqdata: Value, ctrl: Value) EntResult`

Update an existing entity. The data must include the entity `id`. `.ok` carries the updated entity.

```zig
switch (client.dynamic_descriptor(h.vnull()).update(h.jo(&.{
    .{ "id", h.vstr("dynamic_descriptor_id") },
    .{ "account_id", h.vstr("account_id") },
    // Fields to update
}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("update failed: {s}\n", .{e.msg}),
}
```

#### `remove(reqmatch: Value, ctrl: Value) EntResult`

Remove the entity matching the given criteria. `.ok` carries the entity, marked as deleted, and `.err` the branded error.

```zig
switch (client.dynamic_descriptor(h.vnull()).remove(h.jo(&.{.{ "id", h.vstr("dynamic_descriptor_id") }, .{ "account_id", h.vstr("account_id") }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("remove failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## IframeEntity

```zig
const iframe = client.iframe(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `achSettings` | `Value (object)` | No |  |
| `allowedParentDomains` | `Value (array)` | Yes | Only load the iframe if the parent page's domain matches one of the values. |
| `allowedPaymentMethods` | `Value (array)` | Yes |  |
| `cardSettings` | `Value (object)` | No |  |
| `clickToPaySettings` | `Value (object)` | No | Settings for Click to Pay |
| `currency` | `[]const u8` | No |  |
| `id` | `[]const u8` | No |  |
| `label` | `[]const u8` | Yes | A word or short phrase that describes the iframe instance. |
| `language` | `[]const u8` | No | The language to render the payment form in |
| `timeout` | `f64` | No | timeout in seconds |

### Field Usage by Operation

| Field | load | list | create | update | remove |
| --- | --- | --- | --- | --- | --- |
| `achSettings` | - | - | - | - | - |
| `allowedParentDomains` | - | Yes | - | Yes | - |
| `allowedPaymentMethods` | - | Yes | - | Yes | - |
| `cardSettings` | - | - | - | - | - |
| `clickToPaySettings` | - | - | - | - | - |
| `currency` | - | - | - | - | - |
| `id` | - | - | - | - | - |
| `label` | - | Yes | - | Yes | - |
| `language` | - | - | - | - | - |
| `timeout` | - | - | - | - | - |

### Operations

#### `list(reqmatch: Value, ctrl: Value) EntListResult`

List entities matching the given criteria. The match must include `account_id`. `.ok` is a slice of entities, one per record.

```zig
switch (client.iframe(h.vnull()).list(h.jo(&.{.{ "account_id", h.vstr("example") }}), h.vnull())) {
    .ok => |results| {
        for (results) |result| {
            std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```

#### `load(reqmatch: Value, ctrl: Value) EntResult`

Load a single entity matching the given criteria. `.ok` carries the entity, whose record `asEntity().data(null)` reads, and `.err` the branded error.

```zig
switch (client.iframe(h.vnull()).load(h.jo(&.{.{ "account_id", h.vstr("account_id") }, .{ "iframe_id", h.vstr("iframe_id") }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

#### `create(reqdata: Value, ctrl: Value) EntResult`

Create a new entity with the given data. `.ok` carries the created entity.

```zig
switch (client.iframe(h.vnull()).create(h.jo(&.{
    .{ "account_id", h.vstr("example_account_id") }, // []const u8
    .{ "allowedParentDomains", h.olist() }, // Value (array)
    .{ "allowedPaymentMethods", h.olist() }, // Value (array)
    .{ "label", h.vstr("example_label") }, // []const u8
}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```

#### `update(reqdata: Value, ctrl: Value) EntResult`

Update an existing entity. `.ok` carries the updated entity.

```zig
switch (client.iframe(h.vnull()).update(h.jo(&.{
    .{ "account_id", h.vstr("account_id") },
    .{ "iframe_id", h.vstr("iframe_id") },
    // Fields to update
}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("update failed: {s}\n", .{e.msg}),
}
```

#### `remove(reqmatch: Value, ctrl: Value) EntResult`

Remove the entity matching the given criteria. `.ok` carries the entity, marked as deleted, and `.err` the branded error.

```zig
switch (client.iframe(h.vnull()).remove(h.jo(&.{.{ "account_id", h.vstr("account_id") }, .{ "iframe_id", h.vstr("iframe_id") }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("remove failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## IframeInstanceEntity

```zig
const iframe_instance = client.iframe_instance(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `amount` | `[]const u8` | No | The amount that the payment iFrame is for |
| `currency` | `[]const u8` | No |  |
| `customer` | `Value (object)` | No |  |
| `id` | `[]const u8` | No |  |
| `initializeTransaction` | `bool` | No | Make a tranaction init in the background |
| `label` | `[]const u8` | Yes | A word or short phrase that describes the iframe instance. |
| `language` | `[]const u8` | No |  |
| `reference` | `[]const u8` | No | Merchant reference. |
| `timeout` | `f64` | No | timeout in seconds |
| `tokens` | `Value (array)` | No |  |

### Operations

#### `load(reqmatch: Value, ctrl: Value) EntResult`

Load a single entity matching the given criteria. `.ok` carries the entity, whose record `asEntity().data(null)` reads, and `.err` the branded error.

```zig
switch (client.iframe_instance(h.vnull()).load(h.jo(&.{.{ "id", h.vstr("iframe_instance_id") }, .{ "account_id", h.vstr("account_id") }, .{ "payment_iframe_id", h.vstr("payment_iframe_id") }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

#### `create(reqdata: Value, ctrl: Value) EntResult`

Create a new entity with the given data. `.ok` carries the created entity.

```zig
switch (client.iframe_instance(h.vnull()).create(h.jo(&.{
    .{ "account_id", h.vstr("example_account_id") }, // []const u8
    .{ "payment_iframe_id", h.vstr("example_payment_iframe_id") }, // []const u8
    .{ "label", h.vstr("example_label") }, // []const u8
}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## N3DEntity

```zig
const n3_d = client.n3_d(h.vnull());
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## RecordEntity

```zig
const record = client.record(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `[]const u8` | No |  |

### Operations

#### `remove(reqmatch: Value, ctrl: Value) EntResult`

Remove the entity matching the given criteria. `.ok` carries the entity, marked as deleted, and `.err` the branded error.

```zig
switch (client.record(h.vnull()).remove(h.jo(&.{.{ "id", h.vstr("record_id") }, .{ "account_id", h.vstr("account_id") }, .{ "subscription_id", h.vstr("subscription_id") }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("remove failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## SubscriptionEntity

```zig
const subscription = client.subscription(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `createdAt` | `[]const u8` | No | When this schedule was created |
| `enabled` | `bool` | No | Whether this schedule is enabled or not |
| `id` | `[]const u8` | No | The ID of the schedule |
| `periodDate` | `[]const u8` | No | The date that should be used to calculate when a schedule should run |
| `periodId` | `[]const u8` | No | How often a specified action should happen. |
| `records` | `Value (array)` | No |  |
| `responseFormat` | `[]const u8` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `[]const u8` | No | The ShieldConex template reference |
| `updatedAt` | `[]const u8` | No | When this record was last updated |

### Operations

#### `load(reqmatch: Value, ctrl: Value) EntResult`

Load a single entity matching the given criteria. `.ok` carries the entity, whose record `asEntity().data(null)` reads, and `.err` the branded error.

```zig
switch (client.subscription(h.vnull()).load(h.jo(&.{.{ "id", h.vstr("subscription_id") }, .{ "account_id", h.vstr("account_id") }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

#### `update(reqdata: Value, ctrl: Value) EntResult`

Update an existing entity. The data must include the entity `id`. `.ok` carries the updated entity.

```zig
switch (client.subscription(h.vnull()).update(h.jo(&.{
    .{ "id", h.vstr("subscription_id") },
    .{ "account_id", h.vstr("account_id") },
    // Fields to update
}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("update failed: {s}\n", .{e.msg}),
}
```

#### `remove(reqmatch: Value, ctrl: Value) EntResult`

Remove the entity matching the given criteria. `.ok` carries the entity, marked as deleted, and `.err` the branded error.

```zig
switch (client.subscription(h.vnull()).remove(h.jo(&.{.{ "id", h.vstr("subscription_id") }, .{ "account_id", h.vstr("account_id") }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("remove failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## ThreeDSecureBrowserAuthenticateEntity

```zig
const three_d_secure_browser_authenticate = client.three_d_secure_browser_authenticate(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `browser` | `Value (object)` | No |  |
| `card` | `Value (object)` | No |  |
| `challenge` | `Value (object)` | No |  |
| `customer` | `Value` | No |  |
| `purchase` | `Value (object)` | No |  |
| `serverTransactionID` | `[]const u8` | No | server transaction id |
| `shipping` | `Value (object)` | No |  |
| `status` | `[]const u8` | No | 3DS Internal status |
| `threeDSecureChallengeIndicator` | `[]const u8` | No |  |
| `threeDSecureId` | `[]const u8` | No | 3DSecure transaction id |
| `trace` | `Value (object)` | No |  |

### Operations

#### `create(reqdata: Value, ctrl: Value) EntResult`

Create a new entity with the given data. `.ok` carries the created entity.

```zig
switch (client.three_d_secure_browser_authenticate(h.vnull()).create(h.jo(&.{
    .{ "account_id", h.vstr("example_account_id") }, // []const u8
    .{ "resource_id", h.vstr("example_resource_id") }, // []const u8
}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## ThreeDSecureBrowserInitEntity

```zig
const three_d_secure_browser_init = client.three_d_secure_browser_init(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `acsResultUrl` | `Value` | No | acs result checker url |
| `acsUrl` | `Value` | No | acs url |
| `cvv` | `[]const u8` | No |  |
| `expiry` | `[]const u8` | Yes | The expiration date of the card |
| `pan` | `[]const u8` | Yes |  |
| `paymentDetailsReference` | `[]const u8` | No | This is a reference to your payment details, separate to your Bluefin Payment token reference |
| `serverTransactionID` | `[]const u8` | No | server transaction id |
| `status` | `[]const u8` | No | 3DS Internal status |
| `threeDSecureData` | `[]const u8` | No | Acs method base 64 encoded url and token |
| `threeDSecureId` | `[]const u8` | No | 3DSecure transaction id |

### Operations

#### `create(reqdata: Value, ctrl: Value) EntResult`

Create a new entity with the given data. `.ok` carries the created entity.

```zig
switch (client.three_d_secure_browser_init(h.vnull()).create(h.jo(&.{
    .{ "account_id", h.vstr("example_account_id") }, // []const u8
    .{ "expiry", h.vstr("example_expiry") }, // []const u8
    .{ "pan", h.vstr("example_pan") }, // []const u8
}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## TransactionDetailEntity

```zig
const transaction_detail = client.transaction_detail(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `amounts` | `Value (object)` | No |  |
| `auth` | `Value (object)` | No |  |
| `card` | `Value (object)` | No | Details about the card used for the transaction |
| `customer` | `Value (object)` | No |  |
| `description` | `[]const u8` | No |  |
| `id` | `[]const u8` | No | Transaction id. |
| `items` | `Value (array)` | No |  |
| `level2` | `Value (object)` | No |  |
| `level3` | `Value (object)` | No |  |
| `overrides` | `Value (object)` | No |  |
| `shippingAddress` | `Value (object)` | No |  |
| `status` | `[]const u8` | Yes | The status of the transaction \| Status \| Description \| \| ------------- \| --------------------------------------------- \| \| `APPROVED` \| The transaction was approved \| \| `DECLINED` \| The transaction was declined \| \| `FAILED` \| ??? |
| `timestamp` | `[]const u8` | No |  |
| `trace` | `Value (object)` | No |  |

### Operations

#### `load(reqmatch: Value, ctrl: Value) EntResult`

Load a single entity matching the given criteria. `.ok` carries the entity, whose record `asEntity().data(null)` reads, and `.err` the branded error.

```zig
switch (client.transaction_detail(h.vnull()).load(h.jo(&.{.{ "account_id", h.vstr("account_id") }, .{ "transaction_id", h.vstr("transaction_id") }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

#### `update(reqdata: Value, ctrl: Value) EntResult`

Update an existing entity. `.ok` carries the updated entity.

```zig
switch (client.transaction_detail(h.vnull()).update(h.jo(&.{
    .{ "account_id", h.vstr("account_id") },
    .{ "transaction_id", h.vstr("transaction_id") },
    // Fields to update
}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("update failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## TransactionMetaEntity

```zig
const transaction_meta = client.transaction_meta(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `customer` | `Value (object)` | No |  |
| `description` | `[]const u8` | No |  |
| `items` | `Value (array)` | No |  |
| `level2` | `Value (object)` | No |  |
| `level3` | `Value (object)` | No |  |
| `shippingAddress` | `Value (object)` | No |  |
| `trace` | `Value (object)` | No |  |

### Operations

#### `create(reqdata: Value, ctrl: Value) EntResult`

Create a new entity with the given data. `.ok` carries the created entity.

```zig
switch (client.transaction_meta(h.vnull()).create(h.jo(&.{
    .{ "account_id", h.vstr("example_account_id") }, // []const u8
}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## WebhookEntity

```zig
const webhook = client.webhook(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `event` | `[]const u8` | Yes |  |
| `id` | `[]const u8` | No |  |
| `url` | `[]const u8` | Yes | Where we should sent a notification about updates |

### Operations

#### `list(reqmatch: Value, ctrl: Value) EntListResult`

List entities matching the given criteria. The match must include `account_id`. `.ok` is a slice of entities, one per record.

```zig
switch (client.webhook(h.vnull()).list(h.jo(&.{.{ "account_id", h.vstr("example") }}), h.vnull())) {
    .ok => |results| {
        for (results) |result| {
            std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```

#### `load(reqmatch: Value, ctrl: Value) EntResult`

Load a single entity matching the given criteria. `.ok` carries the entity, whose record `asEntity().data(null)` reads, and `.err` the branded error.

```zig
switch (client.webhook(h.vnull()).load(h.jo(&.{.{ "id", h.vstr("webhook_id") }, .{ "account_id", h.vstr("account_id") }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

#### `create(reqdata: Value, ctrl: Value) EntResult`

Create a new entity with the given data. `.ok` carries the created entity.

```zig
switch (client.webhook(h.vnull()).create(h.jo(&.{
    .{ "account_id", h.vstr("example_account_id") }, // []const u8
    .{ "event", h.vstr("example_event") }, // []const u8
    .{ "url", h.vstr("example_url") }, // []const u8
}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```

#### `update(reqdata: Value, ctrl: Value) EntResult`

Update an existing entity. The data must include the entity `id`. `.ok` carries the updated entity.

```zig
switch (client.webhook(h.vnull()).update(h.jo(&.{
    .{ "id", h.vstr("webhook_id") },
    .{ "account_id", h.vstr("account_id") },
    // Fields to update
}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("update failed: {s}\n", .{e.msg}),
}
```

#### `remove(reqmatch: Value, ctrl: Value) EntResult`

Remove the entity matching the given criteria. `.ok` carries the entity, marked as deleted, and `.err` the branded error.

```zig
switch (client.webhook(h.vnull()).remove(h.jo(&.{.{ "id", h.vstr("webhook_id") }, .{ "account_id", h.vstr("account_id") }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("remove failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## Client options

A client takes these options when it is created. Where you leave one out, it
starts from the default shown: the SDK's own configuration where it sets one,
else the option schema's.
A dotted name is a key inside a block, so `allow.method` is the
`method` key of `allow`.
A credential's default is never printed.

| Option | Type | Default | Description |
| --- | --- | --- | --- |
| `allow.method` | string | `'GET,PUT,POST,PATCH,DELETE,OPTIONS'` | The HTTP methods the client may send, comma-separated. |
| `allow.op` | string | `'create,update,patch,load,list,remove,command,direct,graphql'` | The operations the client may call, comma-separated, each an operation key such as `load` or `<entity>.<op>`. |
| `apikey` | string | none | The API key the client authenticates with. |
| `auth` | map | `{basic: false, in: '', name: '', prefix: 'Bearer', scheme: ''}` | How the client sends its credential, set key by key in the `auth.*` rows. Null sends no credential, so a client that calls only endpoints needing none is created without one. |
| `auth.basic` | boolean | `false` | Whether the API key is sent as an HTTP Basic credential. |
| `auth.in` | string | `''` | Where the credential is sent: `header`, `query` or `cookie`. Empty is the header. |
| `auth.name` | string | `''` | The header, query parameter or cookie that carries the credential. Empty is the name the API declares. |
| `auth.prefix` | string | `'Bearer'` | The scheme word sent before the credential, such as `Bearer`. Empty sends the credential alone. |
| `auth.scheme` | string | `''` | The security scheme the client authenticates with, by the name the API declares or by a kind only one scheme has: basic, key or hmac. Empty is the scheme of the server the client uses, else the API's own. |
| `base` | string | `'https://api.payconex.net/'` | The base URL every request path is joined to. |
| `clean.active` | boolean | `true` | Whether the client masks credentials in everything it emits. |
| `clean.hint` | string | `'0'` | How many trailing characters of a masked value stay visible. |
| `clean.keys` | string | `'key,secret,token,refresh,password,passwd,authorization,cookie,credential,signature'` | Field names whose values are masked, comma-separated, matched by containment ignoring case, `-` and `_`. |
| `clean.mask` | string | `'[redacted]'` | The text that replaces a masked value. |
| `clean.min` | string | `'4'` | The length of the shortest value the client registers for masking. |
| `clean.values` | string | `''` | Further values to mask wherever they appear, comma-separated. |
| `entity` | map | none | Settings per entity, keyed by entity name. |
| `feature` | map | none | Settings per feature, keyed by feature name. Each feature lists its own options. |
| `headers` | map | `{content-type: 'application/json'}` | Headers sent with every request, keyed by header name. |
| `maxBuffer` | number \| nil | none | The most bytes a response body read into memory may hold. Unset, the client allows 16 MiB. |
| `params` | map | none | Default values for path and query parameters, keyed by parameter name. A value given on the call or the entity wins, and an operation never receives a parameter it does not declare. |
| `prefix` | string | `''` | A path added before every request path. |
| `secret` | string | none | The API secret: the password sent with the API key as an HTTP Basic credential, or the key a signing scheme signs each request with. |
| `server` | string \| map \| nil | none | The name of a declared server, or values for the variables in the base URL keyed by variable name. A non-empty `base` wins. |
| `suffix` | string | `''` | A path added after every request path. |
| `system.fetch` | any | none | A transport function the client sends every request through, in place of its own. |
| `system.nonce` | string \| nil | none | The nonce a signed request carries. Read in test mode only, to pin a signature. |
| `system.now` | number \| nil | none | The time a signed request is stamped with, in seconds since the epoch. Read in test mode only, to pin a signature. |
| `test.active` | boolean | `false` | Whether the client is in test mode. |
| `test.entity` | map | none | Test-mode settings, keyed by entity name. |
| `tls.ca` | string | `''` | A PEM certificate authority, trusted in place of the system's. |
| `tls.fingerprint` | string | `''` | The SHA-256 fingerprint of the one server certificate to trust. |


---

## Features

| Feature | Version | Description |
| --- | --- | --- |
| `audit` | 0.0.1 | Audit trail |
| `clienttrack` | 0.0.1 | Client tracking |
| `debug` | 0.0.1 | Debug capture |
| `hmac` | 0.0.1 | HMAC signing |
| `idempotency` | 0.0.1 | Idempotency |
| `log` | 0.0.1 | Logging |
| `metrics` | 0.0.1 | Metrics |
| `paging` | 0.0.1 | Paging |
| `ratelimit` | 0.0.1 | Rate limiting |
| `retry` | 0.0.1 | Retry |
| `telemetry` | 0.0.1 | Telemetry |
| `test` | 0.0.1 | Test transport |
| `timeout` | 0.0.1 | Timeout |


Features are activated via the `feature` option:

```zig
const client = switch (sdk.BluefinPayconexSDK.new(h.jo(&.{
    .{ "feature", h.jo(&.{
        .{ "audit", h.jo(&.{.{ "active", h.vbool(true) }}) },
        .{ "clienttrack", h.jo(&.{.{ "active", h.vbool(true) }}) },
        .{ "debug", h.jo(&.{.{ "active", h.vbool(true) }}) },
        .{ "hmac", h.jo(&.{.{ "active", h.vbool(true) }}) },
        .{ "idempotency", h.jo(&.{.{ "active", h.vbool(true) }}) },
        .{ "log", h.jo(&.{.{ "active", h.vbool(true) }}) },
        .{ "metrics", h.jo(&.{.{ "active", h.vbool(true) }}) },
        .{ "paging", h.jo(&.{.{ "active", h.vbool(true) }}) },
        .{ "ratelimit", h.jo(&.{.{ "active", h.vbool(true) }}) },
        .{ "retry", h.jo(&.{.{ "active", h.vbool(true) }}) },
        .{ "telemetry", h.jo(&.{.{ "active", h.vbool(true) }}) },
        .{ "test", h.jo(&.{.{ "active", h.vbool(true) }}) },
        .{ "timeout", h.jo(&.{.{ "active", h.vbool(true) }}) },
    }) },
}))) {
    .ok => |c| c,
    .err => |e| std.debug.panic("{s}", .{e.msg}),
};
```


### Configuring features

`hmac` is active by default; every other feature is inactive until switched on.
Every option below keeps its default unless you name it.

The array form of `feature` is significant: several features wrap the
transport, and the order you list them in is the order they nest.

#### Ordering

`ratelimit`, `retry`, `timeout` wrap the transport. Each
wraps whatever is already installed, so **activation order is nesting order**:
a feature activated later sits OUTSIDE one activated earlier, and sees the call
first.

That decides behaviour, not just sequence: a feature that short-circuits the
call stops every feature nested inside it from
ever seeing that call.

`audit`, `clienttrack`, `debug`, `idempotency`, `log`, `metrics`, `paging`, `telemetry` attach to pipeline hooks
rather than the transport, so their order does not affect what they observe.

#### `audit`

Audit trail.

**Configuration**

| Option | Default |
|---|---|
| `active` | `false` |
| `actor` | `'anonymous'` |
| `max` | `1000` |

| Option | Type |
|---|---|
| `now` | function |
| `sink` | function |

These take no default: the feature behaves one way when you supply them and
another when you do not.

**Usage**

Set `feature.audit.active` to true in the client options, and override any option above in the same entry. Every option keeps
its default unless you name it.

**Considerations**

- Attaches to pipeline hooks, not the transport, so activation order does
  not change what it observes.
- Inactive by default: leaving it out costs nothing at runtime.

#### `clienttrack`

Client tracking.

**Configuration**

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

These take no default: the feature behaves one way when you supply them and
another when you do not.

**Usage**

Set `feature.clienttrack.active` to true in the client options, and override any option above in the same entry. Every option keeps
its default unless you name it.

**Considerations**

- Attaches to pipeline hooks, not the transport, so activation order does
  not change what it observes.
- Inactive by default: leaving it out costs nothing at runtime.

#### `debug`

Debug capture.

**Configuration**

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

These take no default: the feature behaves one way when you supply them and
another when you do not.

**Usage**

Set `feature.debug.active` to true in the client options, and override any option above in the same entry. Every option keeps
its default unless you name it.

**Considerations**

- Attaches to pipeline hooks, not the transport, so activation order does
  not change what it observes.
- Inactive by default: leaving it out costs nothing at runtime.

#### `hmac`

HMAC signing.

**Configuration**

| Option | Default |
|---|---|
| `active` | `true` |

**Usage**

Set `feature.hmac.active` to true in the client options, and override any option above in the same entry. Every option keeps
its default unless you name it.

**Considerations**

- Signs each attempt next to the base transport, inside every wrapping feature,
  wherever it sits in the activation order: a retry is signed afresh, and a
  response served without reaching the transport is never signed.
- Active by default: set `feature.hmac.active` to false to switch it off.

#### `idempotency`

Idempotency.

**Configuration**

| Option | Default |
|---|---|
| `active` | `false` |
| `header` | `'Idempotency-Key'` |
| `methods` | `['POST', 'PUT', 'PATCH', 'DELETE']` |
| `ops` | `['create', 'update', 'remove']` |

| Option | Type |
|---|---|
| `keygen` | function |

These take no default: the feature behaves one way when you supply them and
another when you do not.

**Usage**

Set `feature.idempotency.active` to true in the client options, and override any option above in the same entry. Every option keeps
its default unless you name it.

**Considerations**

- Attaches to pipeline hooks, not the transport, so activation order does
  not change what it observes.
- Inactive by default: leaving it out costs nothing at runtime.

#### `log`

Logging.

**Configuration**

| Option | Default |
|---|---|
| `active` | `false` |

| Option | Type |
|---|---|
| `level` | string |
| `logger` | any |

These take no default: the feature behaves one way when you supply them and
another when you do not.

**Usage**

Set `feature.log.active` to true in the client options, and override any option above in the same entry. Every option keeps
its default unless you name it.

**Considerations**

- Attaches to pipeline hooks, not the transport, so activation order does
  not change what it observes.
- Inactive by default: leaving it out costs nothing at runtime.

#### `metrics`

Metrics.

**Configuration**

| Option | Default |
|---|---|
| `active` | `false` |

| Option | Type |
|---|---|
| `now` | function |
| `sink` | function |

These take no default: the feature behaves one way when you supply them and
another when you do not.

**Usage**

Set `feature.metrics.active` to true in the client options, and override any option above in the same entry. Every option keeps
its default unless you name it.

**Considerations**

- Attaches to pipeline hooks, not the transport, so activation order does
  not change what it observes.
- Inactive by default: leaving it out costs nothing at runtime.

#### `paging`

Paging.

**Configuration**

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

These take no default: the feature behaves one way when you supply them and
another when you do not.

**Usage**

Set `feature.paging.active` to true in the client options, and override any option above in the same entry. Every option keeps
its default unless you name it.

**Considerations**

- Attaches to pipeline hooks, not the transport, so activation order does
  not change what it observes.
- Inactive by default: leaving it out costs nothing at runtime.

#### `ratelimit`

Rate limiting.

**Configuration**

| Option | Default |
|---|---|
| `active` | `false` |
| `rate` | `5` |

| Option | Type |
|---|---|
| `burst` | number |
| `now` | function |
| `sleep` | function |

These take no default: the feature behaves one way when you supply them and
another when you do not.

**Usage**

Set `feature.ratelimit.active` to true in the client options, and override any option above in the same entry. Every option keeps
its default unless you name it.

**Considerations**

- Wraps the transport: its place in the activation order decides what it
  sees. See [Ordering](#ordering) above.
- Inactive by default: leaving it out costs nothing at runtime.

#### `retry`

Retry.

**Configuration**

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

These take no default: the feature behaves one way when you supply them and
another when you do not.

**Usage**

Set `feature.retry.active` to true in the client options, and override any option above in the same entry. Every option keeps
its default unless you name it.

**Considerations**

- Wraps the transport: its place in the activation order decides what it
  sees. See [Ordering](#ordering) above.
- Inactive by default: leaving it out costs nothing at runtime.

#### `telemetry`

Telemetry.

**Configuration**

| Option | Default |
|---|---|
| `active` | `false` |

| Option | Type |
|---|---|
| `exporter` | function |
| `headers` | map |
| `idgen` | function |
| `now` | function |

These take no default: the feature behaves one way when you supply them and
another when you do not.

**Usage**

Set `feature.telemetry.active` to true in the client options, and override any option above in the same entry. Every option keeps
its default unless you name it.

**Considerations**

- Attaches to pipeline hooks, not the transport, so activation order does
  not change what it observes.
- Inactive by default: leaving it out costs nothing at runtime.

#### `test`

Test transport.

**Configuration**

| Option | Default |
|---|---|
| `active` | `false` |

| Option | Type |
|---|---|
| `binary` | map |
| `entity` | map |
| `net` | map |

These take no default: the feature behaves one way when you supply them and
another when you do not.

**Usage**

Set `feature.test.active` to true in the client options, and override any option above in the same entry. Every option keeps
its default unless you name it.

**Considerations**

- Installs the BASE transport that the wrapping features wrap, so it must be
  activated before them.
- Also attaches to pipeline hooks.
- Inactive by default: leaving it out costs nothing at runtime.

#### `timeout`

Timeout.

**Configuration**

| Option | Default |
|---|---|
| `active` | `false` |
| `ms` | `30000` |

| Option | Type |
|---|---|
| `clearTimer` | function |
| `now` | function |
| `setTimer` | function |

These take no default: the feature behaves one way when you supply them and
another when you do not.

**Usage**

Set `feature.timeout.active` to true in the client options, and override any option above in the same entry. Every option keeps
its default unless you name it.

**Considerations**

- Wraps the transport: its place in the activation order decides what it
  sees. See [Ordering](#ordering) above.
- Inactive by default: leaving it out costs nothing at runtime.

