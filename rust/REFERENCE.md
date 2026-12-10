# BluefinPayconex Rust SDK Reference

Complete API reference for the BluefinPayconex Rust SDK.


## BluefinPayconexSDK

### Constructor

```rust
use bluefin_payconex_sdk::{jo, BluefinPayconexEntityBase, BluefinPayconexSDK, Entity, Value};

let client = BluefinPayconexSDK::new(options).expect("valid client options");
```

Create a new SDK client instance. `options` is a `Value` map
(`Value::Noval` for none).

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

#### `test_sdk(testopts: Value, sdkopts: Value) -> Rc<BluefinPayconexSDK>`

Create a test client with mock features active. Both arguments may be
`Value::Noval`.

```rust
use bluefin_payconex_sdk::{test_sdk, Value};

let client = test_sdk(Value::Noval, Value::Noval);
```


### Instance Methods

#### `account(entopts: Value) -> Rc<AccountEntity>`

Create a new `AccountEntity` instance. Pass `Value::Noval` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `account_updater_schedule_with_result(entopts: Value) -> Rc<AccountUpdaterScheduleWithResultEntity>`

Create a new `AccountUpdaterScheduleWithResultEntity` instance. Pass `Value::Noval` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `account_updater_subscription_with_result(entopts: Value) -> Rc<AccountUpdaterSubscriptionWithResultEntity>`

Create a new `AccountUpdaterSubscriptionWithResultEntity` instance. Pass `Value::Noval` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `account_updater_update(entopts: Value) -> Rc<AccountUpdaterUpdateEntity>`

Create a new `AccountUpdaterUpdateEntity` instance. Pass `Value::Noval` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `api_key(entopts: Value) -> Rc<ApiKeyEntity>`

Create a new `ApiKeyEntity` instance. Pass `Value::Noval` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `api_key_scope(entopts: Value) -> Rc<ApiKeyScopeEntity>`

Create a new `ApiKeyScopeEntity` instance. Pass `Value::Noval` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `apple_pay_merchant_detail(entopts: Value) -> Rc<ApplePayMerchantDetailEntity>`

Create a new `ApplePayMerchantDetailEntity` instance. Pass `Value::Noval` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `apple_pay_session(entopts: Value) -> Rc<ApplePaySessionEntity>`

Create a new `ApplePaySessionEntity` instance. Pass `Value::Noval` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `dynamic_descriptor(entopts: Value) -> Rc<DynamicDescriptorEntity>`

Create a new `DynamicDescriptorEntity` instance. Pass `Value::Noval` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `iframe(entopts: Value) -> Rc<IframeEntity>`

Create a new `IframeEntity` instance. Pass `Value::Noval` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `iframe_instance(entopts: Value) -> Rc<IframeInstanceEntity>`

Create a new `IframeInstanceEntity` instance. Pass `Value::Noval` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `n3_d(entopts: Value) -> Rc<N3DEntity>`

Create a new `N3DEntity` instance. Pass `Value::Noval` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `record(entopts: Value) -> Rc<RecordEntity>`

Create a new `RecordEntity` instance. Pass `Value::Noval` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `subscription(entopts: Value) -> Rc<SubscriptionEntity>`

Create a new `SubscriptionEntity` instance. Pass `Value::Noval` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `three_d_secure_browser_authenticate(entopts: Value) -> Rc<ThreeDSecureBrowserAuthenticateEntity>`

Create a new `ThreeDSecureBrowserAuthenticateEntity` instance. Pass `Value::Noval` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `three_d_secure_browser_init(entopts: Value) -> Rc<ThreeDSecureBrowserInitEntity>`

Create a new `ThreeDSecureBrowserInitEntity` instance. Pass `Value::Noval` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `transaction_detail(entopts: Value) -> Rc<TransactionDetailEntity>`

Create a new `TransactionDetailEntity` instance. Pass `Value::Noval` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `transaction_meta(entopts: Value) -> Rc<TransactionMetaEntity>`

Create a new `TransactionMetaEntity` instance. Pass `Value::Noval` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `webhook(entopts: Value) -> Rc<WebhookEntity>`

Create a new `WebhookEntity` instance. Pass `Value::Noval` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `options_map() -> Value`

Return a deep copy of the current SDK options.

#### `get_utility() -> Rc<Utility>`

Return a copy of the SDK utility object.

#### `direct(fetchargs: Value) -> Result<Value, BluefinPayconexError>`

Make a direct HTTP request to any API endpoint. `Ok` is a result `Value::Map`
with `ok`, `status`, `headers`, `data`, and `text` (or `err` on failure). This
escape hatch resolves to `Ok` even on a non-2xx response — branch on
`getp(&result, "ok")`.

**Parameters (`fetchargs` map keys):**

| Key | Value type | Description |
| --- | --- | --- |
| `path` | `string` | URL path with optional `{param}` placeholders. |
| `method` | `string` | HTTP method (default: `"GET"`). |
| `params` | `map` | Path parameter values. |
| `query` | `map` | Query string parameters. |
| `headers` | `map` | Request headers (merged with defaults). |
| `body` | `any` | Request body (maps are JSON-serialized). |

#### `prepare(fetchargs: Value) -> Result<Value, BluefinPayconexError>`

Prepare a fetch definition without sending. Returns the fetchdef on `Ok`.


---

## AccountEntity

```rust
let account = client.account(Value::Noval);
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `String` | No |  |

### Common Methods

#### `data(args: Option<&Value>) -> Value`

Get the entity data. Pass `Some(&map)` to set it.

#### `matchv(args: Option<&Value>) -> Value`

Get the entity match criteria. Pass `Some(&map)` to set it.

#### `make() -> Rc<dyn Entity>`

Create a new `AccountEntity` instance with the same options.

#### `get_name() -> String`

Return the entity name.


---

## AccountUpdaterScheduleWithResultEntity

```rust
let account_updater_schedule_with_result = client.account_updater_schedule_with_result(Value::Noval);
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `createdAt` | `String` | Yes | When this record was created |
| `enabled` | `bool` | Yes | Whether this record is enabled or not |
| `expiry` | `String` | No | The card expiration of the record |
| `id` | `String` | Yes | The ID of this record |
| `mostRecentUpdate` | `std::collections::HashMap<String, Value>` | No |  |
| `token` | `String` | Yes | The token that can be used to fetch the real PAN to be updated |
| `type` | `String` | Yes | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `updatedAt` | `String` | Yes | When this record was updated |

### Operations

#### `list(reqmatch: Value, ctrl: Value) -> Result<Vec<Rc<Self>>, BluefinPayconexError>`

List entities matching the given criteria. The match must include `account_id`, `schedule_id`. `Ok` is a `Vec` of entities, one per record.

```rust
let results = client.account_updater_schedule_with_result(Value::Noval).list(jo(vec![("account_id", Value::str("example")), ("schedule_id", Value::str("example"))]), Value::Noval).unwrap();
for account_updater_schedule_with_result in &results {
    println!("{:?}", account_updater_schedule_with_result.data(None));
}
```

### Common Methods

#### `data(args: Option<&Value>) -> Value`

Get the entity data. Pass `Some(&map)` to set it.

#### `matchv(args: Option<&Value>) -> Value`

Get the entity match criteria. Pass `Some(&map)` to set it.

#### `make() -> Rc<dyn Entity>`

Create a new `AccountUpdaterScheduleWithResultEntity` instance with the same options.

#### `get_name() -> String`

Return the entity name.


---

## AccountUpdaterSubscriptionWithResultEntity

```rust
let account_updater_subscription_with_result = client.account_updater_subscription_with_result(Value::Noval);
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `account_updater_pan_updates` | `Vec<Value>` | No | Details about the subscription to create |
| `createdAt` | `String` | No | When this schedule was created |
| `enabled` | `bool` | No | Whether this schedule is enabled or not |
| `id` | `String` | No | The ID of the schedule |
| `periodDate` | `String` | No | The date that should be used to calculate when a schedule should run |
| `periodId` | `String` | No | How often a specified action should happen. |
| `records` | `Vec<Value>` | No |  |
| `responseFormat` | `String` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `String` | No | The ShieldConex template reference |
| `updatedAt` | `String` | No | When this record was last updated |

### Operations

#### `create(reqdata: Value, ctrl: Value) -> Result<Rc<Self>, BluefinPayconexError>`

Create a new entity with the given data. `Ok` is the created entity, and `Err` a failure.

```rust
let result = client.account_updater_subscription_with_result(Value::Noval).create(jo(vec![
    ("account_id", Value::str("example_account_id")),  // String
    ("subscription_id", Value::str("example_subscription_id")),  // String
]), Value::Noval).unwrap();
```

### Common Methods

#### `data(args: Option<&Value>) -> Value`

Get the entity data. Pass `Some(&map)` to set it.

#### `matchv(args: Option<&Value>) -> Value`

Get the entity match criteria. Pass `Some(&map)` to set it.

#### `make() -> Rc<dyn Entity>`

Create a new `AccountUpdaterSubscriptionWithResultEntity` instance with the same options.

#### `get_name() -> String`

Return the entity name.


---

## AccountUpdaterUpdateEntity

```rust
let account_updater_update = client.account_updater_update(Value::Noval);
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `accountUpdaterScheduleRecordId` | `String` | No | The Account Updater Schedule record associated with this update |
| `format` | `String` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `id` | `String` | No | The ID of this specific update |
| `newExpiry` | `String` | No | The new expiry that was fetched from the Account Updater |
| `newToken` | `String` | No | The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, or a raw PAN, depending on the requested format) |
| `oldExpiry` | `String` | No | The old expiry from before the update happened |
| `oldToken` | `String` | No | The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, depending on how the schedule was created) |
| `recurringSchedules` | `Vec<Value>` | No | The list of PayConex recurring schedules associated with this update |
| `status` | `String` | No | The status that was returned for a specific update request from the AccountUpdater Service. |
| `updateId` | `String` | No | The ID linking updates together |
| `updatedAt` | `String` | No | The time that the record was updated at |

### Operations

#### `list(reqmatch: Value, ctrl: Value) -> Result<Vec<Rc<Self>>, BluefinPayconexError>`

List entities matching the given criteria. The match must include `account_id`, `update_id`. `Ok` is a `Vec` of entities, one per record.

```rust
let results = client.account_updater_update(Value::Noval).list(jo(vec![("account_id", Value::str("example")), ("update_id", Value::str("example"))]), Value::Noval).unwrap();
for account_updater_update in &results {
    println!("{:?}", account_updater_update.data(None));
}
```

### Common Methods

#### `data(args: Option<&Value>) -> Value`

Get the entity data. Pass `Some(&map)` to set it.

#### `matchv(args: Option<&Value>) -> Value`

Get the entity match criteria. Pass `Some(&map)` to set it.

#### `make() -> Rc<dyn Entity>`

Create a new `AccountUpdaterUpdateEntity` instance with the same options.

#### `get_name() -> String`

Return the entity name.


---

## ApiKeyEntity

```rust
let api_key = client.api_key(Value::Noval);
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `accounts` | `Vec<Value>` | No |  |
| `enabled` | `bool` | No | Indicates if the key is enabled. |
| `expiresAt` | `String` | No | Timestamp at which point this API Key will expire. |
| `expiresIn` | `String` | No | How long this key should live for. |
| `id` | `String` | No | The ID of this APIKey |
| `label` | `String` | No | A word or short phrase that describes an API Key. |
| `methods` | `Vec<Value>` | No |  |
| `scopes` | `Vec<Value>` | No |  |
| `secret` | `String` | No | Secret Key. |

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

#### `list(reqmatch: Value, ctrl: Value) -> Result<Vec<Rc<Self>>, BluefinPayconexError>`

List entities matching the given criteria. The match must include `account_id`. `Ok` is a `Vec` of entities, one per record.

```rust
let results = client.api_key(Value::Noval).list(jo(vec![("account_id", Value::str("example"))]), Value::Noval).unwrap();
for api_key in &results {
    println!("{:?}", api_key.data(None));
}
```

#### `load(reqmatch: Value, ctrl: Value) -> Result<Rc<Self>, BluefinPayconexError>`

Load a single entity matching the given criteria. `Ok` is the entity, whose record `data(None)` reads, and `Err` a failure.

```rust
let result = client.api_key(Value::Noval).load(jo(vec![("id", Value::str("api_key_id")), ("account_id", Value::str("account_id"))]), Value::Noval).unwrap();
println!("{:?}", result.data(None));
```

#### `create(reqdata: Value, ctrl: Value) -> Result<Rc<Self>, BluefinPayconexError>`

Create a new entity with the given data. `Ok` is the created entity, and `Err` a failure.

```rust
let result = client.api_key(Value::Noval).create(jo(vec![
    ("account_id", Value::str("example_account_id")),  // String
    ("label", Value::str("example_label")),  // String
    ("scopes", Value::empty_list()),  // Vec<Value>
]), Value::Noval).unwrap();
```

#### `update(reqdata: Value, ctrl: Value) -> Result<Rc<Self>, BluefinPayconexError>`

Update an existing entity. The data must include the entity `id`. `Ok` is the updated entity.

```rust
let result = client.api_key(Value::Noval).update(jo(vec![
    ("id", Value::str("api_key_id")),
    ("account_id", Value::str("account_id")),
    // Fields to update
]), Value::Noval).unwrap();
```

#### `remove(reqmatch: Value, ctrl: Value) -> Result<Rc<Self>, BluefinPayconexError>`

Remove the entity matching the given criteria. `Ok` is the entity, marked as deleted, and `Err` a failure.

```rust
let result = client.api_key(Value::Noval).remove(jo(vec![("id", Value::str("api_key_id")), ("account_id", Value::str("account_id"))]), Value::Noval).unwrap();
println!("{:?}", result.data(None));
```

### Common Methods

#### `data(args: Option<&Value>) -> Value`

Get the entity data. Pass `Some(&map)` to set it.

#### `matchv(args: Option<&Value>) -> Value`

Get the entity match criteria. Pass `Some(&map)` to set it.

#### `make() -> Rc<dyn Entity>`

Create a new `ApiKeyEntity` instance with the same options.

#### `get_name() -> String`

Return the entity name.


---

## ApiKeyScopeEntity

```rust
let api_key_scope = client.api_key_scope(Value::Noval);
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `category` | `String` | No | Scoped category |
| `description` | `String` | No | A short description for the scope |
| `enabled` | `bool` | No | Indicates if the scope is enabled. |
| `level` | `i64` | No | The scopes level. |
| `scope` | `String` | No | \| **Scope** \| **Description** \| \|---------------------------------------\|------------------------------------\| \| `pcx:account_updater:results:read` \|View Account Updater results \| \| `pcx:account_updater:schedules:create` \|Create an… |

### Operations

#### `list(reqmatch: Value, ctrl: Value) -> Result<Vec<Rc<Self>>, BluefinPayconexError>`

List entities matching the given criteria. The match is optional — pass `Value::Noval` to list all records. `Ok` is a `Vec` of entities, one per record.

```rust
let results = client.api_key_scope(Value::Noval).list(Value::Noval, Value::Noval).unwrap();
for api_key_scope in &results {
    println!("{:?}", api_key_scope.data(None));
}
```

### Common Methods

#### `data(args: Option<&Value>) -> Value`

Get the entity data. Pass `Some(&map)` to set it.

#### `matchv(args: Option<&Value>) -> Value`

Get the entity match criteria. Pass `Some(&map)` to set it.

#### `make() -> Rc<dyn Entity>`

Create a new `ApiKeyScopeEntity` instance with the same options.

#### `get_name() -> String`

Return the entity name.


---

## ApplePayMerchantDetailEntity

```rust
let apple_pay_merchant_detail = client.apple_pay_merchant_detail(Value::Noval);
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `domains` | `Vec<Value>` | Yes | The list of domains registered with ApplePay |
| `merchantUrl` | `String` | Yes | The Merchant URL |
| `partnerMerchantName` | `String` | No | The display name of the merchant |
| `payconexAccountId` | `String` | Yes | The Account ID of the account that made the request |

### Field Usage by Operation

| Field | load | create |
| --- | --- | --- |
| `domains` | - | - |
| `merchantUrl` | - | Yes |
| `partnerMerchantName` | - | - |
| `payconexAccountId` | - | - |

### Operations

#### `load(reqmatch: Value, ctrl: Value) -> Result<Rc<Self>, BluefinPayconexError>`

Load a single entity matching the given criteria. `Ok` is the entity, whose record `data(None)` reads, and `Err` a failure.

```rust
let result = client.apple_pay_merchant_detail(Value::Noval).load(jo(vec![("account_id", Value::Num(1.0))]), Value::Noval).unwrap();
println!("{:?}", result.data(None));
```

#### `create(reqdata: Value, ctrl: Value) -> Result<Rc<Self>, BluefinPayconexError>`

Create a new entity with the given data. `Ok` is the created entity, and `Err` a failure.

```rust
let result = client.apple_pay_merchant_detail(Value::Noval).create(jo(vec![
    ("account_id", Value::Num(1.0)),  // i64
    ("domains", Value::empty_list()),  // Vec<Value>
]), Value::Noval).unwrap();
```

### Common Methods

#### `data(args: Option<&Value>) -> Value`

Get the entity data. Pass `Some(&map)` to set it.

#### `matchv(args: Option<&Value>) -> Value`

Get the entity match criteria. Pass `Some(&map)` to set it.

#### `make() -> Rc<dyn Entity>`

Create a new `ApplePayMerchantDetailEntity` instance with the same options.

#### `get_name() -> String`

Return the entity name.


---

## ApplePaySessionEntity

```rust
let apple_pay_session = client.apple_pay_session(Value::Noval);
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `displayName` | `String` | No | The name that will be printed on the button |
| `display_name` | `String` | No | The name to be displayed on the payment sheet |
| `domainName` | `String` | No | The domain that requested the payment session |
| `epochTimestamp` | `i64` | No | The timestamp for when the session was requested |
| `expiresAt` | `i64` | No | When the session expires |
| `merchantIdentifier` | `String` | No | The Base64 representation of the merhchant identifier |
| `merchantSessionIdentifier` | `String` | No | The identifier for the current session |
| `nonce` | `i64` | No | A unique nonce |
| `operationalAnalyticsIdentifier` | `String` | No | Identifier for Apple Analytics |
| `referrer` | `String` | Yes | The domain that the button will be loaded on |
| `retries` | `i64` | No | The number of retries |
| `signature` | `String` | No | The signature returned by Apple |

### Operations

#### `create(reqdata: Value, ctrl: Value) -> Result<Rc<Self>, BluefinPayconexError>`

Create a new entity with the given data. `Ok` is the created entity, and `Err` a failure.

```rust
let result = client.apple_pay_session(Value::Noval).create(jo(vec![
    ("account_id", Value::Num(1.0)),  // i64
    ("referrer", Value::str("example_referrer")),  // String
]), Value::Noval).unwrap();
```

### Common Methods

#### `data(args: Option<&Value>) -> Value`

Get the entity data. Pass `Some(&map)` to set it.

#### `matchv(args: Option<&Value>) -> Value`

Get the entity match criteria. Pass `Some(&map)` to set it.

#### `make() -> Rc<dyn Entity>`

Create a new `ApplePaySessionEntity` instance with the same options.

#### `get_name() -> String`

Return the entity name.


---

## DynamicDescriptorEntity

```rust
let dynamic_descriptor = client.dynamic_descriptor(Value::Noval);
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `city` | `String` | No | City for the dynamic descriptor |
| `descriptor` | `String` | No | Descriptor content |
| `id` | `String` | No | The Alphanumeric ID of the dynamic descriptor |
| `name` | `String` | No | Name of the dynamic descriptor |
| `state` | `String` | No |  |

### Field Usage by Operation

| Field | load | list | create | update | remove |
| --- | --- | --- | --- | --- | --- |
| `city` | - | - | Yes | - | - |
| `descriptor` | - | - | Yes | - | - |
| `id` | - | - | - | - | - |
| `name` | - | - | Yes | - | - |
| `state` | - | - | Yes | - | - |

### Operations

#### `list(reqmatch: Value, ctrl: Value) -> Result<Vec<Rc<Self>>, BluefinPayconexError>`

List entities matching the given criteria. The match must include `account_id`. `Ok` is a `Vec` of entities, one per record.

```rust
let results = client.dynamic_descriptor(Value::Noval).list(jo(vec![("account_id", Value::str("example"))]), Value::Noval).unwrap();
for dynamic_descriptor in &results {
    println!("{:?}", dynamic_descriptor.data(None));
}
```

#### `load(reqmatch: Value, ctrl: Value) -> Result<Rc<Self>, BluefinPayconexError>`

Load a single entity matching the given criteria. `Ok` is the entity, whose record `data(None)` reads, and `Err` a failure.

```rust
let result = client.dynamic_descriptor(Value::Noval).load(jo(vec![("id", Value::str("dynamic_descriptor_id")), ("account_id", Value::str("account_id"))]), Value::Noval).unwrap();
println!("{:?}", result.data(None));
```

#### `create(reqdata: Value, ctrl: Value) -> Result<Rc<Self>, BluefinPayconexError>`

Create a new entity with the given data. `Ok` is the created entity, and `Err` a failure.

```rust
let result = client.dynamic_descriptor(Value::Noval).create(jo(vec![
    ("account_id", Value::str("example_account_id")),  // String
    ("city", Value::str("example_city")),  // String
    ("descriptor", Value::str("example_descriptor")),  // String
    ("name", Value::str("example_name")),  // String
    ("state", Value::str("example_state")),  // String
]), Value::Noval).unwrap();
```

#### `update(reqdata: Value, ctrl: Value) -> Result<Rc<Self>, BluefinPayconexError>`

Update an existing entity. The data must include the entity `id`. `Ok` is the updated entity.

```rust
let result = client.dynamic_descriptor(Value::Noval).update(jo(vec![
    ("id", Value::str("dynamic_descriptor_id")),
    ("account_id", Value::str("account_id")),
    // Fields to update
]), Value::Noval).unwrap();
```

#### `remove(reqmatch: Value, ctrl: Value) -> Result<Rc<Self>, BluefinPayconexError>`

Remove the entity matching the given criteria. `Ok` is the entity, marked as deleted, and `Err` a failure.

```rust
let result = client.dynamic_descriptor(Value::Noval).remove(jo(vec![("id", Value::str("dynamic_descriptor_id")), ("account_id", Value::str("account_id"))]), Value::Noval).unwrap();
println!("{:?}", result.data(None));
```

### Common Methods

#### `data(args: Option<&Value>) -> Value`

Get the entity data. Pass `Some(&map)` to set it.

#### `matchv(args: Option<&Value>) -> Value`

Get the entity match criteria. Pass `Some(&map)` to set it.

#### `make() -> Rc<dyn Entity>`

Create a new `DynamicDescriptorEntity` instance with the same options.

#### `get_name() -> String`

Return the entity name.


---

## IframeEntity

```rust
let iframe = client.iframe(Value::Noval);
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `achSettings` | `std::collections::HashMap<String, Value>` | No |  |
| `allowedParentDomains` | `Vec<Value>` | Yes | Only load the iframe if the parent page's domain matches one of the values. |
| `allowedPaymentMethods` | `Vec<Value>` | Yes |  |
| `cardSettings` | `std::collections::HashMap<String, Value>` | No |  |
| `clickToPaySettings` | `std::collections::HashMap<String, Value>` | No | Settings for Click to Pay |
| `currency` | `String` | No |  |
| `id` | `String` | No |  |
| `label` | `String` | Yes | A word or short phrase that describes the iframe instance. |
| `language` | `String` | No | The language to render the payment form in |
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

#### `list(reqmatch: Value, ctrl: Value) -> Result<Vec<Rc<Self>>, BluefinPayconexError>`

List entities matching the given criteria. The match must include `account_id`. `Ok` is a `Vec` of entities, one per record.

```rust
let results = client.iframe(Value::Noval).list(jo(vec![("account_id", Value::str("example"))]), Value::Noval).unwrap();
for iframe in &results {
    println!("{:?}", iframe.data(None));
}
```

#### `load(reqmatch: Value, ctrl: Value) -> Result<Rc<Self>, BluefinPayconexError>`

Load a single entity matching the given criteria. `Ok` is the entity, whose record `data(None)` reads, and `Err` a failure.

```rust
let result = client.iframe(Value::Noval).load(jo(vec![("account_id", Value::str("account_id")), ("iframe_id", Value::str("iframe_id"))]), Value::Noval).unwrap();
println!("{:?}", result.data(None));
```

#### `create(reqdata: Value, ctrl: Value) -> Result<Rc<Self>, BluefinPayconexError>`

Create a new entity with the given data. `Ok` is the created entity, and `Err` a failure.

```rust
let result = client.iframe(Value::Noval).create(jo(vec![
    ("account_id", Value::str("example_account_id")),  // String
    ("allowedParentDomains", Value::empty_list()),  // Vec<Value>
    ("allowedPaymentMethods", Value::empty_list()),  // Vec<Value>
    ("label", Value::str("example_label")),  // String
]), Value::Noval).unwrap();
```

#### `update(reqdata: Value, ctrl: Value) -> Result<Rc<Self>, BluefinPayconexError>`

Update an existing entity. `Ok` is the updated entity.

```rust
let result = client.iframe(Value::Noval).update(jo(vec![
    ("account_id", Value::str("account_id")),
    ("iframe_id", Value::str("iframe_id")),
    // Fields to update
]), Value::Noval).unwrap();
```

#### `remove(reqmatch: Value, ctrl: Value) -> Result<Rc<Self>, BluefinPayconexError>`

Remove the entity matching the given criteria. `Ok` is the entity, marked as deleted, and `Err` a failure.

```rust
let result = client.iframe(Value::Noval).remove(jo(vec![("account_id", Value::str("account_id")), ("iframe_id", Value::str("iframe_id"))]), Value::Noval).unwrap();
println!("{:?}", result.data(None));
```

### Common Methods

#### `data(args: Option<&Value>) -> Value`

Get the entity data. Pass `Some(&map)` to set it.

#### `matchv(args: Option<&Value>) -> Value`

Get the entity match criteria. Pass `Some(&map)` to set it.

#### `make() -> Rc<dyn Entity>`

Create a new `IframeEntity` instance with the same options.

#### `get_name() -> String`

Return the entity name.


---

## IframeInstanceEntity

```rust
let iframe_instance = client.iframe_instance(Value::Noval);
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `amount` | `String` | No | The amount that the payment iFrame is for |
| `currency` | `String` | No |  |
| `customer` | `std::collections::HashMap<String, Value>` | No |  |
| `id` | `String` | No |  |
| `initializeTransaction` | `bool` | No | Make a tranaction init in the background |
| `label` | `String` | Yes | A word or short phrase that describes the iframe instance. |
| `language` | `String` | No |  |
| `reference` | `String` | No | Merchant reference. |
| `timeout` | `f64` | No | timeout in seconds |
| `tokens` | `Vec<Value>` | No |  |

### Operations

#### `load(reqmatch: Value, ctrl: Value) -> Result<Rc<Self>, BluefinPayconexError>`

Load a single entity matching the given criteria. `Ok` is the entity, whose record `data(None)` reads, and `Err` a failure.

```rust
let result = client.iframe_instance(Value::Noval).load(jo(vec![("id", Value::str("iframe_instance_id")), ("account_id", Value::str("account_id")), ("payment_iframe_id", Value::str("payment_iframe_id"))]), Value::Noval).unwrap();
println!("{:?}", result.data(None));
```

#### `create(reqdata: Value, ctrl: Value) -> Result<Rc<Self>, BluefinPayconexError>`

Create a new entity with the given data. `Ok` is the created entity, and `Err` a failure.

```rust
let result = client.iframe_instance(Value::Noval).create(jo(vec![
    ("account_id", Value::str("example_account_id")),  // String
    ("payment_iframe_id", Value::str("example_payment_iframe_id")),  // String
    ("label", Value::str("example_label")),  // String
]), Value::Noval).unwrap();
```

### Common Methods

#### `data(args: Option<&Value>) -> Value`

Get the entity data. Pass `Some(&map)` to set it.

#### `matchv(args: Option<&Value>) -> Value`

Get the entity match criteria. Pass `Some(&map)` to set it.

#### `make() -> Rc<dyn Entity>`

Create a new `IframeInstanceEntity` instance with the same options.

#### `get_name() -> String`

Return the entity name.


---

## N3DEntity

```rust
let n3_d = client.n3_d(Value::Noval);
```

### Common Methods

#### `data(args: Option<&Value>) -> Value`

Get the entity data. Pass `Some(&map)` to set it.

#### `matchv(args: Option<&Value>) -> Value`

Get the entity match criteria. Pass `Some(&map)` to set it.

#### `make() -> Rc<dyn Entity>`

Create a new `N3DEntity` instance with the same options.

#### `get_name() -> String`

Return the entity name.


---

## RecordEntity

```rust
let record = client.record(Value::Noval);
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `String` | No |  |

### Operations

#### `remove(reqmatch: Value, ctrl: Value) -> Result<Rc<Self>, BluefinPayconexError>`

Remove the entity matching the given criteria. `Ok` is the entity, marked as deleted, and `Err` a failure.

```rust
let result = client.record(Value::Noval).remove(jo(vec![("id", Value::str("record_id")), ("account_id", Value::str("account_id")), ("subscription_id", Value::str("subscription_id"))]), Value::Noval).unwrap();
println!("{:?}", result.data(None));
```

### Common Methods

#### `data(args: Option<&Value>) -> Value`

Get the entity data. Pass `Some(&map)` to set it.

#### `matchv(args: Option<&Value>) -> Value`

Get the entity match criteria. Pass `Some(&map)` to set it.

#### `make() -> Rc<dyn Entity>`

Create a new `RecordEntity` instance with the same options.

#### `get_name() -> String`

Return the entity name.


---

## SubscriptionEntity

```rust
let subscription = client.subscription(Value::Noval);
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `createdAt` | `String` | No | When this schedule was created |
| `enabled` | `bool` | No | Whether this schedule is enabled or not |
| `id` | `String` | No | The ID of the schedule |
| `periodDate` | `String` | No | The date that should be used to calculate when a schedule should run |
| `periodId` | `String` | No | How often a specified action should happen. |
| `records` | `Vec<Value>` | No |  |
| `responseFormat` | `String` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `String` | No | The ShieldConex template reference |
| `updatedAt` | `String` | No | When this record was last updated |

### Operations

#### `load(reqmatch: Value, ctrl: Value) -> Result<Rc<Self>, BluefinPayconexError>`

Load a single entity matching the given criteria. `Ok` is the entity, whose record `data(None)` reads, and `Err` a failure.

```rust
let result = client.subscription(Value::Noval).load(jo(vec![("id", Value::str("subscription_id")), ("account_id", Value::str("account_id"))]), Value::Noval).unwrap();
println!("{:?}", result.data(None));
```

#### `update(reqdata: Value, ctrl: Value) -> Result<Rc<Self>, BluefinPayconexError>`

Update an existing entity. The data must include the entity `id`. `Ok` is the updated entity.

```rust
let result = client.subscription(Value::Noval).update(jo(vec![
    ("id", Value::str("subscription_id")),
    ("account_id", Value::str("account_id")),
    // Fields to update
]), Value::Noval).unwrap();
```

#### `remove(reqmatch: Value, ctrl: Value) -> Result<Rc<Self>, BluefinPayconexError>`

Remove the entity matching the given criteria. `Ok` is the entity, marked as deleted, and `Err` a failure.

```rust
let result = client.subscription(Value::Noval).remove(jo(vec![("id", Value::str("subscription_id")), ("account_id", Value::str("account_id"))]), Value::Noval).unwrap();
println!("{:?}", result.data(None));
```

### Common Methods

#### `data(args: Option<&Value>) -> Value`

Get the entity data. Pass `Some(&map)` to set it.

#### `matchv(args: Option<&Value>) -> Value`

Get the entity match criteria. Pass `Some(&map)` to set it.

#### `make() -> Rc<dyn Entity>`

Create a new `SubscriptionEntity` instance with the same options.

#### `get_name() -> String`

Return the entity name.


---

## ThreeDSecureBrowserAuthenticateEntity

```rust
let three_d_secure_browser_authenticate = client.three_d_secure_browser_authenticate(Value::Noval);
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `browser` | `std::collections::HashMap<String, Value>` | No |  |
| `card` | `std::collections::HashMap<String, Value>` | No |  |
| `challenge` | `std::collections::HashMap<String, Value>` | No |  |
| `customer` | `Value` | No |  |
| `purchase` | `std::collections::HashMap<String, Value>` | No |  |
| `serverTransactionID` | `String` | No | server transaction id |
| `shipping` | `std::collections::HashMap<String, Value>` | No |  |
| `status` | `String` | No | 3DS Internal status |
| `threeDSecureChallengeIndicator` | `String` | No |  |
| `threeDSecureId` | `String` | No | 3DSecure transaction id |
| `trace` | `std::collections::HashMap<String, Value>` | No |  |

### Operations

#### `create(reqdata: Value, ctrl: Value) -> Result<Rc<Self>, BluefinPayconexError>`

Create a new entity with the given data. `Ok` is the created entity, and `Err` a failure.

```rust
let result = client.three_d_secure_browser_authenticate(Value::Noval).create(jo(vec![
    ("account_id", Value::str("example_account_id")),  // String
    ("resource_id", Value::str("example_resource_id")),  // String
]), Value::Noval).unwrap();
```

### Common Methods

#### `data(args: Option<&Value>) -> Value`

Get the entity data. Pass `Some(&map)` to set it.

#### `matchv(args: Option<&Value>) -> Value`

Get the entity match criteria. Pass `Some(&map)` to set it.

#### `make() -> Rc<dyn Entity>`

Create a new `ThreeDSecureBrowserAuthenticateEntity` instance with the same options.

#### `get_name() -> String`

Return the entity name.


---

## ThreeDSecureBrowserInitEntity

```rust
let three_d_secure_browser_init = client.three_d_secure_browser_init(Value::Noval);
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `acsResultUrl` | `Value` | No | acs result checker url |
| `acsUrl` | `Value` | No | acs url |
| `cvv` | `String` | No |  |
| `expiry` | `String` | Yes | The expiration date of the card |
| `pan` | `String` | Yes |  |
| `paymentDetailsReference` | `String` | No | This is a reference to your payment details, separate to your Bluefin Payment token reference |
| `serverTransactionID` | `String` | No | server transaction id |
| `status` | `String` | No | 3DS Internal status |
| `threeDSecureData` | `String` | No | Acs method base 64 encoded url and token |
| `threeDSecureId` | `String` | No | 3DSecure transaction id |

### Operations

#### `create(reqdata: Value, ctrl: Value) -> Result<Rc<Self>, BluefinPayconexError>`

Create a new entity with the given data. `Ok` is the created entity, and `Err` a failure.

```rust
let result = client.three_d_secure_browser_init(Value::Noval).create(jo(vec![
    ("account_id", Value::str("example_account_id")),  // String
    ("expiry", Value::str("example_expiry")),  // String
    ("pan", Value::str("example_pan")),  // String
]), Value::Noval).unwrap();
```

### Common Methods

#### `data(args: Option<&Value>) -> Value`

Get the entity data. Pass `Some(&map)` to set it.

#### `matchv(args: Option<&Value>) -> Value`

Get the entity match criteria. Pass `Some(&map)` to set it.

#### `make() -> Rc<dyn Entity>`

Create a new `ThreeDSecureBrowserInitEntity` instance with the same options.

#### `get_name() -> String`

Return the entity name.


---

## TransactionDetailEntity

```rust
let transaction_detail = client.transaction_detail(Value::Noval);
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `amounts` | `std::collections::HashMap<String, Value>` | No |  |
| `auth` | `std::collections::HashMap<String, Value>` | No |  |
| `card` | `std::collections::HashMap<String, Value>` | No | Details about the card used for the transaction |
| `customer` | `std::collections::HashMap<String, Value>` | No |  |
| `description` | `String` | No |  |
| `id` | `String` | No | Transaction id. |
| `items` | `Vec<Value>` | No |  |
| `level2` | `std::collections::HashMap<String, Value>` | No |  |
| `level3` | `std::collections::HashMap<String, Value>` | No |  |
| `overrides` | `std::collections::HashMap<String, Value>` | No |  |
| `shippingAddress` | `std::collections::HashMap<String, Value>` | No |  |
| `status` | `String` | Yes | The status of the transaction \| Status \| Description \| \| ------------- \| --------------------------------------------- \| \| `APPROVED` \| The transaction was approved \| \| `DECLINED` \| The transaction was declined \| \| `FAILED` \| ??? |
| `timestamp` | `String` | No |  |
| `trace` | `std::collections::HashMap<String, Value>` | No |  |

### Operations

#### `load(reqmatch: Value, ctrl: Value) -> Result<Rc<Self>, BluefinPayconexError>`

Load a single entity matching the given criteria. `Ok` is the entity, whose record `data(None)` reads, and `Err` a failure.

```rust
let result = client.transaction_detail(Value::Noval).load(jo(vec![("account_id", Value::str("account_id")), ("transaction_id", Value::str("transaction_id"))]), Value::Noval).unwrap();
println!("{:?}", result.data(None));
```

#### `update(reqdata: Value, ctrl: Value) -> Result<Rc<Self>, BluefinPayconexError>`

Update an existing entity. `Ok` is the updated entity.

```rust
let result = client.transaction_detail(Value::Noval).update(jo(vec![
    ("account_id", Value::str("account_id")),
    ("transaction_id", Value::str("transaction_id")),
    // Fields to update
]), Value::Noval).unwrap();
```

### Common Methods

#### `data(args: Option<&Value>) -> Value`

Get the entity data. Pass `Some(&map)` to set it.

#### `matchv(args: Option<&Value>) -> Value`

Get the entity match criteria. Pass `Some(&map)` to set it.

#### `make() -> Rc<dyn Entity>`

Create a new `TransactionDetailEntity` instance with the same options.

#### `get_name() -> String`

Return the entity name.


---

## TransactionMetaEntity

```rust
let transaction_meta = client.transaction_meta(Value::Noval);
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `customer` | `std::collections::HashMap<String, Value>` | No |  |
| `description` | `String` | No |  |
| `items` | `Vec<Value>` | No |  |
| `level2` | `std::collections::HashMap<String, Value>` | No |  |
| `level3` | `std::collections::HashMap<String, Value>` | No |  |
| `shippingAddress` | `std::collections::HashMap<String, Value>` | No |  |
| `trace` | `std::collections::HashMap<String, Value>` | No |  |

### Operations

#### `create(reqdata: Value, ctrl: Value) -> Result<Rc<Self>, BluefinPayconexError>`

Create a new entity with the given data. `Ok` is the created entity, and `Err` a failure.

```rust
let result = client.transaction_meta(Value::Noval).create(jo(vec![
    ("account_id", Value::str("example_account_id")),  // String
]), Value::Noval).unwrap();
```

### Common Methods

#### `data(args: Option<&Value>) -> Value`

Get the entity data. Pass `Some(&map)` to set it.

#### `matchv(args: Option<&Value>) -> Value`

Get the entity match criteria. Pass `Some(&map)` to set it.

#### `make() -> Rc<dyn Entity>`

Create a new `TransactionMetaEntity` instance with the same options.

#### `get_name() -> String`

Return the entity name.


---

## WebhookEntity

```rust
let webhook = client.webhook(Value::Noval);
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `event` | `String` | Yes |  |
| `id` | `String` | No |  |
| `url` | `String` | Yes | Where we should sent a notification about updates |

### Operations

#### `list(reqmatch: Value, ctrl: Value) -> Result<Vec<Rc<Self>>, BluefinPayconexError>`

List entities matching the given criteria. The match must include `account_id`. `Ok` is a `Vec` of entities, one per record.

```rust
let results = client.webhook(Value::Noval).list(jo(vec![("account_id", Value::str("example"))]), Value::Noval).unwrap();
for webhook in &results {
    println!("{:?}", webhook.data(None));
}
```

#### `load(reqmatch: Value, ctrl: Value) -> Result<Rc<Self>, BluefinPayconexError>`

Load a single entity matching the given criteria. `Ok` is the entity, whose record `data(None)` reads, and `Err` a failure.

```rust
let result = client.webhook(Value::Noval).load(jo(vec![("id", Value::str("webhook_id")), ("account_id", Value::str("account_id"))]), Value::Noval).unwrap();
println!("{:?}", result.data(None));
```

#### `create(reqdata: Value, ctrl: Value) -> Result<Rc<Self>, BluefinPayconexError>`

Create a new entity with the given data. `Ok` is the created entity, and `Err` a failure.

```rust
let result = client.webhook(Value::Noval).create(jo(vec![
    ("account_id", Value::str("example_account_id")),  // String
    ("event", Value::str("example_event")),  // String
    ("url", Value::str("example_url")),  // String
]), Value::Noval).unwrap();
```

#### `update(reqdata: Value, ctrl: Value) -> Result<Rc<Self>, BluefinPayconexError>`

Update an existing entity. The data must include the entity `id`. `Ok` is the updated entity.

```rust
let result = client.webhook(Value::Noval).update(jo(vec![
    ("id", Value::str("webhook_id")),
    ("account_id", Value::str("account_id")),
    // Fields to update
]), Value::Noval).unwrap();
```

#### `remove(reqmatch: Value, ctrl: Value) -> Result<Rc<Self>, BluefinPayconexError>`

Remove the entity matching the given criteria. `Ok` is the entity, marked as deleted, and `Err` a failure.

```rust
let result = client.webhook(Value::Noval).remove(jo(vec![("id", Value::str("webhook_id")), ("account_id", Value::str("account_id"))]), Value::Noval).unwrap();
println!("{:?}", result.data(None));
```

### Common Methods

#### `data(args: Option<&Value>) -> Value`

Get the entity data. Pass `Some(&map)` to set it.

#### `matchv(args: Option<&Value>) -> Value`

Get the entity match criteria. Pass `Some(&map)` to set it.

#### `make() -> Rc<dyn Entity>`

Create a new `WebhookEntity` instance with the same options.

#### `get_name() -> String`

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

```rust
let client = BluefinPayconexSDK::new(jo(vec![
    ("feature", jo(vec![
        ("audit", jo(vec![("active", Value::Bool(true))])),
        ("clienttrack", jo(vec![("active", Value::Bool(true))])),
        ("debug", jo(vec![("active", Value::Bool(true))])),
        ("hmac", jo(vec![("active", Value::Bool(true))])),
        ("idempotency", jo(vec![("active", Value::Bool(true))])),
        ("log", jo(vec![("active", Value::Bool(true))])),
        ("metrics", jo(vec![("active", Value::Bool(true))])),
        ("paging", jo(vec![("active", Value::Bool(true))])),
        ("ratelimit", jo(vec![("active", Value::Bool(true))])),
        ("retry", jo(vec![("active", Value::Bool(true))])),
        ("telemetry", jo(vec![("active", Value::Bool(true))])),
        ("test", jo(vec![("active", Value::Bool(true))])),
        ("timeout", jo(vec![("active", Value::Bool(true))])),
    ])),
]))
.expect("valid client options");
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

