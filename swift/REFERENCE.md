# BluefinPayconex Swift SDK Reference

Complete API reference for the BluefinPayconex Swift SDK.


## BluefinPayconexSDK

### Constructor

```swift
let client = BluefinPayconexSDK(options)
```

Create a new SDK client instance. `options` is a `VMap` of `Value`.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `options` | `VMap` | SDK configuration options. |
| `options["apikey"]` | `String` | API key for authentication. |
| `options["base"]` | `String` | Base URL for API requests. |
| `options["prefix"]` | `String` | URL prefix appended after base. |
| `options["suffix"]` | `String` | URL suffix appended after path. |
| `options["headers"]` | `VMap` | Custom headers for all requests. |
| `options["feature"]` | `VMap` | Feature configuration. |
| `options["system"]` | `VMap` | System overrides (e.g. custom fetch). |


### Static Methods

#### `BluefinPayconexSDK.testSDK(testopts, sdkopts)`

Create a test client with mock features active. Both arguments may be `nil`.

```swift
let client = BluefinPayconexSDK.testSDK(nil, nil)
```


### Instance Methods

#### `AccountUpdater(entopts)`

Create a new `AccountUpdater` entity instance. Pass `nil` for no initial
options.

#### `AccountUpdaterSchedule(entopts)`

Create a new `AccountUpdaterSchedule` entity instance. Pass `nil` for no initial
options.

#### `AccountUpdaterScheduleWithResult(entopts)`

Create a new `AccountUpdaterScheduleWithResult` entity instance. Pass `nil` for no initial
options.

#### `AccountUpdaterSubscriptionWithResult(entopts)`

Create a new `AccountUpdaterSubscriptionWithResult` entity instance. Pass `nil` for no initial
options.

#### `AccountUpdaterUpdate(entopts)`

Create a new `AccountUpdaterUpdate` entity instance. Pass `nil` for no initial
options.

#### `ApiKey(entopts)`

Create a new `ApiKey` entity instance. Pass `nil` for no initial
options.

#### `ApplePayMerchantDetail(entopts)`

Create a new `ApplePayMerchantDetail` entity instance. Pass `nil` for no initial
options.

#### `ApplePaySession(entopts)`

Create a new `ApplePaySession` entity instance. Pass `nil` for no initial
options.

#### `DynamicDescriptor(entopts)`

Create a new `DynamicDescriptor` entity instance. Pass `nil` for no initial
options.

#### `IFrameCreateInstance(entopts)`

Create a new `IFrameCreateInstance` entity instance. Pass `nil` for no initial
options.

#### `IFrameInstance(entopts)`

Create a new `IFrameInstance` entity instance. Pass `nil` for no initial
options.

#### `Iframe(entopts)`

Create a new `Iframe` entity instance. Pass `nil` for no initial
options.

#### `Init(entopts)`

Create a new `Init` entity instance. Pass `nil` for no initial
options.

#### `ListApiKeyScopesEntry(entopts)`

Create a new `ListApiKeyScopesEntry` entity instance. Pass `nil` for no initial
options.

#### `PaymentIframe(entopts)`

Create a new `PaymentIframe` entity instance. Pass `nil` for no initial
options.

#### `ThreeDSecureAuth(entopts)`

Create a new `ThreeDSecureAuth` entity instance. Pass `nil` for no initial
options.

#### `ThreeDSecureBrowserInit(entopts)`

Create a new `ThreeDSecureBrowserInit` entity instance. Pass `nil` for no initial
options.

#### `ThreeDSecureStatus(entopts)`

Create a new `ThreeDSecureStatus` entity instance. Pass `nil` for no initial
options.

#### `TransactionDetail(entopts)`

Create a new `TransactionDetail` entity instance. Pass `nil` for no initial
options.

#### `Webhook(entopts)`

Create a new `Webhook` entity instance. Pass `nil` for no initial
options.

#### `optionsMap() -> VMap`

Return a deep copy of the current SDK options.

#### `getUtility() -> Utility`

Return a copy of the SDK utility object.

#### `direct(fetchargs) -> VMap`

Make a direct HTTP request to any API endpoint. Returns a result `VMap`
with `ok`, `status`, `headers`, and `data` (or `err` on failure).
This escape hatch never throws — branch on `result.entries["ok"]`.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `fetchargs["path"]` | `String` | URL path with optional `{param}` placeholders. |
| `fetchargs["method"]` | `String` | HTTP method (default: `"GET"`). |
| `fetchargs["params"]` | `VMap` | Path parameter values. |
| `fetchargs["query"]` | `VMap` | Query string parameters. |
| `fetchargs["headers"]` | `VMap` | Request headers (merged with defaults). |
| `fetchargs["body"]` | `Value` | Request body (maps are JSON-serialized). |

**Returns:** `VMap`

#### `prepare(fetchargs) throws -> VMap`

Prepare a fetch definition without sending. Returns the `fetchdef` and throws on error.


---

## AccountUpdater

```swift
let accountUpdater = client.AccountUpdater()
```

### Operations

#### `remove(reqmatch, ctrl) throws -> Value`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and throws on error.

```swift
let result = try client.AccountUpdater().remove(VMap([("account_id", .string("account_id")), ("subscription_id", .string("subscription_id"))]), nil)
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `AccountUpdater` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## AccountUpdaterSchedule

```swift
let accountUpdaterSchedule = client.AccountUpdaterSchedule()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `enabled` | `Bool` | No | Whether the schedule is enabled or disabled |
| `periodDate` | `String` | No | The date that should be used for calculating when a token should be sent to card_sync |
| `periodId` | `String` | Yes | How often a specified action should happen. |
| `responseFormat` | `String` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `tokens` | `[Value]` | Yes |  |

### Operations

#### `create(reqdata, ctrl) throws -> Value`

Create a new entity with the given data. Returns the created entity and throws on error.

```swift
let result = try client.AccountUpdaterSchedule().create(VMap([
    ("account_id", .string("example_account_id")),  // String
    ("periodId", .string("example_periodId")),  // String
    ("tokens", .list([]))  // [Value]
]), nil)
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `AccountUpdaterSchedule` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## AccountUpdaterScheduleWithResult

```swift
let accountUpdaterScheduleWithResult = client.AccountUpdaterScheduleWithResult()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `cards` | `[Value]` | Yes |  |
| `createdAt` | `String` | Yes | When this record was created |
| `enabled` | `Bool` | No | Whether the schedule is enabled or disabled |
| `expiry` | `String` | No | The card expiration of the record |
| `id` | `String` | Yes | The ID of this record |
| `mostRecentUpdate` | `VMap` | No |  |
| `periodDate` | `String` | No | The date that should be used for calculating when a token should be sent to card_sync |
| `periodId` | `String` | Yes | How often a specified action should happen. |
| `responseFormat` | `String` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `token` | `String` | Yes | The token that can be used to fetch the real PAN to be updated |
| `tokens` | `[Value]` | Yes |  |
| `type` | `String` | Yes | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `updatedAt` | `String` | Yes | When this record was updated |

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

#### `create(reqdata, ctrl) throws -> Value`

Create a new entity with the given data. Returns the created entity and throws on error.

```swift
let result = try client.AccountUpdaterScheduleWithResult().create(VMap([
    ("account_id", .string("example_account_id")),  // String
    ("cards", .list([])),  // [Value]
    ("createdAt", .string("example_createdAt")),  // String
    ("id", .string("example_id")),  // String
    ("periodId", .string("example_periodId")),  // String
    ("token", .string("example_token")),  // String
    ("tokens", .list([])),  // [Value]
    ("type", .string("example_type")),  // String
    ("updatedAt", .string("example_updatedAt"))  // String
]), nil)
```

#### `list(reqmatch, ctrl) throws -> Value`

List entities matching the given criteria. The match is optional — call `list(nil, nil)` to list all records. Returns a `Value` list of entities, one per record, and throws on error.

```swift
let results = try client.AccountUpdaterScheduleWithResult().list(VMap([("account_id", .string("example")), ("schedule_id", .string("example"))]), nil)
for item in results.asList?.items ?? [] {
    if let entity = item.asNative as? Entity {
        print(entity.data())
    }
}
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `AccountUpdaterScheduleWithResult` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## AccountUpdaterSubscriptionWithResult

```swift
let accountUpdaterSubscriptionWithResult = client.AccountUpdaterSubscriptionWithResult()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `account_updater_pan_updates` | `[Value]` | No | Details about the subscription to create |
| `account_updater_shieldconex_updates` | `[Value]` | No | Details about the records to add to the existing subscription |
| `account_updater_token_updates` | `[Value]` | No | Details about the subscription to create |
| `createdAt` | `String` | No | When this schedule was created |
| `enabled` | `Bool` | No | Whether this schedule is enabled or not |
| `id` | `String` | No | The ID of the schedule |
| `periodDate` | `String` | No | The date that should be used to calculate when a schedule should run |
| `periodId` | `String` | No | How often a specified action should happen. |
| `records` | `[Value]` | No |  |
| `responseFormat` | `String` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `String` | No | The ShieldConex template reference |
| `updatedAt` | `String` | No | When this record was last updated |

### Operations

#### `create(reqdata, ctrl) throws -> Value`

Create a new entity with the given data. Returns the created entity and throws on error.

```swift
let result = try client.AccountUpdaterSubscriptionWithResult().create(VMap([
    ("account_id", .string("example_account_id")),  // String
    ("subscription_id", .string("example_subscription_id"))  // String
]), nil)
```

#### `load(reqmatch, ctrl) throws -> Value`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, as a native `Value` that `asNative as? Entity` unwraps, and throws on error.

```swift
let result = try client.AccountUpdaterSubscriptionWithResult().load(VMap([("account_id", .string("account_id")), ("subscription_id", .string("subscription_id"))]), nil)
```

#### `update(reqdata, ctrl) throws -> Value`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and throws on error.

```swift
let result = try client.AccountUpdaterSubscriptionWithResult().update(VMap([
    ("account_id", .string("account_id")),
    ("subscription_id", .string("subscription_id"))
]), nil)
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `AccountUpdaterSubscriptionWithResult` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## AccountUpdaterUpdate

```swift
let accountUpdaterUpdate = client.AccountUpdaterUpdate()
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
| `recurringSchedules` | `[Value]` | No | The list of PayConex recurring schedules associated with this update |
| `status` | `String` | No | The status that was returned for a specific update request from the AccountUpdater Service. |
| `updateId` | `String` | No | The ID linking updates together |
| `updatedAt` | `String` | No | The time that the record was updated at |

### Operations

#### `load(reqmatch, ctrl) throws -> Value`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, as a native `Value` that `asNative as? Entity` unwraps, and throws on error.

```swift
let result = try client.AccountUpdaterUpdate().load(VMap([("id", .string("account_updater_update_id")), ("account_id", .string("account_id"))]), nil)
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `AccountUpdaterUpdate` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## ApiKey

```swift
let apiKey = client.ApiKey()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `accounts` | `[Value]` | No |  |
| `enabled` | `Bool` | No | Indicates if the key is enabled. |
| `expiresAt` | `String` | No | Timestamp at which point this API Key will expire. |
| `expiresIn` | `String` | No | How long this key should live for. |
| `id` | `String` | No | The ID of this APIKey |
| `label` | `String` | No | A word or short phrase that describes an API Key. |
| `methods` | `[Value]` | No |  |
| `scopes` | `[Value]` | No |  |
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

#### `create(reqdata, ctrl) throws -> Value`

Create a new entity with the given data. Returns the created entity and throws on error.

```swift
let result = try client.ApiKey().create(VMap([
    ("account_id", .string("example_account_id"))  // String
]), nil)
```

#### `list(reqmatch, ctrl) throws -> Value`

List entities matching the given criteria. The match is optional — call `list(nil, nil)` to list all records. Returns a `Value` list of entities, one per record, and throws on error.

```swift
let results = try client.ApiKey().list(VMap([("account_id", .string("example"))]), nil)
for item in results.asList?.items ?? [] {
    if let entity = item.asNative as? Entity {
        print(entity.data())
    }
}
```

#### `load(reqmatch, ctrl) throws -> Value`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, as a native `Value` that `asNative as? Entity` unwraps, and throws on error.

```swift
let result = try client.ApiKey().load(VMap([("id", .string("api_key_id")), ("account_id", .string("account_id"))]), nil)
```

#### `remove(reqmatch, ctrl) throws -> Value`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and throws on error.

```swift
let result = try client.ApiKey().remove(VMap([("id", .string("api_key_id")), ("account_id", .string("account_id"))]), nil)
```

#### `update(reqdata, ctrl) throws -> Value`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and throws on error.

```swift
let result = try client.ApiKey().update(VMap([
    ("id", .string("api_key_id")),
    ("account_id", .string("account_id"))
]), nil)
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `ApiKey` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## ApplePayMerchantDetail

```swift
let applePayMerchantDetail = client.ApplePayMerchantDetail()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `domains` | `[Value]` | Yes | The list of domains registered with ApplePay |
| `merchantUrl` | `String` | Yes | The Merchant URL |
| `partnerMerchantName` | `String` | No | The display name of the merchant |
| `payconexAccountId` | `String` | Yes | The Account ID of the account that made the request |

### Field Usage by Operation

| Field | list | create |
| --- | --- | --- |
| `domains` | - | - |
| `merchantUrl` | - | Yes |
| `partnerMerchantName` | - | - |
| `payconexAccountId` | - | - |

### Operations

#### `create(reqdata, ctrl) throws -> Value`

Create a new entity with the given data. Returns the created entity and throws on error.

```swift
let result = try client.ApplePayMerchantDetail().create(VMap([
    ("account_id", .int(1)),  // Int
    ("domains", .list([])),  // [Value]
    ("merchantUrl", .string("example_merchantUrl")),  // String
    ("payconexAccountId", .string("example_payconexAccountId"))  // String
]), nil)
```

#### `list(reqmatch, ctrl) throws -> Value`

List entities matching the given criteria. The match is optional — call `list(nil, nil)` to list all records. Returns a `Value` list of entities, one per record, and throws on error.

```swift
let results = try client.ApplePayMerchantDetail().list(VMap([("account_id", .int(1))]), nil)
for item in results.asList?.items ?? [] {
    if let entity = item.asNative as? Entity {
        print(entity.data())
    }
}
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `ApplePayMerchantDetail` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## ApplePaySession

```swift
let applePaySession = client.ApplePaySession()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `displayName` | `String` | No | The name that will be printed on the button |
| `display_name` | `String` | No | The name to be displayed on the payment sheet |
| `domainName` | `String` | No | The domain that requested the payment session |
| `epochTimestamp` | `Int` | No | The timestamp for when the session was requested |
| `expiresAt` | `Int` | No | When the session expires |
| `merchantIdentifier` | `String` | No | The Base64 representation of the merhchant identifier |
| `merchantSessionIdentifier` | `String` | No | The identifier for the current session |
| `nonce` | `Int` | No | A unique nonce |
| `operationalAnalyticsIdentifier` | `String` | No | Identifier for Apple Analytics |
| `referrer` | `String` | Yes | The domain that the button will be loaded on |
| `retries` | `Int` | No | The number of retries |
| `signature` | `String` | No | The signature returned by Apple |

### Operations

#### `create(reqdata, ctrl) throws -> Value`

Create a new entity with the given data. Returns the created entity and throws on error.

```swift
let result = try client.ApplePaySession().create(VMap([
    ("account_id", .int(1)),  // Int
    ("referrer", .string("example_referrer"))  // String
]), nil)
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `ApplePaySession` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## DynamicDescriptor

```swift
let dynamicDescriptor = client.DynamicDescriptor()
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

#### `create(reqdata, ctrl) throws -> Value`

Create a new entity with the given data. Returns the created entity and throws on error.

```swift
let result = try client.DynamicDescriptor().create(VMap([
    ("account_id", .string("example_account_id"))  // String
]), nil)
```

#### `list(reqmatch, ctrl) throws -> Value`

List entities matching the given criteria. The match is optional — call `list(nil, nil)` to list all records. Returns a `Value` list of entities, one per record, and throws on error.

```swift
let results = try client.DynamicDescriptor().list(VMap([("account_id", .string("example"))]), nil)
for item in results.asList?.items ?? [] {
    if let entity = item.asNative as? Entity {
        print(entity.data())
    }
}
```

#### `load(reqmatch, ctrl) throws -> Value`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, as a native `Value` that `asNative as? Entity` unwraps, and throws on error.

```swift
let result = try client.DynamicDescriptor().load(VMap([("id", .string("dynamic_descriptor_id")), ("account_id", .string("account_id"))]), nil)
```

#### `remove(reqmatch, ctrl) throws -> Value`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and throws on error.

```swift
let result = try client.DynamicDescriptor().remove(VMap([("id", .string("dynamic_descriptor_id")), ("account_id", .string("account_id"))]), nil)
```

#### `update(reqdata, ctrl) throws -> Value`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and throws on error.

```swift
let result = try client.DynamicDescriptor().update(VMap([
    ("id", .string("dynamic_descriptor_id")),
    ("account_id", .string("account_id"))
]), nil)
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `DynamicDescriptor` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## IFrameCreateInstance

```swift
let iFrameCreateInstance = client.IFrameCreateInstance()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `amount` | `String` | No | The amount that the payment iFrame is for |
| `currency` | `String` | No |  |
| `customer` | `VMap` | No |  |
| `initializeTransaction` | `Bool` | No | Make a tranaction init in the background |
| `label` | `String` | Yes | A word or short phrase that describes the iframe instance. |
| `language` | `String` | No |  |
| `reference` | `String` | No | Merchant reference. |
| `timeout` | `Double` | No | timeout in seconds |
| `tokens` | `[Value]` | No |  |

### Operations

#### `create(reqdata, ctrl) throws -> Value`

Create a new entity with the given data. Returns the created entity and throws on error.

```swift
let result = try client.IFrameCreateInstance().create(VMap([
    ("account_id", .string("example_account_id")),  // String
    ("payment_iframe_id", .string("example_payment_iframe_id")),  // String
    ("label", .string("example_label"))  // String
]), nil)
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `IFrameCreateInstance` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## IFrameInstance

```swift
let iFrameInstance = client.IFrameInstance()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `String` | No |  |

### Operations

#### `load(reqmatch, ctrl) throws -> Value`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, as a native `Value` that `asNative as? Entity` unwraps, and throws on error.

```swift
let result = try client.IFrameInstance().load(VMap([("id", .string("i_frame_instance_id")), ("account_id", .string("account_id")), ("payment_iframe_id", .string("payment_iframe_id"))]), nil)
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `IFrameInstance` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## Iframe

```swift
let iframe = client.Iframe()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `achSettings` | `VMap` | No |  |
| `allowedParentDomains` | `[Value]` | Yes | Only load the iframe if the parent page's domain matches one of the values. |
| `allowedPaymentMethods` | `[Value]` | Yes |  |
| `cardSettings` | `VMap` | No |  |
| `clickToPaySettings` | `VMap` | No | Settings for Click to Pay |
| `currency` | `String` | No |  |
| `id` | `String` | No |  |
| `label` | `String` | Yes | A word or short phrase that describes the iframe instance. |
| `language` | `String` | No | The language to render the payment form in |
| `timeout` | `Double` | No | timeout in seconds |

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

#### `create(reqdata, ctrl) throws -> Value`

Create a new entity with the given data. Returns the created entity and throws on error.

```swift
let result = try client.Iframe().create(VMap([
    ("account_id", .string("example_account_id")),  // String
    ("allowedParentDomains", .list([])),  // [Value]
    ("allowedPaymentMethods", .list([])),  // [Value]
    ("label", .string("example_label"))  // String
]), nil)
```

#### `list(reqmatch, ctrl) throws -> Value`

List entities matching the given criteria. The match is optional — call `list(nil, nil)` to list all records. Returns a `Value` list of entities, one per record, and throws on error.

```swift
let results = try client.Iframe().list(VMap([("account_id", .string("example"))]), nil)
for item in results.asList?.items ?? [] {
    if let entity = item.asNative as? Entity {
        print(entity.data())
    }
}
```

#### `load(reqmatch, ctrl) throws -> Value`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, as a native `Value` that `asNative as? Entity` unwraps, and throws on error.

```swift
let result = try client.Iframe().load(VMap([("account_id", .string("account_id")), ("iframe_id", .string("iframe_id"))]), nil)
```

#### `update(reqdata, ctrl) throws -> Value`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and throws on error.

```swift
let result = try client.Iframe().update(VMap([
    ("account_id", .string("account_id")),
    ("iframe_id", .string("iframe_id"))
]), nil)
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `Iframe` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## Init

```swift
let init_ = client.Init()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `customer` | `VMap` | No |  |
| `description` | `String` | No |  |
| `items` | `[Value]` | No |  |
| `level2` | `VMap` | No |  |
| `level3` | `VMap` | No |  |
| `shippingAddress` | `VMap` | Yes |  |
| `trace` | `VMap` | No |  |

### Operations

#### `create(reqdata, ctrl) throws -> Value`

Create a new entity with the given data. Returns the created entity and throws on error.

```swift
let result = try client.Init().create(VMap([
    ("account_id", .string("example_account_id")),  // String
    ("shippingAddress", .map(VMap()))  // VMap
]), nil)
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `Init` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## ListApiKeyScopesEntry

```swift
let listApiKeyScopesEntry = client.ListApiKeyScopesEntry()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `category` | `String` | No | Scoped category |
| `description` | `String` | No | A short description for the scope |
| `enabled` | `Bool` | No | Indicates if the scope is enabled. |
| `level` | `Int` | No | The scopes level. |
| `scope` | `String` | No | | **Scope** | **Description** | |---------------------------------------|------------------------------------| | `pcx:account_updater:results:read` |View Account Updater results | | `pcx:account_updater:schedules:create` |Create an Account… |

### Operations

#### `list(reqmatch, ctrl) throws -> Value`

List entities matching the given criteria. The match is optional — call `list(nil, nil)` to list all records. Returns a `Value` list of entities, one per record, and throws on error.

```swift
let results = try client.ListApiKeyScopesEntry().list(nil, nil)
for item in results.asList?.items ?? [] {
    if let entity = item.asNative as? Entity {
        print(entity.data())
    }
}
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `ListApiKeyScopesEntry` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## PaymentIframe

```swift
let paymentIframe = client.PaymentIframe()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `String` | No |  |

### Operations

#### `remove(reqmatch, ctrl) throws -> Value`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and throws on error.

```swift
let result = try client.PaymentIframe().remove(VMap([("id", .string("payment_iframe_id")), ("account_id", .string("account_id"))]), nil)
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `PaymentIframe` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## ThreeDSecureAuth

```swift
let threeDSecureAuth = client.ThreeDSecureAuth()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `browser` | `VMap` | Yes |  |
| `card` | `VMap` | Yes |  |
| `challenge` | `VMap` | No |  |
| `customer` | `VMap` | No |  |
| `purchase` | `VMap` | Yes |  |
| `serverTransactionID` | `String` | No | server transaction id |
| `shipping` | `VMap` | Yes |  |
| `status` | `String` | No | 3DS Internal status |
| `threeDSecureChallengeIndicator` | `String` | No |  |
| `threeDSecureId` | `String` | No | 3DSecure transaction id |
| `trace` | `VMap` | No |  |

### Operations

#### `create(reqdata, ctrl) throws -> Value`

Create a new entity with the given data. Returns the created entity and throws on error.

```swift
let result = try client.ThreeDSecureAuth().create(VMap([
    ("account_id", .string("example_account_id")),  // String
    ("resource_id", .string("example_resource_id")),  // String
    ("browser", .map(VMap())),  // VMap
    ("card", .map(VMap())),  // VMap
    ("purchase", .map(VMap())),  // VMap
    ("shipping", .map(VMap()))  // VMap
]), nil)
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `ThreeDSecureAuth` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## ThreeDSecureBrowserInit

```swift
let threeDSecureBrowserInit = client.ThreeDSecureBrowserInit()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `acsResultUrl` | `String` | No | acs result checker url |
| `acsUrl` | `String` | No | acs url |
| `cvv` | `String` | No |  |
| `expiry` | `String` | Yes | The expiration date of the card |
| `pan` | `String` | Yes |  |
| `paymentDetailsReference` | `String` | No | This is a reference to your payment details, separate to your Bluefin Payment token reference |
| `serverTransactionID` | `String` | No | server transaction id |
| `status` | `String` | No | 3DS Internal status |
| `threeDSecureData` | `String` | No | Acs method base 64 encoded url and token |
| `threeDSecureId` | `String` | No | 3DSecure transaction id |

### Operations

#### `create(reqdata, ctrl) throws -> Value`

Create a new entity with the given data. Returns the created entity and throws on error.

```swift
let result = try client.ThreeDSecureBrowserInit().create(VMap([
    ("account_id", .string("example_account_id")),  // String
    ("expiry", .string("example_expiry")),  // String
    ("pan", .string("example_pan"))  // String
]), nil)
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `ThreeDSecureBrowserInit` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## ThreeDSecureStatus

```swift
let threeDSecureStatus = client.ThreeDSecureStatus()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `error` | `VMap` | No |  |
| `info` | `VMap` | No |  |
| `serverTransactionID` | `String` | No | server transaction id |
| `status` | `String` | No | 3DS Internal status |
| `threeDSecure` | `VMap` | No |  |
| `threeDSecureId` | `String` | No | 3DSecure transaction id |

### Operations

#### `load(reqmatch, ctrl) throws -> Value`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, as a native `Value` that `asNative as? Entity` unwraps, and throws on error.

```swift
let result = try client.ThreeDSecureStatus().load(VMap([("account_id", .string("account_id")), ("resource_id", .string("resource_id"))]), nil)
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `ThreeDSecureStatus` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## TransactionDetail

```swift
let transactionDetail = client.TransactionDetail()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `amounts` | `VMap` | Yes |  |
| `auth` | `VMap` | Yes |  |
| `card` | `VMap` | No | Details about the card used for the transaction |
| `customer` | `VMap` | No |  |
| `description` | `String` | No |  |
| `id` | `String` | No | Transaction id. |
| `items` | `[Value]` | No |  |
| `level2` | `VMap` | No |  |
| `level3` | `VMap` | No |  |
| `overrides` | `VMap` | No |  |
| `shippingAddress` | `VMap` | Yes |  |
| `status` | `String` | Yes | The status of the transaction | Status | Description | | ------------- | --------------------------------------------- | | `APPROVED` | The transaction was approved | | `DECLINED` | The transaction was declined | | `FAILED` | ??? |
| `timestamp` | `String` | No |  |
| `trace` | `VMap` | No |  |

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

#### `load(reqmatch, ctrl) throws -> Value`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, as a native `Value` that `asNative as? Entity` unwraps, and throws on error.

```swift
let result = try client.TransactionDetail().load(VMap([("account_id", .string("account_id")), ("transaction_id", .string("transaction_id"))]), nil)
```

#### `update(reqdata, ctrl) throws -> Value`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and throws on error.

```swift
let result = try client.TransactionDetail().update(VMap([
    ("account_id", .string("account_id")),
    ("transaction_id", .string("transaction_id"))
]), nil)
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `TransactionDetail` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## Webhook

```swift
let webhook = client.Webhook()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `event` | `String` | Yes |  |
| `id` | `String` | No |  |
| `url` | `String` | Yes | Where we should sent a notification about updates |

### Operations

#### `create(reqdata, ctrl) throws -> Value`

Create a new entity with the given data. Returns the created entity and throws on error.

```swift
let result = try client.Webhook().create(VMap([
    ("account_id", .string("example_account_id")),  // String
    ("event", .string("example_event")),  // String
    ("url", .string("example_url"))  // String
]), nil)
```

#### `list(reqmatch, ctrl) throws -> Value`

List entities matching the given criteria. The match is optional — call `list(nil, nil)` to list all records. Returns a `Value` list of entities, one per record, and throws on error.

```swift
let results = try client.Webhook().list(VMap([("account_id", .string("example"))]), nil)
for item in results.asList?.items ?? [] {
    if let entity = item.asNative as? Entity {
        print(entity.data())
    }
}
```

#### `load(reqmatch, ctrl) throws -> Value`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, as a native `Value` that `asNative as? Entity` unwraps, and throws on error.

```swift
let result = try client.Webhook().load(VMap([("id", .string("webhook_id")), ("account_id", .string("account_id"))]), nil)
```

#### `remove(reqmatch, ctrl) throws -> Value`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and throws on error.

```swift
let result = try client.Webhook().remove(VMap([("id", .string("webhook_id")), ("account_id", .string("account_id"))]), nil)
```

#### `update(reqdata, ctrl) throws -> Value`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and throws on error.

```swift
let result = try client.Webhook().update(VMap([
    ("id", .string("webhook_id")),
    ("account_id", .string("account_id"))
]), nil)
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `Webhook` entity instance with the same options.

#### `getName() -> String`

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

```swift
let feature = VMap()
feature.entries["audit"] = .map([("active", .bool(true))])
feature.entries["clienttrack"] = .map([("active", .bool(true))])
feature.entries["debug"] = .map([("active", .bool(true))])
feature.entries["idempotency"] = .map([("active", .bool(true))])
feature.entries["log"] = .map([("active", .bool(true))])
feature.entries["metrics"] = .map([("active", .bool(true))])
feature.entries["paging"] = .map([("active", .bool(true))])
feature.entries["ratelimit"] = .map([("active", .bool(true))])
feature.entries["retry"] = .map([("active", .bool(true))])
feature.entries["telemetry"] = .map([("active", .bool(true))])
feature.entries["test"] = .map([("active", .bool(true))])
feature.entries["timeout"] = .map([("active", .bool(true))])
let options = VMap()
options.entries["feature"] = .map(feature)
let client = BluefinPayconexSDK(options)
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

