# BluefinPayconex Kotlin SDK Reference

Complete API reference for the BluefinPayconex Kotlin SDK.


## BluefinPayconexSDK

### Constructor

```kotlin
val client = BluefinPayconexSDK(options)
```

Create a new SDK client instance. `options` is a `MutableMap<String, Any?>`.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `options` | `Map` | SDK configuration options. |
| `options["apikey"]` | `String` | API key for authentication. |
| `options["base"]` | `String` | Base URL for API requests. |
| `options["prefix"]` | `String` | URL prefix appended after base. |
| `options["suffix"]` | `String` | URL suffix appended after path. |
| `options["headers"]` | `Map` | Custom headers for all requests. |
| `options["feature"]` | `Map` | Feature configuration. |
| `options["system"]` | `Map` | System overrides (e.g. custom fetch). |


### Static Methods

#### `BluefinPayconexSDK.testSDK(testopts, sdkopts)`

Create a test client with mock features active. Both arguments may be `null`.

```kotlin
val client = BluefinPayconexSDK.testSDK(null, null)
```


### Instance Methods

#### `accountUpdater(entopts)`

Create a new `AccountUpdater` entity instance (returns `SdkEntity`). Pass
`null` for no initial options.

#### `accountUpdaterSchedule(entopts)`

Create a new `AccountUpdaterSchedule` entity instance (returns `SdkEntity`). Pass
`null` for no initial options.

#### `accountUpdaterScheduleWithResult(entopts)`

Create a new `AccountUpdaterScheduleWithResult` entity instance (returns `SdkEntity`). Pass
`null` for no initial options.

#### `accountUpdaterSubscriptionWithResult(entopts)`

Create a new `AccountUpdaterSubscriptionWithResult` entity instance (returns `SdkEntity`). Pass
`null` for no initial options.

#### `accountUpdaterUpdate(entopts)`

Create a new `AccountUpdaterUpdate` entity instance (returns `SdkEntity`). Pass
`null` for no initial options.

#### `apiKey(entopts)`

Create a new `ApiKey` entity instance (returns `SdkEntity`). Pass
`null` for no initial options.

#### `applePayMerchantDetail(entopts)`

Create a new `ApplePayMerchantDetail` entity instance (returns `SdkEntity`). Pass
`null` for no initial options.

#### `applePaySession(entopts)`

Create a new `ApplePaySession` entity instance (returns `SdkEntity`). Pass
`null` for no initial options.

#### `dynamicDescriptor(entopts)`

Create a new `DynamicDescriptor` entity instance (returns `SdkEntity`). Pass
`null` for no initial options.

#### `iFrameCreateInstance(entopts)`

Create a new `IFrameCreateInstance` entity instance (returns `SdkEntity`). Pass
`null` for no initial options.

#### `iFrameInstance(entopts)`

Create a new `IFrameInstance` entity instance (returns `SdkEntity`). Pass
`null` for no initial options.

#### `iframe(entopts)`

Create a new `Iframe` entity instance (returns `SdkEntity`). Pass
`null` for no initial options.

#### `init(entopts)`

Create a new `Init` entity instance (returns `SdkEntity`). Pass
`null` for no initial options.

#### `listApiKeyScopesEntry(entopts)`

Create a new `ListApiKeyScopesEntry` entity instance (returns `SdkEntity`). Pass
`null` for no initial options.

#### `paymentIframe(entopts)`

Create a new `PaymentIframe` entity instance (returns `SdkEntity`). Pass
`null` for no initial options.

#### `threeDSecureAuth(entopts)`

Create a new `ThreeDSecureAuth` entity instance (returns `SdkEntity`). Pass
`null` for no initial options.

#### `threeDSecureBrowserInit(entopts)`

Create a new `ThreeDSecureBrowserInit` entity instance (returns `SdkEntity`). Pass
`null` for no initial options.

#### `threeDSecureStatus(entopts)`

Create a new `ThreeDSecureStatus` entity instance (returns `SdkEntity`). Pass
`null` for no initial options.

#### `transactionDetail(entopts)`

Create a new `TransactionDetail` entity instance (returns `SdkEntity`). Pass
`null` for no initial options.

#### `webhook(entopts)`

Create a new `Webhook` entity instance (returns `SdkEntity`). Pass
`null` for no initial options.

#### `optionsMap() -> MutableMap`

Return a deep copy of the current SDK options.

#### `getUtility() -> Utility`

Return a copy of the SDK utility object.

#### `direct(fetchargs) -> MutableMap`

Make a direct HTTP request to any API endpoint. Returns a result
`MutableMap<String, Any?>` with `ok`, `status`, `headers`, and `data`
(or `err` on failure). This escape hatch never raises — branch on
`result["ok"]`.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `fetchargs["path"]` | `String` | URL path with optional `{param}` placeholders. |
| `fetchargs["method"]` | `String` | HTTP method (default: `"GET"`). |
| `fetchargs["params"]` | `Map` | Path parameter values. |
| `fetchargs["query"]` | `Map` | Query string parameters. |
| `fetchargs["headers"]` | `Map` | Request headers (merged with defaults). |
| `fetchargs["body"]` | `Any?` | Request body (maps are JSON-serialized). |

**Returns:** `MutableMap<String, Any?>`

#### `prepare(fetchargs) -> MutableMap`

Prepare a fetch definition without sending. Returns the `fetchdef` and raises on error.


---

## AccountUpdater

```kotlin
val accountUpdater = client.accountUpdater(null)
```

### Operations

#### `remove(reqmatch, ctrl) -> Any?`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```kotlin
val result = client.accountUpdater(null).remove(mutableMapOf<String, Any?>("account_id" to "account_id", "subscription_id" to "subscription_id"), null)
```

### Common Methods

#### `data(vararg newdata) -> Any?`

Get or set the entity data.

#### `match(vararg newmatch) -> Any?`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `AccountUpdater` entity instance with the same options.

#### `name -> String`

The entity name (read-only property).


---

## AccountUpdaterSchedule

```kotlin
val accountUpdaterSchedule = client.accountUpdaterSchedule(null)
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `enabled` | `Boolean?` | No | Whether the schedule is enabled or disabled |
| `periodDate` | `String?` | No | The date that should be used for calculating when a token should be sent to card_sync |
| `periodId` | `String?` | Yes | How often a specified action should happen. |
| `responseFormat` | `String?` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `tokens` | `List<Any?>?` | Yes |  |

### Operations

#### `create(reqdata, ctrl) -> Any?`

Create a new entity with the given data. Returns the created entity and raises on error.

```kotlin
val result = client.accountUpdaterSchedule(null).create(mutableMapOf<String, Any?>(
    "account_id" to "example_account_id",  // String?
    "periodId" to "example_periodId",  // String?
    "tokens" to listOf<Any?>()  // List<Any?>?
), null)
```

### Common Methods

#### `data(vararg newdata) -> Any?`

Get or set the entity data.

#### `match(vararg newmatch) -> Any?`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `AccountUpdaterSchedule` entity instance with the same options.

#### `name -> String`

The entity name (read-only property).


---

## AccountUpdaterScheduleWithResult

```kotlin
val accountUpdaterScheduleWithResult = client.accountUpdaterScheduleWithResult(null)
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `cards` | `List<Any?>?` | Yes |  |
| `createdAt` | `String?` | Yes | When this record was created |
| `enabled` | `Boolean?` | No | Whether the schedule is enabled or disabled |
| `expiry` | `String?` | No | The card expiration of the record |
| `id` | `String?` | Yes | The ID of this record |
| `mostRecentUpdate` | `Map<String, Any?>?` | No |  |
| `periodDate` | `String?` | No | The date that should be used for calculating when a token should be sent to card_sync |
| `periodId` | `String?` | Yes | How often a specified action should happen. |
| `responseFormat` | `String?` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `token` | `String?` | Yes | The token that can be used to fetch the real PAN to be updated |
| `tokens` | `List<Any?>?` | Yes |  |
| `type` | `String?` | Yes | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `updatedAt` | `String?` | Yes | When this record was updated |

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

#### `create(reqdata, ctrl) -> Any?`

Create a new entity with the given data. Returns the created entity and raises on error.

```kotlin
val result = client.accountUpdaterScheduleWithResult(null).create(mutableMapOf<String, Any?>(
    "account_id" to "example_account_id",  // String?
    "cards" to listOf<Any?>(),  // List<Any?>?
    "createdAt" to "example_createdAt",  // String?
    "id" to "example_id",  // String?
    "periodId" to "example_periodId",  // String?
    "token" to "example_token",  // String?
    "tokens" to listOf<Any?>(),  // List<Any?>?
    "type" to "example_type",  // String?
    "updatedAt" to "example_updatedAt"  // String?
), null)
```

#### `list(reqmatch, ctrl) -> Any?`

List entities matching the given criteria. The match is optional — call `list(null, null)` to list all records. Returns a list of entities, one per record, and raises on error.

```kotlin
val results = client.accountUpdaterScheduleWithResult(null).list(mutableMapOf<String, Any?>("account_id" to "example", "schedule_id" to "example"), null) as List<*>
for (item in results) {
    println((item as SdkEntity).data())
}
```

### Common Methods

#### `data(vararg newdata) -> Any?`

Get or set the entity data.

#### `match(vararg newmatch) -> Any?`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `AccountUpdaterScheduleWithResult` entity instance with the same options.

#### `name -> String`

The entity name (read-only property).


---

## AccountUpdaterSubscriptionWithResult

```kotlin
val accountUpdaterSubscriptionWithResult = client.accountUpdaterSubscriptionWithResult(null)
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `account_updater_pan_updates` | `List<Any?>?` | No | Details about the subscription to create |
| `account_updater_shieldconex_updates` | `List<Any?>?` | No | Details about the records to add to the existing subscription |
| `account_updater_token_updates` | `List<Any?>?` | No | Details about the subscription to create |
| `createdAt` | `String?` | No | When this schedule was created |
| `enabled` | `Boolean?` | No | Whether this schedule is enabled or not |
| `id` | `String?` | No | The ID of the schedule |
| `periodDate` | `String?` | No | The date that should be used to calculate when a schedule should run |
| `periodId` | `String?` | No | How often a specified action should happen. |
| `records` | `List<Any?>?` | No |  |
| `responseFormat` | `String?` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `String?` | No | The ShieldConex template reference |
| `updatedAt` | `String?` | No | When this record was last updated |

### Operations

#### `create(reqdata, ctrl) -> Any?`

Create a new entity with the given data. Returns the created entity and raises on error.

```kotlin
val result = client.accountUpdaterSubscriptionWithResult(null).create(mutableMapOf<String, Any?>(
    "account_id" to "example_account_id",  // String?
    "subscription_id" to "example_subscription_id"  // String?
), null)
```

#### `load(reqmatch, ctrl) -> Any?`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, and raises on error.

```kotlin
val result = client.accountUpdaterSubscriptionWithResult(null).load(mutableMapOf<String, Any?>("account_id" to "account_id", "subscription_id" to "subscription_id"), null)
```

#### `update(reqdata, ctrl) -> Any?`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and raises on error.

```kotlin
val result = client.accountUpdaterSubscriptionWithResult(null).update(mutableMapOf<String, Any?>(
    "account_id" to "account_id",
    "subscription_id" to "subscription_id"
), null)
```

### Common Methods

#### `data(vararg newdata) -> Any?`

Get or set the entity data.

#### `match(vararg newmatch) -> Any?`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `AccountUpdaterSubscriptionWithResult` entity instance with the same options.

#### `name -> String`

The entity name (read-only property).


---

## AccountUpdaterUpdate

```kotlin
val accountUpdaterUpdate = client.accountUpdaterUpdate(null)
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `accountUpdaterScheduleRecordId` | `String?` | No | The Account Updater Schedule record associated with this update |
| `format` | `String?` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `id` | `String?` | No | The ID of this specific update |
| `newExpiry` | `String?` | No | The new expiry that was fetched from the Account Updater |
| `newToken` | `String?` | No | The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, or a raw PAN, depending on the requested format) |
| `oldExpiry` | `String?` | No | The old expiry from before the update happened |
| `oldToken` | `String?` | No | The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, depending on how the schedule was created) |
| `recurringSchedules` | `List<Any?>?` | No | The list of PayConex recurring schedules associated with this update |
| `status` | `String?` | No | The status that was returned for a specific update request from the AccountUpdater Service. |
| `updateId` | `String?` | No | The ID linking updates together |
| `updatedAt` | `String?` | No | The time that the record was updated at |

### Operations

#### `load(reqmatch, ctrl) -> Any?`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, and raises on error.

```kotlin
val result = client.accountUpdaterUpdate(null).load(mutableMapOf<String, Any?>("id" to "account_updater_update_id", "account_id" to "account_id"), null)
```

### Common Methods

#### `data(vararg newdata) -> Any?`

Get or set the entity data.

#### `match(vararg newmatch) -> Any?`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `AccountUpdaterUpdate` entity instance with the same options.

#### `name -> String`

The entity name (read-only property).


---

## ApiKey

```kotlin
val apiKey = client.apiKey(null)
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `accounts` | `List<Any?>?` | No |  |
| `enabled` | `Boolean?` | No | Indicates if the key is enabled. |
| `expiresAt` | `String?` | No | Timestamp at which point this API Key will expire. |
| `expiresIn` | `String?` | No | How long this key should live for. |
| `id` | `String?` | No | The ID of this APIKey |
| `label` | `String?` | No | A word or short phrase that describes an API Key. |
| `methods` | `List<Any?>?` | No |  |
| `scopes` | `List<Any?>?` | No |  |
| `secret` | `String?` | No | Secret Key. |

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

#### `create(reqdata, ctrl) -> Any?`

Create a new entity with the given data. Returns the created entity and raises on error.

```kotlin
val result = client.apiKey(null).create(mutableMapOf<String, Any?>(
    "account_id" to "example_account_id"  // String?
), null)
```

#### `list(reqmatch, ctrl) -> Any?`

List entities matching the given criteria. The match is optional — call `list(null, null)` to list all records. Returns a list of entities, one per record, and raises on error.

```kotlin
val results = client.apiKey(null).list(mutableMapOf<String, Any?>("account_id" to "example"), null) as List<*>
for (item in results) {
    println((item as SdkEntity).data())
}
```

#### `load(reqmatch, ctrl) -> Any?`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, and raises on error.

```kotlin
val result = client.apiKey(null).load(mutableMapOf<String, Any?>("id" to "api_key_id", "account_id" to "account_id"), null)
```

#### `remove(reqmatch, ctrl) -> Any?`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```kotlin
val result = client.apiKey(null).remove(mutableMapOf<String, Any?>("id" to "api_key_id", "account_id" to "account_id"), null)
```

#### `update(reqdata, ctrl) -> Any?`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and raises on error.

```kotlin
val result = client.apiKey(null).update(mutableMapOf<String, Any?>(
    "id" to "api_key_id",
    "account_id" to "account_id"
), null)
```

### Common Methods

#### `data(vararg newdata) -> Any?`

Get or set the entity data.

#### `match(vararg newmatch) -> Any?`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `ApiKey` entity instance with the same options.

#### `name -> String`

The entity name (read-only property).


---

## ApplePayMerchantDetail

```kotlin
val applePayMerchantDetail = client.applePayMerchantDetail(null)
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `domains` | `List<Any?>?` | Yes | The list of domains registered with ApplePay |
| `merchantUrl` | `String?` | Yes | The Merchant URL |
| `partnerMerchantName` | `String?` | No | The display name of the merchant |
| `payconexAccountId` | `String?` | Yes | The Account ID of the account that made the request |

### Field Usage by Operation

| Field | list | create |
| --- | --- | --- |
| `domains` | - | - |
| `merchantUrl` | - | Yes |
| `partnerMerchantName` | - | - |
| `payconexAccountId` | - | - |

### Operations

#### `create(reqdata, ctrl) -> Any?`

Create a new entity with the given data. Returns the created entity and raises on error.

```kotlin
val result = client.applePayMerchantDetail(null).create(mutableMapOf<String, Any?>(
    "account_id" to 1L,  // Long?
    "domains" to listOf<Any?>(),  // List<Any?>?
    "merchantUrl" to "example_merchantUrl",  // String?
    "payconexAccountId" to "example_payconexAccountId"  // String?
), null)
```

#### `list(reqmatch, ctrl) -> Any?`

List entities matching the given criteria. The match is optional — call `list(null, null)` to list all records. Returns a list of entities, one per record, and raises on error.

```kotlin
val results = client.applePayMerchantDetail(null).list(mutableMapOf<String, Any?>("account_id" to 1L), null) as List<*>
for (item in results) {
    println((item as SdkEntity).data())
}
```

### Common Methods

#### `data(vararg newdata) -> Any?`

Get or set the entity data.

#### `match(vararg newmatch) -> Any?`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `ApplePayMerchantDetail` entity instance with the same options.

#### `name -> String`

The entity name (read-only property).


---

## ApplePaySession

```kotlin
val applePaySession = client.applePaySession(null)
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `displayName` | `String?` | No | The name that will be printed on the button |
| `display_name` | `String?` | No | The name to be displayed on the payment sheet |
| `domainName` | `String?` | No | The domain that requested the payment session |
| `epochTimestamp` | `Long?` | No | The timestamp for when the session was requested |
| `expiresAt` | `Long?` | No | When the session expires |
| `merchantIdentifier` | `String?` | No | The Base64 representation of the merhchant identifier |
| `merchantSessionIdentifier` | `String?` | No | The identifier for the current session |
| `nonce` | `Long?` | No | A unique nonce |
| `operationalAnalyticsIdentifier` | `String?` | No | Identifier for Apple Analytics |
| `referrer` | `String?` | Yes | The domain that the button will be loaded on |
| `retries` | `Long?` | No | The number of retries |
| `signature` | `String?` | No | The signature returned by Apple |

### Operations

#### `create(reqdata, ctrl) -> Any?`

Create a new entity with the given data. Returns the created entity and raises on error.

```kotlin
val result = client.applePaySession(null).create(mutableMapOf<String, Any?>(
    "account_id" to 1L,  // Long?
    "referrer" to "example_referrer"  // String?
), null)
```

### Common Methods

#### `data(vararg newdata) -> Any?`

Get or set the entity data.

#### `match(vararg newmatch) -> Any?`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `ApplePaySession` entity instance with the same options.

#### `name -> String`

The entity name (read-only property).


---

## DynamicDescriptor

```kotlin
val dynamicDescriptor = client.dynamicDescriptor(null)
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `city` | `String?` | No | City for the dynamic descriptor |
| `descriptor` | `String?` | No | Descriptor content |
| `id` | `String?` | No | The Alphanumeric ID of the dynamic descriptor |
| `name` | `String?` | No | Name of the dynamic descriptor |
| `state` | `String?` | No |  |

### Field Usage by Operation

| Field | load | list | create | update | remove |
| --- | --- | --- | --- | --- | --- |
| `city` | - | - | Yes | - | - |
| `descriptor` | - | - | Yes | - | - |
| `id` | - | - | - | - | - |
| `name` | - | - | Yes | - | - |
| `state` | - | - | Yes | - | - |

### Operations

#### `create(reqdata, ctrl) -> Any?`

Create a new entity with the given data. Returns the created entity and raises on error.

```kotlin
val result = client.dynamicDescriptor(null).create(mutableMapOf<String, Any?>(
    "account_id" to "example_account_id"  // String?
), null)
```

#### `list(reqmatch, ctrl) -> Any?`

List entities matching the given criteria. The match is optional — call `list(null, null)` to list all records. Returns a list of entities, one per record, and raises on error.

```kotlin
val results = client.dynamicDescriptor(null).list(mutableMapOf<String, Any?>("account_id" to "example"), null) as List<*>
for (item in results) {
    println((item as SdkEntity).data())
}
```

#### `load(reqmatch, ctrl) -> Any?`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, and raises on error.

```kotlin
val result = client.dynamicDescriptor(null).load(mutableMapOf<String, Any?>("id" to "dynamic_descriptor_id", "account_id" to "account_id"), null)
```

#### `remove(reqmatch, ctrl) -> Any?`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```kotlin
val result = client.dynamicDescriptor(null).remove(mutableMapOf<String, Any?>("id" to "dynamic_descriptor_id", "account_id" to "account_id"), null)
```

#### `update(reqdata, ctrl) -> Any?`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and raises on error.

```kotlin
val result = client.dynamicDescriptor(null).update(mutableMapOf<String, Any?>(
    "id" to "dynamic_descriptor_id",
    "account_id" to "account_id"
), null)
```

### Common Methods

#### `data(vararg newdata) -> Any?`

Get or set the entity data.

#### `match(vararg newmatch) -> Any?`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `DynamicDescriptor` entity instance with the same options.

#### `name -> String`

The entity name (read-only property).


---

## IFrameCreateInstance

```kotlin
val iFrameCreateInstance = client.iFrameCreateInstance(null)
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `amount` | `String?` | No | The amount that the payment iFrame is for |
| `currency` | `String?` | No |  |
| `customer` | `Map<String, Any?>?` | No |  |
| `initializeTransaction` | `Boolean?` | No | Make a tranaction init in the background |
| `label` | `String?` | Yes | A word or short phrase that describes the iframe instance. |
| `language` | `String?` | No |  |
| `reference` | `String?` | No | Merchant reference. |
| `timeout` | `Double?` | No | timeout in seconds |
| `tokens` | `List<Any?>?` | No |  |

### Operations

#### `create(reqdata, ctrl) -> Any?`

Create a new entity with the given data. Returns the created entity and raises on error.

```kotlin
val result = client.iFrameCreateInstance(null).create(mutableMapOf<String, Any?>(
    "account_id" to "example_account_id",  // String?
    "payment_iframe_id" to "example_payment_iframe_id",  // String?
    "label" to "example_label"  // String?
), null)
```

### Common Methods

#### `data(vararg newdata) -> Any?`

Get or set the entity data.

#### `match(vararg newmatch) -> Any?`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `IFrameCreateInstance` entity instance with the same options.

#### `name -> String`

The entity name (read-only property).


---

## IFrameInstance

```kotlin
val iFrameInstance = client.iFrameInstance(null)
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `String?` | No |  |

### Operations

#### `load(reqmatch, ctrl) -> Any?`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, and raises on error.

```kotlin
val result = client.iFrameInstance(null).load(mutableMapOf<String, Any?>("id" to "i_frame_instance_id", "account_id" to "account_id", "payment_iframe_id" to "payment_iframe_id"), null)
```

### Common Methods

#### `data(vararg newdata) -> Any?`

Get or set the entity data.

#### `match(vararg newmatch) -> Any?`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `IFrameInstance` entity instance with the same options.

#### `name -> String`

The entity name (read-only property).


---

## Iframe

```kotlin
val iframe = client.iframe(null)
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `achSettings` | `Map<String, Any?>?` | No |  |
| `allowedParentDomains` | `List<Any?>?` | Yes | Only load the iframe if the parent page's domain matches one of the values. |
| `allowedPaymentMethods` | `List<Any?>?` | Yes |  |
| `cardSettings` | `Map<String, Any?>?` | No |  |
| `clickToPaySettings` | `Map<String, Any?>?` | No | Settings for Click to Pay |
| `currency` | `String?` | No |  |
| `id` | `String?` | No |  |
| `label` | `String?` | Yes | A word or short phrase that describes the iframe instance. |
| `language` | `String?` | No | The language to render the payment form in |
| `timeout` | `Double?` | No | timeout in seconds |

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

#### `create(reqdata, ctrl) -> Any?`

Create a new entity with the given data. Returns the created entity and raises on error.

```kotlin
val result = client.iframe(null).create(mutableMapOf<String, Any?>(
    "account_id" to "example_account_id",  // String?
    "allowedParentDomains" to listOf<Any?>(),  // List<Any?>?
    "allowedPaymentMethods" to listOf<Any?>(),  // List<Any?>?
    "label" to "example_label"  // String?
), null)
```

#### `list(reqmatch, ctrl) -> Any?`

List entities matching the given criteria. The match is optional — call `list(null, null)` to list all records. Returns a list of entities, one per record, and raises on error.

```kotlin
val results = client.iframe(null).list(mutableMapOf<String, Any?>("account_id" to "example"), null) as List<*>
for (item in results) {
    println((item as SdkEntity).data())
}
```

#### `load(reqmatch, ctrl) -> Any?`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, and raises on error.

```kotlin
val result = client.iframe(null).load(mutableMapOf<String, Any?>("account_id" to "account_id", "iframe_id" to "iframe_id"), null)
```

#### `update(reqdata, ctrl) -> Any?`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and raises on error.

```kotlin
val result = client.iframe(null).update(mutableMapOf<String, Any?>(
    "account_id" to "account_id",
    "iframe_id" to "iframe_id"
), null)
```

### Common Methods

#### `data(vararg newdata) -> Any?`

Get or set the entity data.

#### `match(vararg newmatch) -> Any?`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `Iframe` entity instance with the same options.

#### `name -> String`

The entity name (read-only property).


---

## Init

```kotlin
val init = client.init(null)
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `customer` | `Map<String, Any?>?` | No |  |
| `description` | `String?` | No |  |
| `items` | `List<Any?>?` | No |  |
| `level2` | `Map<String, Any?>?` | No |  |
| `level3` | `Map<String, Any?>?` | No |  |
| `shippingAddress` | `Map<String, Any?>?` | Yes |  |
| `trace` | `Map<String, Any?>?` | No |  |

### Operations

#### `create(reqdata, ctrl) -> Any?`

Create a new entity with the given data. Returns the created entity and raises on error.

```kotlin
val result = client.init(null).create(mutableMapOf<String, Any?>(
    "account_id" to "example_account_id",  // String?
    "shippingAddress" to mapOf<String, Any?>()  // Map<String, Any?>?
), null)
```

### Common Methods

#### `data(vararg newdata) -> Any?`

Get or set the entity data.

#### `match(vararg newmatch) -> Any?`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `Init` entity instance with the same options.

#### `name -> String`

The entity name (read-only property).


---

## ListApiKeyScopesEntry

```kotlin
val listApiKeyScopesEntry = client.listApiKeyScopesEntry(null)
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `category` | `String?` | No | Scoped category |
| `description` | `String?` | No | A short description for the scope |
| `enabled` | `Boolean?` | No | Indicates if the scope is enabled. |
| `level` | `Long?` | No | The scopes level. |
| `scope` | `String?` | No | | **Scope** | **Description** | |---------------------------------------|------------------------------------| | `pcx:account_updater:results:read` |View Account Updater results | | `pcx:account_updater:schedules:create` |Create an Account… |

### Operations

#### `list(reqmatch, ctrl) -> Any?`

List entities matching the given criteria. The match is optional — call `list(null, null)` to list all records. Returns a list of entities, one per record, and raises on error.

```kotlin
val results = client.listApiKeyScopesEntry(null).list(null, null) as List<*>
for (item in results) {
    println((item as SdkEntity).data())
}
```

### Common Methods

#### `data(vararg newdata) -> Any?`

Get or set the entity data.

#### `match(vararg newmatch) -> Any?`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `ListApiKeyScopesEntry` entity instance with the same options.

#### `name -> String`

The entity name (read-only property).


---

## PaymentIframe

```kotlin
val paymentIframe = client.paymentIframe(null)
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `String?` | No |  |

### Operations

#### `remove(reqmatch, ctrl) -> Any?`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```kotlin
val result = client.paymentIframe(null).remove(mutableMapOf<String, Any?>("id" to "payment_iframe_id", "account_id" to "account_id"), null)
```

### Common Methods

#### `data(vararg newdata) -> Any?`

Get or set the entity data.

#### `match(vararg newmatch) -> Any?`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `PaymentIframe` entity instance with the same options.

#### `name -> String`

The entity name (read-only property).


---

## ThreeDSecureAuth

```kotlin
val threeDSecureAuth = client.threeDSecureAuth(null)
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `browser` | `Map<String, Any?>?` | Yes |  |
| `card` | `Map<String, Any?>?` | Yes |  |
| `challenge` | `Map<String, Any?>?` | No |  |
| `customer` | `Map<String, Any?>?` | No |  |
| `purchase` | `Map<String, Any?>?` | Yes |  |
| `serverTransactionID` | `String?` | No | server transaction id |
| `shipping` | `Map<String, Any?>?` | Yes |  |
| `status` | `String?` | No | 3DS Internal status |
| `threeDSecureChallengeIndicator` | `String?` | No |  |
| `threeDSecureId` | `String?` | No | 3DSecure transaction id |
| `trace` | `Map<String, Any?>?` | No |  |

### Operations

#### `create(reqdata, ctrl) -> Any?`

Create a new entity with the given data. Returns the created entity and raises on error.

```kotlin
val result = client.threeDSecureAuth(null).create(mutableMapOf<String, Any?>(
    "account_id" to "example_account_id",  // String?
    "resource_id" to "example_resource_id",  // String?
    "browser" to mapOf<String, Any?>(),  // Map<String, Any?>?
    "card" to mapOf<String, Any?>(),  // Map<String, Any?>?
    "purchase" to mapOf<String, Any?>(),  // Map<String, Any?>?
    "shipping" to mapOf<String, Any?>()  // Map<String, Any?>?
), null)
```

### Common Methods

#### `data(vararg newdata) -> Any?`

Get or set the entity data.

#### `match(vararg newmatch) -> Any?`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `ThreeDSecureAuth` entity instance with the same options.

#### `name -> String`

The entity name (read-only property).


---

## ThreeDSecureBrowserInit

```kotlin
val threeDSecureBrowserInit = client.threeDSecureBrowserInit(null)
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `acsResultUrl` | `String?` | No | acs result checker url |
| `acsUrl` | `String?` | No | acs url |
| `cvv` | `String?` | No |  |
| `expiry` | `String?` | Yes | The expiration date of the card |
| `pan` | `String?` | Yes |  |
| `paymentDetailsReference` | `String?` | No | This is a reference to your payment details, separate to your Bluefin Payment token reference |
| `serverTransactionID` | `String?` | No | server transaction id |
| `status` | `String?` | No | 3DS Internal status |
| `threeDSecureData` | `String?` | No | Acs method base 64 encoded url and token |
| `threeDSecureId` | `String?` | No | 3DSecure transaction id |

### Operations

#### `create(reqdata, ctrl) -> Any?`

Create a new entity with the given data. Returns the created entity and raises on error.

```kotlin
val result = client.threeDSecureBrowserInit(null).create(mutableMapOf<String, Any?>(
    "account_id" to "example_account_id",  // String?
    "expiry" to "example_expiry",  // String?
    "pan" to "example_pan"  // String?
), null)
```

### Common Methods

#### `data(vararg newdata) -> Any?`

Get or set the entity data.

#### `match(vararg newmatch) -> Any?`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `ThreeDSecureBrowserInit` entity instance with the same options.

#### `name -> String`

The entity name (read-only property).


---

## ThreeDSecureStatus

```kotlin
val threeDSecureStatus = client.threeDSecureStatus(null)
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `error` | `Map<String, Any?>?` | No |  |
| `info` | `Map<String, Any?>?` | No |  |
| `serverTransactionID` | `String?` | No | server transaction id |
| `status` | `String?` | No | 3DS Internal status |
| `threeDSecure` | `Map<String, Any?>?` | No |  |
| `threeDSecureId` | `String?` | No | 3DSecure transaction id |

### Operations

#### `load(reqmatch, ctrl) -> Any?`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, and raises on error.

```kotlin
val result = client.threeDSecureStatus(null).load(mutableMapOf<String, Any?>("account_id" to "account_id", "resource_id" to "resource_id"), null)
```

### Common Methods

#### `data(vararg newdata) -> Any?`

Get or set the entity data.

#### `match(vararg newmatch) -> Any?`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `ThreeDSecureStatus` entity instance with the same options.

#### `name -> String`

The entity name (read-only property).


---

## TransactionDetail

```kotlin
val transactionDetail = client.transactionDetail(null)
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `amounts` | `Map<String, Any?>?` | Yes |  |
| `auth` | `Map<String, Any?>?` | Yes |  |
| `card` | `Map<String, Any?>?` | No | Details about the card used for the transaction |
| `customer` | `Map<String, Any?>?` | No |  |
| `description` | `String?` | No |  |
| `id` | `String?` | No | Transaction id. |
| `items` | `List<Any?>?` | No |  |
| `level2` | `Map<String, Any?>?` | No |  |
| `level3` | `Map<String, Any?>?` | No |  |
| `overrides` | `Map<String, Any?>?` | No |  |
| `shippingAddress` | `Map<String, Any?>?` | Yes |  |
| `status` | `String?` | Yes | The status of the transaction | Status | Description | | ------------- | --------------------------------------------- | | `APPROVED` | The transaction was approved | | `DECLINED` | The transaction was declined | | `FAILED` | ??? |
| `timestamp` | `String?` | No |  |
| `trace` | `Map<String, Any?>?` | No |  |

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

#### `load(reqmatch, ctrl) -> Any?`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, and raises on error.

```kotlin
val result = client.transactionDetail(null).load(mutableMapOf<String, Any?>("account_id" to "account_id", "transaction_id" to "transaction_id"), null)
```

#### `update(reqdata, ctrl) -> Any?`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and raises on error.

```kotlin
val result = client.transactionDetail(null).update(mutableMapOf<String, Any?>(
    "account_id" to "account_id",
    "transaction_id" to "transaction_id"
), null)
```

### Common Methods

#### `data(vararg newdata) -> Any?`

Get or set the entity data.

#### `match(vararg newmatch) -> Any?`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `TransactionDetail` entity instance with the same options.

#### `name -> String`

The entity name (read-only property).


---

## Webhook

```kotlin
val webhook = client.webhook(null)
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `event` | `String?` | Yes |  |
| `id` | `String?` | No |  |
| `url` | `String?` | Yes | Where we should sent a notification about updates |

### Operations

#### `create(reqdata, ctrl) -> Any?`

Create a new entity with the given data. Returns the created entity and raises on error.

```kotlin
val result = client.webhook(null).create(mutableMapOf<String, Any?>(
    "account_id" to "example_account_id",  // String?
    "event" to "example_event",  // String?
    "url" to "example_url"  // String?
), null)
```

#### `list(reqmatch, ctrl) -> Any?`

List entities matching the given criteria. The match is optional — call `list(null, null)` to list all records. Returns a list of entities, one per record, and raises on error.

```kotlin
val results = client.webhook(null).list(mutableMapOf<String, Any?>("account_id" to "example"), null) as List<*>
for (item in results) {
    println((item as SdkEntity).data())
}
```

#### `load(reqmatch, ctrl) -> Any?`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, and raises on error.

```kotlin
val result = client.webhook(null).load(mutableMapOf<String, Any?>("id" to "webhook_id", "account_id" to "account_id"), null)
```

#### `remove(reqmatch, ctrl) -> Any?`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```kotlin
val result = client.webhook(null).remove(mutableMapOf<String, Any?>("id" to "webhook_id", "account_id" to "account_id"), null)
```

#### `update(reqdata, ctrl) -> Any?`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and raises on error.

```kotlin
val result = client.webhook(null).update(mutableMapOf<String, Any?>(
    "id" to "webhook_id",
    "account_id" to "account_id"
), null)
```

### Common Methods

#### `data(vararg newdata) -> Any?`

Get or set the entity data.

#### `match(vararg newmatch) -> Any?`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `Webhook` entity instance with the same options.

#### `name -> String`

The entity name (read-only property).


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

```kotlin
val feature = mutableMapOf<String, Any?>(
    "audit" to mapOf("active" to true),
    "clienttrack" to mapOf("active" to true),
    "debug" to mapOf("active" to true),
    "idempotency" to mapOf("active" to true),
    "log" to mapOf("active" to true),
    "metrics" to mapOf("active" to true),
    "paging" to mapOf("active" to true),
    "ratelimit" to mapOf("active" to true),
    "retry" to mapOf("active" to true),
    "telemetry" to mapOf("active" to true),
    "test" to mapOf("active" to true),
    "timeout" to mapOf("active" to true),
)
val client = BluefinPayconexSDK(mutableMapOf<String, Any?>("feature" to feature))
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

