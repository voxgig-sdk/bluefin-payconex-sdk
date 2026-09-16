# BluefinPayconex C SDK



The C SDK for the BluefinPayconex API — an entity-oriented client following idiomatic C conventions (explicit structs, function-pointer vtables, and a trailing `PNError**` out-param for errors).

The SDK exposes the API as capitalised, semantic **Entities** — for example `bluefinpayconex_account_updater(client, NULL)` — each
carrying a small, uniform set of operations (`list`, `load`, `create`, `update`, `remove`) instead of raw URL
paths and query strings. You work with named resources and verbs, which
keeps the cognitive load low.

> Other languages, the CLI, and MCP server live alongside this one — see
> the [top-level README](../README.md).


## Install
C has no central package registry — a release is the git tag
(`c/vX.Y.Z`, see [Releases](https://github.com/voxgig-sdk/bluefin-payconex-sdk/releases)). Build from a
source checkout with the bundled `Makefile`; the voxgig struct library is
vendored under `utility/struct`, so there are no external dependencies to
fetch:

```bash
cd c && make          # builds libsdk.a
cd c && make test     # builds + runs the test binaries
```

Link your program against `libsdk.a` and include `core/api.h`:

```bash
cc -I c/core -I c/utility/struct \
   myapp.c c/libsdk.a -lm -o myapp
```


## Tutorial: your first API call

This tutorial walks through creating a client, listing entities, and
loading a specific record.

### 1. Create a client

```c
#include "core/api.h"

BluefinPayconexSDK* client = bluefinpayconex_sdk_new(cmap(1,
    "apikey", v_str(getenv("BLUEFIN_PAYCONEX_APIKEY"))));
PNError* err = NULL;
```

### 3. Load an accountupdatersubscriptionwithresult

AccountUpdaterSubscriptionWithResult is nested under account, so provide the `account_id`.
`load()` returns the bare record and sets `*err` on failure.

```c
Entity* account_updater_subscription_with_result = bluefinpayconex_account_updater_subscription_with_result(client, NULL);
voxgig_value* account_updater_subscription_with_result_rec = account_updater_subscription_with_result->vt->load(account_updater_subscription_with_result, cmap(2, "account_id", v_str("example_account_id"), "subscription_id", v_str("example_subscription_id")), NULL, &err);
if (err) {
    fprintf(stderr, "load failed: %s\n", err->msg);
} else {
    printf("%s\n", voxgig_to_json(account_updater_subscription_with_result_rec));
}
```

### 4. Create, update, and remove

```c
Entity* account_updater = bluefinpayconex_account_updater(client, NULL);
// Remove
account_updater->vt->remove(account_updater, cmap(2, "account_id", v_str("example_account_id"), "subscription_id", v_str("example_subscription_id")), NULL, &err);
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

For endpoints not covered by entity operations:

```c
PNError* err = NULL;
voxgig_value* result = sdk_direct(client, cmap(3,
    "path", v_str("/api/resource/{id}"),
    "method", v_str("GET"),
    "params", cmap(1, "id", v_str("example"))), &err);

if (voxgig_as_bool(getp(result, "ok"))) {
    printf("%lld\n", (long long)to_int(getp(result, "status")));  // 200
    printf("%s\n", voxgig_to_json(getp(result, "data")));         // response body
} else {
    // A non-2xx response carries status + data (the error body); a
    // transport-level failure carries err instead. Only one is present.
    printf("%s\n", voxgig_to_json(getp(result, "err")));
}
```

`sdk_direct()` never sets `*err` for a non-2xx response — it always returns
a result map you branch on via `getp(result, "ok")`.

### Prepare a request without sending it

```c
PNError* err = NULL;
voxgig_value* fetchdef = sdk_prepare(client, cmap(3,
    "path", v_str("/api/resource/{id}"),
    "method", v_str("DELETE"),
    "params", cmap(1, "id", v_str("example"))), &err);

printf("%s\n", get_str(fetchdef, "url"));
printf("%s\n", get_str(fetchdef, "method"));
printf("%s\n", voxgig_to_json(getp(fetchdef, "headers")));
```

### Use test mode

Create a mock client for unit testing — no server required:

```c
BluefinPayconexSDK* client = test_sdk(NULL, NULL);
PNError* err = NULL;

// Entity ops return the bare record and set *err on failure.
Entity* three_d_secure_status = bluefinpayconex_three_d_secure_status(client, NULL);
voxgig_value* three_d_secure_status_rec = three_d_secure_status->vt->load(three_d_secure_status, NULL, NULL, &err);
// three_d_secure_status_rec contains the mock response record
```

### Use a custom fetch function

Replace the HTTP transport with your own function (the same shape the test
transport uses):

```c
static voxgig_value* mock_fetch(void* ud, voxgig_value* args) {
    (void)ud; (void)args;
    return cmap(4,
        "status", v_num(200),
        "statusText", v_str("OK"),
        "headers", v_map(),
        "json", json_thunk(cmap(1, "id", v_str("mock01"))));
}

BluefinPayconexSDK* client = bluefinpayconex_sdk_new(cmap(2,
    "base", v_str("http://localhost:8080"),
    "system", cmap(1, "fetch", vfn(mock_fetch, NULL))));
```

### Point at a different server

Override the base URL to reach a local or staging server:

```c
BluefinPayconexSDK* client = bluefinpayconex_sdk_new(cmap(1,
    "base", v_str("http://localhost:8080")));
```

### Run live tests

Create a `.env.local` file at the project root:

```
BLUEFIN_PAYCONEX_TEST_LIVE=TRUE
BLUEFIN_PAYCONEX_APIKEY=<your-key>
```

Then run:

```bash
cd c && make test
```


## Reference

### BluefinPayconexSDK

```c
#include "core/api.h"

BluefinPayconexSDK* client = bluefinpayconex_sdk_new(options);
```

Creates a new SDK client. `options` is a `voxgig_value*` map (`NULL` for
none) carrying any of the following keys:

| Option | Value type | Description |
| --- | --- | --- |
| `apikey` | `string` | API key for authentication. |
| `base` | `string` | Base URL of the API server. |
| `prefix` | `string` | URL path prefix prepended to all requests. |
| `suffix` | `string` | URL path suffix appended to all requests. |
| `feature` | `map` | Feature activation flags. |
| `system` | `map` | System overrides (e.g. a custom `fetch`). |

### test_sdk

```c
BluefinPayconexSDK* client = test_sdk(testopts, sdkopts);
```

Creates a test-mode client with mock transport. Both arguments may be
`NULL`.

### BluefinPayconexSDK functions

| Function | Signature | Description |
| --- | --- | --- |
| `sdk_prepare` | `(BluefinPayconexSDK*, fetchargs, PNError**) -> voxgig_value*` | Build an HTTP request definition without sending. |
| `sdk_direct` | `(BluefinPayconexSDK*, fetchargs, PNError**) -> voxgig_value*` | Build and send an HTTP request. Returns a result map (branch on `ok`). |
| `bluefinpayconex_account_updater` | `(BluefinPayconexSDK*, entopts) -> Entity*` | Create an AccountUpdater entity instance. |
| `bluefinpayconex_account_updater_schedule` | `(BluefinPayconexSDK*, entopts) -> Entity*` | Create an AccountUpdaterSchedule entity instance. |
| `bluefinpayconex_account_updater_schedule_with_result` | `(BluefinPayconexSDK*, entopts) -> Entity*` | Create an AccountUpdaterScheduleWithResult entity instance. |
| `bluefinpayconex_account_updater_subscription_with_result` | `(BluefinPayconexSDK*, entopts) -> Entity*` | Create an AccountUpdaterSubscriptionWithResult entity instance. |
| `bluefinpayconex_account_updater_update` | `(BluefinPayconexSDK*, entopts) -> Entity*` | Create an AccountUpdaterUpdate entity instance. |
| `bluefinpayconex_api_key` | `(BluefinPayconexSDK*, entopts) -> Entity*` | Create an ApiKey entity instance. |
| `bluefinpayconex_apple_pay_merchant_detail` | `(BluefinPayconexSDK*, entopts) -> Entity*` | Create an ApplePayMerchantDetail entity instance. |
| `bluefinpayconex_apple_pay_session` | `(BluefinPayconexSDK*, entopts) -> Entity*` | Create an ApplePaySession entity instance. |
| `bluefinpayconex_dynamic_descriptor` | `(BluefinPayconexSDK*, entopts) -> Entity*` | Create a DynamicDescriptor entity instance. |
| `bluefinpayconex_i_frame_create_instance` | `(BluefinPayconexSDK*, entopts) -> Entity*` | Create an IFrameCreateInstance entity instance. |
| `bluefinpayconex_i_frame_instance` | `(BluefinPayconexSDK*, entopts) -> Entity*` | Create an IFrameInstance entity instance. |
| `bluefinpayconex_iframe` | `(BluefinPayconexSDK*, entopts) -> Entity*` | Create an Iframe entity instance. |
| `bluefinpayconex_init` | `(BluefinPayconexSDK*, entopts) -> Entity*` | Create an Init entity instance. |
| `bluefinpayconex_list_api_key_scopes_entry` | `(BluefinPayconexSDK*, entopts) -> Entity*` | Create a ListApiKeyScopesEntry entity instance. |
| `bluefinpayconex_payment_iframe` | `(BluefinPayconexSDK*, entopts) -> Entity*` | Create a PaymentIframe entity instance. |
| `bluefinpayconex_three_d_secure_auth` | `(BluefinPayconexSDK*, entopts) -> Entity*` | Create a ThreeDSecureAuth entity instance. |
| `bluefinpayconex_three_d_secure_browser_init` | `(BluefinPayconexSDK*, entopts) -> Entity*` | Create a ThreeDSecureBrowserInit entity instance. |
| `bluefinpayconex_three_d_secure_status` | `(BluefinPayconexSDK*, entopts) -> Entity*` | Create a ThreeDSecureStatus entity instance. |
| `bluefinpayconex_transaction_detail` | `(BluefinPayconexSDK*, entopts) -> Entity*` | Create a TransactionDetail entity instance. |
| `bluefinpayconex_webhook` | `(BluefinPayconexSDK*, entopts) -> Entity*` | Create a Webhook entity instance. |

### Entity interface (vtable)

All entities share the same `EntityVT` vtable, reached via `e->vt->...`.

| Method | Signature | Description |
| --- | --- | --- |
| `load` | `(Entity*, reqmatch, ctrl, PNError**) -> voxgig_value*` | Load a single entity by match criteria. |
| `list` | `(Entity*, reqmatch, ctrl, PNError**) -> voxgig_value*` | List entities matching the criteria (a List). |
| `create` | `(Entity*, reqdata, ctrl, PNError**) -> voxgig_value*` | Create a new entity. |
| `update` | `(Entity*, reqdata, ctrl, PNError**) -> voxgig_value*` | Update an existing entity. |
| `remove` | `(Entity*, reqmatch, ctrl, PNError**) -> voxgig_value*` | Remove an entity. |
| `data` | `(Entity*, args) -> voxgig_value*` | Get entity data (pass a map to set). |
| `matchv` | `(Entity*, args) -> voxgig_value*` | Get entity match criteria (pass a map to set). |
| `make` | `(Entity*) -> Entity*` | Create a new instance with the same options. |
| `get_name` | `(Entity*) -> const char*` | Return the entity name. |

### Result shape

Entity operations return the bare result data (a `voxgig_value` map for
single-entity ops, a List for `list`) and set `*err` to a `PNError*` on
failure. Always initialise `PNError* err = NULL;` and check it after the
call.

The `sdk_direct()` escape hatch never sets `*err` for a non-2xx response —
it returns a result map you branch on via `getp(result, "ok")`:

| Key | Type | Description |
| --- | --- | --- |
| `ok` | `bool` | `true` if the HTTP status is 2xx. |
| `status` | `number` | HTTP status code. |
| `headers` | `map` | Response headers. |
| `data` | `any` | Parsed JSON response body. |

On error, `ok` is `false` and `err` carries the error value.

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

Create an instance: `Entity* account_updater = bluefinpayconex_account_updater(client, NULL);`

#### Operations

| Method | Description |
| --- | --- |
| `vt->remove(e, reqmatch, ctrl, &err)` | Remove the matching entity. |


### AccountUpdaterSchedule

Create an instance: `Entity* account_updater_schedule = bluefinpayconex_account_updater_schedule(client, NULL);`

#### Operations

| Method | Description |
| --- | --- |
| `vt->create(e, reqdata, ctrl, &err)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `enabled` | `bool` | Whether the schedule is enabled or disabled |
| `periodDate` | `char*` | The date that should be used for calculating when a token should be sent to card_sync |
| `periodId` | `char*` | How often a specified action should happen. |
| `responseFormat` | `char*` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `tokens` | `voxgig_value* (list)` |  |

#### Example: Create

```c
Entity* account_updater_schedule = bluefinpayconex_account_updater_schedule(client, NULL);
voxgig_value* account_updater_schedule_rec = account_updater_schedule->vt->create(account_updater_schedule, cmap(3,
    "account_id", v_str("example_account_id"),  // char*
    "periodId", v_str("example_periodId"),  // char*
    "tokens", v_list())  // voxgig_value* (list)
, NULL, &err);
```


### AccountUpdaterScheduleWithResult

Create an instance: `Entity* account_updater_schedule_with_result = bluefinpayconex_account_updater_schedule_with_result(client, NULL);`

#### Operations

| Method | Description |
| --- | --- |
| `vt->create(e, reqdata, ctrl, &err)` | Create a new entity with the given data. |
| `vt->list(e, reqmatch, ctrl, &err)` | List entities, optionally matching the given criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `cards` | `voxgig_value* (list)` |  |
| `createdAt` | `char*` | When this record was created |
| `enabled` | `bool` | Whether the schedule is enabled or disabled |
| `expiry` | `char*` | The card expiration of the record |
| `id` | `char*` | The ID of this record |
| `mostRecentUpdate` | `voxgig_value* (map)` |  |
| `periodDate` | `char*` | The date that should be used for calculating when a token should be sent to card_sync |
| `periodId` | `char*` | How often a specified action should happen. |
| `responseFormat` | `char*` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `token` | `char*` | The token that can be used to fetch the real PAN to be updated |
| `tokens` | `voxgig_value* (list)` |  |
| `type` | `char*` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `updatedAt` | `char*` | When this record was updated |

#### Example: List

```c
Entity* account_updater_schedule_with_result = bluefinpayconex_account_updater_schedule_with_result(client, NULL);
voxgig_value* account_updater_schedule_with_results = account_updater_schedule_with_result->vt->list(account_updater_schedule_with_result, NULL, NULL, &err);
```

#### Example: Create

```c
Entity* account_updater_schedule_with_result = bluefinpayconex_account_updater_schedule_with_result(client, NULL);
voxgig_value* account_updater_schedule_with_result_rec = account_updater_schedule_with_result->vt->create(account_updater_schedule_with_result, cmap(9,
    "account_id", v_str("example_account_id"),  // char*
    "cards", v_list(),  // voxgig_value* (list)
    "createdAt", v_str("example_createdAt"),  // char*
    "id", v_str("example_id"),  // char*
    "periodId", v_str("example_periodId"),  // char*
    "token", v_str("example_token"),  // char*
    "tokens", v_list(),  // voxgig_value* (list)
    "type", v_str("example_type"),  // char*
    "updatedAt", v_str("example_updatedAt"))  // char*
, NULL, &err);
```


### AccountUpdaterSubscriptionWithResult

Create an instance: `Entity* account_updater_subscription_with_result = bluefinpayconex_account_updater_subscription_with_result(client, NULL);`

#### Operations

| Method | Description |
| --- | --- |
| `vt->create(e, reqdata, ctrl, &err)` | Create a new entity with the given data. |
| `vt->load(e, reqmatch, ctrl, &err)` | Load a single entity by match criteria. |
| `vt->update(e, reqdata, ctrl, &err)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `createdAt` | `char*` | When this schedule was created |
| `enabled` | `bool` | Whether this schedule is enabled or not |
| `id` | `char*` | The ID of the schedule |
| `periodDate` | `char*` | The date that should be used to calculate when a schedule should run |
| `periodId` | `char*` | How often a specified action should happen. |
| `records` | `voxgig_value* (list)` |  |
| `responseFormat` | `char*` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `char*` | The ShieldConex template reference |
| `updatedAt` | `char*` | When this record was last updated |

#### Example: Load

```c
Entity* account_updater_subscription_with_result = bluefinpayconex_account_updater_subscription_with_result(client, NULL);
voxgig_value* account_updater_subscription_with_result_rec = account_updater_subscription_with_result->vt->load(account_updater_subscription_with_result, cmap(2, "account_id", v_str("account_id"), "subscription_id", v_str("subscription_id")), NULL, &err);
```

#### Example: Create

```c
Entity* account_updater_subscription_with_result = bluefinpayconex_account_updater_subscription_with_result(client, NULL);
voxgig_value* account_updater_subscription_with_result_rec = account_updater_subscription_with_result->vt->create(account_updater_subscription_with_result, cmap(2,
    "account_id", v_str("example_account_id"),  // char*
    "subscription_id", v_str("example_subscription_id"))  // char*
, NULL, &err);
```


### AccountUpdaterUpdate

Create an instance: `Entity* account_updater_update = bluefinpayconex_account_updater_update(client, NULL);`

#### Operations

| Method | Description |
| --- | --- |
| `vt->load(e, reqmatch, ctrl, &err)` | Load a single entity by match criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `accountUpdaterScheduleRecordId` | `char*` | The Account Updater Schedule record associated with this update |
| `format` | `char*` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `id` | `char*` | The ID of this specific update |
| `newExpiry` | `char*` | The new expiry that was fetched from the Account Updater |
| `newToken` | `char*` | The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, or a raw PAN, depending on the requested format) |
| `oldExpiry` | `char*` | The old expiry from before the update happened |
| `oldToken` | `char*` | The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, depending on how the schedule was created) |
| `recurringSchedules` | `voxgig_value* (list)` | The list of PayConex recurring schedules associated with this update |
| `status` | `char*` | The status that was returned for a specific update request from the AccountUpdater Service. |
| `updateId` | `char*` | The ID linking updates together |
| `updatedAt` | `char*` | The time that the record was updated at |

#### Example: Load

```c
Entity* account_updater_update = bluefinpayconex_account_updater_update(client, NULL);
voxgig_value* account_updater_update_rec = account_updater_update->vt->load(account_updater_update, cmap(2, "id", v_str("account_updater_update_id"), "account_id", v_str("account_id")), NULL, &err);
```


### ApiKey

Create an instance: `Entity* api_key = bluefinpayconex_api_key(client, NULL);`

#### Operations

| Method | Description |
| --- | --- |
| `vt->create(e, reqdata, ctrl, &err)` | Create a new entity with the given data. |
| `vt->list(e, reqmatch, ctrl, &err)` | List entities, optionally matching the given criteria. |
| `vt->load(e, reqmatch, ctrl, &err)` | Load a single entity by match criteria. |
| `vt->remove(e, reqmatch, ctrl, &err)` | Remove the matching entity. |
| `vt->update(e, reqdata, ctrl, &err)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `accounts` | `voxgig_value* (list)` |  |
| `enabled` | `bool` | Indicates if the key is enabled. |
| `expiresAt` | `char*` | Timestamp at which point this API Key will expire. |
| `expiresIn` | `char*` | How long this key should live for. |
| `id` | `char*` | The ID of this APIKey |
| `label` | `char*` | A word or short phrase that describes an API Key. |
| `methods` | `voxgig_value* (list)` |  |
| `scopes` | `voxgig_value* (list)` |  |
| `secret` | `char*` | Secret Key. |

#### Example: Load

```c
Entity* api_key = bluefinpayconex_api_key(client, NULL);
voxgig_value* api_key_rec = api_key->vt->load(api_key, cmap(2, "id", v_str("api_key_id"), "account_id", v_str("account_id")), NULL, &err);
```

#### Example: List

```c
Entity* api_key = bluefinpayconex_api_key(client, NULL);
voxgig_value* api_keys = api_key->vt->list(api_key, NULL, NULL, &err);
```

#### Example: Create

```c
Entity* api_key = bluefinpayconex_api_key(client, NULL);
voxgig_value* api_key_rec = api_key->vt->create(api_key, cmap(1,
    "account_id", v_str("example_account_id"))  // char*
, NULL, &err);
```


### ApplePayMerchantDetail

Create an instance: `Entity* apple_pay_merchant_detail = bluefinpayconex_apple_pay_merchant_detail(client, NULL);`

#### Operations

| Method | Description |
| --- | --- |
| `vt->create(e, reqdata, ctrl, &err)` | Create a new entity with the given data. |
| `vt->list(e, reqmatch, ctrl, &err)` | List entities, optionally matching the given criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `domains` | `voxgig_value* (list)` | The list of domains registered with ApplePay |
| `merchantUrl` | `char*` | The Merchant URL |
| `partnerMerchantName` | `char*` | The display name of the merchant |
| `payconexAccountId` | `char*` | The Account ID of the account that made the request |

#### Example: List

```c
Entity* apple_pay_merchant_detail = bluefinpayconex_apple_pay_merchant_detail(client, NULL);
voxgig_value* apple_pay_merchant_details = apple_pay_merchant_detail->vt->list(apple_pay_merchant_detail, NULL, NULL, &err);
```

#### Example: Create

```c
Entity* apple_pay_merchant_detail = bluefinpayconex_apple_pay_merchant_detail(client, NULL);
voxgig_value* apple_pay_merchant_detail_rec = apple_pay_merchant_detail->vt->create(apple_pay_merchant_detail, cmap(4,
    "account_id", v_num(1),  // int64_t
    "domains", v_list(),  // voxgig_value* (list)
    "merchantUrl", v_str("example_merchantUrl"),  // char*
    "payconexAccountId", v_str("example_payconexAccountId"))  // char*
, NULL, &err);
```


### ApplePaySession

Create an instance: `Entity* apple_pay_session = bluefinpayconex_apple_pay_session(client, NULL);`

#### Operations

| Method | Description |
| --- | --- |
| `vt->create(e, reqdata, ctrl, &err)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `displayName` | `char*` | The name that will be printed on the button |
| `display_name` | `char*` | The name to be displayed on the payment sheet |
| `domainName` | `char*` | The domain that requested the payment session |
| `epochTimestamp` | `int64_t` | The timestamp for when the session was requested |
| `expiresAt` | `int64_t` | When the session expires |
| `merchantIdentifier` | `char*` | The Base64 representation of the merhchant identifier |
| `merchantSessionIdentifier` | `char*` | The identifier for the current session |
| `nonce` | `int64_t` | A unique nonce |
| `operationalAnalyticsIdentifier` | `char*` | Identifier for Apple Analytics |
| `referrer` | `char*` | The domain that the button will be loaded on |
| `retries` | `int64_t` | The number of retries |
| `signature` | `char*` | The signature returned by Apple |

#### Example: Create

```c
Entity* apple_pay_session = bluefinpayconex_apple_pay_session(client, NULL);
voxgig_value* apple_pay_session_rec = apple_pay_session->vt->create(apple_pay_session, cmap(2,
    "account_id", v_num(1),  // int64_t
    "referrer", v_str("example_referrer"))  // char*
, NULL, &err);
```


### DynamicDescriptor

Create an instance: `Entity* dynamic_descriptor = bluefinpayconex_dynamic_descriptor(client, NULL);`

#### Operations

| Method | Description |
| --- | --- |
| `vt->create(e, reqdata, ctrl, &err)` | Create a new entity with the given data. |
| `vt->list(e, reqmatch, ctrl, &err)` | List entities, optionally matching the given criteria. |
| `vt->load(e, reqmatch, ctrl, &err)` | Load a single entity by match criteria. |
| `vt->remove(e, reqmatch, ctrl, &err)` | Remove the matching entity. |
| `vt->update(e, reqdata, ctrl, &err)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `city` | `char*` | City for the dynamic descriptor |
| `descriptor` | `char*` | Descriptor content |
| `id` | `char*` | The Alphanumeric ID of the dynamic descriptor |
| `name` | `char*` | Name of the dynamic descriptor |
| `state` | `char*` |  |

#### Example: Load

```c
Entity* dynamic_descriptor = bluefinpayconex_dynamic_descriptor(client, NULL);
voxgig_value* dynamic_descriptor_rec = dynamic_descriptor->vt->load(dynamic_descriptor, cmap(2, "id", v_str("dynamic_descriptor_id"), "account_id", v_str("account_id")), NULL, &err);
```

#### Example: List

```c
Entity* dynamic_descriptor = bluefinpayconex_dynamic_descriptor(client, NULL);
voxgig_value* dynamic_descriptors = dynamic_descriptor->vt->list(dynamic_descriptor, NULL, NULL, &err);
```

#### Example: Create

```c
Entity* dynamic_descriptor = bluefinpayconex_dynamic_descriptor(client, NULL);
voxgig_value* dynamic_descriptor_rec = dynamic_descriptor->vt->create(dynamic_descriptor, cmap(1,
    "account_id", v_str("example_account_id"))  // char*
, NULL, &err);
```


### IFrameCreateInstance

Create an instance: `Entity* i_frame_create_instance = bluefinpayconex_i_frame_create_instance(client, NULL);`

#### Operations

| Method | Description |
| --- | --- |
| `vt->create(e, reqdata, ctrl, &err)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `amount` | `char*` | The amount that the payment iFrame is for |
| `currency` | `char*` |  |
| `customer` | `voxgig_value* (map)` |  |
| `initializeTransaction` | `bool` | Make a tranaction init in the background |
| `label` | `char*` | A word or short phrase that describes the iframe instance. |
| `language` | `char*` |  |
| `reference` | `char*` | Merchant reference. |
| `timeout` | `double` | timeout in seconds |
| `tokens` | `voxgig_value* (list)` |  |

#### Example: Create

```c
Entity* i_frame_create_instance = bluefinpayconex_i_frame_create_instance(client, NULL);
voxgig_value* i_frame_create_instance_rec = i_frame_create_instance->vt->create(i_frame_create_instance, cmap(3,
    "account_id", v_str("example_account_id"),  // char*
    "payment_iframe_id", v_str("example_payment_iframe_id"),  // char*
    "label", v_str("example_label"))  // char*
, NULL, &err);
```


### IFrameInstance

Create an instance: `Entity* i_frame_instance = bluefinpayconex_i_frame_instance(client, NULL);`

#### Operations

| Method | Description |
| --- | --- |
| `vt->load(e, reqmatch, ctrl, &err)` | Load a single entity by match criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `id` | `char*` |  |

#### Example: Load

```c
Entity* i_frame_instance = bluefinpayconex_i_frame_instance(client, NULL);
voxgig_value* i_frame_instance_rec = i_frame_instance->vt->load(i_frame_instance, cmap(3, "id", v_str("i_frame_instance_id"), "account_id", v_str("account_id"), "payment_iframe_id", v_str("payment_iframe_id")), NULL, &err);
```


### Iframe

Create an instance: `Entity* iframe = bluefinpayconex_iframe(client, NULL);`

#### Operations

| Method | Description |
| --- | --- |
| `vt->create(e, reqdata, ctrl, &err)` | Create a new entity with the given data. |
| `vt->list(e, reqmatch, ctrl, &err)` | List entities, optionally matching the given criteria. |
| `vt->load(e, reqmatch, ctrl, &err)` | Load a single entity by match criteria. |
| `vt->update(e, reqdata, ctrl, &err)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `achSettings` | `voxgig_value* (map)` |  |
| `allowedParentDomains` | `voxgig_value* (list)` | Only load the iframe if the parent page's domain matches one of the values. |
| `allowedPaymentMethods` | `voxgig_value* (list)` |  |
| `cardSettings` | `voxgig_value* (map)` |  |
| `clickToPaySettings` | `voxgig_value* (map)` | Settings for Click to Pay |
| `currency` | `char*` |  |
| `id` | `char*` |  |
| `label` | `char*` | A word or short phrase that describes the iframe instance. |
| `language` | `char*` | The language to render the payment form in |
| `timeout` | `double` | timeout in seconds |

#### Example: Load

```c
Entity* iframe = bluefinpayconex_iframe(client, NULL);
voxgig_value* iframe_rec = iframe->vt->load(iframe, cmap(2, "account_id", v_str("account_id"), "iframe_id", v_str("iframe_id")), NULL, &err);
```

#### Example: List

```c
Entity* iframe = bluefinpayconex_iframe(client, NULL);
voxgig_value* iframes = iframe->vt->list(iframe, NULL, NULL, &err);
```

#### Example: Create

```c
Entity* iframe = bluefinpayconex_iframe(client, NULL);
voxgig_value* iframe_rec = iframe->vt->create(iframe, cmap(4,
    "account_id", v_str("example_account_id"),  // char*
    "allowedParentDomains", v_list(),  // voxgig_value* (list)
    "allowedPaymentMethods", v_list(),  // voxgig_value* (list)
    "label", v_str("example_label"))  // char*
, NULL, &err);
```


### Init

Create an instance: `Entity* init = bluefinpayconex_init(client, NULL);`

#### Operations

| Method | Description |
| --- | --- |
| `vt->create(e, reqdata, ctrl, &err)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `customer` | `voxgig_value* (map)` |  |
| `description` | `char*` |  |
| `items` | `voxgig_value* (list)` |  |
| `level2` | `voxgig_value* (map)` |  |
| `level3` | `voxgig_value* (map)` |  |
| `shippingAddress` | `voxgig_value* (map)` |  |
| `trace` | `voxgig_value* (map)` |  |

#### Example: Create

```c
Entity* init = bluefinpayconex_init(client, NULL);
voxgig_value* init_rec = init->vt->create(init, cmap(2,
    "account_id", v_str("example_account_id"),  // char*
    "shippingAddress", v_map())  // voxgig_value* (map)
, NULL, &err);
```


### ListApiKeyScopesEntry

Create an instance: `Entity* list_api_key_scopes_entry = bluefinpayconex_list_api_key_scopes_entry(client, NULL);`

#### Operations

| Method | Description |
| --- | --- |
| `vt->list(e, reqmatch, ctrl, &err)` | List entities, optionally matching the given criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `category` | `char*` | Scoped category |
| `description` | `char*` | A short description for the scope |
| `enabled` | `bool` | Indicates if the scope is enabled. |
| `level` | `int64_t` | The scopes level. |
| `scope` | `char*` | | **Scope** | **Description** | |---------------------------------------|------------------------------------| | `pcx:account_updater:results:read` |View Account Updater results | | `pcx:account_updater:schedules:create` |Create an Account… |

#### Example: List

```c
Entity* list_api_key_scopes_entry = bluefinpayconex_list_api_key_scopes_entry(client, NULL);
voxgig_value* list_api_key_scopes_entrys = list_api_key_scopes_entry->vt->list(list_api_key_scopes_entry, NULL, NULL, &err);
```


### PaymentIframe

Create an instance: `Entity* payment_iframe = bluefinpayconex_payment_iframe(client, NULL);`

#### Operations

| Method | Description |
| --- | --- |
| `vt->remove(e, reqmatch, ctrl, &err)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `id` | `char*` |  |


### ThreeDSecureAuth

Create an instance: `Entity* three_d_secure_auth = bluefinpayconex_three_d_secure_auth(client, NULL);`

#### Operations

| Method | Description |
| --- | --- |
| `vt->create(e, reqdata, ctrl, &err)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `browser` | `voxgig_value* (map)` |  |
| `card` | `voxgig_value* (map)` |  |
| `customer` | `voxgig_value* (map)` |  |
| `form` | `voxgig_value*` |  |
| `purchase` | `voxgig_value* (map)` |  |
| `responseCode` | `char*` | Response code |
| `responseMessage` | `char*` | Response Message |
| `shipping` | `voxgig_value* (map)` |  |
| `threeDSecureChallengeIndicator` | `char*` |  |
| `trace` | `voxgig_value* (map)` |  |
| `transactionID` | `char*` | 3D Secure Id |

#### Example: Create

```c
Entity* three_d_secure_auth = bluefinpayconex_three_d_secure_auth(client, NULL);
voxgig_value* three_d_secure_auth_rec = three_d_secure_auth->vt->create(three_d_secure_auth, cmap(6,
    "3_d_id", v_str("example_3_d_id"),  // char*
    "account_id", v_str("example_account_id"),  // char*
    "browser", v_map(),  // voxgig_value* (map)
    "card", v_map(),  // voxgig_value* (map)
    "purchase", v_map(),  // voxgig_value* (map)
    "shipping", v_map())  // voxgig_value* (map)
, NULL, &err);
```


### ThreeDSecureBrowserInit

Create an instance: `Entity* three_d_secure_browser_init = bluefinpayconex_three_d_secure_browser_init(client, NULL);`

#### Operations

| Method | Description |
| --- | --- |
| `vt->create(e, reqdata, ctrl, &err)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `acsResultUrl` | `char*` | acs result checker url |
| `acsUrl` | `char*` | acs url |
| `cvv` | `char*` |  |
| `expiry` | `char*` | The expiration date of the card |
| `pan` | `char*` |  |
| `paymentDetailsReference` | `char*` | This is a reference to your payment details, separate to your Bluefin Payment token reference |
| `serverTransactionID` | `char*` | server transaction id |
| `status` | `char*` | 3DS Internal status |
| `threeDSecureData` | `char*` | Acs method base 64 encoded url and token |
| `threeDSecureId` | `char*` | 3DSecure transaction id |

#### Example: Create

```c
Entity* three_d_secure_browser_init = bluefinpayconex_three_d_secure_browser_init(client, NULL);
voxgig_value* three_d_secure_browser_init_rec = three_d_secure_browser_init->vt->create(three_d_secure_browser_init, cmap(3,
    "account_id", v_str("example_account_id"),  // char*
    "expiry", v_str("example_expiry"),  // char*
    "pan", v_str("example_pan"))  // char*
, NULL, &err);
```


### ThreeDSecureStatus

Create an instance: `Entity* three_d_secure_status = bluefinpayconex_three_d_secure_status(client, NULL);`

#### Operations

| Method | Description |
| --- | --- |
| `vt->load(e, reqmatch, ctrl, &err)` | Load a single entity by match criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `error` | `voxgig_value* (map)` |  |
| `info` | `voxgig_value* (map)` |  |
| `serverTransactionID` | `char*` | server transaction id |
| `status` | `char*` | 3DS Internal status |
| `threeDSecure` | `voxgig_value* (map)` |  |
| `threeDSecureId` | `char*` | 3DSecure transaction id |

#### Example: Load

```c
Entity* three_d_secure_status = bluefinpayconex_three_d_secure_status(client, NULL);
voxgig_value* three_d_secure_status_rec = three_d_secure_status->vt->load(three_d_secure_status, cmap(2, "3_d_id", v_str("3_d_id"), "account_id", v_str("account_id")), NULL, &err);
```


### TransactionDetail

Create an instance: `Entity* transaction_detail = bluefinpayconex_transaction_detail(client, NULL);`

#### Operations

| Method | Description |
| --- | --- |
| `vt->load(e, reqmatch, ctrl, &err)` | Load a single entity by match criteria. |
| `vt->update(e, reqdata, ctrl, &err)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `amounts` | `voxgig_value* (map)` |  |
| `auth` | `voxgig_value* (map)` |  |
| `card` | `voxgig_value* (map)` | Details about the card used for the transaction |
| `customer` | `voxgig_value* (map)` |  |
| `description` | `char*` |  |
| `id` | `char*` | Transaction id. |
| `items` | `voxgig_value* (list)` |  |
| `level2` | `voxgig_value* (map)` |  |
| `level3` | `voxgig_value* (map)` |  |
| `overrides` | `voxgig_value* (map)` |  |
| `shippingAddress` | `voxgig_value* (map)` |  |
| `status` | `char*` | The status of the transaction | Status | Description | | ------------- | --------------------------------------------- | | `APPROVED` | The transaction was approved | | `DECLINED` | The transaction was declined | | `FAILED` | ??? |
| `timestamp` | `char*` |  |
| `trace` | `voxgig_value* (map)` |  |

#### Example: Load

```c
Entity* transaction_detail = bluefinpayconex_transaction_detail(client, NULL);
voxgig_value* transaction_detail_rec = transaction_detail->vt->load(transaction_detail, cmap(2, "account_id", v_str("account_id"), "transaction_id", v_str("transaction_id")), NULL, &err);
```


### Webhook

Create an instance: `Entity* webhook = bluefinpayconex_webhook(client, NULL);`

#### Operations

| Method | Description |
| --- | --- |
| `vt->create(e, reqdata, ctrl, &err)` | Create a new entity with the given data. |
| `vt->list(e, reqmatch, ctrl, &err)` | List entities, optionally matching the given criteria. |
| `vt->load(e, reqmatch, ctrl, &err)` | Load a single entity by match criteria. |
| `vt->remove(e, reqmatch, ctrl, &err)` | Remove the matching entity. |
| `vt->update(e, reqdata, ctrl, &err)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `event` | `char*` |  |
| `id` | `char*` |  |
| `url` | `char*` | Where we should sent a notification about updates |

#### Example: Load

```c
Entity* webhook = bluefinpayconex_webhook(client, NULL);
voxgig_value* webhook_rec = webhook->vt->load(webhook, cmap(2, "id", v_str("webhook_id"), "account_id", v_str("account_id")), NULL, &err);
```

#### Example: List

```c
Entity* webhook = bluefinpayconex_webhook(client, NULL);
voxgig_value* webhooks = webhook->vt->list(webhook, NULL, NULL, &err);
```

#### Example: Create

```c
Entity* webhook = bluefinpayconex_webhook(client, NULL);
voxgig_value* webhook_rec = webhook->vt->create(webhook, cmap(3,
    "account_id", v_str("example_account_id"),  // char*
    "event", v_str("example_event"),  // char*
    "url", v_str("example_url"))  // char*
, NULL, &err);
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

### Data as `voxgig_value*`

The C SDK uses a single dynamic `voxgig_value*` type throughout rather than
a typed struct per entity. `voxgig_value` is the vendored voxgig struct
port (a JSON-shaped tagged union: string, number, bool, list, map, null,
undef). This mirrors the dynamic nature of the API and keeps the SDK
flexible — no code generation is needed when the API schema changes.

Build request maps with the `cmap` / `clist` / `v_str` / `v_num` /
`v_bool` helper builders, and read fields back with `getp` (or the typed
`get_str` / `get_bool` / `to_int`); use `to_map` to safely coerce a
value to a map.

Memory follows a retain-heavy, never-free discipline — pipeline values are
never released. This is safe (no use-after-free) and leaks are acceptable
for the short-lived SDK and test binaries.

### Error handling

Fallible functions return a `voxgig_value*` (or a struct pointer) and take a
trailing `PNError** err` out-param. On success `*err` is left `NULL`; on
failure `*err` points to a heap `PNError` carrying `code` and `msg`.
Always initialise `PNError* err = NULL;` and branch on it after each call.

### Project structure

```
c/
├── core/          -- Pipeline types, config, client (client.c), api.h + sdk.h
├── entity/        -- Per-entity implementations (one .c each)
├── feature/       -- Built-in features (base, test, log, ...)
├── utility/       -- Utilities + the vendored voxgig struct port (utility/struct)
├── tests/         -- Test binaries (each a standalone main())
└── Makefile       -- Builds libsdk.a and runs every tests/*.c
```

The public entry header is `core/api.h` — it includes `core/sdk.h` (the
umbrella runtime header) and declares each entity's constructor and SDK
accessor. Include it and link against `libsdk.a`.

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
