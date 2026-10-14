# BluefinPayconex Dart SDK



The Dart SDK for the BluefinPayconex API — an entity-oriented client following idiomatic Dart conventions.

The SDK exposes the API as capitalised, semantic **Entities** — for example `client.AccountUpdater()` — each
carrying a small, uniform set of operations (`list`, `load`, `create`, `update`, `remove`) instead of raw URL
paths and query strings. You work with named resources and verbs, which
keeps the cognitive load low.

> Other languages, the CLI, and MCP server live alongside this one — see
> the [top-level README](../README.md).


## Install
This package is not yet published to pub.dev. Add it as a git
dependency (pinned to a release tag `dart/vX.Y.Z`, see
[Releases](https://github.com/voxgig-sdk/bluefin-payconex-sdk/releases)) in your `pubspec.yaml`:

```yaml
dependencies:
  bluefin_payconex_sdk:
    git:
      url: https://github.com/voxgig-sdk/bluefin-payconex-sdk
      path: dart
      ref: dart/v0.1.1
```

Or depend on a local source checkout:

```yaml
dependencies:
  bluefin_payconex_sdk:
    path: ../dart
```


## Tutorial: your first API call

This tutorial walks through creating a client, listing entities, and
loading a specific record.

### 1. Create a client

```dart
import 'dart:io';
import 'package:bluefin_payconex_sdk/BluefinPayconexSDK.dart';

final client = BluefinPayconexSDK({
  'apikey': Platform.environment['BLUEFIN_PAYCONEX_APIKEY'],
});
```

### 3. Load an iframeinstance

IFrameInstance is nested under account, so provide the `account_id`.
`load()` returns the entity and throws on error; `.data()` reads its record.

```dart
try {
  final iframeinstance = await client.IFrameInstance().load({'account_id': 'example_account_id', 'payment_iframe_id': 'example_payment_iframe_id', 'id': 'example_id'});
  print(iframeinstance.data());
} catch (err) {
  print('load failed: $err');
}
```

### 4. Create, update, and remove

```dart
// Remove — returns the entity, marked as deleted
await client.AccountUpdater().remove({'account_id': 'example_account_id', 'subscription_id': 'example_subscription_id'});
```


## Error handling

Entity operations reject on failure, so wrap them in `try` / `catch`:

```ts
try {
  const threedsecurestatus = await client.ThreeDSecureStatus().load({ account_id: "example", resource_id: "example" })
  console.log(threedsecurestatus.data())
} catch (err) {
  console.error('load failed:', err)
}
```

The low-level `direct()` method does **not** throw — it returns the
result envelope. Branch on `ok`; on failure `status` holds the HTTP status
(for error responses) and `err` holds the error:

```ts
const result = await client.direct({
  path: '/api/resource/{id}',
  method: 'GET',
  params: { id: 'example_id' },
})

if (!result.ok) {
  console.error('request failed:', result.status, result.err)
}
```


## How-to guides

### Make a direct HTTP request

For endpoints not covered by entity methods:

```dart
final result = await client.direct({
  'path': '/api/resource/{id}',
  'method': 'GET',
  'params': {'id': 'example'},
});

if (true == result['ok']) {
  print(result['status']);  // 200
  print(result['data']);    // response body
} else {
  // A non-2xx response carries status + data (the error body); a
  // transport-level failure carries err instead. direct() never throws —
  // branch on result['ok'].
  print(result['status']);
  print(result['err']);
}
```

### Prepare a request without sending it

```dart
// prepare() returns the fetch definition (or an error value on failure).
final fetchdef = await client.prepare({
  'path': '/api/resource/{id}',
  'method': 'DELETE',
  'params': {'id': 'example'},
});

print(fetchdef['url']);
print(fetchdef['method']);
print(fetchdef['headers']);
```

### Use test mode

Create a mock client for unit testing — no server required:

```dart
final client = BluefinPayconexSDK.test();

// Entity ops return the entity and throw on error;
// data() reads its mock record.
final threedsecurestatus = await client.ThreeDSecureStatus().load();
print(threedsecurestatus.data());
```

### Use a custom fetch function

Replace the HTTP transport with your own function:

```dart
Future<dynamic> mockFetch(dynamic url, dynamic init) async {
  return {
    'status': 200,
    'statusText': 'OK',
    'headers': <String, dynamic>{},
    'json': () => {'id': 'mock01'},
  };
}

final client = BluefinPayconexSDK({
  'base': 'http://localhost:8080',
  'system': {
    'fetch': mockFetch,
  },
});
```

### Run live tests

Set the live-mode environment variables:

```bash
export BLUEFIN_PAYCONEX_TEST_LIVE=TRUE
export BLUEFIN_PAYCONEX_APIKEY=<your-key>
```

Then run:

```bash
cd dart && dart run test/main.dart
```


## Reference

### BluefinPayconexSDK

```dart
import 'package:bluefin_payconex_sdk/BluefinPayconexSDK.dart';

final client = BluefinPayconexSDK(options);
```

Creates a new SDK client.

| Option | Type | Description |
| --- | --- | --- |
| `apikey` | `String` | API key for authentication. |
| `base` | `String` | Base URL of the API server. |
| `prefix` | `String` | URL path prefix prepended to all requests. |
| `suffix` | `String` | URL path suffix appended to all requests. |
| `feature` | `Map` | Feature activation flags. |
| `extend` | `List` | Additional Feature instances to load. |
| `system` | `Map` | System overrides (e.g. custom `fetch` function). |

### test

```dart
final client = BluefinPayconexSDK.test(testopts, sdkopts);
```

Creates a test-mode client with mock transport. Both arguments may be `null`.

### BluefinPayconexSDK methods

| Method | Signature | Description |
| --- | --- | --- |
| `options` | `() -> Map` | Deep copy of current SDK options. |
| `utility` | `() -> Utility` | The SDK utility object. |
| `prepare` | `([fetchargs]) -> Future` | Build an HTTP request definition without sending. Returns an error value on failure. |
| `direct` | `([fetchargs]) -> Future<Map>` | Build and send an HTTP request. Returns a result map (branch on `ok`); never throws. |
| `AccountUpdater` | `([entopts]) -> AccountUpdaterEntity` | Create an AccountUpdater entity instance. |
| `AccountUpdaterSchedule` | `([entopts]) -> AccountUpdaterScheduleEntity` | Create an AccountUpdaterSchedule entity instance. |
| `AccountUpdaterScheduleWithResult` | `([entopts]) -> AccountUpdaterScheduleWithResultEntity` | Create an AccountUpdaterScheduleWithResult entity instance. |
| `AccountUpdaterSubscriptionWithResult` | `([entopts]) -> AccountUpdaterSubscriptionWithResultEntity` | Create an AccountUpdaterSubscriptionWithResult entity instance. |
| `AccountUpdaterUpdate` | `([entopts]) -> AccountUpdaterUpdateEntity` | Create an AccountUpdaterUpdate entity instance. |
| `ApiKey` | `([entopts]) -> ApiKeyEntity` | Create an ApiKey entity instance. |
| `ApplePayMerchantDetail` | `([entopts]) -> ApplePayMerchantDetailEntity` | Create an ApplePayMerchantDetail entity instance. |
| `ApplePaySession` | `([entopts]) -> ApplePaySessionEntity` | Create an ApplePaySession entity instance. |
| `DynamicDescriptor` | `([entopts]) -> DynamicDescriptorEntity` | Create a DynamicDescriptor entity instance. |
| `IFrameCreateInstance` | `([entopts]) -> IFrameCreateInstanceEntity` | Create an IFrameCreateInstance entity instance. |
| `IFrameInstance` | `([entopts]) -> IFrameInstanceEntity` | Create an IFrameInstance entity instance. |
| `Iframe` | `([entopts]) -> IframeEntity` | Create an Iframe entity instance. |
| `Init` | `([entopts]) -> InitEntity` | Create an Init entity instance. |
| `ListApiKeyScopesEntry` | `([entopts]) -> ListApiKeyScopesEntryEntity` | Create a ListApiKeyScopesEntry entity instance. |
| `PaymentIframe` | `([entopts]) -> PaymentIframeEntity` | Create a PaymentIframe entity instance. |
| `ThreeDSecureAuth` | `([entopts]) -> ThreeDSecureAuthEntity` | Create a ThreeDSecureAuth entity instance. |
| `ThreeDSecureBrowserInit` | `([entopts]) -> ThreeDSecureBrowserInitEntity` | Create a ThreeDSecureBrowserInit entity instance. |
| `ThreeDSecureStatus` | `([entopts]) -> ThreeDSecureStatusEntity` | Create a ThreeDSecureStatus entity instance. |
| `TransactionDetail` | `([entopts]) -> TransactionDetailEntity` | Create a TransactionDetail entity instance. |
| `Webhook` | `([entopts]) -> WebhookEntity` | Create a Webhook entity instance. |

### Entity interface

All entities share the same interface.

| Method | Signature | Description |
| --- | --- | --- |
| `load` | `(reqmatch, [ctrl]) -> Future<dynamic>` | Load a single entity by match criteria. Returns the entity. Throws on error. |
| `list` | `(reqmatch, [ctrl]) -> Future<List>` | List entities matching the criteria. Returns one entity per record. Throws on error. |
| `create` | `(reqdata, [ctrl]) -> Future<dynamic>` | Create a new entity. Returns the entity. Throws on error. |
| `update` | `(reqdata, [ctrl]) -> Future<dynamic>` | Update an existing entity. Returns the entity. Throws on error. |
| `remove` | `(reqmatch, [ctrl]) -> Future<dynamic>` | Remove an entity. Returns the entity, marked as deleted. Throws on error. |
| `data` | `([d]) -> Map` | Get (or, with an argument, set) entity data. |
| `match` | `([m]) -> Map` | Get (or, with an argument, set) entity match criteria. |
| `make` | `() -> Entity` | Create a new instance with the same options. |
| `entopts` | `() -> Map` | Return the entity options. |
| `Name` | `String` | The entity name (a public field). |

### Result shape

Entity operations return the entity, not the raw record — `list` a `List`
of entities, one per record — and throw on error. An entity's `data()` reads
its record. `remove` returns the entity marked as deleted (`deleted()`); it
keeps the data it held. Wrap calls in `try`/`catch` to handle failures.

The `direct()` escape hatch never throws — it returns a result `Map` you
branch on via `result['ok']`:

| Key | Type | Description |
| --- | --- | --- |
| `ok` | `bool` | `true` if the HTTP status is 2xx. |
| `status` | `int` | HTTP status code. |
| `headers` | `Map` | Response headers. |
| `data` | `dynamic` | Parsed JSON response body. |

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
| `account_updater_pan_updates` | Details about the subscription to create |
| `account_updater_shieldconex_updates` | Details about the records to add to the existing subscription |
| `account_updater_token_updates` | Details about the subscription to create |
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
| `challenge` |  |
| `customer` |  |
| `purchase` |  |
| `serverTransactionID` | server transaction id |
| `shipping` |  |
| `status` | 3DS Internal status |
| `threeDSecureChallengeIndicator` |  |
| `threeDSecureId` | 3DSecure transaction id |
| `trace` |  |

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

Create an instance: `final account_updater = client.AccountUpdater();`

#### Operations

| Method | Description |
| --- | --- |
| `remove(match)` | Remove the matching entity. Returns the entity, marked as deleted. |


### AccountUpdaterSchedule

Create an instance: `final account_updater_schedule = client.AccountUpdaterSchedule();`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. Returns the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `enabled` | `bool` | Whether the schedule is enabled or disabled |
| `periodDate` | `String` | The date that should be used for calculating when a token should be sent to card_sync |
| `periodId` | `String` | How often a specified action should happen. |
| `responseFormat` | `String` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `tokens` | `List<dynamic>` |  |

#### Example: Create

```dart
final account_updater_schedule = await client.AccountUpdaterSchedule().create({
  'account_id': 'example_account_id',  // String
  'periodId': 'example_periodId',  // String
  'tokens': <dynamic>[],  // List<dynamic>
});
```


### AccountUpdaterScheduleWithResult

Create an instance: `final account_updater_schedule_with_result = client.AccountUpdaterScheduleWithResult();`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. Returns the entity. |
| `list()` | List entities, optionally matching the given criteria. Returns one entity per record. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `cards` | `List<dynamic>` |  |
| `createdAt` | `String` | When this record was created |
| `enabled` | `bool` | Whether the schedule is enabled or disabled |
| `expiry` | `String` | The card expiration of the record |
| `id` | `String` | The ID of this record |
| `mostRecentUpdate` | `Map<String, dynamic>` |  |
| `periodDate` | `String` | The date that should be used for calculating when a token should be sent to card_sync |
| `periodId` | `String` | How often a specified action should happen. |
| `responseFormat` | `String` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `token` | `String` | The token that can be used to fetch the real PAN to be updated |
| `tokens` | `List<dynamic>` |  |
| `type` | `String` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `updatedAt` | `String` | When this record was updated |

#### Example: List

```dart
final account_updater_schedule_with_results = await client.AccountUpdaterScheduleWithResult().list({ account_id: "example", schedule_id: "example" });
```

#### Example: Create

```dart
final account_updater_schedule_with_result = await client.AccountUpdaterScheduleWithResult().create({
  'account_id': 'example_account_id',  // String
  'cards': <dynamic>[],  // List<dynamic>
  'createdAt': 'example_createdAt',  // String
  'id': 'example_id',  // String
  'periodId': 'example_periodId',  // String
  'token': 'example_token',  // String
  'tokens': <dynamic>[],  // List<dynamic>
  'type': 'example_type',  // String
  'updatedAt': 'example_updatedAt',  // String
});
```


### AccountUpdaterSubscriptionWithResult

Create an instance: `final account_updater_subscription_with_result = client.AccountUpdaterSubscriptionWithResult();`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. Returns the entity. |
| `load(match)` | Load a single entity by match criteria. Returns the entity. |
| `update(data)` | Update an existing entity. Returns the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `account_updater_pan_updates` | `List<dynamic>` | Details about the subscription to create |
| `account_updater_shieldconex_updates` | `List<dynamic>` | Details about the records to add to the existing subscription |
| `account_updater_token_updates` | `List<dynamic>` | Details about the subscription to create |
| `createdAt` | `String` | When this schedule was created |
| `enabled` | `bool` | Whether this schedule is enabled or not |
| `id` | `String` | The ID of the schedule |
| `periodDate` | `String` | The date that should be used to calculate when a schedule should run |
| `periodId` | `String` | How often a specified action should happen. |
| `records` | `List<dynamic>` |  |
| `responseFormat` | `String` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `String` | The ShieldConex template reference |
| `updatedAt` | `String` | When this record was last updated |

#### Example: Load

```dart
final account_updater_subscription_with_result = await client.AccountUpdaterSubscriptionWithResult().load({'account_id': 'account_id', 'subscription_id': 'subscription_id'});
```

#### Example: Create

```dart
final account_updater_subscription_with_result = await client.AccountUpdaterSubscriptionWithResult().create({
  'account_id': 'example_account_id',  // String
  'subscription_id': 'example_subscription_id',  // String
});
```


### AccountUpdaterUpdate

Create an instance: `final account_updater_update = client.AccountUpdaterUpdate();`

#### Operations

| Method | Description |
| --- | --- |
| `load(match)` | Load a single entity by match criteria. Returns the entity. |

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
| `recurringSchedules` | `List<dynamic>` | The list of PayConex recurring schedules associated with this update |
| `status` | `String` | The status that was returned for a specific update request from the AccountUpdater Service. |
| `updateId` | `String` | The ID linking updates together |
| `updatedAt` | `String` | The time that the record was updated at |

#### Example: Load

```dart
final account_updater_update = await client.AccountUpdaterUpdate().load({'id': 'account_updater_update_id', 'account_id': 'account_id'});
```


### ApiKey

Create an instance: `final api_key = client.ApiKey();`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. Returns the entity. |
| `list()` | List entities, optionally matching the given criteria. Returns one entity per record. |
| `load(match)` | Load a single entity by match criteria. Returns the entity. |
| `remove(match)` | Remove the matching entity. Returns the entity, marked as deleted. |
| `update(data)` | Update an existing entity. Returns the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `accounts` | `List<dynamic>` |  |
| `enabled` | `bool` | Indicates if the key is enabled. |
| `expiresAt` | `String` | Timestamp at which point this API Key will expire. |
| `expiresIn` | `String` | How long this key should live for. |
| `id` | `String` | The ID of this APIKey |
| `label` | `String` | A word or short phrase that describes an API Key. |
| `methods` | `List<dynamic>` |  |
| `scopes` | `List<dynamic>` |  |
| `secret` | `String` | Secret Key. |

#### Example: Load

```dart
final api_key = await client.ApiKey().load({'id': 'api_key_id', 'account_id': 'account_id'});
```

#### Example: List

```dart
final api_keys = await client.ApiKey().list({ account_id: "example" });
```

#### Example: Create

```dart
final api_key = await client.ApiKey().create({
  'account_id': 'example_account_id',  // String
});
```


### ApplePayMerchantDetail

Create an instance: `final apple_pay_merchant_detail = client.ApplePayMerchantDetail();`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. Returns the entity. |
| `list()` | List entities, optionally matching the given criteria. Returns one entity per record. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `domains` | `List<dynamic>` | The list of domains registered with ApplePay |
| `merchantUrl` | `String` | The Merchant URL |
| `partnerMerchantName` | `String` | The display name of the merchant |
| `payconexAccountId` | `String` | The Account ID of the account that made the request |

#### Example: List

```dart
final apple_pay_merchant_details = await client.ApplePayMerchantDetail().list({ account_id: 1 });
```

#### Example: Create

```dart
final apple_pay_merchant_detail = await client.ApplePayMerchantDetail().create({
  'account_id': 1,  // int
  'domains': <dynamic>[],  // List<dynamic>
  'merchantUrl': 'example_merchantUrl',  // String
  'payconexAccountId': 'example_payconexAccountId',  // String
});
```


### ApplePaySession

Create an instance: `final apple_pay_session = client.ApplePaySession();`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. Returns the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `displayName` | `String` | The name that will be printed on the button |
| `display_name` | `String` | The name to be displayed on the payment sheet |
| `domainName` | `String` | The domain that requested the payment session |
| `epochTimestamp` | `int` | The timestamp for when the session was requested |
| `expiresAt` | `int` | When the session expires |
| `merchantIdentifier` | `String` | The Base64 representation of the merhchant identifier |
| `merchantSessionIdentifier` | `String` | The identifier for the current session |
| `nonce` | `int` | A unique nonce |
| `operationalAnalyticsIdentifier` | `String` | Identifier for Apple Analytics |
| `referrer` | `String` | The domain that the button will be loaded on |
| `retries` | `int` | The number of retries |
| `signature` | `String` | The signature returned by Apple |

#### Example: Create

```dart
final apple_pay_session = await client.ApplePaySession().create({
  'account_id': 1,  // int
  'referrer': 'example_referrer',  // String
});
```


### DynamicDescriptor

Create an instance: `final dynamic_descriptor = client.DynamicDescriptor();`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. Returns the entity. |
| `list()` | List entities, optionally matching the given criteria. Returns one entity per record. |
| `load(match)` | Load a single entity by match criteria. Returns the entity. |
| `remove(match)` | Remove the matching entity. Returns the entity, marked as deleted. |
| `update(data)` | Update an existing entity. Returns the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `city` | `String` | City for the dynamic descriptor |
| `descriptor` | `String` | Descriptor content |
| `id` | `String` | The Alphanumeric ID of the dynamic descriptor |
| `name` | `String` | Name of the dynamic descriptor |
| `state` | `String` |  |

#### Example: Load

```dart
final dynamic_descriptor = await client.DynamicDescriptor().load({'id': 'dynamic_descriptor_id', 'account_id': 'account_id'});
```

#### Example: List

```dart
final dynamic_descriptors = await client.DynamicDescriptor().list({ account_id: "example" });
```

#### Example: Create

```dart
final dynamic_descriptor = await client.DynamicDescriptor().create({
  'account_id': 'example_account_id',  // String
});
```


### IFrameCreateInstance

Create an instance: `final i_frame_create_instance = client.IFrameCreateInstance();`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. Returns the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `amount` | `String` | The amount that the payment iFrame is for |
| `currency` | `String` |  |
| `customer` | `Map<String, dynamic>` |  |
| `initializeTransaction` | `bool` | Make a tranaction init in the background |
| `label` | `String` | A word or short phrase that describes the iframe instance. |
| `language` | `String` |  |
| `reference` | `String` | Merchant reference. |
| `timeout` | `num` | timeout in seconds |
| `tokens` | `List<dynamic>` |  |

#### Example: Create

```dart
final i_frame_create_instance = await client.IFrameCreateInstance().create({
  'account_id': 'example_account_id',  // String
  'payment_iframe_id': 'example_payment_iframe_id',  // String
  'label': 'example_label',  // String
});
```


### IFrameInstance

Create an instance: `final i_frame_instance = client.IFrameInstance();`

#### Operations

| Method | Description |
| --- | --- |
| `load(match)` | Load a single entity by match criteria. Returns the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `id` | `String` |  |

#### Example: Load

```dart
final i_frame_instance = await client.IFrameInstance().load({'id': 'i_frame_instance_id', 'account_id': 'account_id', 'payment_iframe_id': 'payment_iframe_id'});
```


### Iframe

Create an instance: `final iframe = client.Iframe();`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. Returns the entity. |
| `list()` | List entities, optionally matching the given criteria. Returns one entity per record. |
| `load(match)` | Load a single entity by match criteria. Returns the entity. |
| `update(data)` | Update an existing entity. Returns the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `achSettings` | `Map<String, dynamic>` |  |
| `allowedParentDomains` | `List<dynamic>` | Only load the iframe if the parent page's domain matches one of the values. |
| `allowedPaymentMethods` | `List<dynamic>` |  |
| `cardSettings` | `Map<String, dynamic>` |  |
| `clickToPaySettings` | `Map<String, dynamic>` | Settings for Click to Pay |
| `currency` | `String` |  |
| `id` | `String` |  |
| `label` | `String` | A word or short phrase that describes the iframe instance. |
| `language` | `String` | The language to render the payment form in |
| `timeout` | `num` | timeout in seconds |

#### Example: Load

```dart
final iframe = await client.Iframe().load({'account_id': 'account_id', 'iframe_id': 'iframe_id'});
```

#### Example: List

```dart
final iframes = await client.Iframe().list({ account_id: "example" });
```

#### Example: Create

```dart
final iframe = await client.Iframe().create({
  'account_id': 'example_account_id',  // String
  'allowedParentDomains': <dynamic>[],  // List<dynamic>
  'allowedPaymentMethods': <dynamic>[],  // List<dynamic>
  'label': 'example_label',  // String
});
```


### Init

Create an instance: `final init = client.Init();`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. Returns the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `customer` | `Map<String, dynamic>` |  |
| `description` | `String` |  |
| `items` | `List<dynamic>` |  |
| `level2` | `Map<String, dynamic>` |  |
| `level3` | `Map<String, dynamic>` |  |
| `shippingAddress` | `Map<String, dynamic>` |  |
| `trace` | `Map<String, dynamic>` |  |

#### Example: Create

```dart
final init = await client.Init().create({
  'account_id': 'example_account_id',  // String
  'shippingAddress': <String, dynamic>{},  // Map<String, dynamic>
});
```


### ListApiKeyScopesEntry

Create an instance: `final list_api_key_scopes_entry = client.ListApiKeyScopesEntry();`

#### Operations

| Method | Description |
| --- | --- |
| `list()` | List entities, optionally matching the given criteria. Returns one entity per record. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `category` | `String` | Scoped category |
| `description` | `String` | A short description for the scope |
| `enabled` | `bool` | Indicates if the scope is enabled. |
| `level` | `int` | The scopes level. |
| `scope` | `String` | | **Scope** | **Description** | |---------------------------------------|------------------------------------| | `pcx:account_updater:results:read` |View Account Updater results | | `pcx:account_updater:schedules:create` |Create an Account… |

#### Example: List

```dart
final list_api_key_scopes_entrys = await client.ListApiKeyScopesEntry().list();
```


### PaymentIframe

Create an instance: `final payment_iframe = client.PaymentIframe();`

#### Operations

| Method | Description |
| --- | --- |
| `remove(match)` | Remove the matching entity. Returns the entity, marked as deleted. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `id` | `String` |  |


### ThreeDSecureAuth

Create an instance: `final three_d_secure_auth = client.ThreeDSecureAuth();`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. Returns the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `browser` | `Map<String, dynamic>` |  |
| `card` | `Map<String, dynamic>` |  |
| `challenge` | `Map<String, dynamic>` |  |
| `customer` | `Map<String, dynamic>` |  |
| `purchase` | `Map<String, dynamic>` |  |
| `serverTransactionID` | `String` | server transaction id |
| `shipping` | `Map<String, dynamic>` |  |
| `status` | `String` | 3DS Internal status |
| `threeDSecureChallengeIndicator` | `String` |  |
| `threeDSecureId` | `String` | 3DSecure transaction id |
| `trace` | `Map<String, dynamic>` |  |

#### Example: Create

```dart
final three_d_secure_auth = await client.ThreeDSecureAuth().create({
  'account_id': 'example_account_id',  // String
  'resource_id': 'example_resource_id',  // String
  'browser': <String, dynamic>{},  // Map<String, dynamic>
  'card': <String, dynamic>{},  // Map<String, dynamic>
  'purchase': <String, dynamic>{},  // Map<String, dynamic>
  'shipping': <String, dynamic>{},  // Map<String, dynamic>
});
```


### ThreeDSecureBrowserInit

Create an instance: `final three_d_secure_browser_init = client.ThreeDSecureBrowserInit();`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. Returns the entity. |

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

```dart
final three_d_secure_browser_init = await client.ThreeDSecureBrowserInit().create({
  'account_id': 'example_account_id',  // String
  'expiry': 'example_expiry',  // String
  'pan': 'example_pan',  // String
});
```


### ThreeDSecureStatus

Create an instance: `final three_d_secure_status = client.ThreeDSecureStatus();`

#### Operations

| Method | Description |
| --- | --- |
| `load(match)` | Load a single entity by match criteria. Returns the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `error` | `Map<String, dynamic>` |  |
| `info` | `Map<String, dynamic>` |  |
| `serverTransactionID` | `String` | server transaction id |
| `status` | `String` | 3DS Internal status |
| `threeDSecure` | `Map<String, dynamic>` |  |
| `threeDSecureId` | `String` | 3DSecure transaction id |

#### Example: Load

```dart
final three_d_secure_status = await client.ThreeDSecureStatus().load({'account_id': 'account_id', 'resource_id': 'resource_id'});
```


### TransactionDetail

Create an instance: `final transaction_detail = client.TransactionDetail();`

#### Operations

| Method | Description |
| --- | --- |
| `load(match)` | Load a single entity by match criteria. Returns the entity. |
| `update(data)` | Update an existing entity. Returns the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `amounts` | `Map<String, dynamic>` |  |
| `auth` | `Map<String, dynamic>` |  |
| `card` | `Map<String, dynamic>` | Details about the card used for the transaction |
| `customer` | `Map<String, dynamic>` |  |
| `description` | `String` |  |
| `id` | `String` | Transaction id. |
| `items` | `List<dynamic>` |  |
| `level2` | `Map<String, dynamic>` |  |
| `level3` | `Map<String, dynamic>` |  |
| `overrides` | `Map<String, dynamic>` |  |
| `shippingAddress` | `Map<String, dynamic>` |  |
| `status` | `String` | The status of the transaction | Status | Description | | ------------- | --------------------------------------------- | | `APPROVED` | The transaction was approved | | `DECLINED` | The transaction was declined | | `FAILED` | ??? |
| `timestamp` | `String` |  |
| `trace` | `Map<String, dynamic>` |  |

#### Example: Load

```dart
final transaction_detail = await client.TransactionDetail().load({'account_id': 'account_id', 'transaction_id': 'transaction_id'});
```


### Webhook

Create an instance: `final webhook = client.Webhook();`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. Returns the entity. |
| `list()` | List entities, optionally matching the given criteria. Returns one entity per record. |
| `load(match)` | Load a single entity by match criteria. Returns the entity. |
| `remove(match)` | Remove the matching entity. Returns the entity, marked as deleted. |
| `update(data)` | Update an existing entity. Returns the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `event` | `String` |  |
| `id` | `String` |  |
| `url` | `String` | Where we should sent a notification about updates |

#### Example: Load

```dart
final webhook = await client.Webhook().load({'id': 'webhook_id', 'account_id': 'account_id'});
```

#### Example: List

```dart
final webhooks = await client.Webhook().list({ account_id: "example" });
```

#### Example: Create

```dart
final webhook = await client.Webhook().create({
  'account_id': 'example_account_id',  // String
  'event': 'example_event',  // String
  'url': 'example_url',  // String
});
```

## Features

This SDK ships 12 optional features. Each is **inactive until you
switch it on**, so an SDK you have not configured behaves exactly as if none of
them existed — no retries, no cache, no logging, no measurable overhead.

Activate a feature by name in the client options, alongside the options shown
above:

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

Set `feature.audit.active` to enable it, then override any of the options above.

### clienttrack

Client tracking.

| Option | Default |
|---|---|
| `active` | `false` |
| `clientVersion` | `'0.0.1'` |

Set `feature.clienttrack.active` to enable it, then override any of the options above.

### debug

Debug capture.

| Option | Default |
|---|---|
| `active` | `false` |
| `max` | `100` |
| `redact` | `['authorization', 'cookie', 'set-cookie', 'api-key', 'apikey', 'x-api-key', 'idempotency-key']` |

Set `feature.debug.active` to enable it, then override any of the options above.

### idempotency

Idempotency.

| Option | Default |
|---|---|
| `active` | `false` |
| `header` | `'Idempotency-Key'` |
| `methods` | `['POST', 'PUT', 'PATCH', 'DELETE']` |
| `ops` | `['create', 'update', 'remove']` |

Set `feature.idempotency.active` to enable it, then override any of the options above.

### log

Logging.

| Option | Default |
|---|---|
| `active` | `true` |

Set `feature.log.active` to enable it, then override any of the options above.

### metrics

Metrics.

| Option | Default |
|---|---|
| `active` | `false` |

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
| `pageParam` | `'page'` |
| `startPage` | `1` |

Set `feature.paging.active` to enable it, then override any of the options above.

### ratelimit

Rate limiting.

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

Retry.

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

Telemetry.

| Option | Default |
|---|---|
| `active` | `false` |

Set `feature.telemetry.active` to enable it, then override any of the options above.

### test

Test transport.

| Option | Default |
|---|---|
| `active` | `false` |

Set `feature.test.active` to enable it, then override any of the options above.

### timeout

Timeout.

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

### Maps in, typed models alongside

The Dart SDK passes plain `Map<String, dynamic>` values through the
operation pipeline rather than requiring typed objects at every call. This
mirrors the dynamic nature of the API and keeps calls terse — a create is
just `create({'name': 'example'})`.

For a typed, documented view of each entity and operation, the generated
`BluefinPayconexTypes.dart` provides a class per entity plus per-op request/match
classes (e.g. `BluefinPayconex.fromMap(entity.data())` and `model.toMap()`), so you
can convert to and from those maps wherever you want compile-time structure.

### Package structure

```
dart/
├── lib/
│   ├── BluefinPayconexSDK.dart          -- Main SDK library (exported entry point)
│   ├── BluefinPayconexTypes.dart        -- Typed entity + request/match models
│   ├── BluefinPayconexEntityBase.dart   -- Base class for entities
│   ├── BluefinPayconexError.dart        -- SDK error type
│   ├── Config.dart              -- Configuration
│   ├── entity/                  -- Entity implementations
│   ├── feature/                 -- Built-in features (base, test, log, ...)
│   └── utility/                 -- Utility functions and vendored struct library
└── test/                        -- Test suites (dart run test/main.dart)
```

The main library (`BluefinPayconexSDK.dart`) re-exports the SDK class, the typed
models, and every entity class, so a single
`import 'package:bluefin_payconex_sdk/BluefinPayconexSDK.dart';`
brings in everything you need.

### Entity state

Entity instances are stateful. After a successful `load`, the entity
stores the returned data and match criteria internally. Subsequent
calls on the same instance can rely on this state.

```ts
const threedsecurestatus = client.ThreeDSecureStatus()
await threedsecurestatus.load({ account_id: "example", resource_id: "example" })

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
