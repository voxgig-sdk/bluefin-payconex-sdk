# BluefinPayconex PHP SDK



The PHP SDK for the BluefinPayconex API — an entity-oriented client using PHP conventions.

The SDK exposes the API as capitalised, semantic **Entities** — for example `$client->AccountUpdater()` — with named operations (`list`/`load`/`create`/`update`/`remove`) instead of raw URL paths and query strings. Working with resources and verbs keeps call sites self-describing and reduces cognitive load.

> Other languages, the CLI, and MCP server live alongside this one — see
> the [top-level README](../README.md).


## Install
This package is not yet published to Packagist. Install it from the
GitHub release tag (`php/vX.Y.Z`):

- Releases: [https://github.com/voxgig-sdk/bluefin-payconex-sdk/releases](https://github.com/voxgig-sdk/bluefin-payconex-sdk/releases)


## Tutorial: your first API call

This tutorial walks through creating a client, listing entities, and
loading a specific record.

### 1. Create a client

```php
<?php
require_once 'bluefinpayconex_sdk.php';

$client = new BluefinPayconexSDK([
    "apikey" => getenv("BLUEFIN_PAYCONEX_APIKEY"),
]);
```

### 3. Load an accountupdatersubscriptionwithresult

AccountUpdaterSubscriptionWithResult is nested under account, so provide the `account_id`.

```php
try {
    // load() returns the ENTITY — call data_get() for the AccountUpdaterSubscriptionWithResult record (throws on error).
    $accountupdatersubscriptionwithresult = $client->AccountUpdaterSubscriptionWithResult()->load(["account_id" => "example_account_id", "subscription_id" => "example_subscription_id"]);
    print_r($accountupdatersubscriptionwithresult);
} catch (\Throwable $err) {
    echo "Error: " . $err->getMessage();
}
```

### 4. Create, update, and remove

```php
// Remove
$client->AccountUpdater()->remove(["account_id" => "example_account_id", "subscription_id" => "example_subscription_id"]);
```


## Error handling

Entity operations throw a `\Throwable` on failure, so wrap them in
`try` / `catch`:

```php
try {
    $threedsecurestatus = $client->ThreeDSecureStatus()->load(["3_d_id" => "example", "account_id" => "example"]);
} catch (\Throwable $err) {
    echo "Error: " . $err->getMessage();
}
```

`direct()` does **not** throw — it returns the result array. Branch on
`ok`; on failure `status` holds the HTTP status (for error responses) and
`err` holds a transport error, so read both defensively:

```php
$result = $client->direct([
    "path" => "/api/resource/{id}",
    "method" => "GET",
    "params" => ["id" => "example_id"],
]);

if (! $result["ok"]) {
    $err = $result["err"] ?? null;
    echo "request failed: " . ($err ? $err->getMessage() : "HTTP " . $result["status"]);
}
```


## How-to guides

### Make a direct HTTP request

For endpoints not covered by entity methods:

```php
// direct() is the raw-HTTP escape hatch: it returns a result array
// (it does not throw). Branch on $result["ok"].
$result = $client->direct([
    "path" => "/api/resource/{id}",
    "method" => "GET",
    "params" => ["id" => "example"],
]);

if ($result["ok"]) {
    echo $result["status"];  // 200
    print_r($result["data"]);  // response body
} else {
    // On an HTTP error status there is no err (only a transport failure sets
    // it), so fall back to the status code.
    $err = $result["err"] ?? null;
    echo "Error: " . ($err ? $err->getMessage() : "HTTP " . $result["status"]);
}
```

### Prepare a request without sending it

```php
// prepare() throws on error and returns the fetch definition.
$fetchdef = $client->prepare([
    "path" => "/api/resource/{id}",
    "method" => "DELETE",
    "params" => ["id" => "example"],
]);

echo $fetchdef["url"];
echo $fetchdef["method"];
print_r($fetchdef["headers"]);
```

### Use test mode

Create a mock client for unit testing — no server required:

```php
$client = BluefinPayconexSDK::test();

// Entity ops return the ENTITY (throws on error);
// call data_get() for the mock record.
$threedsecurestatus = $client->ThreeDSecureStatus()->load(["3_d_id" => "example", "account_id" => "example"]);
print_r($threedsecurestatus);
```

### Use a custom fetch function

Replace the HTTP transport with your own function:

```php
$mock_fetch = function ($url, $init) {
    return [
        [
            "status" => 200,
            "statusText" => "OK",
            "headers" => [],
            "json" => function () { return ["id" => "mock01"]; },
        ],
        null,
    ];
};

$client = new BluefinPayconexSDK([
    "base" => "http://localhost:8080",
    "system" => [
        "fetch" => $mock_fetch,
    ],
]);
```

### Run live tests

Create a `.env.local` file at the project root:

```
BLUEFIN_PAYCONEX_TEST_LIVE=TRUE
BLUEFIN_PAYCONEX_APIKEY=<your-key>
```

Then run:

```bash
cd php && ./vendor/bin/phpunit test/
```


## Reference

### BluefinPayconexSDK

```php
require_once 'bluefinpayconex_sdk.php';
$client = new BluefinPayconexSDK($options);
```

Creates a new SDK client.

| Option | Type | Description |
| --- | --- | --- |
| `apikey` | `string` | API key for authentication. |
| `base` | `string` | Base URL of the API server. |
| `prefix` | `string` | URL path prefix prepended to all requests. |
| `suffix` | `string` | URL path suffix appended to all requests. |
| `feature` | `array` | Feature activation flags. |
| `extend` | `array` | Additional Feature instances to load. |
| `system` | `array` | System overrides (e.g. custom `fetch` callable). |

### test

```php
$client = BluefinPayconexSDK::test($testopts, $sdkopts);
```

Creates a test-mode client with mock transport. Both arguments may be `null`.

### BluefinPayconexSDK methods

| Method | Signature | Description |
| --- | --- | --- |
| `options_map` | `(): array` | Deep copy of current SDK options. |
| `get_utility` | `(): Utility` | Copy of the SDK utility object. |
| `prepare` | `(array $fetchargs): array` | Build an HTTP request definition without sending. |
| `direct` | `(array $fetchargs): array` | Build and send an HTTP request. |
| `AccountUpdater` | `($data): AccountUpdaterEntity` | Create an AccountUpdater entity instance. |
| `AccountUpdaterSchedule` | `($data): AccountUpdaterScheduleEntity` | Create an AccountUpdaterSchedule entity instance. |
| `AccountUpdaterScheduleWithResult` | `($data): AccountUpdaterScheduleWithResultEntity` | Create an AccountUpdaterScheduleWithResult entity instance. |
| `AccountUpdaterSubscriptionWithResult` | `($data): AccountUpdaterSubscriptionWithResultEntity` | Create an AccountUpdaterSubscriptionWithResult entity instance. |
| `AccountUpdaterUpdate` | `($data): AccountUpdaterUpdateEntity` | Create an AccountUpdaterUpdate entity instance. |
| `ApiKey` | `($data): ApiKeyEntity` | Create an ApiKey entity instance. |
| `ApplePayMerchantDetail` | `($data): ApplePayMerchantDetailEntity` | Create an ApplePayMerchantDetail entity instance. |
| `ApplePaySession` | `($data): ApplePaySessionEntity` | Create an ApplePaySession entity instance. |
| `DynamicDescriptor` | `($data): DynamicDescriptorEntity` | Create a DynamicDescriptor entity instance. |
| `IFrameCreateInstance` | `($data): IFrameCreateInstanceEntity` | Create an IFrameCreateInstance entity instance. |
| `IFrameInstance` | `($data): IFrameInstanceEntity` | Create an IFrameInstance entity instance. |
| `Iframe` | `($data): IframeEntity` | Create an Iframe entity instance. |
| `Init` | `($data): InitEntity` | Create an Init entity instance. |
| `ListApiKeyScopesEntry` | `($data): ListApiKeyScopesEntryEntity` | Create a ListApiKeyScopesEntry entity instance. |
| `PaymentIframe` | `($data): PaymentIframeEntity` | Create a PaymentIframe entity instance. |
| `ThreeDSecureAuth` | `($data): ThreeDSecureAuthEntity` | Create a ThreeDSecureAuth entity instance. |
| `ThreeDSecureBrowserInit` | `($data): ThreeDSecureBrowserInitEntity` | Create a ThreeDSecureBrowserInit entity instance. |
| `ThreeDSecureStatus` | `($data): ThreeDSecureStatusEntity` | Create a ThreeDSecureStatus entity instance. |
| `TransactionDetail` | `($data): TransactionDetailEntity` | Create a TransactionDetail entity instance. |
| `Webhook` | `($data): WebhookEntity` | Create a Webhook entity instance. |

### Entity interface

All entities share the same interface.

| Method | Signature | Description |
| --- | --- | --- |
| `load` | `($reqmatch, $ctrl): array` | Load a single entity by match criteria. |
| `list` | `(?array $reqmatch = null, $ctrl): array` | List entities matching the criteria (call with no argument to list all). |
| `create` | `($reqdata, $ctrl): array` | Create a new entity. |
| `update` | `($reqdata, $ctrl): array` | Update an existing entity. |
| `remove` | `($reqmatch, $ctrl): array` | Remove an entity. |
| `data_get` | `(): array` | Get entity data. |
| `data_set` | `($data): void` | Set entity data. |
| `match_get` | `(): array` | Get entity match criteria. |
| `match_set` | `($match): void` | Set entity match criteria. |
| `make` | `(): Entity` | Create a new instance with the same options. |
| `get_name` | `(): string` | Return the entity name. |

### Result shape

Entity operations return the ENTITY (call data_get() for the record) (an `array` for single-entity
ops, a `list` for `list`) and throw on error. Wrap calls in
`try`/`catch` to handle failures.

The `direct()` escape hatch never throws — it returns a result `array`
you branch on via `$result["ok"]`:

| Key | Type | Description |
| --- | --- | --- |
| `ok` | `bool` | `true` if the HTTP status is 2xx. |
| `status` | `int` | HTTP status code. |
| `headers` | `array` | Response headers. |
| `data` | `mixed` | Parsed JSON response body. |

On error, `ok` is `false` and `$err` contains the error value.

### Entities

#### AccountUpdater

| Field | Description |
| --- | --- |

Operations: Remove.

API path: `/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/records/{recordId}`

#### AccountUpdaterSchedule

| Field | Description |
| --- | --- |
| `enabled` |  |
| `periodDate` |  |
| `periodId` |  |
| `responseFormat` |  |
| `tokens` |  |

Operations: Create.

API path: `/api/v4/accounts/{accountId}/account-updater/payconex/subscribe`

#### AccountUpdaterScheduleWithResult

| Field | Description |
| --- | --- |
| `cards` |  |
| `createdAt` |  |
| `enabled` |  |
| `expiry` |  |
| `id` |  |
| `mostRecentUpdate` |  |
| `periodDate` |  |
| `periodId` |  |
| `responseFormat` |  |
| `token` |  |
| `tokens` |  |
| `type` |  |
| `updatedAt` |  |

Operations: Create, List.

API path: `/api/v4/accounts/{accountId}/account-updater/pan/subscribe`

#### AccountUpdaterSubscriptionWithResult

| Field | Description |
| --- | --- |
| `createdAt` |  |
| `enabled` |  |
| `id` |  |
| `periodDate` |  |
| `periodId` |  |
| `records` |  |
| `responseFormat` |  |
| `templateRef` |  |
| `updatedAt` |  |

Operations: Create, Load, Update.

API path: `/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/pan`

#### AccountUpdaterUpdate

| Field | Description |
| --- | --- |
| `accountUpdaterScheduleRecordId` |  |
| `format` |  |
| `id` |  |
| `newExpiry` |  |
| `newToken` |  |
| `oldExpiry` |  |
| `oldToken` |  |
| `recurringSchedules` |  |
| `status` |  |
| `updateId` |  |
| `updatedAt` |  |

Operations: Load.

API path: `/api/v4/accounts/{account}/account-updater/updates/{updateId}`

#### ApiKey

| Field | Description |
| --- | --- |
| `accounts` |  |
| `enabled` |  |
| `expiresAt` |  |
| `expiresIn` |  |
| `id` |  |
| `label` |  |
| `methods` |  |
| `scopes` |  |
| `secret` |  |

Operations: Create, List, Load, Remove, Update.

API path: `/api/v4/accounts/{accountId}/api-keys`

#### ApplePayMerchantDetail

| Field | Description |
| --- | --- |
| `domains` |  |
| `merchantUrl` |  |
| `partnerMerchantName` |  |
| `payconexAccountId` |  |

Operations: Create, List.

API path: `/api/v4/accounts/{accountId}/applePay/enrollment`

#### ApplePaySession

| Field | Description |
| --- | --- |
| `displayName` |  |
| `display_name` |  |
| `domainName` |  |
| `epochTimestamp` |  |
| `expiresAt` |  |
| `merchantIdentifier` |  |
| `merchantSessionIdentifier` |  |
| `nonce` |  |
| `operationalAnalyticsIdentifier` |  |
| `referrer` |  |
| `retries` |  |
| `signature` |  |

Operations: Create.

API path: `/api/v4/accounts/{accountId}/applePay/session`

#### DynamicDescriptor

| Field | Description |
| --- | --- |
| `city` |  |
| `descriptor` |  |
| `id` |  |
| `name` |  |
| `state` |  |

Operations: Create, List, Load, Remove, Update.

API path: `/api/v4/accounts/{accountId}/dynamic_descriptors`

#### IFrameCreateInstance

| Field | Description |
| --- | --- |
| `amount` |  |
| `currency` |  |
| `customer` |  |
| `initializeTransaction` |  |
| `label` |  |
| `language` |  |
| `reference` |  |
| `timeout` |  |
| `tokens` |  |

Operations: Create.

API path: `/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/init`

#### IFrameInstance

| Field | Description |
| --- | --- |

Operations: Load.

API path: `/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/{iframeInstanceId}`

#### Iframe

| Field | Description |
| --- | --- |
| `achSettings` |  |
| `allowedParentDomains` |  |
| `allowedPaymentMethods` |  |
| `cardSettings` |  |
| `clickToPaySettings` |  |
| `currency` |  |
| `id` |  |
| `label` |  |
| `language` |  |
| `timeout` |  |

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
| `category` |  |
| `description` |  |
| `enabled` |  |
| `level` |  |
| `scope` |  |

Operations: List.

API path: `/api/v4/api-key-scopes`

#### PaymentIframe

| Field | Description |
| --- | --- |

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
| `responseCode` |  |
| `responseMessage` |  |
| `shipping` |  |
| `threeDSecureChallengeIndicator` |  |
| `trace` |  |
| `transactionID` |  |

Operations: Create.

API path: `/api/v4/accounts/{accountId}/3DS/{resourceId}/browser-authenticate`

#### ThreeDSecureBrowserInit

| Field | Description |
| --- | --- |
| `acsResultUrl` |  |
| `acsUrl` |  |
| `cvv` |  |
| `expiry` |  |
| `pan` |  |
| `paymentDetailsReference` |  |
| `serverTransactionID` |  |
| `status` |  |
| `threeDSecureData` |  |
| `threeDSecureId` |  |

Operations: Create.

API path: `/api/v4/accounts/{accountId}/3DS/init-card-details`

#### ThreeDSecureStatus

| Field | Description |
| --- | --- |
| `error` |  |
| `info` |  |
| `serverTransactionID` |  |
| `status` |  |
| `threeDSecure` |  |
| `threeDSecureId` |  |

Operations: Load.

API path: `/api/v4/accounts/{accountId}/3DS/{resourceId}/status`

#### TransactionDetail

| Field | Description |
| --- | --- |
| `amounts` |  |
| `auth` |  |
| `card` |  |
| `customer` |  |
| `description` |  |
| `id` |  |
| `items` |  |
| `level2` |  |
| `level3` |  |
| `overrides` |  |
| `shippingAddress` |  |
| `status` |  |
| `timestamp` |  |
| `trace` |  |

Operations: Load, Update.

API path: `/api/v4/accounts/{accountId}/payments/{transactionId}`

#### Webhook

| Field | Description |
| --- | --- |
| `event` |  |
| `id` |  |
| `url` |  |

Operations: Create, List, Load, Remove, Update.

API path: `/api/v4/accounts/{accountId}/webhooks`



## Entities


### AccountUpdater

Create an instance: `$account_updater = $client->AccountUpdater();`

#### Operations

| Method | Description |
| --- | --- |
| `remove(match)` | Remove the matching entity. |


### AccountUpdaterSchedule

Create an instance: `$account_updater_schedule = $client->AccountUpdaterSchedule();`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `enabled` | `bool` |  |
| `periodDate` | `string` |  |
| `periodId` | `string` |  |
| `responseFormat` | `string` |  |
| `tokens` | `array` |  |

#### Example: Create

```php
$account_updater_schedule = $client->AccountUpdaterSchedule()->create([
    "account_id" => null, // string
    "periodId" => null, // string
    "tokens" => null, // array
]);
```


### AccountUpdaterScheduleWithResult

Create an instance: `$account_updater_schedule_with_result = $client->AccountUpdaterScheduleWithResult();`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. |
| `list(match)` | List entities matching the criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `cards` | `array` |  |
| `createdAt` | `string` |  |
| `enabled` | `bool` |  |
| `expiry` | `string` |  |
| `id` | `string` |  |
| `mostRecentUpdate` | `array` |  |
| `periodDate` | `string` |  |
| `periodId` | `string` |  |
| `responseFormat` | `string` |  |
| `token` | `string` |  |
| `tokens` | `array` |  |
| `type` | `string` |  |
| `updatedAt` | `string` |  |

#### Example: List

```php
// list() returns an array of AccountUpdaterScheduleWithResult records (throws on error).
$account_updater_schedule_with_results = $client->AccountUpdaterScheduleWithResult()->list();
```

#### Example: Create

```php
$account_updater_schedule_with_result = $client->AccountUpdaterScheduleWithResult()->create([
    "account_id" => null, // string
    "cards" => null, // array
    "createdAt" => null, // string
    "id" => null, // string
    "periodId" => null, // string
    "token" => null, // string
    "tokens" => null, // array
    "type" => null, // string
    "updatedAt" => null, // string
]);
```


### AccountUpdaterSubscriptionWithResult

Create an instance: `$account_updater_subscription_with_result = $client->AccountUpdaterSubscriptionWithResult();`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. |
| `load(match)` | Load a single entity by match criteria. |
| `update(data)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `createdAt` | `string` |  |
| `enabled` | `bool` |  |
| `id` | `string` |  |
| `periodDate` | `string` |  |
| `periodId` | `string` |  |
| `records` | `array` |  |
| `responseFormat` | `string` |  |
| `templateRef` | `string` |  |
| `updatedAt` | `string` |  |

#### Example: Load

```php
// load() returns the ENTITY — call data_get() for the AccountUpdaterSubscriptionWithResult record (throws on error).
$account_updater_subscription_with_result = $client->AccountUpdaterSubscriptionWithResult()->load(["account_id" => "account_id", "subscription_id" => "subscription_id"]);
```

#### Example: Create

```php
$account_updater_subscription_with_result = $client->AccountUpdaterSubscriptionWithResult()->create([
    "account_id" => null, // string
    "subscription_id" => null, // string
]);
```


### AccountUpdaterUpdate

Create an instance: `$account_updater_update = $client->AccountUpdaterUpdate();`

#### Operations

| Method | Description |
| --- | --- |
| `load(match)` | Load a single entity by match criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `accountUpdaterScheduleRecordId` | `string` |  |
| `format` | `string` |  |
| `id` | `string` |  |
| `newExpiry` | `string` |  |
| `newToken` | `string` |  |
| `oldExpiry` | `string` |  |
| `oldToken` | `string` |  |
| `recurringSchedules` | `array` |  |
| `status` | `string` |  |
| `updateId` | `string` |  |
| `updatedAt` | `string` |  |

#### Example: Load

```php
// load() returns the ENTITY — call data_get() for the AccountUpdaterUpdate record (throws on error).
$account_updater_update = $client->AccountUpdaterUpdate()->load(["id" => "account_updater_update_id", "account_id" => "account_id"]);
```


### ApiKey

Create an instance: `$api_key = $client->ApiKey();`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. |
| `list(match)` | List entities matching the criteria. |
| `load(match)` | Load a single entity by match criteria. |
| `remove(match)` | Remove the matching entity. |
| `update(data)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `accounts` | `array` |  |
| `enabled` | `bool` |  |
| `expiresAt` | `string` |  |
| `expiresIn` | `string` |  |
| `id` | `string` |  |
| `label` | `string` |  |
| `methods` | `array` |  |
| `scopes` | `array` |  |
| `secret` | `string` |  |

#### Example: Load

```php
// load() returns the ENTITY — call data_get() for the ApiKey record (throws on error).
$api_key = $client->ApiKey()->load(["id" => "api_key_id", "account_id" => "account_id"]);
```

#### Example: List

```php
// list() returns an array of ApiKey records (throws on error).
$api_keys = $client->ApiKey()->list();
```

#### Example: Create

```php
$api_key = $client->ApiKey()->create([
    "account_id" => null, // string
]);
```


### ApplePayMerchantDetail

Create an instance: `$apple_pay_merchant_detail = $client->ApplePayMerchantDetail();`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. |
| `list(match)` | List entities matching the criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `domains` | `array` |  |
| `merchantUrl` | `string` |  |
| `partnerMerchantName` | `string` |  |
| `payconexAccountId` | `string` |  |

#### Example: List

```php
// list() returns an array of ApplePayMerchantDetail records (throws on error).
$apple_pay_merchant_details = $client->ApplePayMerchantDetail()->list();
```

#### Example: Create

```php
$apple_pay_merchant_detail = $client->ApplePayMerchantDetail()->create([
    "account_id" => null, // int
    "domains" => null, // array
    "merchantUrl" => null, // string
    "payconexAccountId" => null, // string
]);
```


### ApplePaySession

Create an instance: `$apple_pay_session = $client->ApplePaySession();`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `displayName` | `string` |  |
| `display_name` | `string` |  |
| `domainName` | `string` |  |
| `epochTimestamp` | `int` |  |
| `expiresAt` | `int` |  |
| `merchantIdentifier` | `string` |  |
| `merchantSessionIdentifier` | `string` |  |
| `nonce` | `int` |  |
| `operationalAnalyticsIdentifier` | `string` |  |
| `referrer` | `string` |  |
| `retries` | `int` |  |
| `signature` | `string` |  |

#### Example: Create

```php
$apple_pay_session = $client->ApplePaySession()->create([
    "account_id" => null, // int
    "referrer" => null, // string
]);
```


### DynamicDescriptor

Create an instance: `$dynamic_descriptor = $client->DynamicDescriptor();`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. |
| `list(match)` | List entities matching the criteria. |
| `load(match)` | Load a single entity by match criteria. |
| `remove(match)` | Remove the matching entity. |
| `update(data)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `city` | `string` |  |
| `descriptor` | `string` |  |
| `id` | `string` |  |
| `name` | `string` |  |
| `state` | `string` |  |

#### Example: Load

```php
// load() returns the ENTITY — call data_get() for the DynamicDescriptor record (throws on error).
$dynamic_descriptor = $client->DynamicDescriptor()->load(["id" => "dynamic_descriptor_id", "account_id" => "account_id"]);
```

#### Example: List

```php
// list() returns an array of DynamicDescriptor records (throws on error).
$dynamic_descriptors = $client->DynamicDescriptor()->list();
```

#### Example: Create

```php
$dynamic_descriptor = $client->DynamicDescriptor()->create([
    "account_id" => null, // string
]);
```


### IFrameCreateInstance

Create an instance: `$i_frame_create_instance = $client->IFrameCreateInstance();`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `amount` | `string` |  |
| `currency` | `string` |  |
| `customer` | `array` |  |
| `initializeTransaction` | `bool` |  |
| `label` | `string` |  |
| `language` | `string` |  |
| `reference` | `string` |  |
| `timeout` | `float` |  |
| `tokens` | `array` |  |

#### Example: Create

```php
$i_frame_create_instance = $client->IFrameCreateInstance()->create([
    "account_id" => null, // string
    "payment_iframe_id" => null, // string
    "label" => null, // string
]);
```


### IFrameInstance

Create an instance: `$i_frame_instance = $client->IFrameInstance();`

#### Operations

| Method | Description |
| --- | --- |
| `load(match)` | Load a single entity by match criteria. |

#### Example: Load

```php
// load() returns the ENTITY — call data_get() for the IFrameInstance record (throws on error).
$i_frame_instance = $client->IFrameInstance()->load(["id" => "i_frame_instance_id", "account_id" => "account_id", "payment_iframe_id" => "payment_iframe_id"]);
```


### Iframe

Create an instance: `$iframe = $client->Iframe();`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. |
| `list(match)` | List entities matching the criteria. |
| `load(match)` | Load a single entity by match criteria. |
| `update(data)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `achSettings` | `array` |  |
| `allowedParentDomains` | `array` |  |
| `allowedPaymentMethods` | `array` |  |
| `cardSettings` | `array` |  |
| `clickToPaySettings` | `array` |  |
| `currency` | `string` |  |
| `id` | `string` |  |
| `label` | `string` |  |
| `language` | `string` |  |
| `timeout` | `float` |  |

#### Example: Load

```php
// load() returns the ENTITY — call data_get() for the Iframe record (throws on error).
$iframe = $client->Iframe()->load(["account_id" => "account_id", "iframe_id" => "iframe_id"]);
```

#### Example: List

```php
// list() returns an array of Iframe records (throws on error).
$iframes = $client->Iframe()->list();
```

#### Example: Create

```php
$iframe = $client->Iframe()->create([
    "account_id" => null, // string
    "allowedParentDomains" => null, // array
    "allowedPaymentMethods" => null, // array
    "label" => null, // string
]);
```


### Init

Create an instance: `$init = $client->Init();`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `customer` | `array` |  |
| `description` | `string` |  |
| `items` | `array` |  |
| `level2` | `array` |  |
| `level3` | `array` |  |
| `shippingAddress` | `array` |  |
| `trace` | `array` |  |

#### Example: Create

```php
$init = $client->Init()->create([
    "account_id" => null, // string
    "shippingAddress" => null, // array
]);
```


### ListApiKeyScopesEntry

Create an instance: `$list_api_key_scopes_entry = $client->ListApiKeyScopesEntry();`

#### Operations

| Method | Description |
| --- | --- |
| `list(match)` | List entities matching the criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `category` | `string` |  |
| `description` | `string` |  |
| `enabled` | `bool` |  |
| `level` | `int` |  |
| `scope` | `string` |  |

#### Example: List

```php
// list() returns an array of ListApiKeyScopesEntry records (throws on error).
$list_api_key_scopes_entrys = $client->ListApiKeyScopesEntry()->list();
```


### PaymentIframe

Create an instance: `$payment_iframe = $client->PaymentIframe();`

#### Operations

| Method | Description |
| --- | --- |
| `remove(match)` | Remove the matching entity. |


### ThreeDSecureAuth

Create an instance: `$three_d_secure_auth = $client->ThreeDSecureAuth();`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `browser` | `array` |  |
| `card` | `array` |  |
| `customer` | `array` |  |
| `form` | `mixed` |  |
| `purchase` | `array` |  |
| `responseCode` | `string` |  |
| `responseMessage` | `string` |  |
| `shipping` | `array` |  |
| `threeDSecureChallengeIndicator` | `string` |  |
| `trace` | `array` |  |
| `transactionID` | `string` |  |

#### Example: Create

```php
$three_d_secure_auth = $client->ThreeDSecureAuth()->create([
    "3_d_id" => null, // string
    "account_id" => null, // string
    "browser" => null, // array
    "card" => null, // array
    "purchase" => null, // array
    "shipping" => null, // array
]);
```


### ThreeDSecureBrowserInit

Create an instance: `$three_d_secure_browser_init = $client->ThreeDSecureBrowserInit();`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `acsResultUrl` | `string` |  |
| `acsUrl` | `string` |  |
| `cvv` | `string` |  |
| `expiry` | `string` |  |
| `pan` | `string` |  |
| `paymentDetailsReference` | `string` |  |
| `serverTransactionID` | `string` |  |
| `status` | `string` |  |
| `threeDSecureData` | `string` |  |
| `threeDSecureId` | `string` |  |

#### Example: Create

```php
$three_d_secure_browser_init = $client->ThreeDSecureBrowserInit()->create([
    "account_id" => null, // string
    "expiry" => null, // string
    "pan" => null, // string
]);
```


### ThreeDSecureStatus

Create an instance: `$three_d_secure_status = $client->ThreeDSecureStatus();`

#### Operations

| Method | Description |
| --- | --- |
| `load(match)` | Load a single entity by match criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `error` | `array` |  |
| `info` | `array` |  |
| `serverTransactionID` | `string` |  |
| `status` | `string` |  |
| `threeDSecure` | `array` |  |
| `threeDSecureId` | `string` |  |

#### Example: Load

```php
// load() returns the ENTITY — call data_get() for the ThreeDSecureStatus record (throws on error).
$three_d_secure_status = $client->ThreeDSecureStatus()->load(["3_d_id" => "3_d_id", "account_id" => "account_id"]);
```


### TransactionDetail

Create an instance: `$transaction_detail = $client->TransactionDetail();`

#### Operations

| Method | Description |
| --- | --- |
| `load(match)` | Load a single entity by match criteria. |
| `update(data)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `amounts` | `array` |  |
| `auth` | `array` |  |
| `card` | `array` |  |
| `customer` | `array` |  |
| `description` | `string` |  |
| `id` | `string` |  |
| `items` | `array` |  |
| `level2` | `array` |  |
| `level3` | `array` |  |
| `overrides` | `array` |  |
| `shippingAddress` | `array` |  |
| `status` | `string` |  |
| `timestamp` | `string` |  |
| `trace` | `array` |  |

#### Example: Load

```php
// load() returns the ENTITY — call data_get() for the TransactionDetail record (throws on error).
$transaction_detail = $client->TransactionDetail()->load(["account_id" => "account_id", "transaction_id" => "transaction_id"]);
```


### Webhook

Create an instance: `$webhook = $client->Webhook();`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. |
| `list(match)` | List entities matching the criteria. |
| `load(match)` | Load a single entity by match criteria. |
| `remove(match)` | Remove the matching entity. |
| `update(data)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `event` | `string` |  |
| `id` | `string` |  |
| `url` | `string` |  |

#### Example: Load

```php
// load() returns the ENTITY — call data_get() for the Webhook record (throws on error).
$webhook = $client->Webhook()->load(["id" => "webhook_id", "account_id" => "account_id"]);
```

#### Example: List

```php
// list() returns an array of Webhook records (throws on error).
$webhooks = $client->Webhook()->list();
```

#### Example: Create

```php
$webhook = $client->Webhook()->create([
    "account_id" => null, // string
    "event" => null, // string
    "url" => null, // string
]);
```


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

Features are the extension mechanism. A feature is a PHP class
with hook methods named after pipeline stages (e.g. `PrePoint`,
`PreSpec`). Each method receives the context.

The SDK ships with built-in features:

- **TestFeature**: In-memory mock transport for testing without a live server

Features are initialized in order. Hooks fire in the order features
were added, so later features can override earlier ones.

### Data as arrays

The PHP SDK uses plain PHP associative arrays throughout rather than typed
objects. This mirrors the dynamic nature of the API and keeps the
SDK flexible — no code generation is needed when the API schema
changes.

Use `Helpers::to_map()` to safely validate that a value is an array.

### Directory structure

```
php/
├── bluefinpayconex_sdk.php          -- Main SDK class
├── config.php                     -- Configuration
├── features.php                   -- Feature factory
├── core/                          -- Core types and context
├── entity/                        -- Entity implementations
├── feature/                       -- Built-in features (Base, Test, Log)
├── utility/                       -- Utility functions and struct library
└── test/                          -- Test suites
```

The main class (`bluefinpayconex_sdk.php`) exports the SDK class
and test helper. Import entity or utility modules directly only
when needed.

### Entity state

Entity instances are stateful. After a successful `load`, the entity
stores the returned data and match criteria internally.

```php
$threedsecurestatus = $client->ThreeDSecureStatus();
$threedsecurestatus->load(["3_d_id" => "example", "account_id" => "example"]);

// $threedsecurestatus->data_get() now returns the threedsecurestatus data from the last load
// $threedsecurestatus->match_get() returns the last match criteria
```

Call `make()` to create a fresh instance with the same configuration
but no stored state.

### Direct vs entity access

The entity interface handles URL construction, parameter placement,
and response parsing automatically. Use it for standard CRUD operations.

`direct()` gives full control over the HTTP request. Use it for
non-standard endpoints, bulk operations, or any path not modelled as
an entity. `prepare()` builds the request without sending it — useful
for debugging or custom transport.


## Full Reference

See [REFERENCE.md](REFERENCE.md) for complete API reference
documentation including all method signatures, entity field schemas,
and detailed usage examples.
