# BluefinPayconex C SDK Reference

Complete API reference for the BluefinPayconex C SDK.


## BluefinPayconexSDK

### Constructor

```c
#include "core/api.h"

PNError* err = NULL;
BluefinPayconexSDK* client = bluefinpayconex_sdk_new(options, &err);
```

Create a new SDK client instance. `options` is a `voxgig_value*` map
(`NULL` for none).

**Parameters (`options` map keys):**

| Key | Value type | Description |
| --- | --- | --- |
| `apikey` | `string` | API key for authentication. |
| `secret` | `string` | API secret for authentication. |
| `base` | `string` | Base URL of the API server. |
| `prefix` | `string` | URL path prefix prepended to all requests. |
| `suffix` | `string` | URL path suffix appended to all requests. |
| `headers` | `map` | Headers sent with every request. |
| `params` | `map` | Defaults for the path and query parameters an operation declares, keyed by the model's name or the API's: used where the call and the entity give none, and for the placeholders of a direct request's path. A parameter no operation declares is never sent. |
| `feature` | `map` | Feature activation flags. |
| `system` | `map` | System overrides, such as a custom fetch function. |
| `tls` | `map` | Trust for the transport's TLS: `fingerprint`, the server certificate's SHA-256, bare or colon-paired, or `ca`, a PEM trusted as the authority. Verification stays on. |


### Servers

The API declares these servers. Pass a name from the table as the `server`
option to send each request to that server's URL. A `base` option wins over
it, and with neither the client uses the first server.

| Name | URL |
| --- | --- |
| `prod` | `https://api.payconex.net/` |
| `cert` | `https://api-cert.payconex.net` |


### Test Constructor

#### `BluefinPayconexSDK* test_sdk(voxgig_value* testopts, voxgig_value* sdkopts)`

Create a test client with mock features active. Both arguments may be
`NULL`.

```c
BluefinPayconexSDK* client = test_sdk(NULL, NULL);
```


### Entity Accessors

#### `Entity* bluefinpayconex_account(BluefinPayconexSDK* client, voxgig_value* entopts)`

Create a new `Account` entity instance. Pass `NULL` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Entity* bluefinpayconex_account_updater_schedule_with_result(BluefinPayconexSDK* client, voxgig_value* entopts)`

Create a new `AccountUpdaterScheduleWithResult` entity instance. Pass `NULL` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Entity* bluefinpayconex_account_updater_subscription_with_result(BluefinPayconexSDK* client, voxgig_value* entopts)`

Create a new `AccountUpdaterSubscriptionWithResult` entity instance. Pass `NULL` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Entity* bluefinpayconex_account_updater_update(BluefinPayconexSDK* client, voxgig_value* entopts)`

Create a new `AccountUpdaterUpdate` entity instance. Pass `NULL` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Entity* bluefinpayconex_api_key(BluefinPayconexSDK* client, voxgig_value* entopts)`

Create a new `ApiKey` entity instance. Pass `NULL` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Entity* bluefinpayconex_api_key_scope(BluefinPayconexSDK* client, voxgig_value* entopts)`

Create a new `ApiKeyScope` entity instance. Pass `NULL` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Entity* bluefinpayconex_apple_pay_merchant_detail(BluefinPayconexSDK* client, voxgig_value* entopts)`

Create a new `ApplePayMerchantDetail` entity instance. Pass `NULL` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Entity* bluefinpayconex_apple_pay_session(BluefinPayconexSDK* client, voxgig_value* entopts)`

Create a new `ApplePaySession` entity instance. Pass `NULL` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Entity* bluefinpayconex_dynamic_descriptor(BluefinPayconexSDK* client, voxgig_value* entopts)`

Create a new `DynamicDescriptor` entity instance. Pass `NULL` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Entity* bluefinpayconex_iframe(BluefinPayconexSDK* client, voxgig_value* entopts)`

Create a new `Iframe` entity instance. Pass `NULL` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Entity* bluefinpayconex_iframe_instance(BluefinPayconexSDK* client, voxgig_value* entopts)`

Create a new `IframeInstance` entity instance. Pass `NULL` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Entity* bluefinpayconex_n3_d(BluefinPayconexSDK* client, voxgig_value* entopts)`

Create a new `N3D` entity instance. Pass `NULL` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Entity* bluefinpayconex_record(BluefinPayconexSDK* client, voxgig_value* entopts)`

Create a new `Record` entity instance. Pass `NULL` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Entity* bluefinpayconex_subscription(BluefinPayconexSDK* client, voxgig_value* entopts)`

Create a new `Subscription` entity instance. Pass `NULL` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Entity* bluefinpayconex_three_d_secure_browser_authenticate(BluefinPayconexSDK* client, voxgig_value* entopts)`

Create a new `ThreeDSecureBrowserAuthenticate` entity instance. Pass `NULL` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Entity* bluefinpayconex_three_d_secure_browser_init(BluefinPayconexSDK* client, voxgig_value* entopts)`

Create a new `ThreeDSecureBrowserInit` entity instance. Pass `NULL` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Entity* bluefinpayconex_transaction_detail(BluefinPayconexSDK* client, voxgig_value* entopts)`

Create a new `TransactionDetail` entity instance. Pass `NULL` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Entity* bluefinpayconex_transaction_meta(BluefinPayconexSDK* client, voxgig_value* entopts)`

Create a new `TransactionMeta` entity instance. Pass `NULL` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Entity* bluefinpayconex_webhook(BluefinPayconexSDK* client, voxgig_value* entopts)`

Create a new `Webhook` entity instance. Pass `NULL` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `voxgig_value* sdk_direct(BluefinPayconexSDK* client, voxgig_value* fetchargs, PNError** err)`

Make a direct HTTP request to any API endpoint. Returns a result map with
`ok`, `status`, `headers`, `data`, and `text` (or `err` on failure). This escape
hatch never sets `*err` for a non-2xx response — branch on
`getp(result, "ok")`.

**Parameters (`fetchargs` map keys):**

| Key | Value type | Description |
| --- | --- | --- |
| `path` | `string` | URL path with optional `{param}` placeholders. |
| `method` | `string` | HTTP method (default: `"GET"`). |
| `params` | `map` | Path parameter values. |
| `query` | `map` | Query string parameters. |
| `headers` | `map` | Request headers (merged with defaults). |
| `body` | `any` | Request body (maps are JSON-serialized). |

#### `voxgig_value* sdk_prepare(BluefinPayconexSDK* client, voxgig_value* fetchargs, PNError** err)`

Prepare a fetch definition without sending. Returns the fetchdef and sets
`*err` on failure.


---

## Account

```c
Entity* account = bluefinpayconex_account(client, NULL);
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `char*` | No |  |

### Common Methods

#### `voxgig_value* vt->data(Entity* e, voxgig_value* args)`

Get the entity data. Pass a map to set it.

#### `voxgig_value* vt->matchv(Entity* e, voxgig_value* args)`

Get the entity match criteria. Pass a map to set it.

#### `Entity* vt->make(Entity* e)`

Create a new `Account` entity instance with the same options.

#### `const char* vt->get_name(Entity* e)`

Return the entity name.


---

## AccountUpdaterScheduleWithResult

```c
Entity* account_updater_schedule_with_result = bluefinpayconex_account_updater_schedule_with_result(client, NULL);
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `createdAt` | `char*` | Yes | When this record was created |
| `enabled` | `bool` | Yes | Whether this record is enabled or not |
| `expiry` | `char*` | No | The card expiration of the record |
| `id` | `char*` | Yes | The ID of this record |
| `mostRecentUpdate` | `voxgig_value* (map)` | No |  |
| `token` | `char*` | Yes | The token that can be used to fetch the real PAN to be updated |
| `type` | `char*` | Yes | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `updatedAt` | `char*` | Yes | When this record was updated |

### Operations

#### `Entity** vt->list(Entity* e, voxgig_value* reqmatch, voxgig_value* ctrl, PNError** err)`

List entities matching the given criteria. The match must include `account_id`, `schedule_id`. Returns a `NULL`-terminated array of entities, one per record, or `NULL` with `*err` set on failure.

```c
Entity* account_updater_schedule_with_result = bluefinpayconex_account_updater_schedule_with_result(client, NULL);
Entity** results = account_updater_schedule_with_result->vt->list(account_updater_schedule_with_result, cmap(2, "account_id", v_str("example"), "schedule_id", v_str("example")), NULL, &err);
for (size_t i = 0; results && results[i]; i++) {
    printf("%s\n", voxgig_to_json(results[i]->vt->data(results[i], NULL)));
}
```

### Common Methods

#### `voxgig_value* vt->data(Entity* e, voxgig_value* args)`

Get the entity data. Pass a map to set it.

#### `voxgig_value* vt->matchv(Entity* e, voxgig_value* args)`

Get the entity match criteria. Pass a map to set it.

#### `Entity* vt->make(Entity* e)`

Create a new `AccountUpdaterScheduleWithResult` entity instance with the same options.

#### `const char* vt->get_name(Entity* e)`

Return the entity name.


---

## AccountUpdaterSubscriptionWithResult

```c
Entity* account_updater_subscription_with_result = bluefinpayconex_account_updater_subscription_with_result(client, NULL);
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `account_updater_pan_updates` | `voxgig_value* (list)` | No | Details about the subscription to create |
| `createdAt` | `char*` | No | When this schedule was created |
| `enabled` | `bool` | No | Whether this schedule is enabled or not |
| `id` | `char*` | No | The ID of the schedule |
| `periodDate` | `char*` | No | The date that should be used to calculate when a schedule should run |
| `periodId` | `char*` | No | How often a specified action should happen. |
| `records` | `voxgig_value* (list)` | No |  |
| `responseFormat` | `char*` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `char*` | No | The ShieldConex template reference |
| `updatedAt` | `char*` | No | When this record was last updated |

### Operations

#### `Entity* vt->create(Entity* e, voxgig_value* reqdata, voxgig_value* ctrl, PNError** err)`

Create a new entity with the given data. Returns the created entity, or `NULL` with `*err` set on failure.

```c
Entity* account_updater_subscription_with_result = bluefinpayconex_account_updater_subscription_with_result(client, NULL);
Entity* result = account_updater_subscription_with_result->vt->create(account_updater_subscription_with_result, cmap(2,
    "account_id", v_str("example_account_id"),  // char*
    "subscription_id", v_str("example_subscription_id"))  // char*
, NULL, &err);
```

### Common Methods

#### `voxgig_value* vt->data(Entity* e, voxgig_value* args)`

Get the entity data. Pass a map to set it.

#### `voxgig_value* vt->matchv(Entity* e, voxgig_value* args)`

Get the entity match criteria. Pass a map to set it.

#### `Entity* vt->make(Entity* e)`

Create a new `AccountUpdaterSubscriptionWithResult` entity instance with the same options.

#### `const char* vt->get_name(Entity* e)`

Return the entity name.


---

## AccountUpdaterUpdate

```c
Entity* account_updater_update = bluefinpayconex_account_updater_update(client, NULL);
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `accountUpdaterScheduleRecordId` | `char*` | No | The Account Updater Schedule record associated with this update |
| `format` | `char*` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `id` | `char*` | No | The ID of this specific update |
| `newExpiry` | `char*` | No | The new expiry that was fetched from the Account Updater |
| `newToken` | `char*` | No | The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, or a raw PAN, depending on the requested format) |
| `oldExpiry` | `char*` | No | The old expiry from before the update happened |
| `oldToken` | `char*` | No | The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, depending on how the schedule was created) |
| `recurringSchedules` | `voxgig_value* (list)` | No | The list of PayConex recurring schedules associated with this update |
| `status` | `char*` | No | The status that was returned for a specific update request from the AccountUpdater Service. |
| `updateId` | `char*` | No | The ID linking updates together |
| `updatedAt` | `char*` | No | The time that the record was updated at |

### Operations

#### `Entity** vt->list(Entity* e, voxgig_value* reqmatch, voxgig_value* ctrl, PNError** err)`

List entities matching the given criteria. The match must include `account_id`, `update_id`. Returns a `NULL`-terminated array of entities, one per record, or `NULL` with `*err` set on failure.

```c
Entity* account_updater_update = bluefinpayconex_account_updater_update(client, NULL);
Entity** results = account_updater_update->vt->list(account_updater_update, cmap(2, "account_id", v_str("example"), "update_id", v_str("example")), NULL, &err);
for (size_t i = 0; results && results[i]; i++) {
    printf("%s\n", voxgig_to_json(results[i]->vt->data(results[i], NULL)));
}
```

### Common Methods

#### `voxgig_value* vt->data(Entity* e, voxgig_value* args)`

Get the entity data. Pass a map to set it.

#### `voxgig_value* vt->matchv(Entity* e, voxgig_value* args)`

Get the entity match criteria. Pass a map to set it.

#### `Entity* vt->make(Entity* e)`

Create a new `AccountUpdaterUpdate` entity instance with the same options.

#### `const char* vt->get_name(Entity* e)`

Return the entity name.


---

## ApiKey

```c
Entity* api_key = bluefinpayconex_api_key(client, NULL);
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `accounts` | `voxgig_value* (list)` | No |  |
| `enabled` | `bool` | No | Indicates if the key is enabled. |
| `expiresAt` | `char*` | No | Timestamp at which point this API Key will expire. |
| `expiresIn` | `char*` | No | How long this key should live for. |
| `id` | `char*` | No | The ID of this APIKey |
| `label` | `char*` | No | A word or short phrase that describes an API Key. |
| `methods` | `voxgig_value* (list)` | No |  |
| `scopes` | `voxgig_value* (list)` | No |  |
| `secret` | `char*` | No | Secret Key. |

### Field Usage by Operation

| Field | load | list | create | update | remove |
| --- | --- | --- | --- | --- | --- |
| `accounts` | - | - | - | - | - |
| `enabled` | - | - | - | - | - |
| `expiresAt` | - | - | - | - | - |
| `expiresIn` | - | - | - | - | - |
| `id` | - | - | - | - | - |
| `label` | - | - | Yes | - | - |
| `methods` | - | - | - | - | - |
| `scopes` | - | - | Yes | - | - |
| `secret` | - | - | - | - | - |

### Operations

#### `Entity** vt->list(Entity* e, voxgig_value* reqmatch, voxgig_value* ctrl, PNError** err)`

List entities matching the given criteria. The match must include `account_id`. Returns a `NULL`-terminated array of entities, one per record, or `NULL` with `*err` set on failure.

```c
Entity* api_key = bluefinpayconex_api_key(client, NULL);
Entity** results = api_key->vt->list(api_key, cmap(1, "account_id", v_str("example")), NULL, &err);
for (size_t i = 0; results && results[i]; i++) {
    printf("%s\n", voxgig_to_json(results[i]->vt->data(results[i], NULL)));
}
```

#### `Entity* vt->load(Entity* e, voxgig_value* reqmatch, voxgig_value* ctrl, PNError** err)`

Load a single entity matching the given criteria. Returns the entity, whose record `vt->data` reads, or `NULL` with `*err` set on failure.

```c
Entity* api_key = bluefinpayconex_api_key(client, NULL);
Entity* result = api_key->vt->load(api_key, cmap(2, "id", v_str("api_key_id"), "account_id", v_str("account_id")), NULL, &err);
if (result) {
    printf("%s\n", voxgig_to_json(result->vt->data(result, NULL)));
}
```

#### `Entity* vt->create(Entity* e, voxgig_value* reqdata, voxgig_value* ctrl, PNError** err)`

Create a new entity with the given data. Returns the created entity, or `NULL` with `*err` set on failure.

```c
Entity* api_key = bluefinpayconex_api_key(client, NULL);
Entity* result = api_key->vt->create(api_key, cmap(3,
    "account_id", v_str("example_account_id"),  // char*
    "label", v_str("example_label"),  // char*
    "scopes", v_list())  // voxgig_value* (list)
, NULL, &err);
```

#### `Entity* vt->update(Entity* e, voxgig_value* reqdata, voxgig_value* ctrl, PNError** err)`

Update an existing entity. The data must include the entity `id`. Returns the updated entity, or `NULL` with `*err` set on failure.

```c
Entity* api_key = bluefinpayconex_api_key(client, NULL);
Entity* result = api_key->vt->update(api_key, cmap(2, "id", v_str("api_key_id"), "account_id", v_str("account_id")), NULL, &err);
```

#### `Entity* vt->remove(Entity* e, voxgig_value* reqmatch, voxgig_value* ctrl, PNError** err)`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, or `NULL` with `*err` set on failure.

```c
Entity* api_key = bluefinpayconex_api_key(client, NULL);
Entity* result = api_key->vt->remove(api_key, cmap(2, "id", v_str("api_key_id"), "account_id", v_str("account_id")), NULL, &err);
if (result) {
    printf("%s\n", voxgig_to_json(result->vt->data(result, NULL)));
}
```

### Common Methods

#### `voxgig_value* vt->data(Entity* e, voxgig_value* args)`

Get the entity data. Pass a map to set it.

#### `voxgig_value* vt->matchv(Entity* e, voxgig_value* args)`

Get the entity match criteria. Pass a map to set it.

#### `Entity* vt->make(Entity* e)`

Create a new `ApiKey` entity instance with the same options.

#### `const char* vt->get_name(Entity* e)`

Return the entity name.


---

## ApiKeyScope

```c
Entity* api_key_scope = bluefinpayconex_api_key_scope(client, NULL);
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `category` | `char*` | No | Scoped category |
| `description` | `char*` | No | A short description for the scope |
| `enabled` | `bool` | No | Indicates if the scope is enabled. |
| `level` | `int64_t` | No | The scopes level. |
| `scope` | `char*` | No | \| **Scope** \| **Description** \| \|---------------------------------------\|------------------------------------\| \| `pcx:account_updater:results:read` \|View Account Updater results \| \| `pcx:account_updater:schedules:create` \|Create an… |

### Operations

#### `Entity** vt->list(Entity* e, voxgig_value* reqmatch, voxgig_value* ctrl, PNError** err)`

List entities matching the given criteria. The match is optional — pass `NULL` to list all records. Returns a `NULL`-terminated array of entities, one per record, or `NULL` with `*err` set on failure.

```c
Entity* api_key_scope = bluefinpayconex_api_key_scope(client, NULL);
Entity** results = api_key_scope->vt->list(api_key_scope, NULL, NULL, &err);
for (size_t i = 0; results && results[i]; i++) {
    printf("%s\n", voxgig_to_json(results[i]->vt->data(results[i], NULL)));
}
```

### Common Methods

#### `voxgig_value* vt->data(Entity* e, voxgig_value* args)`

Get the entity data. Pass a map to set it.

#### `voxgig_value* vt->matchv(Entity* e, voxgig_value* args)`

Get the entity match criteria. Pass a map to set it.

#### `Entity* vt->make(Entity* e)`

Create a new `ApiKeyScope` entity instance with the same options.

#### `const char* vt->get_name(Entity* e)`

Return the entity name.


---

## ApplePayMerchantDetail

```c
Entity* apple_pay_merchant_detail = bluefinpayconex_apple_pay_merchant_detail(client, NULL);
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `domains` | `voxgig_value* (list)` | Yes | The list of domains registered with ApplePay |
| `merchantUrl` | `char*` | Yes | The Merchant URL |
| `partnerMerchantName` | `char*` | No | The display name of the merchant |
| `payconexAccountId` | `char*` | Yes | The Account ID of the account that made the request |

### Field Usage by Operation

| Field | load | create |
| --- | --- | --- |
| `domains` | - | - |
| `merchantUrl` | - | Yes |
| `partnerMerchantName` | - | - |
| `payconexAccountId` | - | - |

### Operations

#### `Entity* vt->load(Entity* e, voxgig_value* reqmatch, voxgig_value* ctrl, PNError** err)`

Load a single entity matching the given criteria. Returns the entity, whose record `vt->data` reads, or `NULL` with `*err` set on failure.

```c
Entity* apple_pay_merchant_detail = bluefinpayconex_apple_pay_merchant_detail(client, NULL);
Entity* result = apple_pay_merchant_detail->vt->load(apple_pay_merchant_detail, cmap(1, "account_id", v_num(1)), NULL, &err);
if (result) {
    printf("%s\n", voxgig_to_json(result->vt->data(result, NULL)));
}
```

#### `Entity* vt->create(Entity* e, voxgig_value* reqdata, voxgig_value* ctrl, PNError** err)`

Create a new entity with the given data. Returns the created entity, or `NULL` with `*err` set on failure.

```c
Entity* apple_pay_merchant_detail = bluefinpayconex_apple_pay_merchant_detail(client, NULL);
Entity* result = apple_pay_merchant_detail->vt->create(apple_pay_merchant_detail, cmap(2,
    "account_id", v_num(1),  // int64_t
    "domains", v_list())  // voxgig_value* (list)
, NULL, &err);
```

### Common Methods

#### `voxgig_value* vt->data(Entity* e, voxgig_value* args)`

Get the entity data. Pass a map to set it.

#### `voxgig_value* vt->matchv(Entity* e, voxgig_value* args)`

Get the entity match criteria. Pass a map to set it.

#### `Entity* vt->make(Entity* e)`

Create a new `ApplePayMerchantDetail` entity instance with the same options.

#### `const char* vt->get_name(Entity* e)`

Return the entity name.


---

## ApplePaySession

```c
Entity* apple_pay_session = bluefinpayconex_apple_pay_session(client, NULL);
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `displayName` | `char*` | No | The name that will be printed on the button |
| `display_name` | `char*` | No | The name to be displayed on the payment sheet |
| `domainName` | `char*` | No | The domain that requested the payment session |
| `epochTimestamp` | `int64_t` | No | The timestamp for when the session was requested |
| `expiresAt` | `int64_t` | No | When the session expires |
| `merchantIdentifier` | `char*` | No | The Base64 representation of the merhchant identifier |
| `merchantSessionIdentifier` | `char*` | No | The identifier for the current session |
| `nonce` | `int64_t` | No | A unique nonce |
| `operationalAnalyticsIdentifier` | `char*` | No | Identifier for Apple Analytics |
| `referrer` | `char*` | Yes | The domain that the button will be loaded on |
| `retries` | `int64_t` | No | The number of retries |
| `signature` | `char*` | No | The signature returned by Apple |

### Operations

#### `Entity* vt->create(Entity* e, voxgig_value* reqdata, voxgig_value* ctrl, PNError** err)`

Create a new entity with the given data. Returns the created entity, or `NULL` with `*err` set on failure.

```c
Entity* apple_pay_session = bluefinpayconex_apple_pay_session(client, NULL);
Entity* result = apple_pay_session->vt->create(apple_pay_session, cmap(2,
    "account_id", v_num(1),  // int64_t
    "referrer", v_str("example_referrer"))  // char*
, NULL, &err);
```

### Common Methods

#### `voxgig_value* vt->data(Entity* e, voxgig_value* args)`

Get the entity data. Pass a map to set it.

#### `voxgig_value* vt->matchv(Entity* e, voxgig_value* args)`

Get the entity match criteria. Pass a map to set it.

#### `Entity* vt->make(Entity* e)`

Create a new `ApplePaySession` entity instance with the same options.

#### `const char* vt->get_name(Entity* e)`

Return the entity name.


---

## DynamicDescriptor

```c
Entity* dynamic_descriptor = bluefinpayconex_dynamic_descriptor(client, NULL);
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `city` | `char*` | No | City for the dynamic descriptor |
| `descriptor` | `char*` | No | Descriptor content |
| `id` | `char*` | No | The Alphanumeric ID of the dynamic descriptor |
| `name` | `char*` | No | Name of the dynamic descriptor |
| `state` | `char*` | No |  |

### Field Usage by Operation

| Field | load | list | create | update | remove |
| --- | --- | --- | --- | --- | --- |
| `city` | - | - | Yes | - | - |
| `descriptor` | - | - | Yes | - | - |
| `id` | - | - | - | - | - |
| `name` | - | - | Yes | - | - |
| `state` | - | - | Yes | - | - |

### Operations

#### `Entity** vt->list(Entity* e, voxgig_value* reqmatch, voxgig_value* ctrl, PNError** err)`

List entities matching the given criteria. The match must include `account_id`. Returns a `NULL`-terminated array of entities, one per record, or `NULL` with `*err` set on failure.

```c
Entity* dynamic_descriptor = bluefinpayconex_dynamic_descriptor(client, NULL);
Entity** results = dynamic_descriptor->vt->list(dynamic_descriptor, cmap(1, "account_id", v_str("example")), NULL, &err);
for (size_t i = 0; results && results[i]; i++) {
    printf("%s\n", voxgig_to_json(results[i]->vt->data(results[i], NULL)));
}
```

#### `Entity* vt->load(Entity* e, voxgig_value* reqmatch, voxgig_value* ctrl, PNError** err)`

Load a single entity matching the given criteria. Returns the entity, whose record `vt->data` reads, or `NULL` with `*err` set on failure.

```c
Entity* dynamic_descriptor = bluefinpayconex_dynamic_descriptor(client, NULL);
Entity* result = dynamic_descriptor->vt->load(dynamic_descriptor, cmap(2, "id", v_str("dynamic_descriptor_id"), "account_id", v_str("account_id")), NULL, &err);
if (result) {
    printf("%s\n", voxgig_to_json(result->vt->data(result, NULL)));
}
```

#### `Entity* vt->create(Entity* e, voxgig_value* reqdata, voxgig_value* ctrl, PNError** err)`

Create a new entity with the given data. Returns the created entity, or `NULL` with `*err` set on failure.

```c
Entity* dynamic_descriptor = bluefinpayconex_dynamic_descriptor(client, NULL);
Entity* result = dynamic_descriptor->vt->create(dynamic_descriptor, cmap(5,
    "account_id", v_str("example_account_id"),  // char*
    "city", v_str("example_city"),  // char*
    "descriptor", v_str("example_descriptor"),  // char*
    "name", v_str("example_name"),  // char*
    "state", v_str("example_state"))  // char*
, NULL, &err);
```

#### `Entity* vt->update(Entity* e, voxgig_value* reqdata, voxgig_value* ctrl, PNError** err)`

Update an existing entity. The data must include the entity `id`. Returns the updated entity, or `NULL` with `*err` set on failure.

```c
Entity* dynamic_descriptor = bluefinpayconex_dynamic_descriptor(client, NULL);
Entity* result = dynamic_descriptor->vt->update(dynamic_descriptor, cmap(2, "id", v_str("dynamic_descriptor_id"), "account_id", v_str("account_id")), NULL, &err);
```

#### `Entity* vt->remove(Entity* e, voxgig_value* reqmatch, voxgig_value* ctrl, PNError** err)`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, or `NULL` with `*err` set on failure.

```c
Entity* dynamic_descriptor = bluefinpayconex_dynamic_descriptor(client, NULL);
Entity* result = dynamic_descriptor->vt->remove(dynamic_descriptor, cmap(2, "id", v_str("dynamic_descriptor_id"), "account_id", v_str("account_id")), NULL, &err);
if (result) {
    printf("%s\n", voxgig_to_json(result->vt->data(result, NULL)));
}
```

### Common Methods

#### `voxgig_value* vt->data(Entity* e, voxgig_value* args)`

Get the entity data. Pass a map to set it.

#### `voxgig_value* vt->matchv(Entity* e, voxgig_value* args)`

Get the entity match criteria. Pass a map to set it.

#### `Entity* vt->make(Entity* e)`

Create a new `DynamicDescriptor` entity instance with the same options.

#### `const char* vt->get_name(Entity* e)`

Return the entity name.


---

## Iframe

```c
Entity* iframe = bluefinpayconex_iframe(client, NULL);
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `achSettings` | `voxgig_value* (map)` | No |  |
| `allowedParentDomains` | `voxgig_value* (list)` | Yes | Only load the iframe if the parent page's domain matches one of the values. |
| `allowedPaymentMethods` | `voxgig_value* (list)` | Yes |  |
| `cardSettings` | `voxgig_value* (map)` | No |  |
| `clickToPaySettings` | `voxgig_value* (map)` | No | Settings for Click to Pay |
| `currency` | `char*` | No |  |
| `id` | `char*` | No |  |
| `label` | `char*` | Yes | A word or short phrase that describes the iframe instance. |
| `language` | `char*` | No | The language to render the payment form in |
| `timeout` | `double` | No | timeout in seconds |

### Field Usage by Operation

| Field | load | list | create | update | remove |
| --- | --- | --- | --- | --- | --- |
| `achSettings` | - | - | - | - | - |
| `allowedParentDomains` | - | Yes | - | Yes | - |
| `allowedPaymentMethods` | - | Yes | - | Yes | - |
| `cardSettings` | - | - | - | - | - |
| `clickToPaySettings` | - | - | - | - | - |
| `currency` | - | - | - | - | - |
| `id` | - | - | - | - | - |
| `label` | - | Yes | - | Yes | - |
| `language` | - | - | - | - | - |
| `timeout` | - | - | - | - | - |

### Operations

#### `Entity** vt->list(Entity* e, voxgig_value* reqmatch, voxgig_value* ctrl, PNError** err)`

List entities matching the given criteria. The match must include `account_id`. Returns a `NULL`-terminated array of entities, one per record, or `NULL` with `*err` set on failure.

```c
Entity* iframe = bluefinpayconex_iframe(client, NULL);
Entity** results = iframe->vt->list(iframe, cmap(1, "account_id", v_str("example")), NULL, &err);
for (size_t i = 0; results && results[i]; i++) {
    printf("%s\n", voxgig_to_json(results[i]->vt->data(results[i], NULL)));
}
```

#### `Entity* vt->load(Entity* e, voxgig_value* reqmatch, voxgig_value* ctrl, PNError** err)`

Load a single entity matching the given criteria. Returns the entity, whose record `vt->data` reads, or `NULL` with `*err` set on failure.

```c
Entity* iframe = bluefinpayconex_iframe(client, NULL);
Entity* result = iframe->vt->load(iframe, cmap(2, "account_id", v_str("account_id"), "iframe_id", v_str("iframe_id")), NULL, &err);
if (result) {
    printf("%s\n", voxgig_to_json(result->vt->data(result, NULL)));
}
```

#### `Entity* vt->create(Entity* e, voxgig_value* reqdata, voxgig_value* ctrl, PNError** err)`

Create a new entity with the given data. Returns the created entity, or `NULL` with `*err` set on failure.

```c
Entity* iframe = bluefinpayconex_iframe(client, NULL);
Entity* result = iframe->vt->create(iframe, cmap(4,
    "account_id", v_str("example_account_id"),  // char*
    "allowedParentDomains", v_list(),  // voxgig_value* (list)
    "allowedPaymentMethods", v_list(),  // voxgig_value* (list)
    "label", v_str("example_label"))  // char*
, NULL, &err);
```

#### `Entity* vt->update(Entity* e, voxgig_value* reqdata, voxgig_value* ctrl, PNError** err)`

Update an existing entity. Returns the updated entity, or `NULL` with `*err` set on failure.

```c
Entity* iframe = bluefinpayconex_iframe(client, NULL);
Entity* result = iframe->vt->update(iframe, cmap(2, "account_id", v_str("account_id"), "iframe_id", v_str("iframe_id")), NULL, &err);
```

#### `Entity* vt->remove(Entity* e, voxgig_value* reqmatch, voxgig_value* ctrl, PNError** err)`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, or `NULL` with `*err` set on failure.

```c
Entity* iframe = bluefinpayconex_iframe(client, NULL);
Entity* result = iframe->vt->remove(iframe, cmap(2, "account_id", v_str("account_id"), "iframe_id", v_str("iframe_id")), NULL, &err);
if (result) {
    printf("%s\n", voxgig_to_json(result->vt->data(result, NULL)));
}
```

### Common Methods

#### `voxgig_value* vt->data(Entity* e, voxgig_value* args)`

Get the entity data. Pass a map to set it.

#### `voxgig_value* vt->matchv(Entity* e, voxgig_value* args)`

Get the entity match criteria. Pass a map to set it.

#### `Entity* vt->make(Entity* e)`

Create a new `Iframe` entity instance with the same options.

#### `const char* vt->get_name(Entity* e)`

Return the entity name.


---

## IframeInstance

```c
Entity* iframe_instance = bluefinpayconex_iframe_instance(client, NULL);
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `amount` | `char*` | No | The amount that the payment iFrame is for |
| `currency` | `char*` | No |  |
| `customer` | `voxgig_value* (map)` | No |  |
| `id` | `char*` | No |  |
| `initializeTransaction` | `bool` | No | Make a tranaction init in the background |
| `label` | `char*` | Yes | A word or short phrase that describes the iframe instance. |
| `language` | `char*` | No |  |
| `reference` | `char*` | No | Merchant reference. |
| `timeout` | `double` | No | timeout in seconds |
| `tokens` | `voxgig_value* (list)` | No |  |

### Operations

#### `Entity* vt->load(Entity* e, voxgig_value* reqmatch, voxgig_value* ctrl, PNError** err)`

Load a single entity matching the given criteria. Returns the entity, whose record `vt->data` reads, or `NULL` with `*err` set on failure.

```c
Entity* iframe_instance = bluefinpayconex_iframe_instance(client, NULL);
Entity* result = iframe_instance->vt->load(iframe_instance, cmap(3, "id", v_str("iframe_instance_id"), "account_id", v_str("account_id"), "payment_iframe_id", v_str("payment_iframe_id")), NULL, &err);
if (result) {
    printf("%s\n", voxgig_to_json(result->vt->data(result, NULL)));
}
```

#### `Entity* vt->create(Entity* e, voxgig_value* reqdata, voxgig_value* ctrl, PNError** err)`

Create a new entity with the given data. Returns the created entity, or `NULL` with `*err` set on failure.

```c
Entity* iframe_instance = bluefinpayconex_iframe_instance(client, NULL);
Entity* result = iframe_instance->vt->create(iframe_instance, cmap(3,
    "account_id", v_str("example_account_id"),  // char*
    "payment_iframe_id", v_str("example_payment_iframe_id"),  // char*
    "label", v_str("example_label"))  // char*
, NULL, &err);
```

### Common Methods

#### `voxgig_value* vt->data(Entity* e, voxgig_value* args)`

Get the entity data. Pass a map to set it.

#### `voxgig_value* vt->matchv(Entity* e, voxgig_value* args)`

Get the entity match criteria. Pass a map to set it.

#### `Entity* vt->make(Entity* e)`

Create a new `IframeInstance` entity instance with the same options.

#### `const char* vt->get_name(Entity* e)`

Return the entity name.


---

## N3D

```c
Entity* n3_d = bluefinpayconex_n3_d(client, NULL);
```

### Common Methods

#### `voxgig_value* vt->data(Entity* e, voxgig_value* args)`

Get the entity data. Pass a map to set it.

#### `voxgig_value* vt->matchv(Entity* e, voxgig_value* args)`

Get the entity match criteria. Pass a map to set it.

#### `Entity* vt->make(Entity* e)`

Create a new `N3D` entity instance with the same options.

#### `const char* vt->get_name(Entity* e)`

Return the entity name.


---

## Record

```c
Entity* record = bluefinpayconex_record(client, NULL);
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `char*` | No |  |

### Operations

#### `Entity* vt->remove(Entity* e, voxgig_value* reqmatch, voxgig_value* ctrl, PNError** err)`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, or `NULL` with `*err` set on failure.

```c
Entity* record = bluefinpayconex_record(client, NULL);
Entity* result = record->vt->remove(record, cmap(3, "id", v_str("record_id"), "account_id", v_str("account_id"), "subscription_id", v_str("subscription_id")), NULL, &err);
if (result) {
    printf("%s\n", voxgig_to_json(result->vt->data(result, NULL)));
}
```

### Common Methods

#### `voxgig_value* vt->data(Entity* e, voxgig_value* args)`

Get the entity data. Pass a map to set it.

#### `voxgig_value* vt->matchv(Entity* e, voxgig_value* args)`

Get the entity match criteria. Pass a map to set it.

#### `Entity* vt->make(Entity* e)`

Create a new `Record` entity instance with the same options.

#### `const char* vt->get_name(Entity* e)`

Return the entity name.


---

## Subscription

```c
Entity* subscription = bluefinpayconex_subscription(client, NULL);
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `createdAt` | `char*` | No | When this schedule was created |
| `enabled` | `bool` | No | Whether this schedule is enabled or not |
| `id` | `char*` | No | The ID of the schedule |
| `periodDate` | `char*` | No | The date that should be used to calculate when a schedule should run |
| `periodId` | `char*` | No | How often a specified action should happen. |
| `records` | `voxgig_value* (list)` | No |  |
| `responseFormat` | `char*` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `char*` | No | The ShieldConex template reference |
| `updatedAt` | `char*` | No | When this record was last updated |

### Operations

#### `Entity* vt->load(Entity* e, voxgig_value* reqmatch, voxgig_value* ctrl, PNError** err)`

Load a single entity matching the given criteria. Returns the entity, whose record `vt->data` reads, or `NULL` with `*err` set on failure.

```c
Entity* subscription = bluefinpayconex_subscription(client, NULL);
Entity* result = subscription->vt->load(subscription, cmap(2, "id", v_str("subscription_id"), "account_id", v_str("account_id")), NULL, &err);
if (result) {
    printf("%s\n", voxgig_to_json(result->vt->data(result, NULL)));
}
```

#### `Entity* vt->update(Entity* e, voxgig_value* reqdata, voxgig_value* ctrl, PNError** err)`

Update an existing entity. The data must include the entity `id`. Returns the updated entity, or `NULL` with `*err` set on failure.

```c
Entity* subscription = bluefinpayconex_subscription(client, NULL);
Entity* result = subscription->vt->update(subscription, cmap(2, "id", v_str("subscription_id"), "account_id", v_str("account_id")), NULL, &err);
```

#### `Entity* vt->remove(Entity* e, voxgig_value* reqmatch, voxgig_value* ctrl, PNError** err)`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, or `NULL` with `*err` set on failure.

```c
Entity* subscription = bluefinpayconex_subscription(client, NULL);
Entity* result = subscription->vt->remove(subscription, cmap(2, "id", v_str("subscription_id"), "account_id", v_str("account_id")), NULL, &err);
if (result) {
    printf("%s\n", voxgig_to_json(result->vt->data(result, NULL)));
}
```

### Common Methods

#### `voxgig_value* vt->data(Entity* e, voxgig_value* args)`

Get the entity data. Pass a map to set it.

#### `voxgig_value* vt->matchv(Entity* e, voxgig_value* args)`

Get the entity match criteria. Pass a map to set it.

#### `Entity* vt->make(Entity* e)`

Create a new `Subscription` entity instance with the same options.

#### `const char* vt->get_name(Entity* e)`

Return the entity name.


---

## ThreeDSecureBrowserAuthenticate

```c
Entity* three_d_secure_browser_authenticate = bluefinpayconex_three_d_secure_browser_authenticate(client, NULL);
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `browser` | `voxgig_value* (map)` | No |  |
| `card` | `voxgig_value* (map)` | No |  |
| `challenge` | `voxgig_value* (map)` | No |  |
| `customer` | `voxgig_value*` | No |  |
| `purchase` | `voxgig_value* (map)` | No |  |
| `serverTransactionID` | `char*` | No | server transaction id |
| `shipping` | `voxgig_value* (map)` | No |  |
| `status` | `char*` | No | 3DS Internal status |
| `threeDSecureChallengeIndicator` | `char*` | No |  |
| `threeDSecureId` | `char*` | No | 3DSecure transaction id |
| `trace` | `voxgig_value* (map)` | No |  |

### Operations

#### `Entity* vt->create(Entity* e, voxgig_value* reqdata, voxgig_value* ctrl, PNError** err)`

Create a new entity with the given data. Returns the created entity, or `NULL` with `*err` set on failure.

```c
Entity* three_d_secure_browser_authenticate = bluefinpayconex_three_d_secure_browser_authenticate(client, NULL);
Entity* result = three_d_secure_browser_authenticate->vt->create(three_d_secure_browser_authenticate, cmap(2,
    "account_id", v_str("example_account_id"),  // char*
    "resource_id", v_str("example_resource_id"))  // char*
, NULL, &err);
```

### Common Methods

#### `voxgig_value* vt->data(Entity* e, voxgig_value* args)`

Get the entity data. Pass a map to set it.

#### `voxgig_value* vt->matchv(Entity* e, voxgig_value* args)`

Get the entity match criteria. Pass a map to set it.

#### `Entity* vt->make(Entity* e)`

Create a new `ThreeDSecureBrowserAuthenticate` entity instance with the same options.

#### `const char* vt->get_name(Entity* e)`

Return the entity name.


---

## ThreeDSecureBrowserInit

```c
Entity* three_d_secure_browser_init = bluefinpayconex_three_d_secure_browser_init(client, NULL);
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `acsResultUrl` | `voxgig_value*` | No | acs result checker url |
| `acsUrl` | `voxgig_value*` | No | acs url |
| `cvv` | `char*` | No |  |
| `expiry` | `char*` | Yes | The expiration date of the card |
| `pan` | `char*` | Yes |  |
| `paymentDetailsReference` | `char*` | No | This is a reference to your payment details, separate to your Bluefin Payment token reference |
| `serverTransactionID` | `char*` | No | server transaction id |
| `status` | `char*` | No | 3DS Internal status |
| `threeDSecureData` | `char*` | No | Acs method base 64 encoded url and token |
| `threeDSecureId` | `char*` | No | 3DSecure transaction id |

### Operations

#### `Entity* vt->create(Entity* e, voxgig_value* reqdata, voxgig_value* ctrl, PNError** err)`

Create a new entity with the given data. Returns the created entity, or `NULL` with `*err` set on failure.

```c
Entity* three_d_secure_browser_init = bluefinpayconex_three_d_secure_browser_init(client, NULL);
Entity* result = three_d_secure_browser_init->vt->create(three_d_secure_browser_init, cmap(3,
    "account_id", v_str("example_account_id"),  // char*
    "expiry", v_str("example_expiry"),  // char*
    "pan", v_str("example_pan"))  // char*
, NULL, &err);
```

### Common Methods

#### `voxgig_value* vt->data(Entity* e, voxgig_value* args)`

Get the entity data. Pass a map to set it.

#### `voxgig_value* vt->matchv(Entity* e, voxgig_value* args)`

Get the entity match criteria. Pass a map to set it.

#### `Entity* vt->make(Entity* e)`

Create a new `ThreeDSecureBrowserInit` entity instance with the same options.

#### `const char* vt->get_name(Entity* e)`

Return the entity name.


---

## TransactionDetail

```c
Entity* transaction_detail = bluefinpayconex_transaction_detail(client, NULL);
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `amounts` | `voxgig_value* (map)` | No |  |
| `auth` | `voxgig_value* (map)` | No |  |
| `card` | `voxgig_value* (map)` | No | Details about the card used for the transaction |
| `customer` | `voxgig_value* (map)` | No |  |
| `description` | `char*` | No |  |
| `id` | `char*` | No | Transaction id. |
| `items` | `voxgig_value* (list)` | No |  |
| `level2` | `voxgig_value* (map)` | No |  |
| `level3` | `voxgig_value* (map)` | No |  |
| `overrides` | `voxgig_value* (map)` | No |  |
| `shippingAddress` | `voxgig_value* (map)` | No |  |
| `status` | `char*` | Yes | The status of the transaction \| Status \| Description \| \| ------------- \| --------------------------------------------- \| \| `APPROVED` \| The transaction was approved \| \| `DECLINED` \| The transaction was declined \| \| `FAILED` \| ??? |
| `timestamp` | `char*` | No |  |
| `trace` | `voxgig_value* (map)` | No |  |

### Operations

#### `Entity* vt->load(Entity* e, voxgig_value* reqmatch, voxgig_value* ctrl, PNError** err)`

Load a single entity matching the given criteria. Returns the entity, whose record `vt->data` reads, or `NULL` with `*err` set on failure.

```c
Entity* transaction_detail = bluefinpayconex_transaction_detail(client, NULL);
Entity* result = transaction_detail->vt->load(transaction_detail, cmap(2, "account_id", v_str("account_id"), "transaction_id", v_str("transaction_id")), NULL, &err);
if (result) {
    printf("%s\n", voxgig_to_json(result->vt->data(result, NULL)));
}
```

#### `Entity* vt->update(Entity* e, voxgig_value* reqdata, voxgig_value* ctrl, PNError** err)`

Update an existing entity. Returns the updated entity, or `NULL` with `*err` set on failure.

```c
Entity* transaction_detail = bluefinpayconex_transaction_detail(client, NULL);
Entity* result = transaction_detail->vt->update(transaction_detail, cmap(2, "account_id", v_str("account_id"), "transaction_id", v_str("transaction_id")), NULL, &err);
```

### Common Methods

#### `voxgig_value* vt->data(Entity* e, voxgig_value* args)`

Get the entity data. Pass a map to set it.

#### `voxgig_value* vt->matchv(Entity* e, voxgig_value* args)`

Get the entity match criteria. Pass a map to set it.

#### `Entity* vt->make(Entity* e)`

Create a new `TransactionDetail` entity instance with the same options.

#### `const char* vt->get_name(Entity* e)`

Return the entity name.


---

## TransactionMeta

```c
Entity* transaction_meta = bluefinpayconex_transaction_meta(client, NULL);
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `customer` | `voxgig_value* (map)` | No |  |
| `description` | `char*` | No |  |
| `items` | `voxgig_value* (list)` | No |  |
| `level2` | `voxgig_value* (map)` | No |  |
| `level3` | `voxgig_value* (map)` | No |  |
| `shippingAddress` | `voxgig_value* (map)` | No |  |
| `trace` | `voxgig_value* (map)` | No |  |

### Operations

#### `Entity* vt->create(Entity* e, voxgig_value* reqdata, voxgig_value* ctrl, PNError** err)`

Create a new entity with the given data. Returns the created entity, or `NULL` with `*err` set on failure.

```c
Entity* transaction_meta = bluefinpayconex_transaction_meta(client, NULL);
Entity* result = transaction_meta->vt->create(transaction_meta, cmap(1,
    "account_id", v_str("example_account_id"))  // char*
, NULL, &err);
```

### Common Methods

#### `voxgig_value* vt->data(Entity* e, voxgig_value* args)`

Get the entity data. Pass a map to set it.

#### `voxgig_value* vt->matchv(Entity* e, voxgig_value* args)`

Get the entity match criteria. Pass a map to set it.

#### `Entity* vt->make(Entity* e)`

Create a new `TransactionMeta` entity instance with the same options.

#### `const char* vt->get_name(Entity* e)`

Return the entity name.


---

## Webhook

```c
Entity* webhook = bluefinpayconex_webhook(client, NULL);
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `event` | `char*` | Yes |  |
| `id` | `char*` | No |  |
| `url` | `char*` | Yes | Where we should sent a notification about updates |

### Operations

#### `Entity** vt->list(Entity* e, voxgig_value* reqmatch, voxgig_value* ctrl, PNError** err)`

List entities matching the given criteria. The match must include `account_id`. Returns a `NULL`-terminated array of entities, one per record, or `NULL` with `*err` set on failure.

```c
Entity* webhook = bluefinpayconex_webhook(client, NULL);
Entity** results = webhook->vt->list(webhook, cmap(1, "account_id", v_str("example")), NULL, &err);
for (size_t i = 0; results && results[i]; i++) {
    printf("%s\n", voxgig_to_json(results[i]->vt->data(results[i], NULL)));
}
```

#### `Entity* vt->load(Entity* e, voxgig_value* reqmatch, voxgig_value* ctrl, PNError** err)`

Load a single entity matching the given criteria. Returns the entity, whose record `vt->data` reads, or `NULL` with `*err` set on failure.

```c
Entity* webhook = bluefinpayconex_webhook(client, NULL);
Entity* result = webhook->vt->load(webhook, cmap(2, "id", v_str("webhook_id"), "account_id", v_str("account_id")), NULL, &err);
if (result) {
    printf("%s\n", voxgig_to_json(result->vt->data(result, NULL)));
}
```

#### `Entity* vt->create(Entity* e, voxgig_value* reqdata, voxgig_value* ctrl, PNError** err)`

Create a new entity with the given data. Returns the created entity, or `NULL` with `*err` set on failure.

```c
Entity* webhook = bluefinpayconex_webhook(client, NULL);
Entity* result = webhook->vt->create(webhook, cmap(3,
    "account_id", v_str("example_account_id"),  // char*
    "event", v_str("example_event"),  // char*
    "url", v_str("example_url"))  // char*
, NULL, &err);
```

#### `Entity* vt->update(Entity* e, voxgig_value* reqdata, voxgig_value* ctrl, PNError** err)`

Update an existing entity. The data must include the entity `id`. Returns the updated entity, or `NULL` with `*err` set on failure.

```c
Entity* webhook = bluefinpayconex_webhook(client, NULL);
Entity* result = webhook->vt->update(webhook, cmap(2, "id", v_str("webhook_id"), "account_id", v_str("account_id")), NULL, &err);
```

#### `Entity* vt->remove(Entity* e, voxgig_value* reqmatch, voxgig_value* ctrl, PNError** err)`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, or `NULL` with `*err` set on failure.

```c
Entity* webhook = bluefinpayconex_webhook(client, NULL);
Entity* result = webhook->vt->remove(webhook, cmap(2, "id", v_str("webhook_id"), "account_id", v_str("account_id")), NULL, &err);
if (result) {
    printf("%s\n", voxgig_to_json(result->vt->data(result, NULL)));
}
```

### Common Methods

#### `voxgig_value* vt->data(Entity* e, voxgig_value* args)`

Get the entity data. Pass a map to set it.

#### `voxgig_value* vt->matchv(Entity* e, voxgig_value* args)`

Get the entity match criteria. Pass a map to set it.

#### `Entity* vt->make(Entity* e)`

Create a new `Webhook` entity instance with the same options.

#### `const char* vt->get_name(Entity* e)`

Return the entity name.


---

## Client options

A client takes these options when it is created. Where you leave one out, it
starts from the default shown: the SDK's own configuration where it sets one,
else the option schema's.
A dotted name is a key inside a block, so `allow.method` is the
`method` key of `allow`.
A credential's default is never printed.

| Option | Type | Default | Description |
| --- | --- | --- | --- |
| `allow.method` | string | `'GET,PUT,POST,PATCH,DELETE,OPTIONS'` | The HTTP methods the client may send, comma-separated. |
| `allow.op` | string | `'create,update,patch,load,list,remove,command,direct,graphql'` | The operations the client may call, comma-separated, each an operation key such as `load` or `<entity>.<op>`. |
| `apikey` | string | none | The API key the client authenticates with. |
| `auth` | map | `{basic: false, in: '', name: '', prefix: 'Bearer', scheme: ''}` | How the client sends its credential, set key by key in the `auth.*` rows. Null sends no credential, so a client that calls only endpoints needing none is created without one. |
| `auth.basic` | boolean | `false` | Whether the API key is sent as an HTTP Basic credential. |
| `auth.in` | string | `''` | Where the credential is sent: `header`, `query` or `cookie`. Empty is the header. |
| `auth.name` | string | `''` | The header, query parameter or cookie that carries the credential. Empty is the name the API declares. |
| `auth.prefix` | string | `'Bearer'` | The scheme word sent before the credential, such as `Bearer`. Empty sends the credential alone. |
| `auth.scheme` | string | `''` | The security scheme the client authenticates with, by the name the API declares or by a kind only one scheme has: basic, key or hmac. Empty is the scheme of the server the client uses, else the API's own. |
| `base` | string | `'https://api.payconex.net/'` | The base URL every request path is joined to. |
| `clean.active` | boolean | `true` | Whether the client masks credentials in everything it emits. |
| `clean.hint` | string | `'0'` | How many trailing characters of a masked value stay visible. |
| `clean.keys` | string | `'key,secret,token,refresh,password,passwd,authorization,cookie,credential,signature'` | Field names whose values are masked, comma-separated, matched by containment ignoring case, `-` and `_`. |
| `clean.mask` | string | `'[redacted]'` | The text that replaces a masked value. |
| `clean.min` | string | `'4'` | The length of the shortest value the client registers for masking. |
| `clean.values` | string | `''` | Further values to mask wherever they appear, comma-separated. |
| `entity` | map | none | Settings per entity, keyed by entity name. |
| `feature` | map | none | Settings per feature, keyed by feature name. Each feature lists its own options. |
| `headers` | map | `{content-type: 'application/json'}` | Headers sent with every request, keyed by header name. |
| `maxBuffer` | number \| nil | none | The most bytes a response body read into memory may hold. Unset, the client allows 16 MiB. |
| `params` | map | none | Default values for path and query parameters, keyed by parameter name. A value given on the call or the entity wins, and an operation never receives a parameter it does not declare. |
| `prefix` | string | `''` | A path added before every request path. |
| `secret` | string | none | The API secret: the password sent with the API key as an HTTP Basic credential, or the key a signing scheme signs each request with. |
| `server` | string \| map \| nil | none | The name of a declared server, or values for the variables in the base URL keyed by variable name. A non-empty `base` wins. |
| `suffix` | string | `''` | A path added after every request path. |
| `system.fetch` | any | none | A transport function the client sends every request through, in place of its own. |
| `system.nonce` | string \| nil | none | The nonce a signed request carries. Read in test mode only, to pin a signature. |
| `system.now` | number \| nil | none | The time a signed request is stamped with, in seconds since the epoch. Read in test mode only, to pin a signature. |
| `test.active` | boolean | `false` | Whether the client is in test mode. |
| `test.entity` | map | none | Test-mode settings, keyed by entity name. |
| `tls.ca` | string | `''` | A PEM certificate authority, trusted in place of the system's. |
| `tls.fingerprint` | string | `''` | The SHA-256 fingerprint of the one server certificate to trust. |


---

## Features

| Feature | Version | Description |
| --- | --- | --- |
| `audit` | 0.0.1 | Audit trail |
| `clienttrack` | 0.0.1 | Client tracking |
| `debug` | 0.0.1 | Debug capture |
| `hmac` | 0.0.1 | HMAC signing |
| `idempotency` | 0.0.1 | Idempotency |
| `log` | 0.0.1 | Logging |
| `metrics` | 0.0.1 | Metrics |
| `paging` | 0.0.1 | Paging |
| `ratelimit` | 0.0.1 | Rate limiting |
| `retry` | 0.0.1 | Retry |
| `telemetry` | 0.0.1 | Telemetry |
| `test` | 0.0.1 | Test transport |
| `timeout` | 0.0.1 | Timeout |


Features are activated via the `feature` option:

```c
PNError* err = NULL;
BluefinPayconexSDK* client = bluefinpayconex_sdk_new(cmap(1,
    "feature", cmap(13,
        "audit", cmap(1, "active", v_bool(true)),
        "clienttrack", cmap(1, "active", v_bool(true)),
        "debug", cmap(1, "active", v_bool(true)),
        "hmac", cmap(1, "active", v_bool(true)),
        "idempotency", cmap(1, "active", v_bool(true)),
        "log", cmap(1, "active", v_bool(true)),
        "metrics", cmap(1, "active", v_bool(true)),
        "paging", cmap(1, "active", v_bool(true)),
        "ratelimit", cmap(1, "active", v_bool(true)),
        "retry", cmap(1, "active", v_bool(true)),
        "telemetry", cmap(1, "active", v_bool(true)),
        "test", cmap(1, "active", v_bool(true)),
        "timeout", cmap(1, "active", v_bool(true)))
), &err);
```


### Configuring features

`hmac` is active by default; every other feature is inactive until switched on.
Every option below keeps its default unless you name it.

The array form of `feature` is significant: several features wrap the
transport, and the order you list them in is the order they nest.

#### Ordering

`ratelimit`, `retry`, `timeout` wrap the transport. Each
wraps whatever is already installed, so **activation order is nesting order**:
a feature activated later sits OUTSIDE one activated earlier, and sees the call
first.

That decides behaviour, not just sequence: a feature that short-circuits the
call stops every feature nested inside it from
ever seeing that call.

`audit`, `clienttrack`, `debug`, `idempotency`, `log`, `metrics`, `paging`, `telemetry` attach to pipeline hooks
rather than the transport, so their order does not affect what they observe.

#### `audit`

Audit trail.

**Configuration**

| Option | Default |
|---|---|
| `active` | `false` |
| `actor` | `'anonymous'` |
| `max` | `1000` |

| Option | Type |
|---|---|
| `now` | function |
| `sink` | function |

These take no default: the feature behaves one way when you supply them and
another when you do not.

**Usage**

Set `feature.audit.active` to true in the client options, and override any option above in the same entry. Every option keeps
its default unless you name it.

**Considerations**

- Attaches to pipeline hooks, not the transport, so activation order does
  not change what it observes.
- Inactive by default: leaving it out costs nothing at runtime.

#### `clienttrack`

Client tracking.

**Configuration**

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

These take no default: the feature behaves one way when you supply them and
another when you do not.

**Usage**

Set `feature.clienttrack.active` to true in the client options, and override any option above in the same entry. Every option keeps
its default unless you name it.

**Considerations**

- Attaches to pipeline hooks, not the transport, so activation order does
  not change what it observes.
- Inactive by default: leaving it out costs nothing at runtime.

#### `debug`

Debug capture.

**Configuration**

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

These take no default: the feature behaves one way when you supply them and
another when you do not.

**Usage**

Set `feature.debug.active` to true in the client options, and override any option above in the same entry. Every option keeps
its default unless you name it.

**Considerations**

- Attaches to pipeline hooks, not the transport, so activation order does
  not change what it observes.
- Inactive by default: leaving it out costs nothing at runtime.

#### `hmac`

HMAC signing.

**Configuration**

| Option | Default |
|---|---|
| `active` | `true` |

**Usage**

Set `feature.hmac.active` to true in the client options, and override any option above in the same entry. Every option keeps
its default unless you name it.

**Considerations**

- Signs each attempt next to the base transport, inside every wrapping feature,
  wherever it sits in the activation order: a retry is signed afresh, and a
  response served without reaching the transport is never signed.
- Active by default: set `feature.hmac.active` to false to switch it off.

#### `idempotency`

Idempotency.

**Configuration**

| Option | Default |
|---|---|
| `active` | `false` |
| `header` | `'Idempotency-Key'` |
| `methods` | `['POST', 'PUT', 'PATCH', 'DELETE']` |
| `ops` | `['create', 'update', 'remove']` |

| Option | Type |
|---|---|
| `keygen` | function |

These take no default: the feature behaves one way when you supply them and
another when you do not.

**Usage**

Set `feature.idempotency.active` to true in the client options, and override any option above in the same entry. Every option keeps
its default unless you name it.

**Considerations**

- Attaches to pipeline hooks, not the transport, so activation order does
  not change what it observes.
- Inactive by default: leaving it out costs nothing at runtime.

#### `log`

Logging.

**Configuration**

| Option | Default |
|---|---|
| `active` | `false` |

| Option | Type |
|---|---|
| `level` | string |
| `logger` | any |

These take no default: the feature behaves one way when you supply them and
another when you do not.

**Usage**

Set `feature.log.active` to true in the client options, and override any option above in the same entry. Every option keeps
its default unless you name it.

**Considerations**

- Attaches to pipeline hooks, not the transport, so activation order does
  not change what it observes.
- Inactive by default: leaving it out costs nothing at runtime.

#### `metrics`

Metrics.

**Configuration**

| Option | Default |
|---|---|
| `active` | `false` |

| Option | Type |
|---|---|
| `now` | function |
| `sink` | function |

These take no default: the feature behaves one way when you supply them and
another when you do not.

**Usage**

Set `feature.metrics.active` to true in the client options, and override any option above in the same entry. Every option keeps
its default unless you name it.

**Considerations**

- Attaches to pipeline hooks, not the transport, so activation order does
  not change what it observes.
- Inactive by default: leaving it out costs nothing at runtime.

#### `paging`

Paging.

**Configuration**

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

These take no default: the feature behaves one way when you supply them and
another when you do not.

**Usage**

Set `feature.paging.active` to true in the client options, and override any option above in the same entry. Every option keeps
its default unless you name it.

**Considerations**

- Attaches to pipeline hooks, not the transport, so activation order does
  not change what it observes.
- Inactive by default: leaving it out costs nothing at runtime.

#### `ratelimit`

Rate limiting.

**Configuration**

| Option | Default |
|---|---|
| `active` | `false` |
| `rate` | `5` |

| Option | Type |
|---|---|
| `burst` | number |
| `now` | function |
| `sleep` | function |

These take no default: the feature behaves one way when you supply them and
another when you do not.

**Usage**

Set `feature.ratelimit.active` to true in the client options, and override any option above in the same entry. Every option keeps
its default unless you name it.

**Considerations**

- Wraps the transport: its place in the activation order decides what it
  sees. See [Ordering](#ordering) above.
- Inactive by default: leaving it out costs nothing at runtime.

#### `retry`

Retry.

**Configuration**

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

These take no default: the feature behaves one way when you supply them and
another when you do not.

**Usage**

Set `feature.retry.active` to true in the client options, and override any option above in the same entry. Every option keeps
its default unless you name it.

**Considerations**

- Wraps the transport: its place in the activation order decides what it
  sees. See [Ordering](#ordering) above.
- Inactive by default: leaving it out costs nothing at runtime.

#### `telemetry`

Telemetry.

**Configuration**

| Option | Default |
|---|---|
| `active` | `false` |

| Option | Type |
|---|---|
| `exporter` | function |
| `headers` | map |
| `idgen` | function |
| `now` | function |

These take no default: the feature behaves one way when you supply them and
another when you do not.

**Usage**

Set `feature.telemetry.active` to true in the client options, and override any option above in the same entry. Every option keeps
its default unless you name it.

**Considerations**

- Attaches to pipeline hooks, not the transport, so activation order does
  not change what it observes.
- Inactive by default: leaving it out costs nothing at runtime.

#### `test`

Test transport.

**Configuration**

| Option | Default |
|---|---|
| `active` | `false` |

| Option | Type |
|---|---|
| `binary` | map |
| `entity` | map |
| `net` | map |

These take no default: the feature behaves one way when you supply them and
another when you do not.

**Usage**

Set `feature.test.active` to true in the client options, and override any option above in the same entry. Every option keeps
its default unless you name it.

**Considerations**

- Installs the BASE transport that the wrapping features wrap, so it must be
  activated before them.
- Also attaches to pipeline hooks.
- Inactive by default: leaving it out costs nothing at runtime.

#### `timeout`

Timeout.

**Configuration**

| Option | Default |
|---|---|
| `active` | `false` |
| `ms` | `30000` |

| Option | Type |
|---|---|
| `clearTimer` | function |
| `now` | function |
| `setTimer` | function |

These take no default: the feature behaves one way when you supply them and
another when you do not.

**Usage**

Set `feature.timeout.active` to true in the client options, and override any option above in the same entry. Every option keeps
its default unless you name it.

**Considerations**

- Wraps the transport: its place in the activation order decides what it
  sees. See [Ordering](#ordering) above.
- Inactive by default: leaving it out costs nothing at runtime.

