# BluefinPayconex Zig SDK Reference

Complete API reference for the BluefinPayconex Zig SDK.


## BluefinPayconexSDK

### Constructor

```zig
const sdk = @import("sdk");
const h = sdk.h;

const client = sdk.BluefinPayconexSDK.new(options);
```

Create a new SDK client instance. `options` is a `Value` map
(`h.vnull()` for none).

**Parameters:**

| Key | Value type | Description |
| --- | --- | --- |
| `apikey` | `string` | API key for authentication. |
| `base` | `string` | Base URL for API requests. |
| `prefix` | `string` | URL prefix appended after base. |
| `suffix` | `string` | URL suffix appended after path. |
| `headers` | `map` | Custom headers for all requests. |
| `feature` | `map` | Feature configuration. |
| `system` | `map` | System overrides. |


### Static Functions

#### `test_sdk(testopts: Value, sdkopts: Value) *BluefinPayconexSDK`

Create a test client with mock features active. Both arguments may be
`h.vnull()`.

```zig
const client = sdk.test_sdk(h.vnull(), h.vnull());
```


### Instance Methods

#### `account_updater(entopts: Value) *AccountUpdaterEntity`

Create a new `AccountUpdaterEntity` instance. Pass `h.vnull()` for no
initial options.

#### `account_updater_schedule(entopts: Value) *AccountUpdaterScheduleEntity`

Create a new `AccountUpdaterScheduleEntity` instance. Pass `h.vnull()` for no
initial options.

#### `account_updater_schedule_with_result(entopts: Value) *AccountUpdaterScheduleWithResultEntity`

Create a new `AccountUpdaterScheduleWithResultEntity` instance. Pass `h.vnull()` for no
initial options.

#### `account_updater_subscription_with_result(entopts: Value) *AccountUpdaterSubscriptionWithResultEntity`

Create a new `AccountUpdaterSubscriptionWithResultEntity` instance. Pass `h.vnull()` for no
initial options.

#### `account_updater_update(entopts: Value) *AccountUpdaterUpdateEntity`

Create a new `AccountUpdaterUpdateEntity` instance. Pass `h.vnull()` for no
initial options.

#### `api_key(entopts: Value) *ApiKeyEntity`

Create a new `ApiKeyEntity` instance. Pass `h.vnull()` for no
initial options.

#### `apple_pay_merchant_detail(entopts: Value) *ApplePayMerchantDetailEntity`

Create a new `ApplePayMerchantDetailEntity` instance. Pass `h.vnull()` for no
initial options.

#### `apple_pay_session(entopts: Value) *ApplePaySessionEntity`

Create a new `ApplePaySessionEntity` instance. Pass `h.vnull()` for no
initial options.

#### `dynamic_descriptor(entopts: Value) *DynamicDescriptorEntity`

Create a new `DynamicDescriptorEntity` instance. Pass `h.vnull()` for no
initial options.

#### `i_frame_create_instance(entopts: Value) *IFrameCreateInstanceEntity`

Create a new `IFrameCreateInstanceEntity` instance. Pass `h.vnull()` for no
initial options.

#### `i_frame_instance(entopts: Value) *IFrameInstanceEntity`

Create a new `IFrameInstanceEntity` instance. Pass `h.vnull()` for no
initial options.

#### `iframe(entopts: Value) *IframeEntity`

Create a new `IframeEntity` instance. Pass `h.vnull()` for no
initial options.

#### `init(entopts: Value) *InitEntity`

Create a new `InitEntity` instance. Pass `h.vnull()` for no
initial options.

#### `list_api_key_scopes_entry(entopts: Value) *ListApiKeyScopesEntryEntity`

Create a new `ListApiKeyScopesEntryEntity` instance. Pass `h.vnull()` for no
initial options.

#### `payment_iframe(entopts: Value) *PaymentIframeEntity`

Create a new `PaymentIframeEntity` instance. Pass `h.vnull()` for no
initial options.

#### `three_d_secure_auth(entopts: Value) *ThreeDSecureAuthEntity`

Create a new `ThreeDSecureAuthEntity` instance. Pass `h.vnull()` for no
initial options.

#### `three_d_secure_browser_init(entopts: Value) *ThreeDSecureBrowserInitEntity`

Create a new `ThreeDSecureBrowserInitEntity` instance. Pass `h.vnull()` for no
initial options.

#### `three_d_secure_status(entopts: Value) *ThreeDSecureStatusEntity`

Create a new `ThreeDSecureStatusEntity` instance. Pass `h.vnull()` for no
initial options.

#### `transaction_detail(entopts: Value) *TransactionDetailEntity`

Create a new `TransactionDetailEntity` instance. Pass `h.vnull()` for no
initial options.

#### `webhook(entopts: Value) *WebhookEntity`

Create a new `WebhookEntity` instance. Pass `h.vnull()` for no
initial options.

#### `options_map() Value`

Return a deep copy of the current SDK options.

#### `get_utility() *Utility`

Return a copy of the SDK utility object.

#### `direct(fetchargs: Value) Value`

Make a direct HTTP request to any API endpoint. Returns a result `Value`
map with `ok`, `status`, `headers`, and `data` (or `err` on failure).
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

## AccountUpdaterEntity

```zig
const account_updater = client.account_updater(h.vnull());
```

### Operations

#### `remove(reqmatch: Value, ctrl: Value) EntResult`

Remove the entity matching the given criteria. `.ok` carries the entity, marked as deleted, and `.err` the branded error.

```zig
switch (client.account_updater(h.vnull()).remove(h.jo(&.{.{ "account_id", h.vstr("account_id") }, .{ "subscription_id", h.vstr("subscription_id") }}), h.vnull())) {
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

## AccountUpdaterScheduleEntity

```zig
const account_updater_schedule = client.account_updater_schedule(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `enabled` | `bool` | No | Whether the schedule is enabled or disabled |
| `periodDate` | `[]const u8` | No | The date that should be used for calculating when a token should be sent to card_sync |
| `periodId` | `[]const u8` | Yes | How often a specified action should happen. |
| `responseFormat` | `[]const u8` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `tokens` | `Value (array)` | Yes |  |

### Operations

#### `create(reqdata: Value, ctrl: Value) EntResult`

Create a new entity with the given data. `.ok` carries the created entity.

```zig
switch (client.account_updater_schedule(h.vnull()).create(h.jo(&.{
    .{ "account_id", h.vstr("example_account_id") }, // []const u8
    .{ "periodId", h.vstr("example_periodId") }, // []const u8
    .{ "tokens", h.olist() }, // Value (array)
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

## AccountUpdaterScheduleWithResultEntity

```zig
const account_updater_schedule_with_result = client.account_updater_schedule_with_result(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `cards` | `Value (array)` | Yes |  |
| `createdAt` | `[]const u8` | Yes | When this record was created |
| `enabled` | `bool` | No | Whether the schedule is enabled or disabled |
| `expiry` | `[]const u8` | No | The card expiration of the record |
| `id` | `[]const u8` | Yes | The ID of this record |
| `mostRecentUpdate` | `Value (object)` | No |  |
| `periodDate` | `[]const u8` | No | The date that should be used for calculating when a token should be sent to card_sync |
| `periodId` | `[]const u8` | Yes | How often a specified action should happen. |
| `responseFormat` | `[]const u8` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `token` | `[]const u8` | Yes | The token that can be used to fetch the real PAN to be updated |
| `tokens` | `Value (array)` | Yes |  |
| `type` | `[]const u8` | Yes | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `updatedAt` | `[]const u8` | Yes | When this record was updated |

### Field Usage by Operation

| Field | list | create |
| --- | --- | --- |
| `cards` | - | - |
| `createdAt` | - | - |
| `enabled` | Yes | - |
| `expiry` | - | - |
| `id` | - | - |
| `mostRecentUpdate` | - | - |
| `periodDate` | - | - |
| `periodId` | - | - |
| `responseFormat` | - | - |
| `token` | - | - |
| `tokens` | - | - |
| `type` | - | - |
| `updatedAt` | - | - |

### Operations

#### `create(reqdata: Value, ctrl: Value) EntResult`

Create a new entity with the given data. `.ok` carries the created entity.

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
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```

#### `list(reqmatch: Value, ctrl: Value) EntListResult`

List entities matching the given criteria. The match is optional — pass `h.vnull()` to list all records. `.ok` is a slice of entities, one per record.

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
| `account_updater_shieldconex_updates` | `Value (array)` | No | Details about the records to add to the existing subscription |
| `account_updater_token_updates` | `Value (array)` | No | Details about the subscription to create |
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

#### `load(reqmatch: Value, ctrl: Value) EntResult`

Load a single entity matching the given criteria. `.ok` carries the entity, whose record `asEntity().data(null)` reads, and `.err` the branded error.

```zig
switch (client.account_updater_subscription_with_result(h.vnull()).load(h.jo(&.{.{ "account_id", h.vstr("account_id") }, .{ "subscription_id", h.vstr("subscription_id") }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

#### `update(reqdata: Value, ctrl: Value) EntResult`

Update an existing entity. The data must include the entity id. `.ok` carries the updated entity.

```zig
switch (client.account_updater_subscription_with_result(h.vnull()).update(h.jo(&.{
    .{ "account_id", h.vstr("account_id") },
    .{ "subscription_id", h.vstr("subscription_id") },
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

#### `load(reqmatch: Value, ctrl: Value) EntResult`

Load a single entity matching the given criteria. `.ok` carries the entity, whose record `asEntity().data(null)` reads, and `.err` the branded error.

```zig
switch (client.account_updater_update(h.vnull()).load(h.jo(&.{.{ "id", h.vstr("account_updater_update_id") }, .{ "account_id", h.vstr("account_id") }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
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

#### `create(reqdata: Value, ctrl: Value) EntResult`

Create a new entity with the given data. `.ok` carries the created entity.

```zig
switch (client.api_key(h.vnull()).create(h.jo(&.{
    .{ "account_id", h.vstr("example_account_id") }, // []const u8
}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```

#### `list(reqmatch: Value, ctrl: Value) EntListResult`

List entities matching the given criteria. The match is optional — pass `h.vnull()` to list all records. `.ok` is a slice of entities, one per record.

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

#### `remove(reqmatch: Value, ctrl: Value) EntResult`

Remove the entity matching the given criteria. `.ok` carries the entity, marked as deleted, and `.err` the branded error.

```zig
switch (client.api_key(h.vnull()).remove(h.jo(&.{.{ "id", h.vstr("api_key_id") }, .{ "account_id", h.vstr("account_id") }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("remove failed: {s}\n", .{e.msg}),
}
```

#### `update(reqdata: Value, ctrl: Value) EntResult`

Update an existing entity. The data must include the entity id. `.ok` carries the updated entity.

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

| Field | list | create |
| --- | --- | --- |
| `domains` | - | - |
| `merchantUrl` | - | Yes |
| `partnerMerchantName` | - | - |
| `payconexAccountId` | - | - |

### Operations

#### `create(reqdata: Value, ctrl: Value) EntResult`

Create a new entity with the given data. `.ok` carries the created entity.

```zig
switch (client.apple_pay_merchant_detail(h.vnull()).create(h.jo(&.{
    .{ "account_id", h.vnum(1) }, // i64
    .{ "domains", h.olist() }, // Value (array)
    .{ "merchantUrl", h.vstr("example_merchantUrl") }, // []const u8
    .{ "payconexAccountId", h.vstr("example_payconexAccountId") }, // []const u8
}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```

#### `list(reqmatch: Value, ctrl: Value) EntListResult`

List entities matching the given criteria. The match is optional — pass `h.vnull()` to list all records. `.ok` is a slice of entities, one per record.

```zig
switch (client.apple_pay_merchant_detail(h.vnull()).list(h.jo(&.{.{ "account_id", h.vnum(1) }}), h.vnull())) {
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

#### `create(reqdata: Value, ctrl: Value) EntResult`

Create a new entity with the given data. `.ok` carries the created entity.

```zig
switch (client.dynamic_descriptor(h.vnull()).create(h.jo(&.{
    .{ "account_id", h.vstr("example_account_id") }, // []const u8
}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```

#### `list(reqmatch: Value, ctrl: Value) EntListResult`

List entities matching the given criteria. The match is optional — pass `h.vnull()` to list all records. `.ok` is a slice of entities, one per record.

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

#### `remove(reqmatch: Value, ctrl: Value) EntResult`

Remove the entity matching the given criteria. `.ok` carries the entity, marked as deleted, and `.err` the branded error.

```zig
switch (client.dynamic_descriptor(h.vnull()).remove(h.jo(&.{.{ "id", h.vstr("dynamic_descriptor_id") }, .{ "account_id", h.vstr("account_id") }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("remove failed: {s}\n", .{e.msg}),
}
```

#### `update(reqdata: Value, ctrl: Value) EntResult`

Update an existing entity. The data must include the entity id. `.ok` carries the updated entity.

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

## IFrameCreateInstanceEntity

```zig
const i_frame_create_instance = client.i_frame_create_instance(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `amount` | `[]const u8` | No | The amount that the payment iFrame is for |
| `currency` | `[]const u8` | No |  |
| `customer` | `Value (object)` | No |  |
| `initializeTransaction` | `bool` | No | Make a tranaction init in the background |
| `label` | `[]const u8` | Yes | A word or short phrase that describes the iframe instance. |
| `language` | `[]const u8` | No |  |
| `reference` | `[]const u8` | No | Merchant reference. |
| `timeout` | `f64` | No | timeout in seconds |
| `tokens` | `Value (array)` | No |  |

### Operations

#### `create(reqdata: Value, ctrl: Value) EntResult`

Create a new entity with the given data. `.ok` carries the created entity.

```zig
switch (client.i_frame_create_instance(h.vnull()).create(h.jo(&.{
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

## IFrameInstanceEntity

```zig
const i_frame_instance = client.i_frame_instance(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `[]const u8` | No |  |

### Operations

#### `load(reqmatch: Value, ctrl: Value) EntResult`

Load a single entity matching the given criteria. `.ok` carries the entity, whose record `asEntity().data(null)` reads, and `.err` the branded error.

```zig
switch (client.i_frame_instance(h.vnull()).load(h.jo(&.{.{ "id", h.vstr("i_frame_instance_id") }, .{ "account_id", h.vstr("account_id") }, .{ "payment_iframe_id", h.vstr("payment_iframe_id") }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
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

| Field | load | list | create | update |
| --- | --- | --- | --- | --- |
| `achSettings` | - | - | - | - |
| `allowedParentDomains` | - | Yes | - | Yes |
| `allowedPaymentMethods` | - | Yes | - | Yes |
| `cardSettings` | - | - | - | - |
| `clickToPaySettings` | - | - | - | - |
| `currency` | - | - | - | - |
| `id` | - | - | - | - |
| `label` | - | Yes | - | Yes |
| `language` | - | - | - | - |
| `timeout` | - | - | - | - |

### Operations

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

#### `list(reqmatch: Value, ctrl: Value) EntListResult`

List entities matching the given criteria. The match is optional — pass `h.vnull()` to list all records. `.ok` is a slice of entities, one per record.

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

#### `update(reqdata: Value, ctrl: Value) EntResult`

Update an existing entity. The data must include the entity id. `.ok` carries the updated entity.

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

## InitEntity

```zig
const init = client.init(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `customer` | `Value (object)` | No |  |
| `description` | `[]const u8` | No |  |
| `items` | `Value (array)` | No |  |
| `level2` | `Value (object)` | No |  |
| `level3` | `Value (object)` | No |  |
| `shippingAddress` | `Value (object)` | Yes |  |
| `trace` | `Value (object)` | No |  |

### Operations

#### `create(reqdata: Value, ctrl: Value) EntResult`

Create a new entity with the given data. `.ok` carries the created entity.

```zig
switch (client.init(h.vnull()).create(h.jo(&.{
    .{ "account_id", h.vstr("example_account_id") }, // []const u8
    .{ "shippingAddress", h.omap() }, // Value (object)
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

## ListApiKeyScopesEntryEntity

```zig
const list_api_key_scopes_entry = client.list_api_key_scopes_entry(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `category` | `[]const u8` | No | Scoped category |
| `description` | `[]const u8` | No | A short description for the scope |
| `enabled` | `bool` | No | Indicates if the scope is enabled. |
| `level` | `i64` | No | The scopes level. |
| `scope` | `[]const u8` | No | | **Scope** | **Description** | |---------------------------------------|------------------------------------| | `pcx:account_updater:results:read` |View Account Updater results | | `pcx:account_updater:schedules:create` |Create an Account… |

### Operations

#### `list(reqmatch: Value, ctrl: Value) EntListResult`

List entities matching the given criteria. The match is optional — pass `h.vnull()` to list all records. `.ok` is a slice of entities, one per record.

```zig
switch (client.list_api_key_scopes_entry(h.vnull()).list(h.vnull(), h.vnull())) {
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

## PaymentIframeEntity

```zig
const payment_iframe = client.payment_iframe(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `[]const u8` | No |  |

### Operations

#### `remove(reqmatch: Value, ctrl: Value) EntResult`

Remove the entity matching the given criteria. `.ok` carries the entity, marked as deleted, and `.err` the branded error.

```zig
switch (client.payment_iframe(h.vnull()).remove(h.jo(&.{.{ "id", h.vstr("payment_iframe_id") }, .{ "account_id", h.vstr("account_id") }}), h.vnull())) {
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

## ThreeDSecureAuthEntity

```zig
const three_d_secure_auth = client.three_d_secure_auth(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `browser` | `Value (object)` | Yes |  |
| `card` | `Value (object)` | Yes |  |
| `challenge` | `Value (object)` | No |  |
| `customer` | `Value (object)` | No |  |
| `purchase` | `Value (object)` | Yes |  |
| `serverTransactionID` | `[]const u8` | No | server transaction id |
| `shipping` | `Value (object)` | Yes |  |
| `status` | `[]const u8` | No | 3DS Internal status |
| `threeDSecureChallengeIndicator` | `[]const u8` | No |  |
| `threeDSecureId` | `[]const u8` | No | 3DSecure transaction id |
| `trace` | `Value (object)` | No |  |

### Operations

#### `create(reqdata: Value, ctrl: Value) EntResult`

Create a new entity with the given data. `.ok` carries the created entity.

```zig
switch (client.three_d_secure_auth(h.vnull()).create(h.jo(&.{
    .{ "account_id", h.vstr("example_account_id") }, // []const u8
    .{ "resource_id", h.vstr("example_resource_id") }, // []const u8
    .{ "browser", h.omap() }, // Value (object)
    .{ "card", h.omap() }, // Value (object)
    .{ "purchase", h.omap() }, // Value (object)
    .{ "shipping", h.omap() }, // Value (object)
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
| `acsResultUrl` | `[]const u8` | No | acs result checker url |
| `acsUrl` | `[]const u8` | No | acs url |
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

## ThreeDSecureStatusEntity

```zig
const three_d_secure_status = client.three_d_secure_status(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `error` | `Value (object)` | No |  |
| `info` | `Value (object)` | No |  |
| `serverTransactionID` | `[]const u8` | No | server transaction id |
| `status` | `[]const u8` | No | 3DS Internal status |
| `threeDSecure` | `Value (object)` | No |  |
| `threeDSecureId` | `[]const u8` | No | 3DSecure transaction id |

### Operations

#### `load(reqmatch: Value, ctrl: Value) EntResult`

Load a single entity matching the given criteria. `.ok` carries the entity, whose record `asEntity().data(null)` reads, and `.err` the branded error.

```zig
switch (client.three_d_secure_status(h.vnull()).load(h.jo(&.{.{ "account_id", h.vstr("account_id") }, .{ "resource_id", h.vstr("resource_id") }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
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
| `amounts` | `Value (object)` | Yes |  |
| `auth` | `Value (object)` | Yes |  |
| `card` | `Value (object)` | No | Details about the card used for the transaction |
| `customer` | `Value (object)` | No |  |
| `description` | `[]const u8` | No |  |
| `id` | `[]const u8` | No | Transaction id. |
| `items` | `Value (array)` | No |  |
| `level2` | `Value (object)` | No |  |
| `level3` | `Value (object)` | No |  |
| `overrides` | `Value (object)` | No |  |
| `shippingAddress` | `Value (object)` | Yes |  |
| `status` | `[]const u8` | Yes | The status of the transaction | Status | Description | | ------------- | --------------------------------------------- | | `APPROVED` | The transaction was approved | | `DECLINED` | The transaction was declined | | `FAILED` | ??? |
| `timestamp` | `[]const u8` | No |  |
| `trace` | `Value (object)` | No |  |

### Field Usage by Operation

| Field | load | update |
| --- | --- | --- |
| `amounts` | - | - |
| `auth` | - | - |
| `card` | - | - |
| `customer` | - | - |
| `description` | - | - |
| `id` | - | - |
| `items` | - | - |
| `level2` | - | - |
| `level3` | - | - |
| `overrides` | - | - |
| `shippingAddress` | - | Yes |
| `status` | - | - |
| `timestamp` | - | - |
| `trace` | - | - |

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

Update an existing entity. The data must include the entity id. `.ok` carries the updated entity.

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

#### `list(reqmatch: Value, ctrl: Value) EntListResult`

List entities matching the given criteria. The match is optional — pass `h.vnull()` to list all records. `.ok` is a slice of entities, one per record.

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

#### `remove(reqmatch: Value, ctrl: Value) EntResult`

Remove the entity matching the given criteria. `.ok` carries the entity, marked as deleted, and `.err` the branded error.

```zig
switch (client.webhook(h.vnull()).remove(h.jo(&.{.{ "id", h.vstr("webhook_id") }, .{ "account_id", h.vstr("account_id") }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("remove failed: {s}\n", .{e.msg}),
}
```

#### `update(reqdata: Value, ctrl: Value) EntResult`

Update an existing entity. The data must include the entity id. `.ok` carries the updated entity.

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

## Features

| Feature | Version | Description |
| --- | --- | --- |
| `audit` | 0.0.1 | Audit trail |
| `clienttrack` | 0.0.1 | Client tracking |
| `debug` | 0.0.1 | Debug capture |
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
const client = sdk.BluefinPayconexSDK.new(h.jo(&.{
    .{ "feature", h.jo(&.{
        .{ "audit", h.jo(&.{.{ "active", h.vbool(true) }}) },
        .{ "clienttrack", h.jo(&.{.{ "active", h.vbool(true) }}) },
        .{ "debug", h.jo(&.{.{ "active", h.vbool(true) }}) },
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
}));
```


### Configuring features

Each feature is inactive until switched on, and an SDK with no feature
configured does no feature work at all. Every option below keeps its default
unless you name it.

The array form of \`feature\` is significant: several features wrap the
transport, and the order you list them in is the order they nest.

#### Ordering

`ratelimit`, `retry`, `timeout` wrap the transport. Each
wraps whatever is already installed, so **activation order is nesting order**:
a feature activated later sits OUTSIDE one activated earlier, and sees the call
first.

That decides behaviour, not just sequence: a feature that short-circuits the
call, such as a cache serving a hit, stops every feature nested inside it from
ever seeing that call.

`audit`, `clienttrack`, `debug`, `idempotency`, `log`, `metrics`, `paging`, `telemetry`, `test` attach to pipeline hooks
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
| `active` | `true` |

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
| `burst` | `5` |
| `rate` | `5` |

| Option | Type |
|---|---|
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
| `entity` | map |
| `net` | map |

These take no default: the feature behaves one way when you supply them and
another when you do not.

**Usage**

Set `feature.test.active` to true in the client options, and override any option above in the same entry. Every option keeps
its default unless you name it.

**Considerations**

- Attaches to pipeline hooks, not the transport, so activation order does
  not change what it observes.
- Installs the BASE transport that the wrapping features wrap, so it must be
  activated before them.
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

