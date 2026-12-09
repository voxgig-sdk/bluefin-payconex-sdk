# BluefinPayconex Swift SDK



The Swift SDK for the BluefinPayconex API — an entity-oriented client following idiomatic Swift conventions.

The SDK exposes the API as capitalised, semantic **Entities** — for example `client.Account()` — each
carrying a small, uniform set of operations (`list`, `load`, `create`, `update`, `remove`) instead of raw URL
paths and query strings. You work with named resources and verbs, which
keeps the cognitive load low.

> Other languages, the CLI, and MCP server live alongside this one — see
> the [top-level README](../README.md).


## Install
This package is not yet published to Swift Package Manager. The generated SDK
is a dependency-free SwiftPM package (Foundation only, plus the vendored
Voxgig Struct port). Depend on it from the GitHub release tag
(`swift/vX.Y.Z`, see [Tags](https://github.com/voxgig-sdk/bluefin-payconex-sdk/tags)) by adding it to
your `Package.swift`:

```swift
dependencies: [
    // From the git release tag:
    .package(url: "https://github.com/voxgig-sdk/bluefin-payconex-sdk", exact: "0.1.1"),
],
```

Or build from a source checkout with SwiftPM:

```bash
cd swift && swift build
```


### On Windows

The Makefile's `publish` recipe runs Unix shell commands: on Windows, run
it from Git Bash or WSL. Its other recipes call the toolchain
directly and run from any shell, and each one names the command it runs.

## Set up with a coding agent

To add this SDK to a project with a coding agent, paste this prompt into
the agent in that project:

```text
Add the PayConex 4 SDK for Swift to this project.
Install it from the release tag at https://github.com/voxgig-sdk/bluefin-payconex-sdk/tags. Its test client is `BluefinPayconexSDK.testSDK(nil, nil)`.
Write one test that builds the test client, which answers from an
in-memory mock with no network or credentials, calls one entity
operation and checks the result. Entity operations return the entity,
not plain data. Run the test until it passes.
Then show me how to build the live client with my API key.
```


## Tutorial: your first API call

This tutorial walks through creating a client.

### 1. Create a client

```swift
import BluefinPayconexSdk
import Foundation

let options = VMap()
options.entries["apikey"] = .string(
    ProcessInfo.processInfo.environment["BLUEFIN_PAYCONEX_APIKEY"] ?? "")
options.entries["secret"] = .string(
    ProcessInfo.processInfo.environment["BLUEFIN_PAYCONEX_SECRET"] ?? "")
let client = BluefinPayconexSDK(options)
```

### 2. Load an apikey

ApiKey is nested under account, so provide the `account_id`.
`load()` returns the ENTITY — call data() for the record — and throws on error.

```swift
do {
    let apiKey = try client.ApiKey().load(VMap([("account_id", .string("example_account_id")), ("id", .string("example_id"))]), nil)
    if let apiKeyEntity = apiKey.asNative as? Entity {
        print(apiKeyEntity.data())
    }
}
catch {
    print("load failed: \(error)")
}
```


## Error handling

Entity operations throw on failure, so call them with `try` inside `do` / `catch`:

```swift
do {
    let iframeInstance = try client.IframeInstance().load(VMap([("account_id", .string("example")), ("id", .string("example_id")), ("payment_iframe_id", .string("example"))]), nil)
    if let iframeInstanceEntity = iframeInstance.asNative as? Entity {
        print(iframeInstanceEntity.data())
    }
}
catch {
    print("load failed: \(error)")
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

`direct()` does **not** throw — it
returns the result map. Branch on `ok`; on failure `status` holds the HTTP
status (for error responses) and `err` holds a transport error:

```swift
let result = client.direct(VMap([
    ("path", .string("/api/v4/accounts/{accountId}/account-updater/pan/subscribe")),
    ("method", .string("POST")),
    ("params", .map([("accountId", .string("example_id"))])),
]))

if result.entries["ok"] != .bool(true) {
    print("request failed:", result.entries["status"] ?? .noval, result.entries["err"] ?? .noval)
}
```


## How-to guides

### Make a direct HTTP request

For endpoints not covered by entity methods:

```swift
let result = client.direct(VMap([
    ("path", .string("/api/v4/accounts/{accountId}/account-updater/pan/subscribe")),
    ("method", .string("POST")),
    ("params", .map([("accountId", .string("example"))])),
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
    ("path", .string("/api/v4/accounts/{accountId}/account-updater/pan/subscribe")),
    ("method", .string("POST")),
    ("params", .map([("accountId", .string("example"))])),
]))

print(fetchdef.entries["url"] ?? .noval)
print(fetchdef.entries["method"] ?? .noval)
print(fetchdef.entries["headers"] ?? .noval)
```

### Use test mode

Create a mock client for unit testing — no server required:

```swift
let client = BluefinPayconexSDK.testSDK(nil, nil)

// Entity ops return the entity, wrapped in a Value; they throw on error.
let iframeInstance = try client.IframeInstance().load(VMap([("id", .string("test01")), ("account_id", .string("example")), ("payment_iframe_id", .string("example"))]), nil)
// data() reads the entity's mock record
if let iframeInstanceEntity = iframeInstance.asNative as? Entity {
    print(iframeInstanceEntity.data())
}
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
options.entries["apikey"] = .string(
    ProcessInfo.processInfo.environment["BLUEFIN_PAYCONEX_APIKEY"] ?? "")
options.entries["secret"] = .string(
    ProcessInfo.processInfo.environment["BLUEFIN_PAYCONEX_SECRET"] ?? "")
options.entries["base"] = .string("http://localhost:8080")
options.entries["system"] = .map(system)
let client = BluefinPayconexSDK(options)
```

### Run the test suite

The generated suite runs offline, against the mock transport. This SDK
has no live tests.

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
| `secret` | `String` | API secret for authentication. |
| `base` | `String` | Base URL of the API server. |
| `prefix` | `String` | URL path prefix prepended to all requests. |
| `suffix` | `String` | URL path suffix appended to all requests. |
| `headers` | `VMap` | Headers sent with every request. |
| `params` | `VMap` | Defaults for the path and query parameters an operation declares, keyed by the model's name or the API's: used where the call and the entity give none, and for the placeholders of a direct request's path. A parameter no operation declares is never sent. |
| `feature` | `VMap` | Feature activation flags. |
| `extend` | `VList` | Additional feature instances to load. |
| `system` | `VMap` | System overrides, such as a custom fetch function. |
| `tls` | `VMap` | Trust for the transport's TLS: `fingerprint`, the server certificate's SHA-256, bare or colon-paired, or `ca`, a PEM trusted as the authority. Verification stays on. |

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
| `Account` | `(entopts) -> BluefinPayconexEntityBase` | Create an Account entity instance. |
| `AccountUpdaterScheduleWithResult` | `(entopts) -> BluefinPayconexEntityBase` | Create an AccountUpdaterScheduleWithResult entity instance. |
| `AccountUpdaterSubscriptionWithResult` | `(entopts) -> BluefinPayconexEntityBase` | Create an AccountUpdaterSubscriptionWithResult entity instance. |
| `AccountUpdaterUpdate` | `(entopts) -> BluefinPayconexEntityBase` | Create an AccountUpdaterUpdate entity instance. |
| `ApiKey` | `(entopts) -> BluefinPayconexEntityBase` | Create an ApiKey entity instance. |
| `ApiKeyScope` | `(entopts) -> BluefinPayconexEntityBase` | Create an ApiKeyScope entity instance. |
| `ApplePayMerchantDetail` | `(entopts) -> BluefinPayconexEntityBase` | Create an ApplePayMerchantDetail entity instance. |
| `ApplePaySession` | `(entopts) -> BluefinPayconexEntityBase` | Create an ApplePaySession entity instance. |
| `DynamicDescriptor` | `(entopts) -> BluefinPayconexEntityBase` | Create a DynamicDescriptor entity instance. |
| `Iframe` | `(entopts) -> BluefinPayconexEntityBase` | Create an Iframe entity instance. |
| `IframeInstance` | `(entopts) -> BluefinPayconexEntityBase` | Create an IframeInstance entity instance. |
| `N3D` | `(entopts) -> BluefinPayconexEntityBase` | Create a N3D entity instance. |
| `Record` | `(entopts) -> BluefinPayconexEntityBase` | Create a Record entity instance. |
| `Subscription` | `(entopts) -> BluefinPayconexEntityBase` | Create a Subscription entity instance. |
| `ThreeDSecureBrowserAuthenticate` | `(entopts) -> BluefinPayconexEntityBase` | Create a ThreeDSecureBrowserAuthenticate entity instance. |
| `ThreeDSecureBrowserInit` | `(entopts) -> BluefinPayconexEntityBase` | Create a ThreeDSecureBrowserInit entity instance. |
| `TransactionDetail` | `(entopts) -> BluefinPayconexEntityBase` | Create a TransactionDetail entity instance. |
| `TransactionMeta` | `(entopts) -> BluefinPayconexEntityBase` | Create a TransactionMeta entity instance. |
| `Webhook` | `(entopts) -> BluefinPayconexEntityBase` | Create a Webhook entity instance. |

### Entity interface

Each entity has only the operations its model declares; see its section below.

| Method | Signature | Description |
| --- | --- | --- |
| `load` | `(reqmatch, ctrl) throws -> Value` | Load a single entity by match criteria, and return it. Throws on error. |
| `list` | `(reqmatch, ctrl) throws -> Value` | List entities matching the criteria, one per record. Throws on error. |
| `create` | `(reqdata, ctrl) throws -> Value` | Create a new entity, and return it. Throws on error. |
| `update` | `(reqdata, ctrl) throws -> Value` | Update an existing entity, and return it. Throws on error. |
| `remove` | `(reqmatch, ctrl) throws -> Value` | Remove an entity, and return it marked as deleted. Throws on error. |
| `data` | `(newdata?) -> Value` | Get or set entity data. |
| `matchv` | `(newmatch?) -> Value` | Get or set entity match criteria. |
| `make` | `() -> Entity` | Create a new instance with the same options. |
| `getName` | `() -> String` | Return the entity name. |

### Result shape

Entity operations return the entity, and `list` a `Value` list of entities,
one per record; each entity comes wrapped in a native `Value`, which
`asNative as? Entity` unwraps, and its `data()` reads the record. They
throw on error, so wrap calls in `do`/`catch` to handle failures.

The `direct()` escape hatch never throws — it returns a result `VMap` you
branch on via `result.entries["ok"]`:

| Key | Type | Description |
| --- | --- | --- |
| `ok` | `Bool` | `true` if the HTTP status is 2xx. |
| `status` | `Int` | HTTP status code. |
| `headers` | `VMap` | Response headers. |
| `data` | `Value` | Parsed JSON response body. |
| `text` | `String` | Response body as received, before parsing. |

`text` is empty when the response has no body, and absent when the body is
bytes rather than text or the client is in test mode.
On error, `ok` is `false` and `err` contains the error value.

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

Create an instance: `let account = client.Account()`

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `id` | `String` |  |


### AccountUpdaterScheduleWithResult

Create an instance: `let accountUpdaterScheduleWithResult = client.AccountUpdaterScheduleWithResult()`

#### Operations

| Method | Description |
| --- | --- |
| `list(nil, nil)` | List entities, optionally matching the given criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `createdAt` | `String` | When this record was created |
| `enabled` | `Bool` | Whether this record is enabled or not |
| `expiry` | `String` | The card expiration of the record |
| `id` | `String` | The ID of this record |
| `mostRecentUpdate` | `VMap` |  |
| `token` | `String` | The token that can be used to fetch the real PAN to be updated |
| `type` | `String` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `updatedAt` | `String` | When this record was updated |

#### Example: List

```swift
let accountUpdaterScheduleWithResultList = try client.AccountUpdaterScheduleWithResult().list(VMap([("account_id", .string("example")), ("schedule_id", .string("example"))]), nil)
```


### AccountUpdaterSubscriptionWithResult

Create an instance: `let accountUpdaterSubscriptionWithResult = client.AccountUpdaterSubscriptionWithResult()`

#### Operations

| Method | Description |
| --- | --- |
| `create(data, nil)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `account_updater_pan_updates` | `[Value]` | Details about the subscription to create |
| `createdAt` | `String` | When this schedule was created |
| `enabled` | `Bool` | Whether this schedule is enabled or not |
| `id` | `String` | The ID of the schedule |
| `periodDate` | `String` | The date that should be used to calculate when a schedule should run |
| `periodId` | `String` | How often a specified action should happen. |
| `records` | `[Value]` |  |
| `responseFormat` | `String` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `String` | The ShieldConex template reference |
| `updatedAt` | `String` | When this record was last updated |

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
| `list(nil, nil)` | List entities, optionally matching the given criteria. |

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

#### Example: List

```swift
let accountUpdaterUpdateList = try client.AccountUpdaterUpdate().list(VMap([("account_id", .string("example")), ("update_id", .string("example"))]), nil)
```


### ApiKey

Create an instance: `let apiKey = client.ApiKey()`

#### Operations

| Method | Description |
| --- | --- |
| `list(nil, nil)` | List entities, optionally matching the given criteria. |
| `load(match, nil)` | Load a single entity by match criteria. |
| `create(data, nil)` | Create a new entity with the given data. |
| `update(data, nil)` | Update an existing entity. |
| `remove(match, nil)` | Remove the matching entity. |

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
let apiKeyList = try client.ApiKey().list(VMap([("account_id", .string("example"))]), nil)
```

#### Example: Create

```swift
let apiKey = try client.ApiKey().create(VMap([
    ("account_id", .string("example_account_id")),  // String
    ("label", .string("example_label")),  // String
    ("scopes", .list([]))  // [Value]
]), nil)
```


### ApiKeyScope

Create an instance: `let apiKeyScope = client.ApiKeyScope()`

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
| `scope` | `String` | \| **Scope** \| **Description** \| \|---------------------------------------\|------------------------------------\| \| `pcx:account_updater:results:read` \|View Account Updater results \| \| `pcx:account_updater:schedules:create` \|Create an… |

#### Example: List

```swift
let apiKeyScopeList = try client.ApiKeyScope().list(nil, nil)
```


### ApplePayMerchantDetail

Create an instance: `let applePayMerchantDetail = client.ApplePayMerchantDetail()`

#### Operations

| Method | Description |
| --- | --- |
| `load(match, nil)` | Load a single entity by match criteria. |
| `create(data, nil)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `domains` | `[Value]` | The list of domains registered with ApplePay |
| `merchantUrl` | `String` | The Merchant URL |
| `partnerMerchantName` | `String` | The display name of the merchant |
| `payconexAccountId` | `String` | The Account ID of the account that made the request |

#### Example: Load

```swift
let applePayMerchantDetail = try client.ApplePayMerchantDetail().load(VMap([("account_id", .int(1))]), nil)
```

#### Example: Create

```swift
let applePayMerchantDetail = try client.ApplePayMerchantDetail().create(VMap([
    ("account_id", .int(1)),  // Int
    ("domains", .list([]))  // [Value]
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
| `list(nil, nil)` | List entities, optionally matching the given criteria. |
| `load(match, nil)` | Load a single entity by match criteria. |
| `create(data, nil)` | Create a new entity with the given data. |
| `update(data, nil)` | Update an existing entity. |
| `remove(match, nil)` | Remove the matching entity. |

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
let dynamicDescriptorList = try client.DynamicDescriptor().list(VMap([("account_id", .string("example"))]), nil)
```

#### Example: Create

```swift
let dynamicDescriptor = try client.DynamicDescriptor().create(VMap([
    ("account_id", .string("example_account_id")),  // String
    ("city", .string("example_city")),  // String
    ("descriptor", .string("example_descriptor")),  // String
    ("name", .string("example_name")),  // String
    ("state", .string("example_state"))  // String
]), nil)
```


### Iframe

Create an instance: `let iframe = client.Iframe()`

#### Operations

| Method | Description |
| --- | --- |
| `list(nil, nil)` | List entities, optionally matching the given criteria. |
| `load(match, nil)` | Load a single entity by match criteria. |
| `create(data, nil)` | Create a new entity with the given data. |
| `update(data, nil)` | Update an existing entity. |
| `remove(match, nil)` | Remove the matching entity. |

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
let iframeList = try client.Iframe().list(VMap([("account_id", .string("example"))]), nil)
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


### IframeInstance

Create an instance: `let iframeInstance = client.IframeInstance()`

#### Operations

| Method | Description |
| --- | --- |
| `load(match, nil)` | Load a single entity by match criteria. |
| `create(data, nil)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `amount` | `String` | The amount that the payment iFrame is for |
| `currency` | `String` |  |
| `customer` | `VMap` |  |
| `id` | `String` |  |
| `initializeTransaction` | `Bool` | Make a tranaction init in the background |
| `label` | `String` | A word or short phrase that describes the iframe instance. |
| `language` | `String` |  |
| `reference` | `String` | Merchant reference. |
| `timeout` | `Double` | timeout in seconds |
| `tokens` | `[Value]` |  |

#### Example: Load

```swift
let iframeInstance = try client.IframeInstance().load(VMap([("id", .string("iframe_instance_id")), ("account_id", .string("account_id")), ("payment_iframe_id", .string("payment_iframe_id"))]), nil)
```

#### Example: Create

```swift
let iframeInstance = try client.IframeInstance().create(VMap([
    ("account_id", .string("example_account_id")),  // String
    ("payment_iframe_id", .string("example_payment_iframe_id")),  // String
    ("label", .string("example_label"))  // String
]), nil)
```


### N3D

Create an instance: `let n3D = client.N3D()`


### Record

Create an instance: `let record = client.Record()`

#### Operations

| Method | Description |
| --- | --- |
| `remove(match, nil)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `id` | `String` |  |


### Subscription

Create an instance: `let subscription = client.Subscription()`

#### Operations

| Method | Description |
| --- | --- |
| `load(match, nil)` | Load a single entity by match criteria. |
| `update(data, nil)` | Update an existing entity. |
| `remove(match, nil)` | Remove the matching entity. |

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
let subscription = try client.Subscription().load(VMap([("id", .string("subscription_id")), ("account_id", .string("account_id"))]), nil)
```


### ThreeDSecureBrowserAuthenticate

Create an instance: `let threeDSecureBrowserAuthenticate = client.ThreeDSecureBrowserAuthenticate()`

#### Operations

| Method | Description |
| --- | --- |
| `create(data, nil)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `browser` | `VMap` |  |
| `card` | `VMap` |  |
| `challenge` | `VMap` |  |
| `customer` | `Value` |  |
| `purchase` | `VMap` |  |
| `serverTransactionID` | `String` | server transaction id |
| `shipping` | `VMap` |  |
| `status` | `String` | 3DS Internal status |
| `threeDSecureChallengeIndicator` | `String` |  |
| `threeDSecureId` | `String` | 3DSecure transaction id |
| `trace` | `VMap` |  |

#### Example: Create

```swift
let threeDSecureBrowserAuthenticate = try client.ThreeDSecureBrowserAuthenticate().create(VMap([
    ("account_id", .string("example_account_id")),  // String
    ("resource_id", .string("example_resource_id"))  // String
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
| `acsResultUrl` | `Value` | acs result checker url |
| `acsUrl` | `Value` | acs url |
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
| `status` | `String` | The status of the transaction \| Status \| Description \| \| ------------- \| --------------------------------------------- \| \| `APPROVED` \| The transaction was approved \| \| `DECLINED` \| The transaction was declined \| \| `FAILED` \| ??? |
| `timestamp` | `String` |  |
| `trace` | `VMap` |  |

#### Example: Load

```swift
let transactionDetail = try client.TransactionDetail().load(VMap([("account_id", .string("account_id")), ("transaction_id", .string("transaction_id"))]), nil)
```


### TransactionMeta

Create an instance: `let transactionMeta = client.TransactionMeta()`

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
let transactionMeta = try client.TransactionMeta().create(VMap([
    ("account_id", .string("example_account_id"))  // String
]), nil)
```


### Webhook

Create an instance: `let webhook = client.Webhook()`

#### Operations

| Method | Description |
| --- | --- |
| `list(nil, nil)` | List entities, optionally matching the given criteria. |
| `load(match, nil)` | Load a single entity by match criteria. |
| `create(data, nil)` | Create a new entity with the given data. |
| `update(data, nil)` | Update an existing entity. |
| `remove(match, nil)` | Remove the matching entity. |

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
let webhookList = try client.Webhook().list(VMap([("account_id", .string("example"))]), nil)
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

Features are the extension mechanism. A feature is a Swift class extending `BaseFeature`
with hook methods named after pipeline stages (e.g. `prePoint`,
`preSpec`). Each method receives the context.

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
│   ├── feature/                      -- Feature implementations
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
stores the returned data and match criteria internally.

```swift
let iframeInstance = client.IframeInstance()
_ = try iframeInstance.load(VMap([("account_id", .string("example")), ("id", .string("example_id")), ("payment_iframe_id", .string("example"))]), nil)

// iframeInstance.data() now returns the iframeInstance data from the last load
// iframeInstance.matchv() returns the last match criteria
```

Call `make()` to create a fresh instance with the same configuration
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
