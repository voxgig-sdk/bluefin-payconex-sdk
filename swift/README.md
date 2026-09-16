# BluefinPayconex Swift SDK



The Swift SDK for the BluefinPayconex API — an entity-oriented client following idiomatic Swift conventions.

The SDK exposes the API as capitalised, semantic **Entities** — for example `client.AccountUpdater()` — each
carrying a small, uniform set of operations (`list`, `load`, `create`, `update`, `remove`) instead of raw URL
paths and query strings. You work with named resources and verbs, which
keeps the cognitive load low.

> Other languages, the CLI, and MCP server live alongside this one — see
> the [top-level README](../README.md).


## Install
This package is not yet published to a SwiftPM registry. The generated SDK
is a dependency-free SwiftPM package (Foundation only, plus the vendored
Voxgig Struct port). Depend on it from the GitHub release tag
(`swift/vX.Y.Z`, see [Releases](https://github.com/voxgig-sdk/bluefin-payconex-sdk/releases)) by adding it to
your `Package.swift`:

```swift
dependencies: [
    // From the git release tag:
    .package(url: "<repo-url>", exact: "0.1.1"),
],
```

Or build from a source checkout with SwiftPM:

```bash
cd swift && swift build
```


## Tutorial: your first API call

This tutorial walks through creating a client, listing entities, and
loading a specific record.

### 1. Create a client

```swift
import BluefinPayconexSdk

let options = VMap()
options.entries["apikey"] = .string(
    ProcessInfo.processInfo.environment["BLUEFIN_PAYCONEX_APIKEY"] ?? "")
let client = BluefinPayconexSDK(options)
```

### 3. Load an accountupdatersubscriptionwithresult

AccountUpdaterSubscriptionWithResult is nested under account, so provide the `account_id`.
`load()` returns the ENTITY — call data() for the record — and throws on error.

```swift
do {
    let accountUpdaterSubscriptionWithResult = try client.AccountUpdaterSubscriptionWithResult().load(VMap([("account_id", .string("example_account_id")), ("subscription_id", .string("example_subscription_id"))]), nil)
    print(accountUpdaterSubscriptionWithResult)
}
catch {
    print("load failed: \(error)")
}
```

### 4. Create, update, and remove

```swift
// Remove
_ = try client.AccountUpdater().remove(VMap([("account_id", .string("example_account_id")), ("subscription_id", .string("example_subscription_id"))]), nil)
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

```swift
let result = client.direct(VMap([
    ("path", .string("/api/resource/{id}")),
    ("method", .string("GET")),
    ("params", .map([("id", .string("example"))])),
]))

if result.entries["ok"] == .bool(true) {
    print(result.entries["status"] ?? .noval)  // 200
    print(result.entries["data"] ?? .noval)     // response body
}
else {
    // A non-2xx response carries status + data (the error body); a
    // transport-level failure carries err instead. Only one is present, so
    // an absent key simply reads as .noval.
    print(result.entries["status"] ?? .noval, result.entries["err"] ?? .noval)
}
```

### Prepare a request without sending it

```swift
// prepare() returns the fetch definition and throws on error.
let fetchdef = try client.prepare(VMap([
    ("path", .string("/api/resource/{id}")),
    ("method", .string("DELETE")),
    ("params", .map([("id", .string("example"))])),
]))

print(fetchdef.entries["url"] ?? .noval)
print(fetchdef.entries["method"] ?? .noval)
print(fetchdef.entries["headers"] ?? .noval)
```

### Use test mode

Create a mock client for unit testing — no server required:

```swift
let client = BluefinPayconexSDK.testSDK(nil, nil)

// Entity ops return the ENTITY and throws on error;
// call data() for the record.
let threeDSecureStatus = try client.ThreeDSecureStatus().load(nil, nil)
// threeDSecureStatus holds the mock response record
print(threeDSecureStatus)
```

### Use a custom fetch function

Replace the HTTP transport with your own `SystemFetch` closure:

```swift
let fetch: SystemFetch = { url, _ in
    let m = VMap()
    m.entries["status"] = .int(200)
    m.entries["statusText"] = .string("OK")
    m.entries["headers"] = .map(VMap())
    m.entries["json"] = .nat({ () -> Value in .map(VMap([("id", .string("mock01"))])) } as NativeCall0)
    return .map(m)
}

let system = VMap()
system.entries["fetch"] = .nat(fetch)
let options = VMap()
options.entries["base"] = .string("http://localhost:8080")
options.entries["system"] = .map(system)
let client = BluefinPayconexSDK(options)
```

### Run live tests

Create a `.env.local` file at the project root:

```
BLUEFIN_PAYCONEX_TEST_LIVE=TRUE
BLUEFIN_PAYCONEX_APIKEY=<your-key>
```

Then run:

```bash
cd swift && make test
```


## Reference

### BluefinPayconexSDK

```swift
let client = BluefinPayconexSDK(options)
```

Creates a new SDK client. `options` is a `VMap` of `Value`.

| Option | Type | Description |
| --- | --- | --- |
| `apikey` | `String` | API key for authentication. |
| `base` | `String` | Base URL of the API server. |
| `prefix` | `String` | URL path prefix prepended to all requests. |
| `suffix` | `String` | URL path suffix appended to all requests. |
| `feature` | `VMap` | Feature activation flags. |
| `extend` | `VList` | Additional Feature instances to load. |
| `system` | `VMap` | System overrides (e.g. custom `fetch` function). |

### testSDK

```swift
let client = BluefinPayconexSDK.testSDK(testopts, sdkopts)
```

Creates a test-mode client with mock transport. Both arguments may be `nil`.

### BluefinPayconexSDK methods

| Method | Signature | Description |
| --- | --- | --- |
| `optionsMap` | `() -> VMap` | Deep copy of current SDK options. |
| `getUtility` | `() -> Utility` | Copy of the SDK utility object. |
| `prepare` | `(fetchargs) throws -> VMap` | Build an HTTP request definition without sending. Throws on error. |
| `direct` | `(fetchargs) -> VMap` | Build and send an HTTP request. Returns a result map (branch on `ok`). |
| `AccountUpdater` | `(entopts) -> BluefinPayconexEntityBase` | Create an AccountUpdater entity instance. |
| `AccountUpdaterSchedule` | `(entopts) -> BluefinPayconexEntityBase` | Create an AccountUpdaterSchedule entity instance. |
| `AccountUpdaterScheduleWithResult` | `(entopts) -> BluefinPayconexEntityBase` | Create an AccountUpdaterScheduleWithResult entity instance. |
| `AccountUpdaterSubscriptionWithResult` | `(entopts) -> BluefinPayconexEntityBase` | Create an AccountUpdaterSubscriptionWithResult entity instance. |
| `AccountUpdaterUpdate` | `(entopts) -> BluefinPayconexEntityBase` | Create an AccountUpdaterUpdate entity instance. |
| `ApiKey` | `(entopts) -> BluefinPayconexEntityBase` | Create an ApiKey entity instance. |
| `ApplePayMerchantDetail` | `(entopts) -> BluefinPayconexEntityBase` | Create an ApplePayMerchantDetail entity instance. |
| `ApplePaySession` | `(entopts) -> BluefinPayconexEntityBase` | Create an ApplePaySession entity instance. |
| `DynamicDescriptor` | `(entopts) -> BluefinPayconexEntityBase` | Create a DynamicDescriptor entity instance. |
| `IFrameCreateInstance` | `(entopts) -> BluefinPayconexEntityBase` | Create an IFrameCreateInstance entity instance. |
| `IFrameInstance` | `(entopts) -> BluefinPayconexEntityBase` | Create an IFrameInstance entity instance. |
| `Iframe` | `(entopts) -> BluefinPayconexEntityBase` | Create an Iframe entity instance. |
| `Init` | `(entopts) -> BluefinPayconexEntityBase` | Create an Init entity instance. |
| `ListApiKeyScopesEntry` | `(entopts) -> BluefinPayconexEntityBase` | Create a ListApiKeyScopesEntry entity instance. |
| `PaymentIframe` | `(entopts) -> BluefinPayconexEntityBase` | Create a PaymentIframe entity instance. |
| `ThreeDSecureAuth` | `(entopts) -> BluefinPayconexEntityBase` | Create a ThreeDSecureAuth entity instance. |
| `ThreeDSecureBrowserInit` | `(entopts) -> BluefinPayconexEntityBase` | Create a ThreeDSecureBrowserInit entity instance. |
| `ThreeDSecureStatus` | `(entopts) -> BluefinPayconexEntityBase` | Create a ThreeDSecureStatus entity instance. |
| `TransactionDetail` | `(entopts) -> BluefinPayconexEntityBase` | Create a TransactionDetail entity instance. |
| `Webhook` | `(entopts) -> BluefinPayconexEntityBase` | Create a Webhook entity instance. |

### Entity interface

All entities share the same interface.

| Method | Signature | Description |
| --- | --- | --- |
| `load` | `(reqmatch, ctrl) throws -> Value` | Load a single entity by match criteria. Throws on error. |
| `list` | `(reqmatch, ctrl) throws -> Value` | List entities matching the criteria (a Value list). Throws on error. |
| `create` | `(reqdata, ctrl) throws -> Value` | Create a new entity. Throws on error. |
| `update` | `(reqdata, ctrl) throws -> Value` | Update an existing entity. Throws on error. |
| `remove` | `(reqmatch, ctrl) throws -> Value` | Remove an entity. Throws on error. |
| `data` | `(newdata?) -> Value` | Get or set entity data. |
| `matchv` | `(newmatch?) -> Value` | Get or set entity match criteria. |
| `make` | `() -> Entity` | Create a new instance with the same options. |
| `getName` | `() -> String` | Return the entity name. |

### Result shape

Entity operations return the ENTITY (call data() for the record) (a `Value` map for
single-entity ops, a `Value` list for `list`) and throw on error. Wrap
calls in `do`/`catch` to handle failures.

The `direct()` escape hatch never throws — it returns a result `VMap` you
branch on via `result.entries["ok"]`:

| Key | Type | Description |
| --- | --- | --- |
| `ok` | `Bool` | `true` if the HTTP status is 2xx. |
| `status` | `Int` | HTTP status code. |
| `headers` | `VMap` | Response headers. |
| `data` | `Value` | Parsed JSON response body. |

On error, `ok` is `false` and `err` contains the error value.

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

Create an instance: `let accountUpdater = client.AccountUpdater()`

#### Operations

| Method | Description |
| --- | --- |
| `remove(match, nil)` | Remove the matching entity. |


### AccountUpdaterSchedule

Create an instance: `let accountUpdaterSchedule = client.AccountUpdaterSchedule()`

#### Operations

| Method | Description |
| --- | --- |
| `create(data, nil)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `enabled` | `Bool` | Whether the schedule is enabled or disabled |
| `periodDate` | `String` | The date that should be used for calculating when a token should be sent to card_sync |
| `periodId` | `String` | How often a specified action should happen. |
| `responseFormat` | `String` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `tokens` | `[Value]` |  |

#### Example: Create

```swift
let accountUpdaterSchedule = try client.AccountUpdaterSchedule().create(VMap([
    ("account_id", .string("example_account_id")),  // String
    ("periodId", .string("example_periodId")),  // String
    ("tokens", .list([]))  // [Value]
]), nil)
```


### AccountUpdaterScheduleWithResult

Create an instance: `let accountUpdaterScheduleWithResult = client.AccountUpdaterScheduleWithResult()`

#### Operations

| Method | Description |
| --- | --- |
| `create(data, nil)` | Create a new entity with the given data. |
| `list(nil, nil)` | List entities, optionally matching the given criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `cards` | `[Value]` |  |
| `createdAt` | `String` | When this record was created |
| `enabled` | `Bool` | Whether the schedule is enabled or disabled |
| `expiry` | `String` | The card expiration of the record |
| `id` | `String` | The ID of this record |
| `mostRecentUpdate` | `VMap` |  |
| `periodDate` | `String` | The date that should be used for calculating when a token should be sent to card_sync |
| `periodId` | `String` | How often a specified action should happen. |
| `responseFormat` | `String` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `token` | `String` | The token that can be used to fetch the real PAN to be updated |
| `tokens` | `[Value]` |  |
| `type` | `String` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `updatedAt` | `String` | When this record was updated |

#### Example: List

```swift
let accountUpdaterScheduleWithResultList = try client.AccountUpdaterScheduleWithResult().list(nil, nil)
```

#### Example: Create

```swift
let accountUpdaterScheduleWithResult = try client.AccountUpdaterScheduleWithResult().create(VMap([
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


### AccountUpdaterSubscriptionWithResult

Create an instance: `let accountUpdaterSubscriptionWithResult = client.AccountUpdaterSubscriptionWithResult()`

#### Operations

| Method | Description |
| --- | --- |
| `create(data, nil)` | Create a new entity with the given data. |
| `load(match, nil)` | Load a single entity by match criteria. |
| `update(data, nil)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `createdAt` | `String` | When this schedule was created |
| `enabled` | `Bool` | Whether this schedule is enabled or not |
| `id` | `String` | The ID of the schedule |
| `periodDate` | `String` | The date that should be used to calculate when a schedule should run |
| `periodId` | `String` | How often a specified action should happen. |
| `records` | `[Value]` |  |
| `responseFormat` | `String` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `String` | The ShieldConex template reference |
| `updatedAt` | `String` | When this record was last updated |

#### Example: Load

```swift
let accountUpdaterSubscriptionWithResult = try client.AccountUpdaterSubscriptionWithResult().load(VMap([("account_id", .string("account_id")), ("subscription_id", .string("subscription_id"))]), nil)
```

#### Example: Create

```swift
let accountUpdaterSubscriptionWithResult = try client.AccountUpdaterSubscriptionWithResult().create(VMap([
    ("account_id", .string("example_account_id")),  // String
    ("subscription_id", .string("example_subscription_id"))  // String
]), nil)
```


### AccountUpdaterUpdate

Create an instance: `let accountUpdaterUpdate = client.AccountUpdaterUpdate()`

#### Operations

| Method | Description |
| --- | --- |
| `load(match, nil)` | Load a single entity by match criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `accountUpdaterScheduleRecordId` | `String` | The Account Updater Schedule record associated with this update |
| `format` | `String` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `id` | `String` | The ID of this specific update |
| `newExpiry` | `String` | The new expiry that was fetched from the Account Updater |
| `newToken` | `String` | The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, or a raw PAN, depending on the requested format) |
| `oldExpiry` | `String` | The old expiry from before the update happened |
| `oldToken` | `String` | The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, depending on how the schedule was created) |
| `recurringSchedules` | `[Value]` | The list of PayConex recurring schedules associated with this update |
| `status` | `String` | The status that was returned for a specific update request from the AccountUpdater Service. |
| `updateId` | `String` | The ID linking updates together |
| `updatedAt` | `String` | The time that the record was updated at |

#### Example: Load

```swift
let accountUpdaterUpdate = try client.AccountUpdaterUpdate().load(VMap([("id", .string("account_updater_update_id")), ("account_id", .string("account_id"))]), nil)
```


### ApiKey

Create an instance: `let apiKey = client.ApiKey()`

#### Operations

| Method | Description |
| --- | --- |
| `create(data, nil)` | Create a new entity with the given data. |
| `list(nil, nil)` | List entities, optionally matching the given criteria. |
| `load(match, nil)` | Load a single entity by match criteria. |
| `remove(match, nil)` | Remove the matching entity. |
| `update(data, nil)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `accounts` | `[Value]` |  |
| `enabled` | `Bool` | Indicates if the key is enabled. |
| `expiresAt` | `String` | Timestamp at which point this API Key will expire. |
| `expiresIn` | `String` | How long this key should live for. |
| `id` | `String` | The ID of this APIKey |
| `label` | `String` | A word or short phrase that describes an API Key. |
| `methods` | `[Value]` |  |
| `scopes` | `[Value]` |  |
| `secret` | `String` | Secret Key. |

#### Example: Load

```swift
let apiKey = try client.ApiKey().load(VMap([("id", .string("api_key_id")), ("account_id", .string("account_id"))]), nil)
```

#### Example: List

```swift
let apiKeyList = try client.ApiKey().list(nil, nil)
```

#### Example: Create

```swift
let apiKey = try client.ApiKey().create(VMap([
    ("account_id", .string("example_account_id"))  // String
]), nil)
```


### ApplePayMerchantDetail

Create an instance: `let applePayMerchantDetail = client.ApplePayMerchantDetail()`

#### Operations

| Method | Description |
| --- | --- |
| `create(data, nil)` | Create a new entity with the given data. |
| `list(nil, nil)` | List entities, optionally matching the given criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `domains` | `[Value]` | The list of domains registered with ApplePay |
| `merchantUrl` | `String` | The Merchant URL |
| `partnerMerchantName` | `String` | The display name of the merchant |
| `payconexAccountId` | `String` | The Account ID of the account that made the request |

#### Example: List

```swift
let applePayMerchantDetailList = try client.ApplePayMerchantDetail().list(nil, nil)
```

#### Example: Create

```swift
let applePayMerchantDetail = try client.ApplePayMerchantDetail().create(VMap([
    ("account_id", .int(1)),  // Int
    ("domains", .list([])),  // [Value]
    ("merchantUrl", .string("example_merchantUrl")),  // String
    ("payconexAccountId", .string("example_payconexAccountId"))  // String
]), nil)
```


### ApplePaySession

Create an instance: `let applePaySession = client.ApplePaySession()`

#### Operations

| Method | Description |
| --- | --- |
| `create(data, nil)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `displayName` | `String` | The name that will be printed on the button |
| `display_name` | `String` | The name to be displayed on the payment sheet |
| `domainName` | `String` | The domain that requested the payment session |
| `epochTimestamp` | `Int` | The timestamp for when the session was requested |
| `expiresAt` | `Int` | When the session expires |
| `merchantIdentifier` | `String` | The Base64 representation of the merhchant identifier |
| `merchantSessionIdentifier` | `String` | The identifier for the current session |
| `nonce` | `Int` | A unique nonce |
| `operationalAnalyticsIdentifier` | `String` | Identifier for Apple Analytics |
| `referrer` | `String` | The domain that the button will be loaded on |
| `retries` | `Int` | The number of retries |
| `signature` | `String` | The signature returned by Apple |

#### Example: Create

```swift
let applePaySession = try client.ApplePaySession().create(VMap([
    ("account_id", .int(1)),  // Int
    ("referrer", .string("example_referrer"))  // String
]), nil)
```


### DynamicDescriptor

Create an instance: `let dynamicDescriptor = client.DynamicDescriptor()`

#### Operations

| Method | Description |
| --- | --- |
| `create(data, nil)` | Create a new entity with the given data. |
| `list(nil, nil)` | List entities, optionally matching the given criteria. |
| `load(match, nil)` | Load a single entity by match criteria. |
| `remove(match, nil)` | Remove the matching entity. |
| `update(data, nil)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `city` | `String` | City for the dynamic descriptor |
| `descriptor` | `String` | Descriptor content |
| `id` | `String` | The Alphanumeric ID of the dynamic descriptor |
| `name` | `String` | Name of the dynamic descriptor |
| `state` | `String` |  |

#### Example: Load

```swift
let dynamicDescriptor = try client.DynamicDescriptor().load(VMap([("id", .string("dynamic_descriptor_id")), ("account_id", .string("account_id"))]), nil)
```

#### Example: List

```swift
let dynamicDescriptorList = try client.DynamicDescriptor().list(nil, nil)
```

#### Example: Create

```swift
let dynamicDescriptor = try client.DynamicDescriptor().create(VMap([
    ("account_id", .string("example_account_id"))  // String
]), nil)
```


### IFrameCreateInstance

Create an instance: `let iFrameCreateInstance = client.IFrameCreateInstance()`

#### Operations

| Method | Description |
| --- | --- |
| `create(data, nil)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `amount` | `String` | The amount that the payment iFrame is for |
| `currency` | `String` |  |
| `customer` | `VMap` |  |
| `initializeTransaction` | `Bool` | Make a tranaction init in the background |
| `label` | `String` | A word or short phrase that describes the iframe instance. |
| `language` | `String` |  |
| `reference` | `String` | Merchant reference. |
| `timeout` | `Double` | timeout in seconds |
| `tokens` | `[Value]` |  |

#### Example: Create

```swift
let iFrameCreateInstance = try client.IFrameCreateInstance().create(VMap([
    ("account_id", .string("example_account_id")),  // String
    ("payment_iframe_id", .string("example_payment_iframe_id")),  // String
    ("label", .string("example_label"))  // String
]), nil)
```


### IFrameInstance

Create an instance: `let iFrameInstance = client.IFrameInstance()`

#### Operations

| Method | Description |
| --- | --- |
| `load(match, nil)` | Load a single entity by match criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `id` | `String` |  |

#### Example: Load

```swift
let iFrameInstance = try client.IFrameInstance().load(VMap([("id", .string("i_frame_instance_id")), ("account_id", .string("account_id")), ("payment_iframe_id", .string("payment_iframe_id"))]), nil)
```


### Iframe

Create an instance: `let iframe = client.Iframe()`

#### Operations

| Method | Description |
| --- | --- |
| `create(data, nil)` | Create a new entity with the given data. |
| `list(nil, nil)` | List entities, optionally matching the given criteria. |
| `load(match, nil)` | Load a single entity by match criteria. |
| `update(data, nil)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `achSettings` | `VMap` |  |
| `allowedParentDomains` | `[Value]` | Only load the iframe if the parent page's domain matches one of the values. |
| `allowedPaymentMethods` | `[Value]` |  |
| `cardSettings` | `VMap` |  |
| `clickToPaySettings` | `VMap` | Settings for Click to Pay |
| `currency` | `String` |  |
| `id` | `String` |  |
| `label` | `String` | A word or short phrase that describes the iframe instance. |
| `language` | `String` | The language to render the payment form in |
| `timeout` | `Double` | timeout in seconds |

#### Example: Load

```swift
let iframe = try client.Iframe().load(VMap([("account_id", .string("account_id")), ("iframe_id", .string("iframe_id"))]), nil)
```

#### Example: List

```swift
let iframeList = try client.Iframe().list(nil, nil)
```

#### Example: Create

```swift
let iframe = try client.Iframe().create(VMap([
    ("account_id", .string("example_account_id")),  // String
    ("allowedParentDomains", .list([])),  // [Value]
    ("allowedPaymentMethods", .list([])),  // [Value]
    ("label", .string("example_label"))  // String
]), nil)
```


### Init

Create an instance: `let init_ = client.Init()`

#### Operations

| Method | Description |
| --- | --- |
| `create(data, nil)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `customer` | `VMap` |  |
| `description` | `String` |  |
| `items` | `[Value]` |  |
| `level2` | `VMap` |  |
| `level3` | `VMap` |  |
| `shippingAddress` | `VMap` |  |
| `trace` | `VMap` |  |

#### Example: Create

```swift
let init_ = try client.Init().create(VMap([
    ("account_id", .string("example_account_id")),  // String
    ("shippingAddress", .map(VMap()))  // VMap
]), nil)
```


### ListApiKeyScopesEntry

Create an instance: `let listApiKeyScopesEntry = client.ListApiKeyScopesEntry()`

#### Operations

| Method | Description |
| --- | --- |
| `list(nil, nil)` | List entities, optionally matching the given criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `category` | `String` | Scoped category |
| `description` | `String` | A short description for the scope |
| `enabled` | `Bool` | Indicates if the scope is enabled. |
| `level` | `Int` | The scopes level. |
| `scope` | `String` | | **Scope** | **Description** | |---------------------------------------|------------------------------------| | `pcx:account_updater:results:read` |View Account Updater results | | `pcx:account_updater:schedules:create` |Create an Account… |

#### Example: List

```swift
let listApiKeyScopesEntryList = try client.ListApiKeyScopesEntry().list(nil, nil)
```


### PaymentIframe

Create an instance: `let paymentIframe = client.PaymentIframe()`

#### Operations

| Method | Description |
| --- | --- |
| `remove(match, nil)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `id` | `String` |  |


### ThreeDSecureAuth

Create an instance: `let threeDSecureAuth = client.ThreeDSecureAuth()`

#### Operations

| Method | Description |
| --- | --- |
| `create(data, nil)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `browser` | `VMap` |  |
| `card` | `VMap` |  |
| `customer` | `VMap` |  |
| `form` | `Value` |  |
| `purchase` | `VMap` |  |
| `responseCode` | `String` | Response code |
| `responseMessage` | `String` | Response Message |
| `shipping` | `VMap` |  |
| `threeDSecureChallengeIndicator` | `String` |  |
| `trace` | `VMap` |  |
| `transactionID` | `String` | 3D Secure Id |

#### Example: Create

```swift
let threeDSecureAuth = try client.ThreeDSecureAuth().create(VMap([
    ("3_d_id", .string("example_3_d_id")),  // String
    ("account_id", .string("example_account_id")),  // String
    ("browser", .map(VMap())),  // VMap
    ("card", .map(VMap())),  // VMap
    ("purchase", .map(VMap())),  // VMap
    ("shipping", .map(VMap()))  // VMap
]), nil)
```


### ThreeDSecureBrowserInit

Create an instance: `let threeDSecureBrowserInit = client.ThreeDSecureBrowserInit()`

#### Operations

| Method | Description |
| --- | --- |
| `create(data, nil)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `acsResultUrl` | `String` | acs result checker url |
| `acsUrl` | `String` | acs url |
| `cvv` | `String` |  |
| `expiry` | `String` | The expiration date of the card |
| `pan` | `String` |  |
| `paymentDetailsReference` | `String` | This is a reference to your payment details, separate to your Bluefin Payment token reference |
| `serverTransactionID` | `String` | server transaction id |
| `status` | `String` | 3DS Internal status |
| `threeDSecureData` | `String` | Acs method base 64 encoded url and token |
| `threeDSecureId` | `String` | 3DSecure transaction id |

#### Example: Create

```swift
let threeDSecureBrowserInit = try client.ThreeDSecureBrowserInit().create(VMap([
    ("account_id", .string("example_account_id")),  // String
    ("expiry", .string("example_expiry")),  // String
    ("pan", .string("example_pan"))  // String
]), nil)
```


### ThreeDSecureStatus

Create an instance: `let threeDSecureStatus = client.ThreeDSecureStatus()`

#### Operations

| Method | Description |
| --- | --- |
| `load(match, nil)` | Load a single entity by match criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `error` | `VMap` |  |
| `info` | `VMap` |  |
| `serverTransactionID` | `String` | server transaction id |
| `status` | `String` | 3DS Internal status |
| `threeDSecure` | `VMap` |  |
| `threeDSecureId` | `String` | 3DSecure transaction id |

#### Example: Load

```swift
let threeDSecureStatus = try client.ThreeDSecureStatus().load(VMap([("3_d_id", .string("3_d_id")), ("account_id", .string("account_id"))]), nil)
```


### TransactionDetail

Create an instance: `let transactionDetail = client.TransactionDetail()`

#### Operations

| Method | Description |
| --- | --- |
| `load(match, nil)` | Load a single entity by match criteria. |
| `update(data, nil)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `amounts` | `VMap` |  |
| `auth` | `VMap` |  |
| `card` | `VMap` | Details about the card used for the transaction |
| `customer` | `VMap` |  |
| `description` | `String` |  |
| `id` | `String` | Transaction id. |
| `items` | `[Value]` |  |
| `level2` | `VMap` |  |
| `level3` | `VMap` |  |
| `overrides` | `VMap` |  |
| `shippingAddress` | `VMap` |  |
| `status` | `String` | The status of the transaction | Status | Description | | ------------- | --------------------------------------------- | | `APPROVED` | The transaction was approved | | `DECLINED` | The transaction was declined | | `FAILED` | ??? |
| `timestamp` | `String` |  |
| `trace` | `VMap` |  |

#### Example: Load

```swift
let transactionDetail = try client.TransactionDetail().load(VMap([("account_id", .string("account_id")), ("transaction_id", .string("transaction_id"))]), nil)
```


### Webhook

Create an instance: `let webhook = client.Webhook()`

#### Operations

| Method | Description |
| --- | --- |
| `create(data, nil)` | Create a new entity with the given data. |
| `list(nil, nil)` | List entities, optionally matching the given criteria. |
| `load(match, nil)` | Load a single entity by match criteria. |
| `remove(match, nil)` | Remove the matching entity. |
| `update(data, nil)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `event` | `String` |  |
| `id` | `String` |  |
| `url` | `String` | Where we should sent a notification about updates |

#### Example: Load

```swift
let webhook = try client.Webhook().load(VMap([("id", .string("webhook_id")), ("account_id", .string("account_id"))]), nil)
```

#### Example: List

```swift
let webhookList = try client.Webhook().list(nil, nil)
```

#### Example: Create

```swift
let webhook = try client.Webhook().create(VMap([
    ("account_id", .string("example_account_id")),  // String
    ("event", .string("example_event")),  // String
    ("url", .string("example_url"))  // String
]), nil)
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

### Data as loose values

The Swift SDK uses a loose object model — the vendored `Value` enum
(with `VMap` / `VList` wrappers) throughout — rather than a bespoke typed
struct per endpoint. This mirrors the dynamic nature of the API and keeps the
SDK flexible: no regeneration is needed when the API schema changes.

Use the `.asMap` / `.asList` / `.asString` accessors to safely coerce a
`Value` to a concrete Swift type (each returns `nil` on a type mismatch).
A `BluefinPayconexTypes.swift` file of reference `struct` types is also
generated for editor documentation.

### Project structure

```
swift/
├── Package.swift                     -- SwiftPM manifest (zero runtime deps)
├── Sources/BluefinPayconexSdk/
│   ├── core/                         -- Main client, config, entity base, error type
│   ├── entity/                       -- Generated entity clients
│   ├── feature/                      -- Built-in features (Base, Test, Log, ...)
│   ├── utility/                      -- Utility functions
│   └── Struct/                       -- Vendored Voxgig Struct port
└── Tests/BluefinPayconexSdkTests/    -- Test suites (XCTest)
```

The main client class (`BluefinPayconexSDK`, under `Sources/BluefinPayconexSdk/core`)
exposes the entity accessors. Reference entity or utility types directly only
when needed. The SDK is dependency-free: JSON parsing is the vendored
`Struct/JSON.swift`, HTTP transport is Foundation's `URLSession`, and the
struct library is inlined under `Struct/`.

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
