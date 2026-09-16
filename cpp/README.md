# BluefinPayconex C++ SDK



The C++ SDK for the BluefinPayconex API — a header-only,
entity-oriented client following idiomatic modern C++ (C++17) conventions.

The SDK exposes the API as capitalised, semantic **Entities** — for example `client->account_updater()` — each
carrying a small, uniform set of operations (`list`, `load`, `create`, `update`, `remove`) instead of raw URL
paths and query strings. You work with named resources and verbs, which
keeps the cognitive load low. Every value flows through a single dynamic
`sdk::Value` type (a JSON-like variant), so there is no schema-driven code to
regenerate when the API changes.

> Other languages, the CLI, and MCP server live alongside this one — see
> the [top-level README](../README.md).


## Install
The C++ SDK is **header-only** — there is no package to install
from a registry. Vendor the `cpp/` directory into your project (or add the
repository as a git submodule) and put it on your compiler's include path.
Releases are cut as the git tag `cpp/vX.Y.Z` (see
[Releases](https://github.com/voxgig-sdk/bluefin-payconex-sdk/releases)).

```bash
# Add the SDK as a submodule (or copy the cpp/ directory into your tree).
git submodule add <repo-url> third_party/bluefinpayconex-sdk
```

Then include the umbrella header and compile with C++17:

```cpp
#include "core/sdk.hpp"
```

```bash
g++ -std=c++17 -Ithird_party/bluefinpayconex-sdk/cpp your_app.cpp -o your_app
```


## Tutorial: your first API call

This tutorial walks through creating a client, listing entities, and
loading a specific record.

### 1. Create a client

```cpp
#include <cstdlib>
#include "core/sdk.hpp"

using namespace sdk;

const char* apikey = std::getenv("BLUEFIN_PAYCONEX_APIKEY");
auto client = std::make_shared<BluefinPayconexSDK>(vmap({
    {"apikey", Value(apikey ? apikey : "")},
}));
```

### 3. Load an accountupdatersubscriptionwithresult

AccountUpdaterSubscriptionWithResult is nested under account, so provide the `account_id`.
`load()` returns the bare record and throws on error.

```cpp
try {
  Value account_updater_subscription_with_result = client->account_updater_subscription_with_result()->load(vmap({{"account_id", Value("example_account_id")}, {"subscription_id", Value("example_subscription_id")}}), Value::undef());
  std::cout << Struct::jsonify(account_updater_subscription_with_result) << std::endl;
} catch (const SdkErrorPtr& err) {
  std::cerr << "load failed: " << err->msg << std::endl;
}
```

### 4. Create, update, and remove

```cpp
// Remove
client->account_updater()->remove(vmap({{"account_id", Value("example_account_id")}, {"subscription_id", Value("example_subscription_id")}}), Value::undef());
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

```cpp
Value result = client->direct(vmap({
    {"path", Value("/api/resource/{id}")},
    {"method", Value("GET")},
    {"params", vmap({{"id", Value("example")}})},
}));

if (getp(result, "ok") == Value(true)) {
  std::cout << Helpers::toInt(getp(result, "status")) << std::endl;  // 200
  std::cout << Struct::jsonify(getp(result, "data")) << std::endl;   // response body
} else {
  // A non-2xx response carries status + data (the error body); a
  // transport-level failure carries err instead. Only one is present.
  std::cerr << Helpers::toInt(getp(result, "status")) << " "
            << Struct::jsonify(getp(result, "err")) << std::endl;
}
```

`direct()` is the escape hatch: it never throws — branch on
`getp(result, "ok")`.

### Prepare a request without sending it

```cpp
// prepare() returns the fetch definition and throws on error.
Value fetchdef = client->prepare(vmap({
    {"path", Value("/api/resource/{id}")},
    {"method", Value("DELETE")},
    {"params", vmap({{"id", Value("example")}})},
}));

std::cout << Struct::stringify(getp(fetchdef, "url")) << std::endl;
std::cout << Struct::stringify(getp(fetchdef, "method")) << std::endl;
std::cout << Struct::jsonify(getp(fetchdef, "headers")) << std::endl;
```

### Use test mode

Create a mock client for unit testing — no server required. The test
feature installs an in-memory mock transport:

```cpp
auto client = BluefinPayconexSDK::testSDK();

// Entity ops return the bare record and throw on error.
Value three_d_secure_status = client->three_d_secure_status()->load(Value::undef(), Value::undef());
// three_d_secure_status contains the mock response record
std::cout << Struct::jsonify(three_d_secure_status) << std::endl;
```

You can seed the mock store by passing test options — see the generated
`test/` suite for worked examples.

### Run live tests

Create a `.env.local` file at the project root:

```
BLUEFIN_PAYCONEX_TEST_LIVE=TRUE
BLUEFIN_PAYCONEX_APIKEY=<your-key>
```

Then build and run the test suite:

```bash
cd cpp && make test
```


## Reference

### BluefinPayconexSDK

```cpp
#include "core/sdk.hpp"

using namespace sdk;

auto client = std::make_shared<BluefinPayconexSDK>(options);
```

Creates a new SDK client. `options` is an `sdk::Value` map.

| Option | Type | Description |
| --- | --- | --- |
| `apikey` | `std::string` | API key for authentication. |
| `base` | `std::string` | Base URL of the API server. |
| `prefix` | `std::string` | URL path prefix prepended to all requests. |
| `suffix` | `std::string` | URL path suffix appended to all requests. |
| `feature` | `Value` | Feature activation flags. |
| `system` | `Value` | System overrides. |

### testSDK

```cpp
auto client = BluefinPayconexSDK::testSDK(testopts, sdkopts);
```

Creates a test-mode client with mock transport. Both arguments may be
`Value::undef()`; a no-arg `BluefinPayconexSDK::testSDK()` overload is
also provided.

### BluefinPayconexSDK methods

| Method | Signature | Description |
| --- | --- | --- |
| `optionsMap` | `() -> Value` | Deep copy of current SDK options. |
| `getUtility` | `() -> UtilityPtr` | Copy of the SDK utility object. |
| `prepare` | `(fetchargs) -> Value` | Build an HTTP request definition without sending. Throws on error. |
| `direct` | `(fetchargs) -> Value` | Build and send an HTTP request. Returns a result Value (branch on `ok`). |
| `account_updater` | `(entopts) -> std::shared_ptr<AccountUpdaterEntity>` | Create an AccountUpdater entity instance. |
| `account_updater_schedule` | `(entopts) -> std::shared_ptr<AccountUpdaterScheduleEntity>` | Create an AccountUpdaterSchedule entity instance. |
| `account_updater_schedule_with_result` | `(entopts) -> std::shared_ptr<AccountUpdaterScheduleWithResultEntity>` | Create an AccountUpdaterScheduleWithResult entity instance. |
| `account_updater_subscription_with_result` | `(entopts) -> std::shared_ptr<AccountUpdaterSubscriptionWithResultEntity>` | Create an AccountUpdaterSubscriptionWithResult entity instance. |
| `account_updater_update` | `(entopts) -> std::shared_ptr<AccountUpdaterUpdateEntity>` | Create an AccountUpdaterUpdate entity instance. |
| `api_key` | `(entopts) -> std::shared_ptr<ApiKeyEntity>` | Create an ApiKey entity instance. |
| `apple_pay_merchant_detail` | `(entopts) -> std::shared_ptr<ApplePayMerchantDetailEntity>` | Create an ApplePayMerchantDetail entity instance. |
| `apple_pay_session` | `(entopts) -> std::shared_ptr<ApplePaySessionEntity>` | Create an ApplePaySession entity instance. |
| `dynamic_descriptor` | `(entopts) -> std::shared_ptr<DynamicDescriptorEntity>` | Create a DynamicDescriptor entity instance. |
| `i_frame_create_instance` | `(entopts) -> std::shared_ptr<IFrameCreateInstanceEntity>` | Create an IFrameCreateInstance entity instance. |
| `i_frame_instance` | `(entopts) -> std::shared_ptr<IFrameInstanceEntity>` | Create an IFrameInstance entity instance. |
| `iframe` | `(entopts) -> std::shared_ptr<IframeEntity>` | Create an Iframe entity instance. |
| `init` | `(entopts) -> std::shared_ptr<InitEntity>` | Create an Init entity instance. |
| `list_api_key_scopes_entry` | `(entopts) -> std::shared_ptr<ListApiKeyScopesEntryEntity>` | Create a ListApiKeyScopesEntry entity instance. |
| `payment_iframe` | `(entopts) -> std::shared_ptr<PaymentIframeEntity>` | Create a PaymentIframe entity instance. |
| `three_d_secure_auth` | `(entopts) -> std::shared_ptr<ThreeDSecureAuthEntity>` | Create a ThreeDSecureAuth entity instance. |
| `three_d_secure_browser_init` | `(entopts) -> std::shared_ptr<ThreeDSecureBrowserInitEntity>` | Create a ThreeDSecureBrowserInit entity instance. |
| `three_d_secure_status` | `(entopts) -> std::shared_ptr<ThreeDSecureStatusEntity>` | Create a ThreeDSecureStatus entity instance. |
| `transaction_detail` | `(entopts) -> std::shared_ptr<TransactionDetailEntity>` | Create a TransactionDetail entity instance. |
| `webhook` | `(entopts) -> std::shared_ptr<WebhookEntity>` | Create a Webhook entity instance. |

### Entity interface

All entities share the same interface.

| Method | Signature | Description |
| --- | --- | --- |
| `load` | `(reqmatch, ctrl) -> Value` | Load a single entity by match criteria. Throws on error. |
| `list` | `(reqmatch, ctrl) -> Value` | List entities matching the criteria (a Value list). Throws on error. |
| `create` | `(reqdata, ctrl) -> Value` | Create a new entity. Throws on error. |
| `update` | `(reqdata, ctrl) -> Value` | Update an existing entity. Throws on error. |
| `remove` | `(reqmatch, ctrl) -> Value` | Remove an entity. Throws on error. |
| `data` | `(arg) -> Value` | Get (no arg) or set (with arg) entity data. |
| `match` | `(arg) -> Value` | Get (no arg) or set (with arg) entity match criteria. |
| `make` | `() -> EntityPtr` | Create a new instance with the same options. |
| `getName` | `() -> std::string` | Return the entity name. |

### Result shape

Entity operations return the bare result data (a map `Value` for
single-entity ops, a list `Value` for `list`) and throw
`sdk::SdkErrorPtr` on error. Wrap calls in `try`/`catch` to handle
failures.

The `direct()` escape hatch never throws — it returns a result `Value`
you branch on via `getp(result, "ok")`:

| Key | Type | Description |
| --- | --- | --- |
| `ok` | `bool` | `true` if the HTTP status is 2xx. |
| `status` | `int` | HTTP status code. |
| `headers` | `Value` | Response headers. |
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

Create an instance: `auto account_updater = client->account_updater();`

#### Operations

| Method | Description |
| --- | --- |
| `remove(match, ctrl)` | Remove the matching entity. |


### AccountUpdaterSchedule

Create an instance: `auto account_updater_schedule = client->account_updater_schedule();`

#### Operations

| Method | Description |
| --- | --- |
| `create(data, ctrl)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `enabled` | `bool` | Whether the schedule is enabled or disabled |
| `periodDate` | `std::string` | The date that should be used for calculating when a token should be sent to card_sync |
| `periodId` | `std::string` | How often a specified action should happen. |
| `responseFormat` | `std::string` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `tokens` | `std::vector<Value>` |  |

#### Example: Create

```cpp
Value account_updater_schedule = client->account_updater_schedule()->create(vmap({
    {"account_id", Value("example_account_id")},  // std::string
    {"periodId", Value("example_periodId")},  // std::string
    {"tokens", vlist()},  // std::vector<Value>
}), Value::undef());
```


### AccountUpdaterScheduleWithResult

Create an instance: `auto account_updater_schedule_with_result = client->account_updater_schedule_with_result();`

#### Operations

| Method | Description |
| --- | --- |
| `create(data, ctrl)` | Create a new entity with the given data. |
| `list(match, ctrl)` | List entities, optionally matching the given criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `cards` | `std::vector<Value>` |  |
| `createdAt` | `std::string` | When this record was created |
| `enabled` | `bool` | Whether the schedule is enabled or disabled |
| `expiry` | `std::string` | The card expiration of the record |
| `id` | `std::string` | The ID of this record |
| `mostRecentUpdate` | `std::map<std::string, Value>` |  |
| `periodDate` | `std::string` | The date that should be used for calculating when a token should be sent to card_sync |
| `periodId` | `std::string` | How often a specified action should happen. |
| `responseFormat` | `std::string` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `token` | `std::string` | The token that can be used to fetch the real PAN to be updated |
| `tokens` | `std::vector<Value>` |  |
| `type` | `std::string` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `updatedAt` | `std::string` | When this record was updated |

#### Example: List

```cpp
Value account_updater_schedule_with_results = client->account_updater_schedule_with_result()->list(Value::undef(), Value::undef());
```

#### Example: Create

```cpp
Value account_updater_schedule_with_result = client->account_updater_schedule_with_result()->create(vmap({
    {"account_id", Value("example_account_id")},  // std::string
    {"cards", vlist()},  // std::vector<Value>
    {"createdAt", Value("example_createdAt")},  // std::string
    {"id", Value("example_id")},  // std::string
    {"periodId", Value("example_periodId")},  // std::string
    {"token", Value("example_token")},  // std::string
    {"tokens", vlist()},  // std::vector<Value>
    {"type", Value("example_type")},  // std::string
    {"updatedAt", Value("example_updatedAt")},  // std::string
}), Value::undef());
```


### AccountUpdaterSubscriptionWithResult

Create an instance: `auto account_updater_subscription_with_result = client->account_updater_subscription_with_result();`

#### Operations

| Method | Description |
| --- | --- |
| `create(data, ctrl)` | Create a new entity with the given data. |
| `load(match, ctrl)` | Load a single entity by match criteria. |
| `update(data, ctrl)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `createdAt` | `std::string` | When this schedule was created |
| `enabled` | `bool` | Whether this schedule is enabled or not |
| `id` | `std::string` | The ID of the schedule |
| `periodDate` | `std::string` | The date that should be used to calculate when a schedule should run |
| `periodId` | `std::string` | How often a specified action should happen. |
| `records` | `std::vector<Value>` |  |
| `responseFormat` | `std::string` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `std::string` | The ShieldConex template reference |
| `updatedAt` | `std::string` | When this record was last updated |

#### Example: Load

```cpp
Value account_updater_subscription_with_result = client->account_updater_subscription_with_result()->load(vmap({{"account_id", Value("account_id")}, {"subscription_id", Value("subscription_id")}}), Value::undef());
```

#### Example: Create

```cpp
Value account_updater_subscription_with_result = client->account_updater_subscription_with_result()->create(vmap({
    {"account_id", Value("example_account_id")},  // std::string
    {"subscription_id", Value("example_subscription_id")},  // std::string
}), Value::undef());
```


### AccountUpdaterUpdate

Create an instance: `auto account_updater_update = client->account_updater_update();`

#### Operations

| Method | Description |
| --- | --- |
| `load(match, ctrl)` | Load a single entity by match criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `accountUpdaterScheduleRecordId` | `std::string` | The Account Updater Schedule record associated with this update |
| `format` | `std::string` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `id` | `std::string` | The ID of this specific update |
| `newExpiry` | `std::string` | The new expiry that was fetched from the Account Updater |
| `newToken` | `std::string` | The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, or a raw PAN, depending on the requested format) |
| `oldExpiry` | `std::string` | The old expiry from before the update happened |
| `oldToken` | `std::string` | The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, depending on how the schedule was created) |
| `recurringSchedules` | `std::vector<Value>` | The list of PayConex recurring schedules associated with this update |
| `status` | `std::string` | The status that was returned for a specific update request from the AccountUpdater Service. |
| `updateId` | `std::string` | The ID linking updates together |
| `updatedAt` | `std::string` | The time that the record was updated at |

#### Example: Load

```cpp
Value account_updater_update = client->account_updater_update()->load(vmap({{"id", Value("account_updater_update_id")}, {"account_id", Value("account_id")}}), Value::undef());
```


### ApiKey

Create an instance: `auto api_key = client->api_key();`

#### Operations

| Method | Description |
| --- | --- |
| `create(data, ctrl)` | Create a new entity with the given data. |
| `list(match, ctrl)` | List entities, optionally matching the given criteria. |
| `load(match, ctrl)` | Load a single entity by match criteria. |
| `remove(match, ctrl)` | Remove the matching entity. |
| `update(data, ctrl)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `accounts` | `std::vector<Value>` |  |
| `enabled` | `bool` | Indicates if the key is enabled. |
| `expiresAt` | `std::string` | Timestamp at which point this API Key will expire. |
| `expiresIn` | `std::string` | How long this key should live for. |
| `id` | `std::string` | The ID of this APIKey |
| `label` | `std::string` | A word or short phrase that describes an API Key. |
| `methods` | `std::vector<Value>` |  |
| `scopes` | `std::vector<Value>` |  |
| `secret` | `std::string` | Secret Key. |

#### Example: Load

```cpp
Value api_key = client->api_key()->load(vmap({{"id", Value("api_key_id")}, {"account_id", Value("account_id")}}), Value::undef());
```

#### Example: List

```cpp
Value api_keys = client->api_key()->list(Value::undef(), Value::undef());
```

#### Example: Create

```cpp
Value api_key = client->api_key()->create(vmap({
    {"account_id", Value("example_account_id")},  // std::string
}), Value::undef());
```


### ApplePayMerchantDetail

Create an instance: `auto apple_pay_merchant_detail = client->apple_pay_merchant_detail();`

#### Operations

| Method | Description |
| --- | --- |
| `create(data, ctrl)` | Create a new entity with the given data. |
| `list(match, ctrl)` | List entities, optionally matching the given criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `domains` | `std::vector<Value>` | The list of domains registered with ApplePay |
| `merchantUrl` | `std::string` | The Merchant URL |
| `partnerMerchantName` | `std::string` | The display name of the merchant |
| `payconexAccountId` | `std::string` | The Account ID of the account that made the request |

#### Example: List

```cpp
Value apple_pay_merchant_details = client->apple_pay_merchant_detail()->list(Value::undef(), Value::undef());
```

#### Example: Create

```cpp
Value apple_pay_merchant_detail = client->apple_pay_merchant_detail()->create(vmap({
    {"account_id", Value(1)},  // int64_t
    {"domains", vlist()},  // std::vector<Value>
    {"merchantUrl", Value("example_merchantUrl")},  // std::string
    {"payconexAccountId", Value("example_payconexAccountId")},  // std::string
}), Value::undef());
```


### ApplePaySession

Create an instance: `auto apple_pay_session = client->apple_pay_session();`

#### Operations

| Method | Description |
| --- | --- |
| `create(data, ctrl)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `displayName` | `std::string` | The name that will be printed on the button |
| `display_name` | `std::string` | The name to be displayed on the payment sheet |
| `domainName` | `std::string` | The domain that requested the payment session |
| `epochTimestamp` | `int64_t` | The timestamp for when the session was requested |
| `expiresAt` | `int64_t` | When the session expires |
| `merchantIdentifier` | `std::string` | The Base64 representation of the merhchant identifier |
| `merchantSessionIdentifier` | `std::string` | The identifier for the current session |
| `nonce` | `int64_t` | A unique nonce |
| `operationalAnalyticsIdentifier` | `std::string` | Identifier for Apple Analytics |
| `referrer` | `std::string` | The domain that the button will be loaded on |
| `retries` | `int64_t` | The number of retries |
| `signature` | `std::string` | The signature returned by Apple |

#### Example: Create

```cpp
Value apple_pay_session = client->apple_pay_session()->create(vmap({
    {"account_id", Value(1)},  // int64_t
    {"referrer", Value("example_referrer")},  // std::string
}), Value::undef());
```


### DynamicDescriptor

Create an instance: `auto dynamic_descriptor = client->dynamic_descriptor();`

#### Operations

| Method | Description |
| --- | --- |
| `create(data, ctrl)` | Create a new entity with the given data. |
| `list(match, ctrl)` | List entities, optionally matching the given criteria. |
| `load(match, ctrl)` | Load a single entity by match criteria. |
| `remove(match, ctrl)` | Remove the matching entity. |
| `update(data, ctrl)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `city` | `std::string` | City for the dynamic descriptor |
| `descriptor` | `std::string` | Descriptor content |
| `id` | `std::string` | The Alphanumeric ID of the dynamic descriptor |
| `name` | `std::string` | Name of the dynamic descriptor |
| `state` | `std::string` |  |

#### Example: Load

```cpp
Value dynamic_descriptor = client->dynamic_descriptor()->load(vmap({{"id", Value("dynamic_descriptor_id")}, {"account_id", Value("account_id")}}), Value::undef());
```

#### Example: List

```cpp
Value dynamic_descriptors = client->dynamic_descriptor()->list(Value::undef(), Value::undef());
```

#### Example: Create

```cpp
Value dynamic_descriptor = client->dynamic_descriptor()->create(vmap({
    {"account_id", Value("example_account_id")},  // std::string
}), Value::undef());
```


### IFrameCreateInstance

Create an instance: `auto i_frame_create_instance = client->i_frame_create_instance();`

#### Operations

| Method | Description |
| --- | --- |
| `create(data, ctrl)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `amount` | `std::string` | The amount that the payment iFrame is for |
| `currency` | `std::string` |  |
| `customer` | `std::map<std::string, Value>` |  |
| `initializeTransaction` | `bool` | Make a tranaction init in the background |
| `label` | `std::string` | A word or short phrase that describes the iframe instance. |
| `language` | `std::string` |  |
| `reference` | `std::string` | Merchant reference. |
| `timeout` | `double` | timeout in seconds |
| `tokens` | `std::vector<Value>` |  |

#### Example: Create

```cpp
Value i_frame_create_instance = client->i_frame_create_instance()->create(vmap({
    {"account_id", Value("example_account_id")},  // std::string
    {"payment_iframe_id", Value("example_payment_iframe_id")},  // std::string
    {"label", Value("example_label")},  // std::string
}), Value::undef());
```


### IFrameInstance

Create an instance: `auto i_frame_instance = client->i_frame_instance();`

#### Operations

| Method | Description |
| --- | --- |
| `load(match, ctrl)` | Load a single entity by match criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `id` | `std::string` |  |

#### Example: Load

```cpp
Value i_frame_instance = client->i_frame_instance()->load(vmap({{"id", Value("i_frame_instance_id")}, {"account_id", Value("account_id")}, {"payment_iframe_id", Value("payment_iframe_id")}}), Value::undef());
```


### Iframe

Create an instance: `auto iframe = client->iframe();`

#### Operations

| Method | Description |
| --- | --- |
| `create(data, ctrl)` | Create a new entity with the given data. |
| `list(match, ctrl)` | List entities, optionally matching the given criteria. |
| `load(match, ctrl)` | Load a single entity by match criteria. |
| `update(data, ctrl)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `achSettings` | `std::map<std::string, Value>` |  |
| `allowedParentDomains` | `std::vector<Value>` | Only load the iframe if the parent page's domain matches one of the values. |
| `allowedPaymentMethods` | `std::vector<Value>` |  |
| `cardSettings` | `std::map<std::string, Value>` |  |
| `clickToPaySettings` | `std::map<std::string, Value>` | Settings for Click to Pay |
| `currency` | `std::string` |  |
| `id` | `std::string` |  |
| `label` | `std::string` | A word or short phrase that describes the iframe instance. |
| `language` | `std::string` | The language to render the payment form in |
| `timeout` | `double` | timeout in seconds |

#### Example: Load

```cpp
Value iframe = client->iframe()->load(vmap({{"account_id", Value("account_id")}, {"iframe_id", Value("iframe_id")}}), Value::undef());
```

#### Example: List

```cpp
Value iframes = client->iframe()->list(Value::undef(), Value::undef());
```

#### Example: Create

```cpp
Value iframe = client->iframe()->create(vmap({
    {"account_id", Value("example_account_id")},  // std::string
    {"allowedParentDomains", vlist()},  // std::vector<Value>
    {"allowedPaymentMethods", vlist()},  // std::vector<Value>
    {"label", Value("example_label")},  // std::string
}), Value::undef());
```


### Init

Create an instance: `auto init = client->init();`

#### Operations

| Method | Description |
| --- | --- |
| `create(data, ctrl)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `customer` | `std::map<std::string, Value>` |  |
| `description` | `std::string` |  |
| `items` | `std::vector<Value>` |  |
| `level2` | `std::map<std::string, Value>` |  |
| `level3` | `std::map<std::string, Value>` |  |
| `shippingAddress` | `std::map<std::string, Value>` |  |
| `trace` | `std::map<std::string, Value>` |  |

#### Example: Create

```cpp
Value init = client->init()->create(vmap({
    {"account_id", Value("example_account_id")},  // std::string
    {"shippingAddress", vmap()},  // std::map<std::string, Value>
}), Value::undef());
```


### ListApiKeyScopesEntry

Create an instance: `auto list_api_key_scopes_entry = client->list_api_key_scopes_entry();`

#### Operations

| Method | Description |
| --- | --- |
| `list(match, ctrl)` | List entities, optionally matching the given criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `category` | `std::string` | Scoped category |
| `description` | `std::string` | A short description for the scope |
| `enabled` | `bool` | Indicates if the scope is enabled. |
| `level` | `int64_t` | The scopes level. |
| `scope` | `std::string` | | **Scope** | **Description** | |---------------------------------------|------------------------------------| | `pcx:account_updater:results:read` |View Account Updater results | | `pcx:account_updater:schedules:create` |Create an Account… |

#### Example: List

```cpp
Value list_api_key_scopes_entrys = client->list_api_key_scopes_entry()->list(Value::undef(), Value::undef());
```


### PaymentIframe

Create an instance: `auto payment_iframe = client->payment_iframe();`

#### Operations

| Method | Description |
| --- | --- |
| `remove(match, ctrl)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `id` | `std::string` |  |


### ThreeDSecureAuth

Create an instance: `auto three_d_secure_auth = client->three_d_secure_auth();`

#### Operations

| Method | Description |
| --- | --- |
| `create(data, ctrl)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `browser` | `std::map<std::string, Value>` |  |
| `card` | `std::map<std::string, Value>` |  |
| `customer` | `std::map<std::string, Value>` |  |
| `form` | `Value` |  |
| `purchase` | `std::map<std::string, Value>` |  |
| `responseCode` | `std::string` | Response code |
| `responseMessage` | `std::string` | Response Message |
| `shipping` | `std::map<std::string, Value>` |  |
| `threeDSecureChallengeIndicator` | `std::string` |  |
| `trace` | `std::map<std::string, Value>` |  |
| `transactionID` | `std::string` | 3D Secure Id |

#### Example: Create

```cpp
Value three_d_secure_auth = client->three_d_secure_auth()->create(vmap({
    {"3_d_id", Value("example_3_d_id")},  // std::string
    {"account_id", Value("example_account_id")},  // std::string
    {"browser", vmap()},  // std::map<std::string, Value>
    {"card", vmap()},  // std::map<std::string, Value>
    {"purchase", vmap()},  // std::map<std::string, Value>
    {"shipping", vmap()},  // std::map<std::string, Value>
}), Value::undef());
```


### ThreeDSecureBrowserInit

Create an instance: `auto three_d_secure_browser_init = client->three_d_secure_browser_init();`

#### Operations

| Method | Description |
| --- | --- |
| `create(data, ctrl)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `acsResultUrl` | `std::string` | acs result checker url |
| `acsUrl` | `std::string` | acs url |
| `cvv` | `std::string` |  |
| `expiry` | `std::string` | The expiration date of the card |
| `pan` | `std::string` |  |
| `paymentDetailsReference` | `std::string` | This is a reference to your payment details, separate to your Bluefin Payment token reference |
| `serverTransactionID` | `std::string` | server transaction id |
| `status` | `std::string` | 3DS Internal status |
| `threeDSecureData` | `std::string` | Acs method base 64 encoded url and token |
| `threeDSecureId` | `std::string` | 3DSecure transaction id |

#### Example: Create

```cpp
Value three_d_secure_browser_init = client->three_d_secure_browser_init()->create(vmap({
    {"account_id", Value("example_account_id")},  // std::string
    {"expiry", Value("example_expiry")},  // std::string
    {"pan", Value("example_pan")},  // std::string
}), Value::undef());
```


### ThreeDSecureStatus

Create an instance: `auto three_d_secure_status = client->three_d_secure_status();`

#### Operations

| Method | Description |
| --- | --- |
| `load(match, ctrl)` | Load a single entity by match criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `error` | `std::map<std::string, Value>` |  |
| `info` | `std::map<std::string, Value>` |  |
| `serverTransactionID` | `std::string` | server transaction id |
| `status` | `std::string` | 3DS Internal status |
| `threeDSecure` | `std::map<std::string, Value>` |  |
| `threeDSecureId` | `std::string` | 3DSecure transaction id |

#### Example: Load

```cpp
Value three_d_secure_status = client->three_d_secure_status()->load(vmap({{"3_d_id", Value("3_d_id")}, {"account_id", Value("account_id")}}), Value::undef());
```


### TransactionDetail

Create an instance: `auto transaction_detail = client->transaction_detail();`

#### Operations

| Method | Description |
| --- | --- |
| `load(match, ctrl)` | Load a single entity by match criteria. |
| `update(data, ctrl)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `amounts` | `std::map<std::string, Value>` |  |
| `auth` | `std::map<std::string, Value>` |  |
| `card` | `std::map<std::string, Value>` | Details about the card used for the transaction |
| `customer` | `std::map<std::string, Value>` |  |
| `description` | `std::string` |  |
| `id` | `std::string` | Transaction id. |
| `items` | `std::vector<Value>` |  |
| `level2` | `std::map<std::string, Value>` |  |
| `level3` | `std::map<std::string, Value>` |  |
| `overrides` | `std::map<std::string, Value>` |  |
| `shippingAddress` | `std::map<std::string, Value>` |  |
| `status` | `std::string` | The status of the transaction | Status | Description | | ------------- | --------------------------------------------- | | `APPROVED` | The transaction was approved | | `DECLINED` | The transaction was declined | | `FAILED` | ??? |
| `timestamp` | `std::string` |  |
| `trace` | `std::map<std::string, Value>` |  |

#### Example: Load

```cpp
Value transaction_detail = client->transaction_detail()->load(vmap({{"account_id", Value("account_id")}, {"transaction_id", Value("transaction_id")}}), Value::undef());
```


### Webhook

Create an instance: `auto webhook = client->webhook();`

#### Operations

| Method | Description |
| --- | --- |
| `create(data, ctrl)` | Create a new entity with the given data. |
| `list(match, ctrl)` | List entities, optionally matching the given criteria. |
| `load(match, ctrl)` | Load a single entity by match criteria. |
| `remove(match, ctrl)` | Remove the matching entity. |
| `update(data, ctrl)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `event` | `std::string` |  |
| `id` | `std::string` |  |
| `url` | `std::string` | Where we should sent a notification about updates |

#### Example: Load

```cpp
Value webhook = client->webhook()->load(vmap({{"id", Value("webhook_id")}, {"account_id", Value("account_id")}}), Value::undef());
```

#### Example: List

```cpp
Value webhooks = client->webhook()->list(Value::undef(), Value::undef());
```

#### Example: Create

```cpp
Value webhook = client->webhook()->create(vmap({
    {"account_id", Value("example_account_id")},  // std::string
    {"event", Value("example_event")},  // std::string
    {"url", Value("example_url")},  // std::string
}), Value::undef());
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

### Data as `Value`

The C++ SDK uses a single dynamic `sdk::Value` type (a JSON-like variant
over string / number / bool / list / map) throughout rather than generated
typed structs. This mirrors the dynamic nature of the API and keeps the
SDK flexible — no code generation is needed when the API schema changes.

Build maps with `sdk::vmap({{"key", sdk::Value("v")}})` and lists with
`sdk::vlist({...})`; read fields back with `sdk::getp(value, "key")`. Use
`sdk::to_map()` to safely coerce a value that should be a map, and
`sdk::Struct::jsonify(value)` to render it as JSON.

### Directory structure

```
cpp/
├── core/                        -- Runtime type graph, config, generated client
├── entity/                      -- Per-entity client headers
├── feature/                     -- Built-in features (Base, Test, Log, ...)
├── utility/                     -- Operation pipeline + vendored struct library
├── test/                        -- Test suites
├── Makefile                     -- Build & run the tests (C++17)
└── VERSION                      -- SDK version
```

Include the umbrella header `core/sdk.hpp` to pull in the whole SDK: the
runtime types, the pipeline utilities, the vendored struct, the generated
config, the per-entity clients and the generated `BluefinPayconexSDK`
client class. Everything lives in the `sdk` namespace.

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
