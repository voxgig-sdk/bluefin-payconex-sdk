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
(`c/vX.Y.Z`, see [Tags](https://github.com/voxgig-sdk/bluefin-payconex-sdk/tags)). Build from a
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

### 3. Load an iframeinstance

IFrameInstance is nested under account, so provide the `account_id`.
`load()` returns the entity and sets `*err` on failure; `vt->data` reads
its record.

```c
Entity* i_frame_instance = bluefinpayconex_i_frame_instance(client, NULL);
Entity* loaded = i_frame_instance->vt->load(i_frame_instance, cmap(3, "account_id", v_str("example_account_id"), "payment_iframe_id", v_str("example_payment_iframe_id"), "id", v_str("example_id")), NULL, &err);
if (err) {
    fprintf(stderr, "load failed: %s\n", err->msg);
} else {
    printf("%s\n", voxgig_to_json(loaded->vt->data(loaded, NULL)));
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

// Entity ops return the entity and set *err on failure.
Entity* three_d_secure_status = bluefinpayconex_three_d_secure_status(client, NULL);
Entity* result = three_d_secure_status->vt->load(three_d_secure_status, NULL, NULL, &err);
// result->vt->data(result, NULL) is the mock response record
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
| `load` | `(Entity*, reqmatch, ctrl, PNError**) -> Entity*` | Load a single entity by match criteria. |
| `list` | `(Entity*, reqmatch, ctrl, PNError**) -> Entity**` | List entities matching the criteria: a `NULL`-terminated array, one per record. |
| `create` | `(Entity*, reqdata, ctrl, PNError**) -> Entity*` | Create a new entity. |
| `update` | `(Entity*, reqdata, ctrl, PNError**) -> Entity*` | Update an existing entity. |
| `remove` | `(Entity*, reqmatch, ctrl, PNError**) -> Entity*` | Remove an entity, which is returned marked as deleted. |
| `data` | `(Entity*, args) -> voxgig_value*` | Get entity data (pass a map to set). |
| `matchv` | `(Entity*, args) -> voxgig_value*` | Get entity match criteria (pass a map to set). |
| `make` | `(Entity*) -> Entity*` | Create a new instance with the same options. |
| `get_name` | `(Entity*) -> const char*` | Return the entity name. |

### Result shape

Entity operations return the entity, and `list` a `NULL`-terminated array
of entities, one per record; `vt->data` reads an entity's record. On
failure they return `NULL` and set `*err` to a `PNError*`. Always
initialise `PNError* err = NULL;` and check it after the call.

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

Create an instance: `Entity* account_updater = bluefinpayconex_account_updater(client, NULL);`

#### Operations

| Method | Description |
| --- | --- |
| `Entity* vt->remove(e, reqmatch, ctrl, &err)` | Remove the matching entity, which is returned marked as deleted. |


### AccountUpdaterSchedule

Create an instance: `Entity* account_updater_schedule = bluefinpayconex_account_updater_schedule(client, NULL);`

#### Operations

| Method | Description |
| --- | --- |
| `Entity* vt->create(e, reqdata, ctrl, &err)` | Create a new entity with the given data. |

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
Entity* created = account_updater_schedule->vt->create(account_updater_schedule, cmap(3,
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
| `Entity* vt->create(e, reqdata, ctrl, &err)` | Create a new entity with the given data. |
| `Entity** vt->list(e, reqmatch, ctrl, &err)` | List entities, optionally matching the given criteria: a `NULL`-terminated array, one per record. |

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
Entity** account_updater_schedule_with_results = account_updater_schedule_with_result->vt->list(account_updater_schedule_with_result, cmap(2, "account_id", v_str("example"), "schedule_id", v_str("example")), NULL, &err);
for (size_t i = 0; account_updater_schedule_with_results && account_updater_schedule_with_results[i]; i++) {
    printf("%s\n", voxgig_to_json(account_updater_schedule_with_results[i]->vt->data(account_updater_schedule_with_results[i], NULL)));
}
```

#### Example: Create

```c
Entity* account_updater_schedule_with_result = bluefinpayconex_account_updater_schedule_with_result(client, NULL);
Entity* created = account_updater_schedule_with_result->vt->create(account_updater_schedule_with_result, cmap(9,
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
| `Entity* vt->create(e, reqdata, ctrl, &err)` | Create a new entity with the given data. |
| `Entity* vt->load(e, reqmatch, ctrl, &err)` | Load a single entity by match criteria. |
| `Entity* vt->update(e, reqdata, ctrl, &err)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `account_updater_pan_updates` | `voxgig_value* (list)` | Details about the subscription to create |
| `account_updater_shieldconex_updates` | `voxgig_value* (list)` | Details about the records to add to the existing subscription |
| `account_updater_token_updates` | `voxgig_value* (list)` | Details about the subscription to create |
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
Entity* loaded = account_updater_subscription_with_result->vt->load(account_updater_subscription_with_result, cmap(2, "account_id", v_str("account_id"), "subscription_id", v_str("subscription_id")), NULL, &err);
if (loaded) {
    printf("%s\n", voxgig_to_json(loaded->vt->data(loaded, NULL)));
}
```

#### Example: Create

```c
Entity* account_updater_subscription_with_result = bluefinpayconex_account_updater_subscription_with_result(client, NULL);
Entity* created = account_updater_subscription_with_result->vt->create(account_updater_subscription_with_result, cmap(2,
    "account_id", v_str("example_account_id"),  // char*
    "subscription_id", v_str("example_subscription_id"))  // char*
, NULL, &err);
```


### AccountUpdaterUpdate

Create an instance: `Entity* account_updater_update = bluefinpayconex_account_updater_update(client, NULL);`

#### Operations

| Method | Description |
| --- | --- |
| `Entity* vt->load(e, reqmatch, ctrl, &err)` | Load a single entity by match criteria. |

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
Entity* loaded = account_updater_update->vt->load(account_updater_update, cmap(2, "id", v_str("account_updater_update_id"), "account_id", v_str("account_id")), NULL, &err);
if (loaded) {
    printf("%s\n", voxgig_to_json(loaded->vt->data(loaded, NULL)));
}
```


### ApiKey

Create an instance: `Entity* api_key = bluefinpayconex_api_key(client, NULL);`

#### Operations

| Method | Description |
| --- | --- |
| `Entity* vt->create(e, reqdata, ctrl, &err)` | Create a new entity with the given data. |
| `Entity** vt->list(e, reqmatch, ctrl, &err)` | List entities, optionally matching the given criteria: a `NULL`-terminated array, one per record. |
| `Entity* vt->load(e, reqmatch, ctrl, &err)` | Load a single entity by match criteria. |
| `Entity* vt->remove(e, reqmatch, ctrl, &err)` | Remove the matching entity, which is returned marked as deleted. |
| `Entity* vt->update(e, reqdata, ctrl, &err)` | Update an existing entity. |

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
Entity* loaded = api_key->vt->load(api_key, cmap(2, "id", v_str("api_key_id"), "account_id", v_str("account_id")), NULL, &err);
if (loaded) {
    printf("%s\n", voxgig_to_json(loaded->vt->data(loaded, NULL)));
}
```

#### Example: List

```c
Entity* api_key = bluefinpayconex_api_key(client, NULL);
Entity** api_keys = api_key->vt->list(api_key, cmap(1, "account_id", v_str("example")), NULL, &err);
for (size_t i = 0; api_keys && api_keys[i]; i++) {
    printf("%s\n", voxgig_to_json(api_keys[i]->vt->data(api_keys[i], NULL)));
}
```

#### Example: Create

```c
Entity* api_key = bluefinpayconex_api_key(client, NULL);
Entity* created = api_key->vt->create(api_key, cmap(1,
    "account_id", v_str("example_account_id"))  // char*
, NULL, &err);
```


### ApplePayMerchantDetail

Create an instance: `Entity* apple_pay_merchant_detail = bluefinpayconex_apple_pay_merchant_detail(client, NULL);`

#### Operations

| Method | Description |
| --- | --- |
| `Entity* vt->create(e, reqdata, ctrl, &err)` | Create a new entity with the given data. |
| `Entity** vt->list(e, reqmatch, ctrl, &err)` | List entities, optionally matching the given criteria: a `NULL`-terminated array, one per record. |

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
Entity** apple_pay_merchant_details = apple_pay_merchant_detail->vt->list(apple_pay_merchant_detail, cmap(1, "account_id", v_num(1)), NULL, &err);
for (size_t i = 0; apple_pay_merchant_details && apple_pay_merchant_details[i]; i++) {
    printf("%s\n", voxgig_to_json(apple_pay_merchant_details[i]->vt->data(apple_pay_merchant_details[i], NULL)));
}
```

#### Example: Create

```c
Entity* apple_pay_merchant_detail = bluefinpayconex_apple_pay_merchant_detail(client, NULL);
Entity* created = apple_pay_merchant_detail->vt->create(apple_pay_merchant_detail, cmap(4,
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
| `Entity* vt->create(e, reqdata, ctrl, &err)` | Create a new entity with the given data. |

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
Entity* created = apple_pay_session->vt->create(apple_pay_session, cmap(2,
    "account_id", v_num(1),  // int64_t
    "referrer", v_str("example_referrer"))  // char*
, NULL, &err);
```


### DynamicDescriptor

Create an instance: `Entity* dynamic_descriptor = bluefinpayconex_dynamic_descriptor(client, NULL);`

#### Operations

| Method | Description |
| --- | --- |
| `Entity* vt->create(e, reqdata, ctrl, &err)` | Create a new entity with the given data. |
| `Entity** vt->list(e, reqmatch, ctrl, &err)` | List entities, optionally matching the given criteria: a `NULL`-terminated array, one per record. |
| `Entity* vt->load(e, reqmatch, ctrl, &err)` | Load a single entity by match criteria. |
| `Entity* vt->remove(e, reqmatch, ctrl, &err)` | Remove the matching entity, which is returned marked as deleted. |
| `Entity* vt->update(e, reqdata, ctrl, &err)` | Update an existing entity. |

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
Entity* loaded = dynamic_descriptor->vt->load(dynamic_descriptor, cmap(2, "id", v_str("dynamic_descriptor_id"), "account_id", v_str("account_id")), NULL, &err);
if (loaded) {
    printf("%s\n", voxgig_to_json(loaded->vt->data(loaded, NULL)));
}
```

#### Example: List

```c
Entity* dynamic_descriptor = bluefinpayconex_dynamic_descriptor(client, NULL);
Entity** dynamic_descriptors = dynamic_descriptor->vt->list(dynamic_descriptor, cmap(1, "account_id", v_str("example")), NULL, &err);
for (size_t i = 0; dynamic_descriptors && dynamic_descriptors[i]; i++) {
    printf("%s\n", voxgig_to_json(dynamic_descriptors[i]->vt->data(dynamic_descriptors[i], NULL)));
}
```

#### Example: Create

```c
Entity* dynamic_descriptor = bluefinpayconex_dynamic_descriptor(client, NULL);
Entity* created = dynamic_descriptor->vt->create(dynamic_descriptor, cmap(1,
    "account_id", v_str("example_account_id"))  // char*
, NULL, &err);
```


### IFrameCreateInstance

Create an instance: `Entity* i_frame_create_instance = bluefinpayconex_i_frame_create_instance(client, NULL);`

#### Operations

| Method | Description |
| --- | --- |
| `Entity* vt->create(e, reqdata, ctrl, &err)` | Create a new entity with the given data. |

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
Entity* created = i_frame_create_instance->vt->create(i_frame_create_instance, cmap(3,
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
| `Entity* vt->load(e, reqmatch, ctrl, &err)` | Load a single entity by match criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `id` | `char*` |  |

#### Example: Load

```c
Entity* i_frame_instance = bluefinpayconex_i_frame_instance(client, NULL);
Entity* loaded = i_frame_instance->vt->load(i_frame_instance, cmap(3, "id", v_str("i_frame_instance_id"), "account_id", v_str("account_id"), "payment_iframe_id", v_str("payment_iframe_id")), NULL, &err);
if (loaded) {
    printf("%s\n", voxgig_to_json(loaded->vt->data(loaded, NULL)));
}
```


### Iframe

Create an instance: `Entity* iframe = bluefinpayconex_iframe(client, NULL);`

#### Operations

| Method | Description |
| --- | --- |
| `Entity* vt->create(e, reqdata, ctrl, &err)` | Create a new entity with the given data. |
| `Entity** vt->list(e, reqmatch, ctrl, &err)` | List entities, optionally matching the given criteria: a `NULL`-terminated array, one per record. |
| `Entity* vt->load(e, reqmatch, ctrl, &err)` | Load a single entity by match criteria. |
| `Entity* vt->update(e, reqdata, ctrl, &err)` | Update an existing entity. |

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
Entity* loaded = iframe->vt->load(iframe, cmap(2, "account_id", v_str("account_id"), "iframe_id", v_str("iframe_id")), NULL, &err);
if (loaded) {
    printf("%s\n", voxgig_to_json(loaded->vt->data(loaded, NULL)));
}
```

#### Example: List

```c
Entity* iframe = bluefinpayconex_iframe(client, NULL);
Entity** iframes = iframe->vt->list(iframe, cmap(1, "account_id", v_str("example")), NULL, &err);
for (size_t i = 0; iframes && iframes[i]; i++) {
    printf("%s\n", voxgig_to_json(iframes[i]->vt->data(iframes[i], NULL)));
}
```

#### Example: Create

```c
Entity* iframe = bluefinpayconex_iframe(client, NULL);
Entity* created = iframe->vt->create(iframe, cmap(4,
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
| `Entity* vt->create(e, reqdata, ctrl, &err)` | Create a new entity with the given data. |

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
Entity* created = init->vt->create(init, cmap(2,
    "account_id", v_str("example_account_id"),  // char*
    "shippingAddress", v_map())  // voxgig_value* (map)
, NULL, &err);
```


### ListApiKeyScopesEntry

Create an instance: `Entity* list_api_key_scopes_entry = bluefinpayconex_list_api_key_scopes_entry(client, NULL);`

#### Operations

| Method | Description |
| --- | --- |
| `Entity** vt->list(e, reqmatch, ctrl, &err)` | List entities, optionally matching the given criteria: a `NULL`-terminated array, one per record. |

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
Entity** list_api_key_scopes_entrys = list_api_key_scopes_entry->vt->list(list_api_key_scopes_entry, NULL, NULL, &err);
for (size_t i = 0; list_api_key_scopes_entrys && list_api_key_scopes_entrys[i]; i++) {
    printf("%s\n", voxgig_to_json(list_api_key_scopes_entrys[i]->vt->data(list_api_key_scopes_entrys[i], NULL)));
}
```


### PaymentIframe

Create an instance: `Entity* payment_iframe = bluefinpayconex_payment_iframe(client, NULL);`

#### Operations

| Method | Description |
| --- | --- |
| `Entity* vt->remove(e, reqmatch, ctrl, &err)` | Remove the matching entity, which is returned marked as deleted. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `id` | `char*` |  |


### ThreeDSecureAuth

Create an instance: `Entity* three_d_secure_auth = bluefinpayconex_three_d_secure_auth(client, NULL);`

#### Operations

| Method | Description |
| --- | --- |
| `Entity* vt->create(e, reqdata, ctrl, &err)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `browser` | `voxgig_value* (map)` |  |
| `card` | `voxgig_value* (map)` |  |
| `challenge` | `voxgig_value* (map)` |  |
| `customer` | `voxgig_value* (map)` |  |
| `purchase` | `voxgig_value* (map)` |  |
| `serverTransactionID` | `char*` | server transaction id |
| `shipping` | `voxgig_value* (map)` |  |
| `status` | `char*` | 3DS Internal status |
| `threeDSecureChallengeIndicator` | `char*` |  |
| `threeDSecureId` | `char*` | 3DSecure transaction id |
| `trace` | `voxgig_value* (map)` |  |

#### Example: Create

```c
Entity* three_d_secure_auth = bluefinpayconex_three_d_secure_auth(client, NULL);
Entity* created = three_d_secure_auth->vt->create(three_d_secure_auth, cmap(6,
    "account_id", v_str("example_account_id"),  // char*
    "resource_id", v_str("example_resource_id"),  // char*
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
| `Entity* vt->create(e, reqdata, ctrl, &err)` | Create a new entity with the given data. |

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
Entity* created = three_d_secure_browser_init->vt->create(three_d_secure_browser_init, cmap(3,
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
| `Entity* vt->load(e, reqmatch, ctrl, &err)` | Load a single entity by match criteria. |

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
Entity* loaded = three_d_secure_status->vt->load(three_d_secure_status, cmap(2, "account_id", v_str("account_id"), "resource_id", v_str("resource_id")), NULL, &err);
if (loaded) {
    printf("%s\n", voxgig_to_json(loaded->vt->data(loaded, NULL)));
}
```


### TransactionDetail

Create an instance: `Entity* transaction_detail = bluefinpayconex_transaction_detail(client, NULL);`

#### Operations

| Method | Description |
| --- | --- |
| `Entity* vt->load(e, reqmatch, ctrl, &err)` | Load a single entity by match criteria. |
| `Entity* vt->update(e, reqdata, ctrl, &err)` | Update an existing entity. |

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
Entity* loaded = transaction_detail->vt->load(transaction_detail, cmap(2, "account_id", v_str("account_id"), "transaction_id", v_str("transaction_id")), NULL, &err);
if (loaded) {
    printf("%s\n", voxgig_to_json(loaded->vt->data(loaded, NULL)));
}
```


### Webhook

Create an instance: `Entity* webhook = bluefinpayconex_webhook(client, NULL);`

#### Operations

| Method | Description |
| --- | --- |
| `Entity* vt->create(e, reqdata, ctrl, &err)` | Create a new entity with the given data. |
| `Entity** vt->list(e, reqmatch, ctrl, &err)` | List entities, optionally matching the given criteria: a `NULL`-terminated array, one per record. |
| `Entity* vt->load(e, reqmatch, ctrl, &err)` | Load a single entity by match criteria. |
| `Entity* vt->remove(e, reqmatch, ctrl, &err)` | Remove the matching entity, which is returned marked as deleted. |
| `Entity* vt->update(e, reqdata, ctrl, &err)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `event` | `char*` |  |
| `id` | `char*` |  |
| `url` | `char*` | Where we should sent a notification about updates |

#### Example: Load

```c
Entity* webhook = bluefinpayconex_webhook(client, NULL);
Entity* loaded = webhook->vt->load(webhook, cmap(2, "id", v_str("webhook_id"), "account_id", v_str("account_id")), NULL, &err);
if (loaded) {
    printf("%s\n", voxgig_to_json(loaded->vt->data(loaded, NULL)));
}
```

#### Example: List

```c
Entity* webhook = bluefinpayconex_webhook(client, NULL);
Entity** webhooks = webhook->vt->list(webhook, cmap(1, "account_id", v_str("example")), NULL, &err);
for (size_t i = 0; webhooks && webhooks[i]; i++) {
    printf("%s\n", voxgig_to_json(webhooks[i]->vt->data(webhooks[i], NULL)));
}
```

#### Example: Create

```c
Entity* webhook = bluefinpayconex_webhook(client, NULL);
Entity* created = webhook->vt->create(webhook, cmap(3,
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
