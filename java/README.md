# BluefinPayconex Java SDK



The Java SDK for the BluefinPayconex API — an entity-oriented client following idiomatic Java conventions.

The SDK exposes the API as semantic **Entities** — for example `client.account(null)` — each
carrying a small, uniform set of operations (`list`, `load`, `create`, `update`, `remove`) instead of raw URL
paths and query strings. You work with named resources and verbs, which
keeps the cognitive load low.

> Other languages, the CLI, and MCP server live alongside this one — see
> the [top-level README](../README.md).


## Install
This package is not yet published to Maven Central. Install it from the GitHub
release tag (`java/vX.Y.Z`, see [Tags](https://github.com/voxgig-sdk/bluefin-payconex-sdk/tags)) or
from a source checkout — build the library with Maven:

```bash
cd java && mvn install
```


### On Windows

The Makefile's `publish` recipe runs Unix shell commands: on Windows, run
it from Git Bash or WSL. Its other recipes call the toolchain
directly and run from any shell, and each one names the command it runs.

## Set up with a coding agent

To add this SDK to a project with a coding agent, paste this prompt into
the agent in that project:

```text
Add the PayConex 4 SDK for Java to this project.
Install it from the release tag at https://github.com/voxgig-sdk/bluefin-payconex-sdk/tags. Its test client is `BluefinPayconexSDK.testSDK(null, null)`.
Write one test that builds the test client, which answers from an
in-memory mock with no network or credentials, calls one entity
operation and checks the result. Entity operations return the entity,
not plain data. Run the test until it passes.
Then show me how to build the live client with my API key.
```


## Tutorial: your first API call

This tutorial walks through creating a client.

### 1. Create a client

```java
import java.util.List;
import java.util.Map;
import voxgig.bluefinpayconexsdk.core.BluefinPayconexSDK;
import voxgig.bluefinpayconexsdk.core.SdkEntity;

Map<String, Object> options = new java.util.LinkedHashMap<>();
options.put("apikey", System.getenv("BLUEFIN_PAYCONEX_APIKEY"));
options.put("secret", System.getenv("BLUEFIN_PAYCONEX_SECRET"));
BluefinPayconexSDK client = new BluefinPayconexSDK(options);
```

### 2. Load an apikey

ApiKey is nested under account, so provide the `account_id`.
`load()` returns the ENTITY — call data() for the record — and raises on error.

```java
try {
    SdkEntity apiKey = (SdkEntity) client.apiKey(null).load(Map.of("account_id", "example_account_id", "id", "example_id"), null);
    System.out.println(apiKey.data());
}
catch (RuntimeException err) {
    System.out.println("load failed: " + err.getMessage());
}
```


## Error handling

Entity operations throw a `RuntimeException` on failure, so wrap them in
`try` / `catch`:

```java
try {
    SdkEntity iframeInstance = (SdkEntity) client.iframeInstance(null).load(Map.of("account_id", "example", "id", "example_id", "payment_iframe_id", "example"), null);
    System.out.println(iframeInstance.data());
}
catch (RuntimeException err) {
    System.out.println("load failed: " + err.getMessage());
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

```java
Map<String, Object> result = client.direct(Map.of(
    "path", "/api/v4/accounts/{accountId}/account-updater/pan/subscribe",
    "method", "POST",
    "params", Map.of("accountId", "example_id")));

if (!Boolean.TRUE.equals(result.get("ok"))) {
    System.out.println("request failed: " + result.get("status") + " " + result.get("err"));
}
```


## How-to guides

### Make a direct HTTP request

For endpoints not covered by entity methods:

```java
Map<String, Object> result = client.direct(Map.of(
    "path", "/api/v4/accounts/{accountId}/account-updater/pan/subscribe",
    "method", "POST",
    "params", Map.of("accountId", "example")));

if (Boolean.TRUE.equals(result.get("ok"))) {
    System.out.println(result.get("status"));  // 200
    System.out.println(result.get("data"));    // response body
}
else {
    // A non-2xx response carries status + data (the error body); a
    // transport-level failure carries err instead. Only one is present, so
    // read both — an absent key simply reads as null.
    System.out.println(result.get("status") + " " + result.get("err"));
}
```

### Prepare a request without sending it

```java
// prepare() returns the fetch definition and raises on error.
Map<String, Object> fetchdef = client.prepare(Map.of(
    "path", "/api/v4/accounts/{accountId}/account-updater/pan/subscribe",
    "method", "POST",
    "params", Map.of("accountId", "example")));

System.out.println(fetchdef.get("url"));
System.out.println(fetchdef.get("method"));
System.out.println(fetchdef.get("headers"));
```

### Use test mode

Create a mock client for unit testing — no server required:

```java
BluefinPayconexSDK client = BluefinPayconexSDK.testSDK(null, null);

// Entity ops return the entity; they raise on error.
SdkEntity iframeInstance = (SdkEntity) client.iframeInstance(null).load(Map.of("id", "test01", "account_id", "example", "payment_iframe_id", "example"), null);
// data() reads the entity's mock record
System.out.println(iframeInstance.data());
```

### Use a custom fetch function

Replace the HTTP transport with your own `BiFunction`:

```java
java.util.function.BiFunction<String, Map<String, Object>, Object> mockFetch =
    (url, init) -> {
        Map<String, Object> res = new java.util.LinkedHashMap<>();
        res.put("status", 200);
        res.put("statusText", "OK");
        res.put("headers", new java.util.LinkedHashMap<String, Object>());
        res.put("json", (java.util.function.Supplier<Object>) () ->
            Map.of("id", "mock01"));
        return res;
    };

Map<String, Object> options = new java.util.LinkedHashMap<>();
options.put("apikey", System.getenv("BLUEFIN_PAYCONEX_APIKEY"));
options.put("secret", System.getenv("BLUEFIN_PAYCONEX_SECRET"));
options.put("base", "http://localhost:8080");
options.put("system", Map.of("fetch", mockFetch));
BluefinPayconexSDK client = new BluefinPayconexSDK(options);
```

### Run live tests

Create a `.env.local` file at the project root:

```
BLUEFIN_PAYCONEX_TEST_LIVE=TRUE
BLUEFIN_PAYCONEX_APIKEY=<your-key>
BLUEFIN_PAYCONEX_SECRET=<your-secret>
```

Each entity's tests also read `BLUEFIN_PAYCONEX_TEST_<ENTITY>_ENTID`, with the
entity's name in capitals: a JSON object of the ids of existing records, for
the tests that do not create their own.

Then run:

```bash
cd java && mvn test
```


## Reference

### BluefinPayconexSDK

```java
BluefinPayconexSDK client = new BluefinPayconexSDK(options);
```

Creates a new SDK client. `options` is a `Map<String, Object>`.

| Option | Type | Description |
| --- | --- | --- |
| `apikey` | `String` | API key for authentication. |
| `secret` | `String` | API secret for authentication. |
| `base` | `String` | Base URL of the API server. |
| `prefix` | `String` | URL path prefix prepended to all requests. |
| `suffix` | `String` | URL path suffix appended to all requests. |
| `headers` | `Map` | Headers sent with every request. |
| `params` | `Map` | Defaults for the path and query parameters an operation declares, keyed by the model's name or the API's: used where the call and the entity give none, and for the placeholders of a direct request's path. A parameter no operation declares is never sent. |
| `feature` | `Map` | Feature activation flags. |
| `extend` | `List` | Additional feature instances to load. |
| `system` | `Map` | System overrides, such as a custom fetch function. |
| `tls` | `Map` | Trust for the transport's TLS: `fingerprint`, the server certificate's SHA-256, bare or colon-paired, or `ca`, a PEM trusted as the authority. Verification stays on. |

### testSDK

```java
BluefinPayconexSDK client = BluefinPayconexSDK.testSDK(testopts, sdkopts);
```

Creates a test-mode client with mock transport. Both arguments may be `null`.

### BluefinPayconexSDK methods

| Method | Signature | Description |
| --- | --- | --- |
| `optionsMap` | `() -> Map` | Deep copy of current SDK options. |
| `getUtility` | `() -> Utility` | Copy of the SDK utility object. |
| `prepare` | `(fetchargs) -> Map` | Build an HTTP request definition without sending. Raises on error. |
| `direct` | `(fetchargs) -> Map` | Build and send an HTTP request. Returns a result map (branch on `ok`). |
| `account` | `(entopts) -> SdkEntity` | Create an Account entity instance. |
| `accountUpdaterScheduleWithResult` | `(entopts) -> SdkEntity` | Create an AccountUpdaterScheduleWithResult entity instance. |
| `accountUpdaterSubscriptionWithResult` | `(entopts) -> SdkEntity` | Create an AccountUpdaterSubscriptionWithResult entity instance. |
| `accountUpdaterUpdate` | `(entopts) -> SdkEntity` | Create an AccountUpdaterUpdate entity instance. |
| `apiKey` | `(entopts) -> SdkEntity` | Create an ApiKey entity instance. |
| `apiKeyScope` | `(entopts) -> SdkEntity` | Create an ApiKeyScope entity instance. |
| `applePayMerchantDetail` | `(entopts) -> SdkEntity` | Create an ApplePayMerchantDetail entity instance. |
| `applePaySession` | `(entopts) -> SdkEntity` | Create an ApplePaySession entity instance. |
| `dynamicDescriptor` | `(entopts) -> SdkEntity` | Create a DynamicDescriptor entity instance. |
| `iframe` | `(entopts) -> SdkEntity` | Create an Iframe entity instance. |
| `iframeInstance` | `(entopts) -> SdkEntity` | Create an IframeInstance entity instance. |
| `n3D` | `(entopts) -> SdkEntity` | Create a N3D entity instance. |
| `record_` | `(entopts) -> SdkEntity` | Create a Record entity instance. |
| `subscription` | `(entopts) -> SdkEntity` | Create a Subscription entity instance. |
| `threeDSecureBrowserAuthenticate` | `(entopts) -> SdkEntity` | Create a ThreeDSecureBrowserAuthenticate entity instance. |
| `threeDSecureBrowserInit` | `(entopts) -> SdkEntity` | Create a ThreeDSecureBrowserInit entity instance. |
| `transactionDetail` | `(entopts) -> SdkEntity` | Create a TransactionDetail entity instance. |
| `transactionMeta` | `(entopts) -> SdkEntity` | Create a TransactionMeta entity instance. |
| `webhook` | `(entopts) -> SdkEntity` | Create a Webhook entity instance. |

### Entity interface

Each entity has only the operations its model declares; see its section below.

| Method | Signature | Description |
| --- | --- | --- |
| `load` | `(reqmatch, ctrl) -> Object` | Load a single entity by match criteria, and return it. Raises on error. |
| `list` | `(reqmatch, ctrl) -> Object` | List entities matching the criteria, one per record. Raises on error. |
| `create` | `(reqdata, ctrl) -> Object` | Create a new entity, and return it. Raises on error. |
| `update` | `(reqdata, ctrl) -> Object` | Update an existing entity, and return it. Raises on error. |
| `remove` | `(reqmatch, ctrl) -> Object` | Remove an entity, and return it marked as deleted. Raises on error. |
| `data` | `(newdata...) -> Object` | Get or set entity data. |
| `match` | `(newmatch...) -> Object` | Get or set entity match criteria. |
| `make` | `() -> Entity` | Create a new instance with the same options. |
| `getName` | `() -> String` | Return the entity name. |

### Result shape

Entity operations return the entity, and `list` a list of entities, one per
record, as `Object`; an entity is an `SdkEntity`, whose `data()` reads its
record. They raise on error, so wrap calls in `try`/`catch` to handle
failures.

The `direct()` escape hatch never raises — it returns a result
`Map<String, Object>` you branch on via `result.get("ok")`:

| Key | Type | Description |
| --- | --- | --- |
| `ok` | `Boolean` | `true` if the HTTP status is 2xx. |
| `status` | `int` | HTTP status code. |
| `headers` | `Map` | Response headers. |
| `data` | `Object` | Parsed JSON response body. |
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

Create an instance: `SdkEntity account = client.account(null);`

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `id` | `String` |  |


### AccountUpdaterScheduleWithResult

Create an instance: `SdkEntity accountUpdaterScheduleWithResult = client.accountUpdaterScheduleWithResult(null);`

#### Operations

| Method | Description |
| --- | --- |
| `list(null, null)` | List entities, optionally matching the given criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `createdAt` | `String` | When this record was created |
| `enabled` | `Boolean` | Whether this record is enabled or not |
| `expiry` | `String` | The card expiration of the record |
| `id` | `String` | The ID of this record |
| `mostRecentUpdate` | `Map<String, Object>` |  |
| `token` | `String` | The token that can be used to fetch the real PAN to be updated |
| `type` | `String` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `updatedAt` | `String` | When this record was updated |

#### Example: List

```java
Object accountUpdaterScheduleWithResultList = client.accountUpdaterScheduleWithResult(null).list(Map.of("account_id", "example", "schedule_id", "example"), null);
```


### AccountUpdaterSubscriptionWithResult

Create an instance: `SdkEntity accountUpdaterSubscriptionWithResult = client.accountUpdaterSubscriptionWithResult(null);`

#### Operations

| Method | Description |
| --- | --- |
| `create(data, null)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `account_updater_pan_updates` | `List<Object>` | Details about the subscription to create |
| `createdAt` | `String` | When this schedule was created |
| `enabled` | `Boolean` | Whether this schedule is enabled or not |
| `id` | `String` | The ID of the schedule |
| `periodDate` | `String` | The date that should be used to calculate when a schedule should run |
| `periodId` | `String` | How often a specified action should happen. |
| `records` | `List<Object>` |  |
| `responseFormat` | `String` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `String` | The ShieldConex template reference |
| `updatedAt` | `String` | When this record was last updated |

#### Example: Create

```java
Object accountUpdaterSubscriptionWithResult = client.accountUpdaterSubscriptionWithResult(null).create(Map.of(
    "account_id", "example_account_id",  // String
    "subscription_id", "example_subscription_id"  // String
), null);
```


### AccountUpdaterUpdate

Create an instance: `SdkEntity accountUpdaterUpdate = client.accountUpdaterUpdate(null);`

#### Operations

| Method | Description |
| --- | --- |
| `list(null, null)` | List entities, optionally matching the given criteria. |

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
| `recurringSchedules` | `List<Object>` | The list of PayConex recurring schedules associated with this update |
| `status` | `String` | The status that was returned for a specific update request from the AccountUpdater Service. |
| `updateId` | `String` | The ID linking updates together |
| `updatedAt` | `String` | The time that the record was updated at |

#### Example: List

```java
Object accountUpdaterUpdateList = client.accountUpdaterUpdate(null).list(Map.of("account_id", "example", "update_id", "example"), null);
```


### ApiKey

Create an instance: `SdkEntity apiKey = client.apiKey(null);`

#### Operations

| Method | Description |
| --- | --- |
| `list(null, null)` | List entities, optionally matching the given criteria. |
| `load(match, null)` | Load a single entity by match criteria. |
| `create(data, null)` | Create a new entity with the given data. |
| `update(data, null)` | Update an existing entity. |
| `remove(match, null)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `accounts` | `List<Object>` |  |
| `enabled` | `Boolean` | Indicates if the key is enabled. |
| `expiresAt` | `String` | Timestamp at which point this API Key will expire. |
| `expiresIn` | `String` | How long this key should live for. |
| `id` | `String` | The ID of this APIKey |
| `label` | `String` | A word or short phrase that describes an API Key. |
| `methods` | `List<Object>` |  |
| `scopes` | `List<Object>` |  |
| `secret` | `String` | Secret Key. |

#### Example: Load

```java
Object apiKey = client.apiKey(null).load(Map.of("id", "api_key_id", "account_id", "account_id"), null);
```

#### Example: List

```java
Object apiKeyList = client.apiKey(null).list(Map.of("account_id", "example"), null);
```

#### Example: Create

```java
Object apiKey = client.apiKey(null).create(Map.of(
    "account_id", "example_account_id",  // String
    "label", "example_label",  // String
    "scopes", List.of()  // List<Object>
), null);
```


### ApiKeyScope

Create an instance: `SdkEntity apiKeyScope = client.apiKeyScope(null);`

#### Operations

| Method | Description |
| --- | --- |
| `list(null, null)` | List entities, optionally matching the given criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `category` | `String` | Scoped category |
| `description` | `String` | A short description for the scope |
| `enabled` | `Boolean` | Indicates if the scope is enabled. |
| `level` | `Long` | The scopes level. |
| `scope` | `String` | \| **Scope** \| **Description** \| \|---------------------------------------\|------------------------------------\| \| `pcx:account_updater:results:read` \|View Account Updater results \| \| `pcx:account_updater:schedules:create` \|Create an… |

#### Example: List

```java
Object apiKeyScopeList = client.apiKeyScope(null).list(null, null);
```


### ApplePayMerchantDetail

Create an instance: `SdkEntity applePayMerchantDetail = client.applePayMerchantDetail(null);`

#### Operations

| Method | Description |
| --- | --- |
| `load(match, null)` | Load a single entity by match criteria. |
| `create(data, null)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `domains` | `List<Object>` | The list of domains registered with ApplePay |
| `merchantUrl` | `String` | The Merchant URL |
| `partnerMerchantName` | `String` | The display name of the merchant |
| `payconexAccountId` | `String` | The Account ID of the account that made the request |

#### Example: Load

```java
Object applePayMerchantDetail = client.applePayMerchantDetail(null).load(Map.of("account_id", 1L), null);
```

#### Example: Create

```java
Object applePayMerchantDetail = client.applePayMerchantDetail(null).create(Map.of(
    "account_id", 1L,  // Long
    "domains", List.of()  // List<Object>
), null);
```


### ApplePaySession

Create an instance: `SdkEntity applePaySession = client.applePaySession(null);`

#### Operations

| Method | Description |
| --- | --- |
| `create(data, null)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `displayName` | `String` | The name that will be printed on the button |
| `display_name` | `String` | The name to be displayed on the payment sheet |
| `domainName` | `String` | The domain that requested the payment session |
| `epochTimestamp` | `Long` | The timestamp for when the session was requested |
| `expiresAt` | `Long` | When the session expires |
| `merchantIdentifier` | `String` | The Base64 representation of the merhchant identifier |
| `merchantSessionIdentifier` | `String` | The identifier for the current session |
| `nonce` | `Long` | A unique nonce |
| `operationalAnalyticsIdentifier` | `String` | Identifier for Apple Analytics |
| `referrer` | `String` | The domain that the button will be loaded on |
| `retries` | `Long` | The number of retries |
| `signature` | `String` | The signature returned by Apple |

#### Example: Create

```java
Object applePaySession = client.applePaySession(null).create(Map.of(
    "account_id", 1L,  // Long
    "referrer", "example_referrer"  // String
), null);
```


### DynamicDescriptor

Create an instance: `SdkEntity dynamicDescriptor = client.dynamicDescriptor(null);`

#### Operations

| Method | Description |
| --- | --- |
| `list(null, null)` | List entities, optionally matching the given criteria. |
| `load(match, null)` | Load a single entity by match criteria. |
| `create(data, null)` | Create a new entity with the given data. |
| `update(data, null)` | Update an existing entity. |
| `remove(match, null)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `city` | `String` | City for the dynamic descriptor |
| `descriptor` | `String` | Descriptor content |
| `id` | `String` | The Alphanumeric ID of the dynamic descriptor |
| `name` | `String` | Name of the dynamic descriptor |
| `state` | `String` |  |

#### Example: Load

```java
Object dynamicDescriptor = client.dynamicDescriptor(null).load(Map.of("id", "dynamic_descriptor_id", "account_id", "account_id"), null);
```

#### Example: List

```java
Object dynamicDescriptorList = client.dynamicDescriptor(null).list(Map.of("account_id", "example"), null);
```

#### Example: Create

```java
Object dynamicDescriptor = client.dynamicDescriptor(null).create(Map.of(
    "account_id", "example_account_id",  // String
    "city", "example_city",  // String
    "descriptor", "example_descriptor",  // String
    "name", "example_name",  // String
    "state", "example_state"  // String
), null);
```


### Iframe

Create an instance: `SdkEntity iframe = client.iframe(null);`

#### Operations

| Method | Description |
| --- | --- |
| `list(null, null)` | List entities, optionally matching the given criteria. |
| `load(match, null)` | Load a single entity by match criteria. |
| `create(data, null)` | Create a new entity with the given data. |
| `update(data, null)` | Update an existing entity. |
| `remove(match, null)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `achSettings` | `Map<String, Object>` |  |
| `allowedParentDomains` | `List<Object>` | Only load the iframe if the parent page's domain matches one of the values. |
| `allowedPaymentMethods` | `List<Object>` |  |
| `cardSettings` | `Map<String, Object>` |  |
| `clickToPaySettings` | `Map<String, Object>` | Settings for Click to Pay |
| `currency` | `String` |  |
| `id` | `String` |  |
| `label` | `String` | A word or short phrase that describes the iframe instance. |
| `language` | `String` | The language to render the payment form in |
| `timeout` | `Double` | timeout in seconds |

#### Example: Load

```java
Object iframe = client.iframe(null).load(Map.of("account_id", "account_id", "iframe_id", "iframe_id"), null);
```

#### Example: List

```java
Object iframeList = client.iframe(null).list(Map.of("account_id", "example"), null);
```

#### Example: Create

```java
Object iframe = client.iframe(null).create(Map.of(
    "account_id", "example_account_id",  // String
    "allowedParentDomains", List.of(),  // List<Object>
    "allowedPaymentMethods", List.of(),  // List<Object>
    "label", "example_label"  // String
), null);
```


### IframeInstance

Create an instance: `SdkEntity iframeInstance = client.iframeInstance(null);`

#### Operations

| Method | Description |
| --- | --- |
| `load(match, null)` | Load a single entity by match criteria. |
| `create(data, null)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `amount` | `String` | The amount that the payment iFrame is for |
| `currency` | `String` |  |
| `customer` | `Map<String, Object>` |  |
| `id` | `String` |  |
| `initializeTransaction` | `Boolean` | Make a tranaction init in the background |
| `label` | `String` | A word or short phrase that describes the iframe instance. |
| `language` | `String` |  |
| `reference` | `String` | Merchant reference. |
| `timeout` | `Double` | timeout in seconds |
| `tokens` | `List<Object>` |  |

#### Example: Load

```java
Object iframeInstance = client.iframeInstance(null).load(Map.of("id", "iframe_instance_id", "account_id", "account_id", "payment_iframe_id", "payment_iframe_id"), null);
```

#### Example: Create

```java
Object iframeInstance = client.iframeInstance(null).create(Map.of(
    "account_id", "example_account_id",  // String
    "payment_iframe_id", "example_payment_iframe_id",  // String
    "label", "example_label"  // String
), null);
```


### N3D

Create an instance: `SdkEntity n3D = client.n3D(null);`


### Record

Create an instance: `SdkEntity record_ = client.record_(null);`

#### Operations

| Method | Description |
| --- | --- |
| `remove(match, null)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `id` | `String` |  |


### Subscription

Create an instance: `SdkEntity subscription = client.subscription(null);`

#### Operations

| Method | Description |
| --- | --- |
| `load(match, null)` | Load a single entity by match criteria. |
| `update(data, null)` | Update an existing entity. |
| `remove(match, null)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `createdAt` | `String` | When this schedule was created |
| `enabled` | `Boolean` | Whether this schedule is enabled or not |
| `id` | `String` | The ID of the schedule |
| `periodDate` | `String` | The date that should be used to calculate when a schedule should run |
| `periodId` | `String` | How often a specified action should happen. |
| `records` | `List<Object>` |  |
| `responseFormat` | `String` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `String` | The ShieldConex template reference |
| `updatedAt` | `String` | When this record was last updated |

#### Example: Load

```java
Object subscription = client.subscription(null).load(Map.of("id", "subscription_id", "account_id", "account_id"), null);
```


### ThreeDSecureBrowserAuthenticate

Create an instance: `SdkEntity threeDSecureBrowserAuthenticate = client.threeDSecureBrowserAuthenticate(null);`

#### Operations

| Method | Description |
| --- | --- |
| `create(data, null)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `browser` | `Map<String, Object>` |  |
| `card` | `Map<String, Object>` |  |
| `challenge` | `Map<String, Object>` |  |
| `customer` | `Object` |  |
| `purchase` | `Map<String, Object>` |  |
| `serverTransactionID` | `String` | server transaction id |
| `shipping` | `Map<String, Object>` |  |
| `status` | `String` | 3DS Internal status |
| `threeDSecureChallengeIndicator` | `String` |  |
| `threeDSecureId` | `String` | 3DSecure transaction id |
| `trace` | `Map<String, Object>` |  |

#### Example: Create

```java
Object threeDSecureBrowserAuthenticate = client.threeDSecureBrowserAuthenticate(null).create(Map.of(
    "account_id", "example_account_id",  // String
    "resource_id", "example_resource_id"  // String
), null);
```


### ThreeDSecureBrowserInit

Create an instance: `SdkEntity threeDSecureBrowserInit = client.threeDSecureBrowserInit(null);`

#### Operations

| Method | Description |
| --- | --- |
| `create(data, null)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `acsResultUrl` | `Object` | acs result checker url |
| `acsUrl` | `Object` | acs url |
| `cvv` | `String` |  |
| `expiry` | `String` | The expiration date of the card |
| `pan` | `String` |  |
| `paymentDetailsReference` | `String` | This is a reference to your payment details, separate to your Bluefin Payment token reference |
| `serverTransactionID` | `String` | server transaction id |
| `status` | `String` | 3DS Internal status |
| `threeDSecureData` | `String` | Acs method base 64 encoded url and token |
| `threeDSecureId` | `String` | 3DSecure transaction id |

#### Example: Create

```java
Object threeDSecureBrowserInit = client.threeDSecureBrowserInit(null).create(Map.of(
    "account_id", "example_account_id",  // String
    "expiry", "example_expiry",  // String
    "pan", "example_pan"  // String
), null);
```


### TransactionDetail

Create an instance: `SdkEntity transactionDetail = client.transactionDetail(null);`

#### Operations

| Method | Description |
| --- | --- |
| `load(match, null)` | Load a single entity by match criteria. |
| `update(data, null)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `amounts` | `Map<String, Object>` |  |
| `auth` | `Map<String, Object>` |  |
| `card` | `Map<String, Object>` | Details about the card used for the transaction |
| `customer` | `Map<String, Object>` |  |
| `description` | `String` |  |
| `id` | `String` | Transaction id. |
| `items` | `List<Object>` |  |
| `level2` | `Map<String, Object>` |  |
| `level3` | `Map<String, Object>` |  |
| `overrides` | `Map<String, Object>` |  |
| `shippingAddress` | `Map<String, Object>` |  |
| `status` | `String` | The status of the transaction \| Status \| Description \| \| ------------- \| --------------------------------------------- \| \| `APPROVED` \| The transaction was approved \| \| `DECLINED` \| The transaction was declined \| \| `FAILED` \| ??? |
| `timestamp` | `String` |  |
| `trace` | `Map<String, Object>` |  |

#### Example: Load

```java
Object transactionDetail = client.transactionDetail(null).load(Map.of("account_id", "account_id", "transaction_id", "transaction_id"), null);
```


### TransactionMeta

Create an instance: `SdkEntity transactionMeta = client.transactionMeta(null);`

#### Operations

| Method | Description |
| --- | --- |
| `create(data, null)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `customer` | `Map<String, Object>` |  |
| `description` | `String` |  |
| `items` | `List<Object>` |  |
| `level2` | `Map<String, Object>` |  |
| `level3` | `Map<String, Object>` |  |
| `shippingAddress` | `Map<String, Object>` |  |
| `trace` | `Map<String, Object>` |  |

#### Example: Create

```java
Object transactionMeta = client.transactionMeta(null).create(Map.of(
    "account_id", "example_account_id"  // String
), null);
```


### Webhook

Create an instance: `SdkEntity webhook = client.webhook(null);`

#### Operations

| Method | Description |
| --- | --- |
| `list(null, null)` | List entities, optionally matching the given criteria. |
| `load(match, null)` | Load a single entity by match criteria. |
| `create(data, null)` | Create a new entity with the given data. |
| `update(data, null)` | Update an existing entity. |
| `remove(match, null)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `event` | `String` |  |
| `id` | `String` |  |
| `url` | `String` | Where we should sent a notification about updates |

#### Example: Load

```java
Object webhook = client.webhook(null).load(Map.of("id", "webhook_id", "account_id", "account_id"), null);
```

#### Example: List

```java
Object webhookList = client.webhook(null).list(Map.of("account_id", "example"), null);
```

#### Example: Create

```java
Object webhook = client.webhook(null).create(Map.of(
    "account_id", "example_account_id",  // String
    "event", "example_event",  // String
    "url", "example_url"  // String
), null);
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

Features are the extension mechanism. A feature is a Java class extending `BaseFeature`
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

### Data as maps

The Java SDK uses a loose object model — `Map<String, Object>` throughout —
rather than a bespoke typed class per endpoint. This mirrors the dynamic
nature of the API and keeps the SDK flexible: no regeneration is needed when
the API schema changes.

Use `Helpers.toMapAny(value)` to safely coerce a value to a
`Map<String, Object>`. A `BluefinPayconexTypes.java` module of reference
`record` types is also generated for editor documentation.

### Project structure

```
java/
├── pom.xml                     -- Maven project (compiles core/, utility/, feature/, entity/)
├── core/                       -- Main SDK client, config, entity base, error type
├── entity/                     -- Entity implementations
├── feature/                    -- Feature implementations
├── utility/                    -- Utility functions and the vendored struct library
└── test/                       -- JUnit test suites
```

The main client class (`BluefinPayconexSDK`, package `voxgig.bluefinpayconexsdk.core`)
exposes the entity accessors. Reference entity or utility types directly only
when needed.

### Entity state

Entity instances are stateful. After a successful `load`, the entity
stores the returned data and match criteria internally.

```java
SdkEntity iframeInstance = client.iframeInstance(null);
iframeInstance.load(Map.of("account_id", "example", "id", "example_id", "payment_iframe_id", "example"), null);

// iframeInstance.data() now returns the iframeInstance data from the last load
// iframeInstance.match() returns the last match criteria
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
