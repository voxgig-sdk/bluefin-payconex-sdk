# BluefinPayconex C++ SDK



The C++ SDK for the BluefinPayconex API — an entity-oriented
client following idiomatic modern C++ (C++17) conventions.

The SDK exposes the API as semantic **Entities** — for example `client->account()` — each
carrying a small, uniform set of operations (`list`, `load`, `create`, `update`, `remove`) instead of raw URL
paths and query strings. You work with named resources and verbs, which
keeps the cognitive load low. Every value flows through a single dynamic
`sdk::Value` type (a JSON-like variant), so there is no schema-driven code to
regenerate when the API changes.

> Other languages, the CLI, and MCP server live alongside this one — see
> the [top-level README](../README.md).


## Install
The C++ SDK builds from source into a static library, `libsdk.a` — there is no
package to install from a registry.
Vendor the `cpp/` directory into your project (or add the repository as a git
submodule) and build it with `make lib`.
Releases are cut as the git tag `cpp/vX.Y.Z` (see
[Tags](https://github.com/voxgig-sdk/bluefin-payconex-sdk/tags)).

```bash
# Add the SDK as a submodule (or copy the cpp/ directory into your tree).
git submodule add https://github.com/voxgig-sdk/bluefin-payconex-sdk third_party/bluefinpayconex-sdk
make -C third_party/bluefinpayconex-sdk/cpp lib     # builds libsdk.a
```

Then include the umbrella header:

```cpp
#include "core/sdk.hpp"
```

Compile with C++17 and link `libsdk.a`, then the libraries `make -s ldlibs`
prints:

```bash
g++ -std=c++17 -pthread -iquote third_party/bluefinpayconex-sdk/cpp your_app.cpp \
  third_party/bluefinpayconex-sdk/cpp/libsdk.a $(make -s -C third_party/bluefinpayconex-sdk/cpp ldlibs) -o your_app
```


### On Windows

The Makefile's `build`, `clean`, `lib`, and `test` recipes run Unix shell commands: on Windows, run
them from Git Bash or WSL. Its other recipes call the toolchain
directly and run from any shell, and each one names the command it runs.

## Set up with a coding agent

To add this SDK to a project with a coding agent, paste this prompt into
the agent in that project:

```text
Add the PayConex 4 SDK for C++ to this project.
Install it from the release tag at https://github.com/voxgig-sdk/bluefin-payconex-sdk/tags. Its test client is `BluefinPayconexSDK::testSDK()`.
Write one test that builds the test client, which answers from an
in-memory mock with no network or credentials, calls one entity
operation and checks the result. Entity operations return the entity,
not plain data. Run the test until it passes.
Then show me how to build the live client with my API key.
```


## Tutorial: your first API call

This tutorial walks through creating a client.

### 1. Create a client

```cpp
#include <cstdlib>
#include "core/sdk.hpp"

using namespace sdk;

const char* apikey = std::getenv("BLUEFIN_PAYCONEX_APIKEY");
const char* secret = std::getenv("BLUEFIN_PAYCONEX_SECRET");
auto client = std::make_shared<BluefinPayconexSDK>(vmap({
    {"apikey", Value(apikey ? apikey : "")},
    {"secret", Value(secret ? secret : "")},
}));
```

### 2. Load an apikey

ApiKey is nested under account, so provide the `account_id`.
`load()` returns the entity and throws on error; `data()` reads its record.

```cpp
try {
  SdkEntityPtr api_key = client->api_key()->load(vmap({{"account_id", Value("example_account_id")}, {"id", Value("example_id")}}), Value::undef());
  std::cout << Struct::jsonify(api_key->data()) << std::endl;
} catch (const SdkErrorPtr& err) {
  std::cerr << "load failed: " << err->msg << std::endl;
}
```


## Error handling

Entity operations throw `SdkErrorPtr` on failure, so wrap them in `try` / `catch`:

```cpp
try {
  SdkEntityPtr iframe_instance = client->iframe_instance()->load(vmap({{"account_id", Value("example")}, {"id", Value("example_id")}, {"payment_iframe_id", Value("example")}}), Value::undef());
  std::cout << Struct::jsonify(iframe_instance->data()) << std::endl;
} catch (const SdkErrorPtr& err) {
  std::cerr << "load failed: " << err->msg << std::endl;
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
returns the result `Value`. Branch on `ok`; on failure `status` holds the HTTP
status (for error responses) and `err` holds a transport error:

```cpp
Value result = client->direct(vmap({
    {"path", Value("/api/v4/accounts/{accountId}/account-updater/pan/subscribe")},
    {"method", Value("POST")},
    {"params", vmap({{"accountId", Value("example_id")}})},
}));

if (!(getp(result, "ok") == Value(true))) {
  std::cerr << "request failed: " << Helpers::toInt(getp(result, "status")) << " "
            << Struct::jsonify(getp(result, "err")) << std::endl;
}
```


## How-to guides

### Make a direct HTTP request

For endpoints not covered by entity methods:

```cpp
Value result = client->direct(vmap({
    {"path", Value("/api/v4/accounts/{accountId}/account-updater/pan/subscribe")},
    {"method", Value("POST")},
    {"params", vmap({{"accountId", Value("example")}})},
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
    {"path", Value("/api/v4/accounts/{accountId}/account-updater/pan/subscribe")},
    {"method", Value("POST")},
    {"params", vmap({{"accountId", Value("example")}})},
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

// Entity ops return the entity and throw on error.
SdkEntityPtr iframe_instance = client->iframe_instance()->load(vmap({{"id", Value("test01")}, {"account_id", Value("example")}, {"payment_iframe_id", Value("example")}}), Value::undef());
// iframe_instance->data() is the mock response record
std::cout << Struct::jsonify(iframe_instance->data()) << std::endl;
```

You can seed the mock store by passing test options — see the generated
`test/` suite for worked examples.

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

The SDK has no HTTP transport of its own: a client sends nothing until it
is given a `system.fetch`. The entity tests build their live client from
these variables without one, so a live run fails at its first request with
`fetch_no_transport`.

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
| `secret` | `std::string` | API secret for authentication. |
| `base` | `std::string` | Base URL of the API server. |
| `prefix` | `std::string` | URL path prefix prepended to all requests. |
| `suffix` | `std::string` | URL path suffix appended to all requests. |
| `headers` | `Value` | Headers sent with every request. |
| `params` | `Value` | Defaults for the path and query parameters an operation declares, keyed by the model's name or the API's: used where the call and the entity give none, and for the placeholders of a direct request's path. A parameter no operation declares is never sent. |
| `feature` | `Value` | Feature activation flags. |
| `system` | `Value` | System overrides, such as a custom fetch function. |
| `tls` | `Value` | Trust for the transport's TLS: `fingerprint`, the server certificate's SHA-256, bare or colon-paired, or `ca`, a PEM trusted as the authority. Verification stays on. |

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
| `account` | `(entopts) -> std::shared_ptr<AccountEntity>` | Create an Account entity instance. |
| `account_updater_schedule_with_result` | `(entopts) -> std::shared_ptr<AccountUpdaterScheduleWithResultEntity>` | Create an AccountUpdaterScheduleWithResult entity instance. |
| `account_updater_subscription_with_result` | `(entopts) -> std::shared_ptr<AccountUpdaterSubscriptionWithResultEntity>` | Create an AccountUpdaterSubscriptionWithResult entity instance. |
| `account_updater_update` | `(entopts) -> std::shared_ptr<AccountUpdaterUpdateEntity>` | Create an AccountUpdaterUpdate entity instance. |
| `api_key` | `(entopts) -> std::shared_ptr<ApiKeyEntity>` | Create an ApiKey entity instance. |
| `api_key_scope` | `(entopts) -> std::shared_ptr<ApiKeyScopeEntity>` | Create an ApiKeyScope entity instance. |
| `apple_pay_merchant_detail` | `(entopts) -> std::shared_ptr<ApplePayMerchantDetailEntity>` | Create an ApplePayMerchantDetail entity instance. |
| `apple_pay_session` | `(entopts) -> std::shared_ptr<ApplePaySessionEntity>` | Create an ApplePaySession entity instance. |
| `dynamic_descriptor` | `(entopts) -> std::shared_ptr<DynamicDescriptorEntity>` | Create a DynamicDescriptor entity instance. |
| `iframe` | `(entopts) -> std::shared_ptr<IframeEntity>` | Create an Iframe entity instance. |
| `iframe_instance` | `(entopts) -> std::shared_ptr<IframeInstanceEntity>` | Create an IframeInstance entity instance. |
| `n3_d` | `(entopts) -> std::shared_ptr<N3DEntity>` | Create a N3D entity instance. |
| `record` | `(entopts) -> std::shared_ptr<RecordEntity>` | Create a Record entity instance. |
| `subscription` | `(entopts) -> std::shared_ptr<SubscriptionEntity>` | Create a Subscription entity instance. |
| `three_d_secure_browser_authenticate` | `(entopts) -> std::shared_ptr<ThreeDSecureBrowserAuthenticateEntity>` | Create a ThreeDSecureBrowserAuthenticate entity instance. |
| `three_d_secure_browser_init` | `(entopts) -> std::shared_ptr<ThreeDSecureBrowserInitEntity>` | Create a ThreeDSecureBrowserInit entity instance. |
| `transaction_detail` | `(entopts) -> std::shared_ptr<TransactionDetailEntity>` | Create a TransactionDetail entity instance. |
| `transaction_meta` | `(entopts) -> std::shared_ptr<TransactionMetaEntity>` | Create a TransactionMeta entity instance. |
| `webhook` | `(entopts) -> std::shared_ptr<WebhookEntity>` | Create a Webhook entity instance. |

### Entity interface

Each entity has only the operations its model declares; see its section below.

| Method | Signature | Description |
| --- | --- | --- |
| `load` | `(reqmatch, ctrl) -> SdkEntityPtr` | Load a single entity by match criteria. Throws on error. |
| `list` | `(reqmatch, ctrl) -> std::vector<SdkEntityPtr>` | List entities matching the criteria, one per record. Throws on error. |
| `create` | `(reqdata, ctrl) -> SdkEntityPtr` | Create a new entity. Throws on error. |
| `update` | `(reqdata, ctrl) -> SdkEntityPtr` | Update an existing entity. Throws on error. |
| `remove` | `(reqmatch, ctrl) -> SdkEntityPtr` | Remove an entity, which is returned marked as deleted. Throws on error. |
| `data` | `(arg) -> Value` | Get (no arg) or set (with arg) entity data. |
| `match` | `(arg) -> Value` | Get (no arg) or set (with arg) entity match criteria. |
| `make` | `() -> EntityPtr` | Create a new instance with the same options. |
| `getName` | `() -> std::string` | Return the entity name. |

### Result shape

Entity operations return the entity, and `list` a `std::vector` of
entities, one per record; `data()` reads an entity's record. They throw
`sdk::SdkErrorPtr` on error, so wrap calls in `try`/`catch` to handle
failures.

The `direct()` escape hatch never throws — it returns a result `Value`
you branch on via `getp(result, "ok")`:

| Key | Type | Description |
| --- | --- | --- |
| `ok` | `bool` | `true` if the HTTP status is 2xx. |
| `status` | `int` | HTTP status code. |
| `headers` | `Value` | Response headers. |
| `data` | `Value` | Parsed JSON response body. |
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

Create an instance: `auto account = client->account();`

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `id` | `std::string` |  |


### AccountUpdaterScheduleWithResult

Create an instance: `auto account_updater_schedule_with_result = client->account_updater_schedule_with_result();`

#### Operations

| Method | Description |
| --- | --- |
| `list(match, ctrl) -> std::vector<SdkEntityPtr>` | List entities, optionally matching the given criteria: one entity per record. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `createdAt` | `std::string` | When this record was created |
| `enabled` | `bool` | Whether this record is enabled or not |
| `expiry` | `std::string` | The card expiration of the record |
| `id` | `std::string` | The ID of this record |
| `mostRecentUpdate` | `std::map<std::string, Value>` |  |
| `token` | `std::string` | The token that can be used to fetch the real PAN to be updated |
| `type` | `std::string` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `updatedAt` | `std::string` | When this record was updated |

#### Example: List

```cpp
std::vector<SdkEntityPtr> account_updater_schedule_with_result_list = client->account_updater_schedule_with_result()->list(vmap({{"account_id", Value("example")}, {"schedule_id", Value("example")}}), Value::undef());
for (const auto& account_updater_schedule_with_result : account_updater_schedule_with_result_list) {
  std::cout << Struct::jsonify(account_updater_schedule_with_result->data()) << std::endl;
}
```


### AccountUpdaterSubscriptionWithResult

Create an instance: `auto account_updater_subscription_with_result = client->account_updater_subscription_with_result();`

#### Operations

| Method | Description |
| --- | --- |
| `create(data, ctrl) -> SdkEntityPtr` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `account_updater_pan_updates` | `std::vector<Value>` | Details about the subscription to create |
| `createdAt` | `std::string` | When this schedule was created |
| `enabled` | `bool` | Whether this schedule is enabled or not |
| `id` | `std::string` | The ID of the schedule |
| `periodDate` | `std::string` | The date that should be used to calculate when a schedule should run |
| `periodId` | `std::string` | How often a specified action should happen. |
| `records` | `std::vector<Value>` |  |
| `responseFormat` | `std::string` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `std::string` | The ShieldConex template reference |
| `updatedAt` | `std::string` | When this record was last updated |

#### Example: Create

```cpp
SdkEntityPtr account_updater_subscription_with_result = client->account_updater_subscription_with_result()->create(vmap({
    {"account_id", Value("example_account_id")},  // std::string
    {"subscription_id", Value("example_subscription_id")},  // std::string
}), Value::undef());
```


### AccountUpdaterUpdate

Create an instance: `auto account_updater_update = client->account_updater_update();`

#### Operations

| Method | Description |
| --- | --- |
| `list(match, ctrl) -> std::vector<SdkEntityPtr>` | List entities, optionally matching the given criteria: one entity per record. |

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

#### Example: List

```cpp
std::vector<SdkEntityPtr> account_updater_update_list = client->account_updater_update()->list(vmap({{"account_id", Value("example")}, {"update_id", Value("example")}}), Value::undef());
for (const auto& account_updater_update : account_updater_update_list) {
  std::cout << Struct::jsonify(account_updater_update->data()) << std::endl;
}
```


### ApiKey

Create an instance: `auto api_key = client->api_key();`

#### Operations

| Method | Description |
| --- | --- |
| `list(match, ctrl) -> std::vector<SdkEntityPtr>` | List entities, optionally matching the given criteria: one entity per record. |
| `load(match, ctrl) -> SdkEntityPtr` | Load a single entity by match criteria. |
| `create(data, ctrl) -> SdkEntityPtr` | Create a new entity with the given data. |
| `update(data, ctrl) -> SdkEntityPtr` | Update an existing entity. |
| `remove(match, ctrl) -> SdkEntityPtr` | Remove the matching entity, which is returned marked as deleted. |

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
SdkEntityPtr api_key = client->api_key()->load(vmap({{"id", Value("api_key_id")}, {"account_id", Value("account_id")}}), Value::undef());
std::cout << Struct::jsonify(api_key->data()) << std::endl;
```

#### Example: List

```cpp
std::vector<SdkEntityPtr> api_key_list = client->api_key()->list(vmap({{"account_id", Value("example")}}), Value::undef());
for (const auto& api_key : api_key_list) {
  std::cout << Struct::jsonify(api_key->data()) << std::endl;
}
```

#### Example: Create

```cpp
SdkEntityPtr api_key = client->api_key()->create(vmap({
    {"account_id", Value("example_account_id")},  // std::string
    {"label", Value("example_label")},  // std::string
    {"scopes", vlist()},  // std::vector<Value>
}), Value::undef());
```


### ApiKeyScope

Create an instance: `auto api_key_scope = client->api_key_scope();`

#### Operations

| Method | Description |
| --- | --- |
| `list(match, ctrl) -> std::vector<SdkEntityPtr>` | List entities, optionally matching the given criteria: one entity per record. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `category` | `std::string` | Scoped category |
| `description` | `std::string` | A short description for the scope |
| `enabled` | `bool` | Indicates if the scope is enabled. |
| `level` | `int64_t` | The scopes level. |
| `scope` | `std::string` | \| **Scope** \| **Description** \| \|---------------------------------------\|------------------------------------\| \| `pcx:account_updater:results:read` \|View Account Updater results \| \| `pcx:account_updater:schedules:create` \|Create an… |

#### Example: List

```cpp
std::vector<SdkEntityPtr> api_key_scope_list = client->api_key_scope()->list(Value::undef(), Value::undef());
for (const auto& api_key_scope : api_key_scope_list) {
  std::cout << Struct::jsonify(api_key_scope->data()) << std::endl;
}
```


### ApplePayMerchantDetail

Create an instance: `auto apple_pay_merchant_detail = client->apple_pay_merchant_detail();`

#### Operations

| Method | Description |
| --- | --- |
| `load(match, ctrl) -> SdkEntityPtr` | Load a single entity by match criteria. |
| `create(data, ctrl) -> SdkEntityPtr` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `domains` | `std::vector<Value>` | The list of domains registered with ApplePay |
| `merchantUrl` | `std::string` | The Merchant URL |
| `partnerMerchantName` | `std::string` | The display name of the merchant |
| `payconexAccountId` | `std::string` | The Account ID of the account that made the request |

#### Example: Load

```cpp
SdkEntityPtr apple_pay_merchant_detail = client->apple_pay_merchant_detail()->load(vmap({{"account_id", Value(1)}}), Value::undef());
std::cout << Struct::jsonify(apple_pay_merchant_detail->data()) << std::endl;
```

#### Example: Create

```cpp
SdkEntityPtr apple_pay_merchant_detail = client->apple_pay_merchant_detail()->create(vmap({
    {"account_id", Value(1)},  // int64_t
    {"domains", vlist()},  // std::vector<Value>
}), Value::undef());
```


### ApplePaySession

Create an instance: `auto apple_pay_session = client->apple_pay_session();`

#### Operations

| Method | Description |
| --- | --- |
| `create(data, ctrl) -> SdkEntityPtr` | Create a new entity with the given data. |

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
SdkEntityPtr apple_pay_session = client->apple_pay_session()->create(vmap({
    {"account_id", Value(1)},  // int64_t
    {"referrer", Value("example_referrer")},  // std::string
}), Value::undef());
```


### DynamicDescriptor

Create an instance: `auto dynamic_descriptor = client->dynamic_descriptor();`

#### Operations

| Method | Description |
| --- | --- |
| `list(match, ctrl) -> std::vector<SdkEntityPtr>` | List entities, optionally matching the given criteria: one entity per record. |
| `load(match, ctrl) -> SdkEntityPtr` | Load a single entity by match criteria. |
| `create(data, ctrl) -> SdkEntityPtr` | Create a new entity with the given data. |
| `update(data, ctrl) -> SdkEntityPtr` | Update an existing entity. |
| `remove(match, ctrl) -> SdkEntityPtr` | Remove the matching entity, which is returned marked as deleted. |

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
SdkEntityPtr dynamic_descriptor = client->dynamic_descriptor()->load(vmap({{"id", Value("dynamic_descriptor_id")}, {"account_id", Value("account_id")}}), Value::undef());
std::cout << Struct::jsonify(dynamic_descriptor->data()) << std::endl;
```

#### Example: List

```cpp
std::vector<SdkEntityPtr> dynamic_descriptor_list = client->dynamic_descriptor()->list(vmap({{"account_id", Value("example")}}), Value::undef());
for (const auto& dynamic_descriptor : dynamic_descriptor_list) {
  std::cout << Struct::jsonify(dynamic_descriptor->data()) << std::endl;
}
```

#### Example: Create

```cpp
SdkEntityPtr dynamic_descriptor = client->dynamic_descriptor()->create(vmap({
    {"account_id", Value("example_account_id")},  // std::string
    {"city", Value("example_city")},  // std::string
    {"descriptor", Value("example_descriptor")},  // std::string
    {"name", Value("example_name")},  // std::string
    {"state", Value("example_state")},  // std::string
}), Value::undef());
```


### Iframe

Create an instance: `auto iframe = client->iframe();`

#### Operations

| Method | Description |
| --- | --- |
| `list(match, ctrl) -> std::vector<SdkEntityPtr>` | List entities, optionally matching the given criteria: one entity per record. |
| `load(match, ctrl) -> SdkEntityPtr` | Load a single entity by match criteria. |
| `create(data, ctrl) -> SdkEntityPtr` | Create a new entity with the given data. |
| `update(data, ctrl) -> SdkEntityPtr` | Update an existing entity. |
| `remove(match, ctrl) -> SdkEntityPtr` | Remove the matching entity, which is returned marked as deleted. |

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
SdkEntityPtr iframe = client->iframe()->load(vmap({{"account_id", Value("account_id")}, {"iframe_id", Value("iframe_id")}}), Value::undef());
std::cout << Struct::jsonify(iframe->data()) << std::endl;
```

#### Example: List

```cpp
std::vector<SdkEntityPtr> iframe_list = client->iframe()->list(vmap({{"account_id", Value("example")}}), Value::undef());
for (const auto& iframe : iframe_list) {
  std::cout << Struct::jsonify(iframe->data()) << std::endl;
}
```

#### Example: Create

```cpp
SdkEntityPtr iframe = client->iframe()->create(vmap({
    {"account_id", Value("example_account_id")},  // std::string
    {"allowedParentDomains", vlist()},  // std::vector<Value>
    {"allowedPaymentMethods", vlist()},  // std::vector<Value>
    {"label", Value("example_label")},  // std::string
}), Value::undef());
```


### IframeInstance

Create an instance: `auto iframe_instance = client->iframe_instance();`

#### Operations

| Method | Description |
| --- | --- |
| `load(match, ctrl) -> SdkEntityPtr` | Load a single entity by match criteria. |
| `create(data, ctrl) -> SdkEntityPtr` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `amount` | `std::string` | The amount that the payment iFrame is for |
| `currency` | `std::string` |  |
| `customer` | `std::map<std::string, Value>` |  |
| `id` | `std::string` |  |
| `initializeTransaction` | `bool` | Make a tranaction init in the background |
| `label` | `std::string` | A word or short phrase that describes the iframe instance. |
| `language` | `std::string` |  |
| `reference` | `std::string` | Merchant reference. |
| `timeout` | `double` | timeout in seconds |
| `tokens` | `std::vector<Value>` |  |

#### Example: Load

```cpp
SdkEntityPtr iframe_instance = client->iframe_instance()->load(vmap({{"id", Value("iframe_instance_id")}, {"account_id", Value("account_id")}, {"payment_iframe_id", Value("payment_iframe_id")}}), Value::undef());
std::cout << Struct::jsonify(iframe_instance->data()) << std::endl;
```

#### Example: Create

```cpp
SdkEntityPtr iframe_instance = client->iframe_instance()->create(vmap({
    {"account_id", Value("example_account_id")},  // std::string
    {"payment_iframe_id", Value("example_payment_iframe_id")},  // std::string
    {"label", Value("example_label")},  // std::string
}), Value::undef());
```


### N3D

Create an instance: `auto n3_d = client->n3_d();`


### Record

Create an instance: `auto record = client->record();`

#### Operations

| Method | Description |
| --- | --- |
| `remove(match, ctrl) -> SdkEntityPtr` | Remove the matching entity, which is returned marked as deleted. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `id` | `std::string` |  |


### Subscription

Create an instance: `auto subscription = client->subscription();`

#### Operations

| Method | Description |
| --- | --- |
| `load(match, ctrl) -> SdkEntityPtr` | Load a single entity by match criteria. |
| `update(data, ctrl) -> SdkEntityPtr` | Update an existing entity. |
| `remove(match, ctrl) -> SdkEntityPtr` | Remove the matching entity, which is returned marked as deleted. |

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
SdkEntityPtr subscription = client->subscription()->load(vmap({{"id", Value("subscription_id")}, {"account_id", Value("account_id")}}), Value::undef());
std::cout << Struct::jsonify(subscription->data()) << std::endl;
```


### ThreeDSecureBrowserAuthenticate

Create an instance: `auto three_d_secure_browser_authenticate = client->three_d_secure_browser_authenticate();`

#### Operations

| Method | Description |
| --- | --- |
| `create(data, ctrl) -> SdkEntityPtr` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `browser` | `std::map<std::string, Value>` |  |
| `card` | `std::map<std::string, Value>` |  |
| `challenge` | `std::map<std::string, Value>` |  |
| `customer` | `Value` |  |
| `purchase` | `std::map<std::string, Value>` |  |
| `serverTransactionID` | `std::string` | server transaction id |
| `shipping` | `std::map<std::string, Value>` |  |
| `status` | `std::string` | 3DS Internal status |
| `threeDSecureChallengeIndicator` | `std::string` |  |
| `threeDSecureId` | `std::string` | 3DSecure transaction id |
| `trace` | `std::map<std::string, Value>` |  |

#### Example: Create

```cpp
SdkEntityPtr three_d_secure_browser_authenticate = client->three_d_secure_browser_authenticate()->create(vmap({
    {"account_id", Value("example_account_id")},  // std::string
    {"resource_id", Value("example_resource_id")},  // std::string
}), Value::undef());
```


### ThreeDSecureBrowserInit

Create an instance: `auto three_d_secure_browser_init = client->three_d_secure_browser_init();`

#### Operations

| Method | Description |
| --- | --- |
| `create(data, ctrl) -> SdkEntityPtr` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `acsResultUrl` | `Value` | acs result checker url |
| `acsUrl` | `Value` | acs url |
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
SdkEntityPtr three_d_secure_browser_init = client->three_d_secure_browser_init()->create(vmap({
    {"account_id", Value("example_account_id")},  // std::string
    {"expiry", Value("example_expiry")},  // std::string
    {"pan", Value("example_pan")},  // std::string
}), Value::undef());
```


### TransactionDetail

Create an instance: `auto transaction_detail = client->transaction_detail();`

#### Operations

| Method | Description |
| --- | --- |
| `load(match, ctrl) -> SdkEntityPtr` | Load a single entity by match criteria. |
| `update(data, ctrl) -> SdkEntityPtr` | Update an existing entity. |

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
| `status` | `std::string` | The status of the transaction \| Status \| Description \| \| ------------- \| --------------------------------------------- \| \| `APPROVED` \| The transaction was approved \| \| `DECLINED` \| The transaction was declined \| \| `FAILED` \| ??? |
| `timestamp` | `std::string` |  |
| `trace` | `std::map<std::string, Value>` |  |

#### Example: Load

```cpp
SdkEntityPtr transaction_detail = client->transaction_detail()->load(vmap({{"account_id", Value("account_id")}, {"transaction_id", Value("transaction_id")}}), Value::undef());
std::cout << Struct::jsonify(transaction_detail->data()) << std::endl;
```


### TransactionMeta

Create an instance: `auto transaction_meta = client->transaction_meta();`

#### Operations

| Method | Description |
| --- | --- |
| `create(data, ctrl) -> SdkEntityPtr` | Create a new entity with the given data. |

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
SdkEntityPtr transaction_meta = client->transaction_meta()->create(vmap({
    {"account_id", Value("example_account_id")},  // std::string
}), Value::undef());
```


### Webhook

Create an instance: `auto webhook = client->webhook();`

#### Operations

| Method | Description |
| --- | --- |
| `list(match, ctrl) -> std::vector<SdkEntityPtr>` | List entities, optionally matching the given criteria: one entity per record. |
| `load(match, ctrl) -> SdkEntityPtr` | Load a single entity by match criteria. |
| `create(data, ctrl) -> SdkEntityPtr` | Create a new entity with the given data. |
| `update(data, ctrl) -> SdkEntityPtr` | Update an existing entity. |
| `remove(match, ctrl) -> SdkEntityPtr` | Remove the matching entity, which is returned marked as deleted. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `event` | `std::string` |  |
| `id` | `std::string` |  |
| `url` | `std::string` | Where we should sent a notification about updates |

#### Example: Load

```cpp
SdkEntityPtr webhook = client->webhook()->load(vmap({{"id", Value("webhook_id")}, {"account_id", Value("account_id")}}), Value::undef());
std::cout << Struct::jsonify(webhook->data()) << std::endl;
```

#### Example: List

```cpp
std::vector<SdkEntityPtr> webhook_list = client->webhook()->list(vmap({{"account_id", Value("example")}}), Value::undef());
for (const auto& webhook : webhook_list) {
  std::cout << Struct::jsonify(webhook->data()) << std::endl;
}
```

#### Example: Create

```cpp
SdkEntityPtr webhook = client->webhook()->create(vmap({
    {"account_id", Value("example_account_id")},  // std::string
    {"event", Value("example_event")},  // std::string
    {"url", Value("example_url")},  // std::string
}), Value::undef());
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

Features are the extension mechanism. A feature is a class derived from
`Feature` that overrides a method per pipeline stage (e.g. `prePoint`,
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

### Data as `Value`

The C++ SDK uses a single dynamic `sdk::Value` type (a JSON-like variant
over string / number / bool / list / map) throughout rather than generated
typed structs. This mirrors the dynamic nature of the API and keeps the
SDK flexible: code that works with `sdk::Value` needs no regeneration
when the API schema changes. The typed models in
`bluefinpayconex_types.hpp` follow the schema only when the
SDK is regenerated.

Build maps with `sdk::vmap({{"key", sdk::Value("v")}})` and lists with
`sdk::vlist({...})`; read fields back with `sdk::getp(value, "key")`. Use
`sdk::to_map()` to safely coerce a value that should be a map, and
`sdk::Struct::jsonify(value)` to render it as JSON.

### Directory structure

```
cpp/
├── core/                        -- Runtime type graph, config, generated client
├── entity/                      -- Per-entity client headers
├── feature/                     -- Feature implementations
├── utility/                     -- Operation pipeline, a source per utility, + vendored struct
├── test/                        -- Test suites
├── Makefile                     -- Builds libsdk.a and runs the tests (C++17)
└── VERSION                      -- SDK version
```

Include the umbrella header `core/sdk.hpp` to pull in the whole SDK: the
runtime types, the pipeline utilities, the vendored struct, the generated
config, the per-entity clients and the generated `BluefinPayconexSDK`
client class, and link `libsdk.a`, which holds the pipeline utilities' code.
Everything lives in the `sdk` namespace.

### Entity state

Entity instances are stateful. After a successful `load`, the entity
stores the returned data and match criteria internally.

```cpp
auto iframe_instance = client->iframe_instance();
iframe_instance->load(vmap({{"account_id", Value("example")}, {"id", Value("example_id")}, {"payment_iframe_id", Value("example")}}), Value::undef());

// iframe_instance->data() now returns the iframe_instance data from the last load
// iframe_instance->match() returns the last match criteria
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
