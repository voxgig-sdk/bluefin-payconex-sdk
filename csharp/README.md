# BluefinPayconex C# SDK



The C# SDK for the BluefinPayconex API — an entity-oriented client following idiomatic C# conventions.

The SDK exposes the API as capitalised, semantic **Entities** — for example `client.Account()` — each
carrying a small, uniform set of operations (`list`, `load`, `create`, `update`, `remove`) instead of raw URL
paths and query strings. You work with named resources and verbs, which
keeps the cognitive load low.

> Other languages, the CLI, and MCP server live alongside this one — see
> the [top-level README](../README.md).


## Install
This package is not yet published to NuGet. Install it from the GitHub
release tag (`csharp/vX.Y.Z`, see [Tags](https://github.com/voxgig-sdk/bluefin-payconex-sdk/tags)) or
from a source checkout — build the library and add a project reference:

```bash
cd csharp && dotnet build BluefinPayconexSDK.csproj
```


### On Windows

The Makefile's `publish` recipe runs Unix shell commands: on Windows, run
it from Git Bash or WSL. Its other recipes call the toolchain
directly and run from any shell, and each one names the command it runs.

## Set up with a coding agent

To add this SDK to a project with a coding agent, paste this prompt into
the agent in that project:

```text
Add the PayConex 4 SDK for C# to this project.
Install it from the release tag at https://github.com/voxgig-sdk/bluefin-payconex-sdk/tags. Its test client is `BluefinPayconexSDK.TestSDK(null, null)`.
Write one test that builds the test client, which answers from an
in-memory mock with no network or credentials, calls one entity
operation and checks the result. Entity operations return the entity,
not plain data. Run the test until it passes.
Then show me how to build the live client with my API key.
```


## Tutorial: your first API call

This tutorial walks through creating a client.

### 1. Create a client

```csharp
using BluefinPayconexSdk;
using Voxgig.Struct;

var client = new BluefinPayconexSDK(new Dictionary<string, object?>
{
    ["apikey"] = Environment.GetEnvironmentVariable("BLUEFIN_PAYCONEX_APIKEY"),
    ["secret"] = Environment.GetEnvironmentVariable("BLUEFIN_PAYCONEX_SECRET"),
});
```

### 2. Load an apikey

ApiKey is nested under account, so provide the `account_id`.
`Load()` returns the entity (as `object?`) and raises on error; an entity's
`Data()` reads its record.

```csharp
try
{
    var apiKey = (IEntity)client.ApiKey().Load(new Dictionary<string, object?> { ["account_id"] = "example_account_id", ["id"] = "example_id" })!;
    Console.WriteLine(StructUtils.Jsonify(apiKey.Data()));
}
catch (Exception err)
{
    Console.WriteLine($"load failed: {err.Message}");
}
```


## Error handling

Entity operations throw on failure, so wrap them in `try` / `catch`:

```csharp
try
{
    var iframeInstance = (IEntity)client.IframeInstance().Load(new Dictionary<string, object?> { ["account_id"] = "example", ["id"] = "example_id", ["payment_iframe_id"] = "example" })!;
    Console.WriteLine(StructUtils.Jsonify(iframeInstance.Data()));
}
catch (Exception err)
{
    Console.WriteLine($"load failed: {err.Message}");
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

`Direct()` does **not** throw — it
returns the result dictionary. Branch on `ok`; on failure `status` holds the HTTP
status (for error responses) and `err` holds a transport error:

```csharp
var result = client.Direct(new Dictionary<string, object?>
{
    ["path"] = "/api/v4/accounts/{accountId}/account-updater/pan/subscribe",
    ["method"] = "POST",
    ["params"] = new Dictionary<string, object?> { ["accountId"] = "example_id" },
});

if (!Equals(result["ok"], true))
{
    result.TryGetValue("status", out var status);
    result.TryGetValue("err", out var err);
    Console.WriteLine($"request failed: {status} {err}");
}
```


## How-to guides

### Make a direct HTTP request

For endpoints not covered by entity methods:

```csharp
var result = client.Direct(new Dictionary<string, object?>
{
    ["path"] = "/api/v4/accounts/{accountId}/account-updater/pan/subscribe",
    ["method"] = "POST",
    ["params"] = new Dictionary<string, object?> { ["accountId"] = "example" },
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
    ["path"] = "/api/v4/accounts/{accountId}/account-updater/pan/subscribe",
    ["method"] = "POST",
    ["params"] = new Dictionary<string, object?> { ["accountId"] = "example" },
});

Console.WriteLine(fetchdef["url"]);
Console.WriteLine(fetchdef["method"]);
Console.WriteLine(fetchdef["headers"]);
```

### Use test mode

Create a mock client for unit testing — no server required:

```csharp
var client = BluefinPayconexSDK.TestSDK(null, null);

// Entity ops return the entity; they raise on error.
var iframeInstance = (IEntity)client.IframeInstance().Load(new Dictionary<string, object?> { ["id"] = "test01", ["account_id"] = "example", ["payment_iframe_id"] = "example" })!;
// Data() reads the entity's mock record
Console.WriteLine(StructUtils.Jsonify(iframeInstance.Data()));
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
    ["apikey"] = Environment.GetEnvironmentVariable("BLUEFIN_PAYCONEX_APIKEY"),
    ["secret"] = Environment.GetEnvironmentVariable("BLUEFIN_PAYCONEX_SECRET"),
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
BLUEFIN_PAYCONEX_SECRET=<your-secret>
```

Each entity's tests also read `BLUEFIN_PAYCONEX_TEST_<ENTITY>_ENTID`, with the
entity's name in capitals: a JSON object of the ids of existing records, for
the tests that do not create their own.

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
| `secret` | `string` | API secret for authentication. |
| `base` | `string` | Base URL of the API server. |
| `prefix` | `string` | URL path prefix prepended to all requests. |
| `suffix` | `string` | URL path suffix appended to all requests. |
| `headers` | `Dictionary` | Headers sent with every request. |
| `params` | `Dictionary` | Defaults for the path and query parameters an operation declares, keyed by the model's name or the API's: used where the call and the entity give none, and for the placeholders of a direct request's path. A parameter no operation declares is never sent. |
| `feature` | `Dictionary` | Feature activation flags. |
| `extend` | `List` | Additional feature instances to load. |
| `system` | `Dictionary` | System overrides, such as a custom fetch function. |
| `tls` | `Dictionary` | Trust for the transport's TLS: `fingerprint`, the server certificate's SHA-256, bare or colon-paired, or `ca`, a PEM trusted as the authority. Verification stays on. |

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
| `Load` | `(reqmatch, ctrl) -> object?` | Load a single entity by match criteria, and return it. Raises on error. |
| `List` | `(reqmatch, ctrl) -> object?` | List entities matching the criteria, one per record. Raises on error. |
| `Create` | `(reqdata, ctrl) -> object?` | Create a new entity, and return it. Raises on error. |
| `Update` | `(reqdata, ctrl) -> object?` | Update an existing entity, and return it. Raises on error. |
| `Remove` | `(reqmatch, ctrl) -> object?` | Remove an entity, and return it marked as deleted. Raises on error. |
| `Data` | `(newdata) -> object?` | Get or set entity data. |
| `Match` | `(newmatch) -> object?` | Get or set entity match criteria. |
| `Make` | `() -> IEntity` | Create a new instance with the same options. |
| `GetName` | `() -> string` | Return the entity name. |

### Result shape

Entity operations return the entity, and `List` a list of entities, one per
record, as `object?`; an entity is an `IEntity`, whose `Data()` reads its
record. They raise on error, so wrap calls in `try`/`catch` to handle
failures.

The `Direct()` escape hatch never raises — it returns a result
`Dictionary<string, object?>` you branch on via `result["ok"]`:

| Key | Type | Description |
| --- | --- | --- |
| `ok` | `bool` | `true` if the HTTP status is 2xx. |
| `status` | `int` | HTTP status code. |
| `headers` | `Dictionary` | Response headers. |
| `data` | `object?` | Parsed JSON response body. |
| `text` | `string` | Response body as received, before parsing. |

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

Operations: List.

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

Operations: Create.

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

Operations: List.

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

Operations: List, Load, Create, Update, Remove.

API path: `/api/v4/accounts/{accountId}/api-keys`

#### ApiKeyScope

| Field | Description |
| --- | --- |
| `category` | Scoped category |
| `description` | A short description for the scope |
| `enabled` | Indicates if the scope is enabled. |
| `level` | The scopes level. |
| `scope` | \| **Scope** \| **Description** \| \|---------------------------------------\|------------------------------------\| \| `pcx:account_updater:results:read` \|View Account Updater results \| \| `pcx:account_updater:schedules:create` \|Create an… |

Operations: List.

API path: `/api/v4/api-key-scopes`

#### ApplePayMerchantDetail

| Field | Description |
| --- | --- |
| `domains` | The list of domains registered with ApplePay |
| `merchantUrl` | The Merchant URL |
| `partnerMerchantName` | The display name of the merchant |
| `payconexAccountId` | The Account ID of the account that made the request |

Operations: Load, Create.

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

Operations: List, Load, Create, Update, Remove.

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

Operations: List, Load, Create, Update, Remove.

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

Operations: Load, Create.

API path: `/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/{iframeInstanceId}`

#### N3D


API path: `/api/v4/accounts/{accountId}/3DS/{resourceId}/status`

#### Record

| Field | Description |
| --- | --- |
| `id` |  |

Operations: Remove.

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

Operations: Load, Update, Remove.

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

Operations: Load, Update.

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

Operations: Create.

API path: `/api/v4/accounts/{accountId}/payments/init`

#### Webhook

| Field | Description |
| --- | --- |
| `event` |  |
| `id` |  |
| `url` | Where we should sent a notification about updates |

Operations: List, Load, Create, Update, Remove.

API path: `/api/v4/accounts/{accountId}/webhooks`



## Entities


### Account

Create an instance: `var account = client.Account();`

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `id` | `string` |  |


### AccountUpdaterScheduleWithResult

Create an instance: `var accountUpdaterScheduleWithResult = client.AccountUpdaterScheduleWithResult();`

#### Operations

| Method | Description |
| --- | --- |
| `List(null)` | List entities, optionally matching the given criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `createdAt` | `string` | When this record was created |
| `enabled` | `bool` | Whether this record is enabled or not |
| `expiry` | `string` | The card expiration of the record |
| `id` | `string` | The ID of this record |
| `mostRecentUpdate` | `Dictionary<string, object?>` |  |
| `token` | `string` | The token that can be used to fetch the real PAN to be updated |
| `type` | `string` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `updatedAt` | `string` | When this record was updated |

#### Example: List

```csharp
var accountUpdaterScheduleWithResultList = client.AccountUpdaterScheduleWithResult().List(new Dictionary<string, object?> { ["account_id"] = "example", ["schedule_id"] = "example" });
```


### AccountUpdaterSubscriptionWithResult

Create an instance: `var accountUpdaterSubscriptionWithResult = client.AccountUpdaterSubscriptionWithResult();`

#### Operations

| Method | Description |
| --- | --- |
| `Create(data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `account_updater_pan_updates` | `List<object?>` | Details about the subscription to create |
| `createdAt` | `string` | When this schedule was created |
| `enabled` | `bool` | Whether this schedule is enabled or not |
| `id` | `string` | The ID of the schedule |
| `periodDate` | `string` | The date that should be used to calculate when a schedule should run |
| `periodId` | `string` | How often a specified action should happen. |
| `records` | `List<object?>` |  |
| `responseFormat` | `string` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `string` | The ShieldConex template reference |
| `updatedAt` | `string` | When this record was last updated |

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
| `List(null)` | List entities, optionally matching the given criteria. |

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

#### Example: List

```csharp
var accountUpdaterUpdateList = client.AccountUpdaterUpdate().List(new Dictionary<string, object?> { ["account_id"] = "example", ["update_id"] = "example" });
```


### ApiKey

Create an instance: `var apiKey = client.ApiKey();`

#### Operations

| Method | Description |
| --- | --- |
| `List(null)` | List entities, optionally matching the given criteria. |
| `Load(match)` | Load a single entity by match criteria. |
| `Create(data)` | Create a new entity with the given data. |
| `Update(data)` | Update an existing entity. |
| `Remove(match)` | Remove the matching entity. |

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
var apiKeyList = client.ApiKey().List(new Dictionary<string, object?> { ["account_id"] = "example" });
```

#### Example: Create

```csharp
var apiKey = client.ApiKey().Create(new Dictionary<string, object?>
{
    ["account_id"] = "example_account_id",  // string
    ["label"] = "example_label",  // string
    ["scopes"] = new List<object?>(),  // List<object?>
});
```


### ApiKeyScope

Create an instance: `var apiKeyScope = client.ApiKeyScope();`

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
| `scope` | `string` | \| **Scope** \| **Description** \| \|---------------------------------------\|------------------------------------\| \| `pcx:account_updater:results:read` \|View Account Updater results \| \| `pcx:account_updater:schedules:create` \|Create an… |

#### Example: List

```csharp
var apiKeyScopeList = client.ApiKeyScope().List(null);
```


### ApplePayMerchantDetail

Create an instance: `var applePayMerchantDetail = client.ApplePayMerchantDetail();`

#### Operations

| Method | Description |
| --- | --- |
| `Load(match)` | Load a single entity by match criteria. |
| `Create(data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `domains` | `List<object?>` | The list of domains registered with ApplePay |
| `merchantUrl` | `string` | The Merchant URL |
| `partnerMerchantName` | `string` | The display name of the merchant |
| `payconexAccountId` | `string` | The Account ID of the account that made the request |

#### Example: Load

```csharp
var applePayMerchantDetail = client.ApplePayMerchantDetail().Load(new Dictionary<string, object?> { ["account_id"] = 1L });
```

#### Example: Create

```csharp
var applePayMerchantDetail = client.ApplePayMerchantDetail().Create(new Dictionary<string, object?>
{
    ["account_id"] = 1L,  // long
    ["domains"] = new List<object?>(),  // List<object?>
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
| `List(null)` | List entities, optionally matching the given criteria. |
| `Load(match)` | Load a single entity by match criteria. |
| `Create(data)` | Create a new entity with the given data. |
| `Update(data)` | Update an existing entity. |
| `Remove(match)` | Remove the matching entity. |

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
var dynamicDescriptorList = client.DynamicDescriptor().List(new Dictionary<string, object?> { ["account_id"] = "example" });
```

#### Example: Create

```csharp
var dynamicDescriptor = client.DynamicDescriptor().Create(new Dictionary<string, object?>
{
    ["account_id"] = "example_account_id",  // string
    ["city"] = "example_city",  // string
    ["descriptor"] = "example_descriptor",  // string
    ["name"] = "example_name",  // string
    ["state"] = "example_state",  // string
});
```


### Iframe

Create an instance: `var iframe = client.Iframe();`

#### Operations

| Method | Description |
| --- | --- |
| `List(null)` | List entities, optionally matching the given criteria. |
| `Load(match)` | Load a single entity by match criteria. |
| `Create(data)` | Create a new entity with the given data. |
| `Update(data)` | Update an existing entity. |
| `Remove(match)` | Remove the matching entity. |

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
var iframeList = client.Iframe().List(new Dictionary<string, object?> { ["account_id"] = "example" });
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


### IframeInstance

Create an instance: `var iframeInstance = client.IframeInstance();`

#### Operations

| Method | Description |
| --- | --- |
| `Load(match)` | Load a single entity by match criteria. |
| `Create(data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `amount` | `string` | The amount that the payment iFrame is for |
| `currency` | `string` |  |
| `customer` | `Dictionary<string, object?>` |  |
| `id` | `string` |  |
| `initializeTransaction` | `bool` | Make a tranaction init in the background |
| `label` | `string` | A word or short phrase that describes the iframe instance. |
| `language` | `string` |  |
| `reference` | `string` | Merchant reference. |
| `timeout` | `double` | timeout in seconds |
| `tokens` | `List<object?>` |  |

#### Example: Load

```csharp
var iframeInstance = client.IframeInstance().Load(new Dictionary<string, object?> { ["id"] = "iframe_instance_id", ["account_id"] = "account_id", ["payment_iframe_id"] = "payment_iframe_id" });
```

#### Example: Create

```csharp
var iframeInstance = client.IframeInstance().Create(new Dictionary<string, object?>
{
    ["account_id"] = "example_account_id",  // string
    ["payment_iframe_id"] = "example_payment_iframe_id",  // string
    ["label"] = "example_label",  // string
});
```


### N3D

Create an instance: `var n3D = client.N3D();`


### Record

Create an instance: `var record = client.Record();`

#### Operations

| Method | Description |
| --- | --- |
| `Remove(match)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `id` | `string` |  |


### Subscription

Create an instance: `var subscription = client.Subscription();`

#### Operations

| Method | Description |
| --- | --- |
| `Load(match)` | Load a single entity by match criteria. |
| `Update(data)` | Update an existing entity. |
| `Remove(match)` | Remove the matching entity. |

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
var subscription = client.Subscription().Load(new Dictionary<string, object?> { ["id"] = "subscription_id", ["account_id"] = "account_id" });
```


### ThreeDSecureBrowserAuthenticate

Create an instance: `var threeDSecureBrowserAuthenticate = client.ThreeDSecureBrowserAuthenticate();`

#### Operations

| Method | Description |
| --- | --- |
| `Create(data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `browser` | `Dictionary<string, object?>` |  |
| `card` | `Dictionary<string, object?>` |  |
| `challenge` | `Dictionary<string, object?>` |  |
| `customer` | `object?` |  |
| `purchase` | `Dictionary<string, object?>` |  |
| `serverTransactionID` | `string` | server transaction id |
| `shipping` | `Dictionary<string, object?>` |  |
| `status` | `string` | 3DS Internal status |
| `threeDSecureChallengeIndicator` | `string` |  |
| `threeDSecureId` | `string` | 3DSecure transaction id |
| `trace` | `Dictionary<string, object?>` |  |

#### Example: Create

```csharp
var threeDSecureBrowserAuthenticate = client.ThreeDSecureBrowserAuthenticate().Create(new Dictionary<string, object?>
{
    ["account_id"] = "example_account_id",  // string
    ["resource_id"] = "example_resource_id",  // string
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
| `acsResultUrl` | `object?` | acs result checker url |
| `acsUrl` | `object?` | acs url |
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
| `status` | `string` | The status of the transaction \| Status \| Description \| \| ------------- \| --------------------------------------------- \| \| `APPROVED` \| The transaction was approved \| \| `DECLINED` \| The transaction was declined \| \| `FAILED` \| ??? |
| `timestamp` | `string` |  |
| `trace` | `Dictionary<string, object?>` |  |

#### Example: Load

```csharp
var transactionDetail = client.TransactionDetail().Load(new Dictionary<string, object?> { ["account_id"] = "account_id", ["transaction_id"] = "transaction_id" });
```


### TransactionMeta

Create an instance: `var transactionMeta = client.TransactionMeta();`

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
var transactionMeta = client.TransactionMeta().Create(new Dictionary<string, object?>
{
    ["account_id"] = "example_account_id",  // string
});
```


### Webhook

Create an instance: `var webhook = client.Webhook();`

#### Operations

| Method | Description |
| --- | --- |
| `List(null)` | List entities, optionally matching the given criteria. |
| `Load(match)` | Load a single entity by match criteria. |
| `Create(data)` | Create a new entity with the given data. |
| `Update(data)` | Update an existing entity. |
| `Remove(match)` | Remove the matching entity. |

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
var webhookList = client.Webhook().List(new Dictionary<string, object?> { ["account_id"] = "example" });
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

Features are the extension mechanism. A feature is a C# class extending `BaseFeature`
with hook methods named after pipeline stages (e.g. `PrePoint`,
`PreSpec`). Each method receives the context.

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
├── feature/                    -- Feature implementations
├── utility/                    -- Utility functions and the vendored struct library
└── test/                       -- xUnit test suites
```

The main client class (`BluefinPayconexSDK`, namespace
`BluefinPayconexSdk`) exposes the entity accessors. Reference entity or
utility types directly only when needed.

### Entity state

Entity instances are stateful. After a successful `load`, the entity
stores the returned data and match criteria internally.

```csharp
var iframeInstance = client.IframeInstance();
iframeInstance.Load(new Dictionary<string, object?> { ["account_id"] = "example", ["id"] = "example_id", ["payment_iframe_id"] = "example" });

// iframeInstance.Data() now returns the iframeInstance data from the last Load
// iframeInstance.Match() returns the last match criteria
```

Call `Make()` to create a fresh instance with the same configuration
but no stored state.

### Direct vs entity access

The entity interface handles URL construction, parameter placement,
and response parsing automatically. Use it for the operations each
entity declares.

`Direct()` gives full control over the HTTP request. Use it for
non-standard endpoints, bulk operations, or any path not modelled as
an entity. `Prepare()` builds the request without sending it — useful
for debugging or custom transport.


## Full Reference

See [REFERENCE.md](REFERENCE.md) for complete API reference
documentation including all method signatures, entity field schemas,
and detailed usage examples.
