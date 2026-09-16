# BluefinPayconex C# SDK



The C# SDK for the BluefinPayconex API — an entity-oriented client following idiomatic C# conventions.

The SDK exposes the API as capitalised, semantic **Entities** — for example `client.AccountUpdater()` — each
carrying a small, uniform set of operations (`list`, `load`, `create`, `update`, `remove`) instead of raw URL
paths and query strings. You work with named resources and verbs, which
keeps the cognitive load low.

> Other languages, the CLI, and MCP server live alongside this one — see
> the [top-level README](../README.md).


## Install
This package is not yet published to NuGet. Install it from the GitHub
release tag (`csharp/vX.Y.Z`, see [Releases](https://github.com/voxgig-sdk/bluefin-payconex-sdk/releases)) or
from a source checkout — build the library and add a project reference:

```bash
cd csharp && dotnet build BluefinPayconexSDK.csproj
```


## Tutorial: your first API call

This tutorial walks through creating a client, listing entities, and
loading a specific record.

### 1. Create a client

```csharp
using BluefinPayconexSdk;

var client = new BluefinPayconexSDK(new Dictionary<string, object?>
{
    ["apikey"] = Environment.GetEnvironmentVariable("BLUEFIN_PAYCONEX_APIKEY"),
});
```

### 3. Load an accountupdatersubscriptionwithresult

AccountUpdaterSubscriptionWithResult is nested under account, so provide the `account_id`.
`Load()` returns the bare record (as `object?`) and raises on error.

```csharp
try
{
    var accountUpdaterSubscriptionWithResult = client.AccountUpdaterSubscriptionWithResult().Load(new Dictionary<string, object?> { ["account_id"] = "example_account_id", ["subscription_id"] = "example_subscription_id" });
    Console.WriteLine(accountUpdaterSubscriptionWithResult);
}
catch (Exception err)
{
    Console.WriteLine($"load failed: {err.Message}");
}
```

### 4. Create, update, and remove

```csharp
// Remove
client.AccountUpdater().Remove(new Dictionary<string, object?> { ["account_id"] = "example_account_id", ["subscription_id"] = "example_subscription_id" });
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

```csharp
var result = client.Direct(new Dictionary<string, object?>
{
    ["path"] = "/api/resource/{id}",
    ["method"] = "GET",
    ["params"] = new Dictionary<string, object?> { ["id"] = "example" },
});

if (Equals(result["ok"], true))
{
    Console.WriteLine(result["status"]);  // 200
    Console.WriteLine(result["data"]);    // response body
}
else
{
    // A non-2xx response carries status + data (the error body); a
    // transport-level failure carries err instead. Only one is present, so
    // read both with TryGetValue rather than indexing a key that may be absent.
    result.TryGetValue("status", out var status);
    result.TryGetValue("err", out var err);
    Console.WriteLine($"{status} {err}");
}
```

### Prepare a request without sending it

```csharp
// Prepare() returns the fetch definition and raises on error.
var fetchdef = client.Prepare(new Dictionary<string, object?>
{
    ["path"] = "/api/resource/{id}",
    ["method"] = "DELETE",
    ["params"] = new Dictionary<string, object?> { ["id"] = "example" },
});

Console.WriteLine(fetchdef["url"]);
Console.WriteLine(fetchdef["method"]);
Console.WriteLine(fetchdef["headers"]);
```

### Use test mode

Create a mock client for unit testing — no server required:

```csharp
var client = BluefinPayconexSDK.TestSDK(null, null);

// Entity ops return the bare record and raise on error.
var threeDSecureStatus = client.ThreeDSecureStatus().Load(null);
// threeDSecureStatus holds the mock response record
Console.WriteLine(threeDSecureStatus);
```

### Use a custom fetch function

Replace the HTTP transport with your own delegate:

```csharp
Func<string, Dictionary<string, object?>, Dictionary<string, object?>> mockFetch =
    (url, init) => new Dictionary<string, object?>
    {
        ["status"] = 200,
        ["statusText"] = "OK",
        ["headers"] = new Dictionary<string, object?>(),
        ["json"] = (Func<object?>)(() => new Dictionary<string, object?> { ["id"] = "mock01" }),
    };

var client = new BluefinPayconexSDK(new Dictionary<string, object?>
{
    ["base"] = "http://localhost:8080",
    ["system"] = new Dictionary<string, object?>
    {
        ["fetch"] = mockFetch,
    },
});
```

### Run live tests

Create a `.env.local` file at the project root:

```
BLUEFIN_PAYCONEX_TEST_LIVE=TRUE
BLUEFIN_PAYCONEX_APIKEY=<your-key>
```

Then run:

```bash
cd csharp && dotnet test
```


## Reference

### BluefinPayconexSDK

```csharp
using BluefinPayconexSdk;

var client = new BluefinPayconexSDK(options);
```

Creates a new SDK client. `options` is a `Dictionary<string, object?>`.

| Option | Type | Description |
| --- | --- | --- |
| `apikey` | `string` | API key for authentication. |
| `base` | `string` | Base URL of the API server. |
| `prefix` | `string` | URL path prefix prepended to all requests. |
| `suffix` | `string` | URL path suffix appended to all requests. |
| `feature` | `Dictionary` | Feature activation flags. |
| `extend` | `List` | Additional Feature instances to load. |
| `system` | `Dictionary` | System overrides (e.g. custom `fetch` delegate). |

### TestSDK

```csharp
var client = BluefinPayconexSDK.TestSDK(testopts, sdkopts);
```

Creates a test-mode client with mock transport. Both arguments may be `null`.

### BluefinPayconexSDK methods

| Method | Signature | Description |
| --- | --- | --- |
| `OptionsMap` | `() -> Dictionary` | Deep copy of current SDK options. |
| `GetUtility` | `() -> Utility` | Copy of the SDK utility object. |
| `Prepare` | `(fetchargs) -> Dictionary` | Build an HTTP request definition without sending. Raises on error. |
| `Direct` | `(fetchargs) -> Dictionary` | Build and send an HTTP request. Returns a result dictionary (branch on `ok`). |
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
| `Load` | `(reqmatch, ctrl) -> object?` | Load a single entity by match criteria. Raises on error. |
| `List` | `(reqmatch, ctrl) -> object?` | List entities matching the criteria (an aggregate list). Raises on error. |
| `Create` | `(reqdata, ctrl) -> object?` | Create a new entity. Raises on error. |
| `Update` | `(reqdata, ctrl) -> object?` | Update an existing entity. Raises on error. |
| `Remove` | `(reqmatch, ctrl) -> object?` | Remove an entity. Raises on error. |
| `Data` | `(newdata) -> object?` | Get or set entity data. |
| `Match` | `(newmatch) -> object?` | Get or set entity match criteria. |
| `Make` | `() -> IEntity` | Create a new instance with the same options. |
| `GetName` | `() -> string` | Return the entity name. |

### Result shape

Entity operations return the bare result data (a `Dictionary` for
single-entity ops, an aggregate list for `List`) as `object?` and raise on
error. Wrap calls in `try`/`catch` to handle failures.

The `Direct()` escape hatch never raises — it returns a result
`Dictionary<string, object?>` you branch on via `result["ok"]`:

| Key | Type | Description |
| --- | --- | --- |
| `ok` | `bool` | `true` if the HTTP status is 2xx. |
| `status` | `int` | HTTP status code. |
| `headers` | `Dictionary` | Response headers. |
| `data` | `object?` | Parsed JSON response body. |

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

Create an instance: `var accountUpdater = client.AccountUpdater();`

#### Operations

| Method | Description |
| --- | --- |
| `Remove(match)` | Remove the matching entity. |


### AccountUpdaterSchedule

Create an instance: `var accountUpdaterSchedule = client.AccountUpdaterSchedule();`

#### Operations

| Method | Description |
| --- | --- |
| `Create(data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `enabled` | `bool` | Whether the schedule is enabled or disabled |
| `periodDate` | `string` | The date that should be used for calculating when a token should be sent to card_sync |
| `periodId` | `string` | How often a specified action should happen. |
| `responseFormat` | `string` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `tokens` | `List<object?>` |  |

#### Example: Create

```csharp
var accountUpdaterSchedule = client.AccountUpdaterSchedule().Create(new Dictionary<string, object?>
{
    ["account_id"] = "example_account_id",  // string
    ["periodId"] = "example_periodId",  // string
    ["tokens"] = new List<object?>(),  // List<object?>
});
```


### AccountUpdaterScheduleWithResult

Create an instance: `var accountUpdaterScheduleWithResult = client.AccountUpdaterScheduleWithResult();`

#### Operations

| Method | Description |
| --- | --- |
| `Create(data)` | Create a new entity with the given data. |
| `List(null)` | List entities, optionally matching the given criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `cards` | `List<object?>` |  |
| `createdAt` | `string` | When this record was created |
| `enabled` | `bool` | Whether the schedule is enabled or disabled |
| `expiry` | `string` | The card expiration of the record |
| `id` | `string` | The ID of this record |
| `mostRecentUpdate` | `Dictionary<string, object?>` |  |
| `periodDate` | `string` | The date that should be used for calculating when a token should be sent to card_sync |
| `periodId` | `string` | How often a specified action should happen. |
| `responseFormat` | `string` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `token` | `string` | The token that can be used to fetch the real PAN to be updated |
| `tokens` | `List<object?>` |  |
| `type` | `string` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `updatedAt` | `string` | When this record was updated |

#### Example: List

```csharp
var accountUpdaterScheduleWithResultList = client.AccountUpdaterScheduleWithResult().List(null);
```

#### Example: Create

```csharp
var accountUpdaterScheduleWithResult = client.AccountUpdaterScheduleWithResult().Create(new Dictionary<string, object?>
{
    ["account_id"] = "example_account_id",  // string
    ["cards"] = new List<object?>(),  // List<object?>
    ["createdAt"] = "example_createdAt",  // string
    ["id"] = "example_id",  // string
    ["periodId"] = "example_periodId",  // string
    ["token"] = "example_token",  // string
    ["tokens"] = new List<object?>(),  // List<object?>
    ["type"] = "example_type",  // string
    ["updatedAt"] = "example_updatedAt",  // string
});
```


### AccountUpdaterSubscriptionWithResult

Create an instance: `var accountUpdaterSubscriptionWithResult = client.AccountUpdaterSubscriptionWithResult();`

#### Operations

| Method | Description |
| --- | --- |
| `Create(data)` | Create a new entity with the given data. |
| `Load(match)` | Load a single entity by match criteria. |
| `Update(data)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `createdAt` | `string` | When this schedule was created |
| `enabled` | `bool` | Whether this schedule is enabled or not |
| `id` | `string` | The ID of the schedule |
| `periodDate` | `string` | The date that should be used to calculate when a schedule should run |
| `periodId` | `string` | How often a specified action should happen. |
| `records` | `List<object?>` |  |
| `responseFormat` | `string` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `string` | The ShieldConex template reference |
| `updatedAt` | `string` | When this record was last updated |

#### Example: Load

```csharp
var accountUpdaterSubscriptionWithResult = client.AccountUpdaterSubscriptionWithResult().Load(new Dictionary<string, object?> { ["account_id"] = "account_id", ["subscription_id"] = "subscription_id" });
```

#### Example: Create

```csharp
var accountUpdaterSubscriptionWithResult = client.AccountUpdaterSubscriptionWithResult().Create(new Dictionary<string, object?>
{
    ["account_id"] = "example_account_id",  // string
    ["subscription_id"] = "example_subscription_id",  // string
});
```


### AccountUpdaterUpdate

Create an instance: `var accountUpdaterUpdate = client.AccountUpdaterUpdate();`

#### Operations

| Method | Description |
| --- | --- |
| `Load(match)` | Load a single entity by match criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `accountUpdaterScheduleRecordId` | `string` | The Account Updater Schedule record associated with this update |
| `format` | `string` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `id` | `string` | The ID of this specific update |
| `newExpiry` | `string` | The new expiry that was fetched from the Account Updater |
| `newToken` | `string` | The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, or a raw PAN, depending on the requested format) |
| `oldExpiry` | `string` | The old expiry from before the update happened |
| `oldToken` | `string` | The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, depending on how the schedule was created) |
| `recurringSchedules` | `List<object?>` | The list of PayConex recurring schedules associated with this update |
| `status` | `string` | The status that was returned for a specific update request from the AccountUpdater Service. |
| `updateId` | `string` | The ID linking updates together |
| `updatedAt` | `string` | The time that the record was updated at |

#### Example: Load

```csharp
var accountUpdaterUpdate = client.AccountUpdaterUpdate().Load(new Dictionary<string, object?> { ["id"] = "account_updater_update_id", ["account_id"] = "account_id" });
```


### ApiKey

Create an instance: `var apiKey = client.ApiKey();`

#### Operations

| Method | Description |
| --- | --- |
| `Create(data)` | Create a new entity with the given data. |
| `List(null)` | List entities, optionally matching the given criteria. |
| `Load(match)` | Load a single entity by match criteria. |
| `Remove(match)` | Remove the matching entity. |
| `Update(data)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `accounts` | `List<object?>` |  |
| `enabled` | `bool` | Indicates if the key is enabled. |
| `expiresAt` | `string` | Timestamp at which point this API Key will expire. |
| `expiresIn` | `string` | How long this key should live for. |
| `id` | `string` | The ID of this APIKey |
| `label` | `string` | A word or short phrase that describes an API Key. |
| `methods` | `List<object?>` |  |
| `scopes` | `List<object?>` |  |
| `secret` | `string` | Secret Key. |

#### Example: Load

```csharp
var apiKey = client.ApiKey().Load(new Dictionary<string, object?> { ["id"] = "api_key_id", ["account_id"] = "account_id" });
```

#### Example: List

```csharp
var apiKeyList = client.ApiKey().List(null);
```

#### Example: Create

```csharp
var apiKey = client.ApiKey().Create(new Dictionary<string, object?>
{
    ["account_id"] = "example_account_id",  // string
});
```


### ApplePayMerchantDetail

Create an instance: `var applePayMerchantDetail = client.ApplePayMerchantDetail();`

#### Operations

| Method | Description |
| --- | --- |
| `Create(data)` | Create a new entity with the given data. |
| `List(null)` | List entities, optionally matching the given criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `domains` | `List<object?>` | The list of domains registered with ApplePay |
| `merchantUrl` | `string` | The Merchant URL |
| `partnerMerchantName` | `string` | The display name of the merchant |
| `payconexAccountId` | `string` | The Account ID of the account that made the request |

#### Example: List

```csharp
var applePayMerchantDetailList = client.ApplePayMerchantDetail().List(null);
```

#### Example: Create

```csharp
var applePayMerchantDetail = client.ApplePayMerchantDetail().Create(new Dictionary<string, object?>
{
    ["account_id"] = 1L,  // long
    ["domains"] = new List<object?>(),  // List<object?>
    ["merchantUrl"] = "example_merchantUrl",  // string
    ["payconexAccountId"] = "example_payconexAccountId",  // string
});
```


### ApplePaySession

Create an instance: `var applePaySession = client.ApplePaySession();`

#### Operations

| Method | Description |
| --- | --- |
| `Create(data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `displayName` | `string` | The name that will be printed on the button |
| `display_name` | `string` | The name to be displayed on the payment sheet |
| `domainName` | `string` | The domain that requested the payment session |
| `epochTimestamp` | `long` | The timestamp for when the session was requested |
| `expiresAt` | `long` | When the session expires |
| `merchantIdentifier` | `string` | The Base64 representation of the merhchant identifier |
| `merchantSessionIdentifier` | `string` | The identifier for the current session |
| `nonce` | `long` | A unique nonce |
| `operationalAnalyticsIdentifier` | `string` | Identifier for Apple Analytics |
| `referrer` | `string` | The domain that the button will be loaded on |
| `retries` | `long` | The number of retries |
| `signature` | `string` | The signature returned by Apple |

#### Example: Create

```csharp
var applePaySession = client.ApplePaySession().Create(new Dictionary<string, object?>
{
    ["account_id"] = 1L,  // long
    ["referrer"] = "example_referrer",  // string
});
```


### DynamicDescriptor

Create an instance: `var dynamicDescriptor = client.DynamicDescriptor();`

#### Operations

| Method | Description |
| --- | --- |
| `Create(data)` | Create a new entity with the given data. |
| `List(null)` | List entities, optionally matching the given criteria. |
| `Load(match)` | Load a single entity by match criteria. |
| `Remove(match)` | Remove the matching entity. |
| `Update(data)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `city` | `string` | City for the dynamic descriptor |
| `descriptor` | `string` | Descriptor content |
| `id` | `string` | The Alphanumeric ID of the dynamic descriptor |
| `name` | `string` | Name of the dynamic descriptor |
| `state` | `string` |  |

#### Example: Load

```csharp
var dynamicDescriptor = client.DynamicDescriptor().Load(new Dictionary<string, object?> { ["id"] = "dynamic_descriptor_id", ["account_id"] = "account_id" });
```

#### Example: List

```csharp
var dynamicDescriptorList = client.DynamicDescriptor().List(null);
```

#### Example: Create

```csharp
var dynamicDescriptor = client.DynamicDescriptor().Create(new Dictionary<string, object?>
{
    ["account_id"] = "example_account_id",  // string
});
```


### IFrameCreateInstance

Create an instance: `var iFrameCreateInstance = client.IFrameCreateInstance();`

#### Operations

| Method | Description |
| --- | --- |
| `Create(data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `amount` | `string` | The amount that the payment iFrame is for |
| `currency` | `string` |  |
| `customer` | `Dictionary<string, object?>` |  |
| `initializeTransaction` | `bool` | Make a tranaction init in the background |
| `label` | `string` | A word or short phrase that describes the iframe instance. |
| `language` | `string` |  |
| `reference` | `string` | Merchant reference. |
| `timeout` | `double` | timeout in seconds |
| `tokens` | `List<object?>` |  |

#### Example: Create

```csharp
var iFrameCreateInstance = client.IFrameCreateInstance().Create(new Dictionary<string, object?>
{
    ["account_id"] = "example_account_id",  // string
    ["payment_iframe_id"] = "example_payment_iframe_id",  // string
    ["label"] = "example_label",  // string
});
```


### IFrameInstance

Create an instance: `var iFrameInstance = client.IFrameInstance();`

#### Operations

| Method | Description |
| --- | --- |
| `Load(match)` | Load a single entity by match criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `id` | `string` |  |

#### Example: Load

```csharp
var iFrameInstance = client.IFrameInstance().Load(new Dictionary<string, object?> { ["id"] = "i_frame_instance_id", ["account_id"] = "account_id", ["payment_iframe_id"] = "payment_iframe_id" });
```


### Iframe

Create an instance: `var iframe = client.Iframe();`

#### Operations

| Method | Description |
| --- | --- |
| `Create(data)` | Create a new entity with the given data. |
| `List(null)` | List entities, optionally matching the given criteria. |
| `Load(match)` | Load a single entity by match criteria. |
| `Update(data)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `achSettings` | `Dictionary<string, object?>` |  |
| `allowedParentDomains` | `List<object?>` | Only load the iframe if the parent page's domain matches one of the values. |
| `allowedPaymentMethods` | `List<object?>` |  |
| `cardSettings` | `Dictionary<string, object?>` |  |
| `clickToPaySettings` | `Dictionary<string, object?>` | Settings for Click to Pay |
| `currency` | `string` |  |
| `id` | `string` |  |
| `label` | `string` | A word or short phrase that describes the iframe instance. |
| `language` | `string` | The language to render the payment form in |
| `timeout` | `double` | timeout in seconds |

#### Example: Load

```csharp
var iframe = client.Iframe().Load(new Dictionary<string, object?> { ["account_id"] = "account_id", ["iframe_id"] = "iframe_id" });
```

#### Example: List

```csharp
var iframeList = client.Iframe().List(null);
```

#### Example: Create

```csharp
var iframe = client.Iframe().Create(new Dictionary<string, object?>
{
    ["account_id"] = "example_account_id",  // string
    ["allowedParentDomains"] = new List<object?>(),  // List<object?>
    ["allowedPaymentMethods"] = new List<object?>(),  // List<object?>
    ["label"] = "example_label",  // string
});
```


### Init

Create an instance: `var init = client.Init();`

#### Operations

| Method | Description |
| --- | --- |
| `Create(data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `customer` | `Dictionary<string, object?>` |  |
| `description` | `string` |  |
| `items` | `List<object?>` |  |
| `level2` | `Dictionary<string, object?>` |  |
| `level3` | `Dictionary<string, object?>` |  |
| `shippingAddress` | `Dictionary<string, object?>` |  |
| `trace` | `Dictionary<string, object?>` |  |

#### Example: Create

```csharp
var init = client.Init().Create(new Dictionary<string, object?>
{
    ["account_id"] = "example_account_id",  // string
    ["shippingAddress"] = new Dictionary<string, object?>(),  // Dictionary<string, object?>
});
```


### ListApiKeyScopesEntry

Create an instance: `var listApiKeyScopesEntry = client.ListApiKeyScopesEntry();`

#### Operations

| Method | Description |
| --- | --- |
| `List(null)` | List entities, optionally matching the given criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `category` | `string` | Scoped category |
| `description` | `string` | A short description for the scope |
| `enabled` | `bool` | Indicates if the scope is enabled. |
| `level` | `long` | The scopes level. |
| `scope` | `string` | | **Scope** | **Description** | |---------------------------------------|------------------------------------| | `pcx:account_updater:results:read` |View Account Updater results | | `pcx:account_updater:schedules:create` |Create an Account… |

#### Example: List

```csharp
var listApiKeyScopesEntryList = client.ListApiKeyScopesEntry().List(null);
```


### PaymentIframe

Create an instance: `var paymentIframe = client.PaymentIframe();`

#### Operations

| Method | Description |
| --- | --- |
| `Remove(match)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `id` | `string` |  |


### ThreeDSecureAuth

Create an instance: `var threeDSecureAuth = client.ThreeDSecureAuth();`

#### Operations

| Method | Description |
| --- | --- |
| `Create(data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `browser` | `Dictionary<string, object?>` |  |
| `card` | `Dictionary<string, object?>` |  |
| `customer` | `Dictionary<string, object?>` |  |
| `form` | `object?` |  |
| `purchase` | `Dictionary<string, object?>` |  |
| `responseCode` | `string` | Response code |
| `responseMessage` | `string` | Response Message |
| `shipping` | `Dictionary<string, object?>` |  |
| `threeDSecureChallengeIndicator` | `string` |  |
| `trace` | `Dictionary<string, object?>` |  |
| `transactionID` | `string` | 3D Secure Id |

#### Example: Create

```csharp
var threeDSecureAuth = client.ThreeDSecureAuth().Create(new Dictionary<string, object?>
{
    ["3_d_id"] = "example_3_d_id",  // string
    ["account_id"] = "example_account_id",  // string
    ["browser"] = new Dictionary<string, object?>(),  // Dictionary<string, object?>
    ["card"] = new Dictionary<string, object?>(),  // Dictionary<string, object?>
    ["purchase"] = new Dictionary<string, object?>(),  // Dictionary<string, object?>
    ["shipping"] = new Dictionary<string, object?>(),  // Dictionary<string, object?>
});
```


### ThreeDSecureBrowserInit

Create an instance: `var threeDSecureBrowserInit = client.ThreeDSecureBrowserInit();`

#### Operations

| Method | Description |
| --- | --- |
| `Create(data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `acsResultUrl` | `string` | acs result checker url |
| `acsUrl` | `string` | acs url |
| `cvv` | `string` |  |
| `expiry` | `string` | The expiration date of the card |
| `pan` | `string` |  |
| `paymentDetailsReference` | `string` | This is a reference to your payment details, separate to your Bluefin Payment token reference |
| `serverTransactionID` | `string` | server transaction id |
| `status` | `string` | 3DS Internal status |
| `threeDSecureData` | `string` | Acs method base 64 encoded url and token |
| `threeDSecureId` | `string` | 3DSecure transaction id |

#### Example: Create

```csharp
var threeDSecureBrowserInit = client.ThreeDSecureBrowserInit().Create(new Dictionary<string, object?>
{
    ["account_id"] = "example_account_id",  // string
    ["expiry"] = "example_expiry",  // string
    ["pan"] = "example_pan",  // string
});
```


### ThreeDSecureStatus

Create an instance: `var threeDSecureStatus = client.ThreeDSecureStatus();`

#### Operations

| Method | Description |
| --- | --- |
| `Load(match)` | Load a single entity by match criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `error` | `Dictionary<string, object?>` |  |
| `info` | `Dictionary<string, object?>` |  |
| `serverTransactionID` | `string` | server transaction id |
| `status` | `string` | 3DS Internal status |
| `threeDSecure` | `Dictionary<string, object?>` |  |
| `threeDSecureId` | `string` | 3DSecure transaction id |

#### Example: Load

```csharp
var threeDSecureStatus = client.ThreeDSecureStatus().Load(new Dictionary<string, object?> { ["3_d_id"] = "3_d_id", ["account_id"] = "account_id" });
```


### TransactionDetail

Create an instance: `var transactionDetail = client.TransactionDetail();`

#### Operations

| Method | Description |
| --- | --- |
| `Load(match)` | Load a single entity by match criteria. |
| `Update(data)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `amounts` | `Dictionary<string, object?>` |  |
| `auth` | `Dictionary<string, object?>` |  |
| `card` | `Dictionary<string, object?>` | Details about the card used for the transaction |
| `customer` | `Dictionary<string, object?>` |  |
| `description` | `string` |  |
| `id` | `string` | Transaction id. |
| `items` | `List<object?>` |  |
| `level2` | `Dictionary<string, object?>` |  |
| `level3` | `Dictionary<string, object?>` |  |
| `overrides` | `Dictionary<string, object?>` |  |
| `shippingAddress` | `Dictionary<string, object?>` |  |
| `status` | `string` | The status of the transaction | Status | Description | | ------------- | --------------------------------------------- | | `APPROVED` | The transaction was approved | | `DECLINED` | The transaction was declined | | `FAILED` | ??? |
| `timestamp` | `string` |  |
| `trace` | `Dictionary<string, object?>` |  |

#### Example: Load

```csharp
var transactionDetail = client.TransactionDetail().Load(new Dictionary<string, object?> { ["account_id"] = "account_id", ["transaction_id"] = "transaction_id" });
```


### Webhook

Create an instance: `var webhook = client.Webhook();`

#### Operations

| Method | Description |
| --- | --- |
| `Create(data)` | Create a new entity with the given data. |
| `List(null)` | List entities, optionally matching the given criteria. |
| `Load(match)` | Load a single entity by match criteria. |
| `Remove(match)` | Remove the matching entity. |
| `Update(data)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `event` | `string` |  |
| `id` | `string` |  |
| `url` | `string` | Where we should sent a notification about updates |

#### Example: Load

```csharp
var webhook = client.Webhook().Load(new Dictionary<string, object?> { ["id"] = "webhook_id", ["account_id"] = "account_id" });
```

#### Example: List

```csharp
var webhookList = client.Webhook().List(null);
```

#### Example: Create

```csharp
var webhook = client.Webhook().Create(new Dictionary<string, object?>
{
    ["account_id"] = "example_account_id",  // string
    ["event"] = "example_event",  // string
    ["url"] = "example_url",  // string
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

### Data as dictionaries

The C# SDK uses a loose object model — `Dictionary<string, object?>`
throughout — rather than a bespoke typed class per endpoint. This mirrors
the dynamic nature of the API and keeps the SDK flexible: no regeneration is
needed when the API schema changes.

Use `Helpers.ToMapAny(value)` to safely coerce a value to a
`Dictionary<string, object?>`. A `BluefinPayconexTypes.cs` module of
reference `record` types is also generated for editor documentation.

### Project structure

```
csharp/
├── BluefinPayconexSDK.csproj    -- Library project (compiles everything except test/)
├── core/                       -- Main SDK client, config, entity base, error type
├── entity/                     -- Entity implementations
├── feature/                    -- Built-in features (Base, Test, Log, ...)
├── utility/                    -- Utility functions and the vendored struct library
└── test/                       -- xUnit test suites
```

The main client class (`BluefinPayconexSDK`, namespace
`BluefinPayconexSdk`) exposes the entity accessors. Reference entity or
utility types directly only when needed.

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
