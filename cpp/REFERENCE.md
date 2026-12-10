# BluefinPayconex C++ SDK Reference

Complete API reference for the BluefinPayconex C++ SDK.


## BluefinPayconexSDK

### Constructor

```cpp
#include "core/sdk.hpp"

using namespace sdk;

auto client = std::make_shared<BluefinPayconexSDK>(options);
```

Create a new SDK client instance. `options` is an `sdk::Value` map.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `options` | `Value` | SDK configuration options (a map). |
| `options["apikey"]` | `std::string` | API key for authentication. |
| `options["secret"]` | `std::string` | API secret for authentication. |
| `options["base"]` | `std::string` | Base URL of the API server. |
| `options["prefix"]` | `std::string` | URL path prefix prepended to all requests. |
| `options["suffix"]` | `std::string` | URL path suffix appended to all requests. |
| `options["headers"]` | `Value` | Headers sent with every request. |
| `options["params"]` | `Value` | Defaults for the path and query parameters an operation declares, keyed by the model's name or the API's: used where the call and the entity give none, and for the placeholders of a direct request's path. A parameter no operation declares is never sent. |
| `options["feature"]` | `Value` | Feature activation flags. |
| `options["system"]` | `Value` | System overrides, such as a custom fetch function. |
| `options["tls"]` | `Value` | Trust for the transport's TLS: `fingerprint`, the server certificate's SHA-256, bare or colon-paired, or `ca`, a PEM trusted as the authority. Verification stays on. |


### Servers

The API declares these servers. Pass a name from the table as the `server`
option to send each request to that server's URL. A `base` option wins over
it, and with neither the client uses the first server.

| Name | URL |
| --- | --- |
| `prod` | `https://api.payconex.net/` |
| `cert` | `https://api-cert.payconex.net` |


### Static Methods

#### `BluefinPayconexSDK::testSDK(testopts, sdkopts)`

Create a test client with mock features active. Both arguments may be
`Value::undef()`; a no-arg overload is also provided.

```cpp
auto client = BluefinPayconexSDK::testSDK();
```


### Instance Methods

#### `account(entopts = Value::undef()) -> std::shared_ptr<AccountEntity>`

Create a new `AccountEntity` instance bound to this client.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `account_updater_schedule_with_result(entopts = Value::undef()) -> std::shared_ptr<AccountUpdaterScheduleWithResultEntity>`

Create a new `AccountUpdaterScheduleWithResultEntity` instance bound to this client.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `account_updater_subscription_with_result(entopts = Value::undef()) -> std::shared_ptr<AccountUpdaterSubscriptionWithResultEntity>`

Create a new `AccountUpdaterSubscriptionWithResultEntity` instance bound to this client.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `account_updater_update(entopts = Value::undef()) -> std::shared_ptr<AccountUpdaterUpdateEntity>`

Create a new `AccountUpdaterUpdateEntity` instance bound to this client.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `api_key(entopts = Value::undef()) -> std::shared_ptr<ApiKeyEntity>`

Create a new `ApiKeyEntity` instance bound to this client.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `api_key_scope(entopts = Value::undef()) -> std::shared_ptr<ApiKeyScopeEntity>`

Create a new `ApiKeyScopeEntity` instance bound to this client.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `apple_pay_merchant_detail(entopts = Value::undef()) -> std::shared_ptr<ApplePayMerchantDetailEntity>`

Create a new `ApplePayMerchantDetailEntity` instance bound to this client.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `apple_pay_session(entopts = Value::undef()) -> std::shared_ptr<ApplePaySessionEntity>`

Create a new `ApplePaySessionEntity` instance bound to this client.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `dynamic_descriptor(entopts = Value::undef()) -> std::shared_ptr<DynamicDescriptorEntity>`

Create a new `DynamicDescriptorEntity` instance bound to this client.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `iframe(entopts = Value::undef()) -> std::shared_ptr<IframeEntity>`

Create a new `IframeEntity` instance bound to this client.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `iframe_instance(entopts = Value::undef()) -> std::shared_ptr<IframeInstanceEntity>`

Create a new `IframeInstanceEntity` instance bound to this client.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `n3_d(entopts = Value::undef()) -> std::shared_ptr<N3DEntity>`

Create a new `N3DEntity` instance bound to this client.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `record(entopts = Value::undef()) -> std::shared_ptr<RecordEntity>`

Create a new `RecordEntity` instance bound to this client.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `subscription(entopts = Value::undef()) -> std::shared_ptr<SubscriptionEntity>`

Create a new `SubscriptionEntity` instance bound to this client.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `three_d_secure_browser_authenticate(entopts = Value::undef()) -> std::shared_ptr<ThreeDSecureBrowserAuthenticateEntity>`

Create a new `ThreeDSecureBrowserAuthenticateEntity` instance bound to this client.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `three_d_secure_browser_init(entopts = Value::undef()) -> std::shared_ptr<ThreeDSecureBrowserInitEntity>`

Create a new `ThreeDSecureBrowserInitEntity` instance bound to this client.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `transaction_detail(entopts = Value::undef()) -> std::shared_ptr<TransactionDetailEntity>`

Create a new `TransactionDetailEntity` instance bound to this client.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `transaction_meta(entopts = Value::undef()) -> std::shared_ptr<TransactionMetaEntity>`

Create a new `TransactionMetaEntity` instance bound to this client.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `webhook(entopts = Value::undef()) -> std::shared_ptr<WebhookEntity>`

Create a new `WebhookEntity` instance bound to this client.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `optionsMap() -> Value`

Return a deep copy of the current SDK options.

#### `getUtility() -> UtilityPtr`

Return a copy of the SDK utility object.

#### `direct(fetchargs) -> Value`

Make a direct HTTP request to any API endpoint. Returns a result `Value` with `ok`, `status`, `headers`, `data`, and `text` (or `err` on failure). This escape hatch never throws — branch on `getp(result, "ok")`.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `fetchargs["path"]` | `std::string` | URL path with optional `{param}` placeholders. |
| `fetchargs["method"]` | `std::string` | HTTP method (default: `"GET"`). |
| `fetchargs["params"]` | `Value` | Path parameter values. |
| `fetchargs["query"]` | `Value` | Query string parameters. |
| `fetchargs["headers"]` | `Value` | Request headers (merged with defaults). |
| `fetchargs["body"]` | `Value` | Request body (maps are JSON-serialized). |

**Returns:** `Value` (result map)

#### `prepare(fetchargs) -> Value`

Prepare a fetch definition without sending. Returns the `fetchdef` and throws on error.


---

## AccountEntity

```cpp
auto account = client->account();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `std::string` | No |  |

### Common Methods

#### `data(arg = Value::undef()) -> Value`

Get the entity data (no argument) or set it (with a map argument).

#### `match(arg = Value::undef()) -> Value`

Get the entity match criteria (no argument) or set it (with a map argument).

#### `make() -> EntityPtr`

Create a new `AccountEntity` instance with the same options.

#### `getName() -> std::string`

Return the entity name.


---

## AccountUpdaterScheduleWithResultEntity

```cpp
auto account_updater_schedule_with_result = client->account_updater_schedule_with_result();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `createdAt` | `std::string` | Yes | When this record was created |
| `enabled` | `bool` | Yes | Whether this record is enabled or not |
| `expiry` | `std::string` | No | The card expiration of the record |
| `id` | `std::string` | Yes | The ID of this record |
| `mostRecentUpdate` | `std::map<std::string, Value>` | No |  |
| `token` | `std::string` | Yes | The token that can be used to fetch the real PAN to be updated |
| `type` | `std::string` | Yes | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `updatedAt` | `std::string` | Yes | When this record was updated |

### Operations

#### `list(reqmatch, ctrl) -> std::vector<SdkEntityPtr>`

List entities matching the given criteria. The match must include `account_id`, `schedule_id`. Returns one entity per record and throws on error.

```cpp
std::vector<SdkEntityPtr> results = client->account_updater_schedule_with_result()->list(vmap({{"account_id", Value("example")}, {"schedule_id", Value("example")}}), Value::undef());
for (const auto& account_updater_schedule_with_result : results) {
  std::cout << Struct::jsonify(account_updater_schedule_with_result->data()) << std::endl;
}
```

### Common Methods

#### `data(arg = Value::undef()) -> Value`

Get the entity data (no argument) or set it (with a map argument).

#### `match(arg = Value::undef()) -> Value`

Get the entity match criteria (no argument) or set it (with a map argument).

#### `make() -> EntityPtr`

Create a new `AccountUpdaterScheduleWithResultEntity` instance with the same options.

#### `getName() -> std::string`

Return the entity name.


---

## AccountUpdaterSubscriptionWithResultEntity

```cpp
auto account_updater_subscription_with_result = client->account_updater_subscription_with_result();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `account_updater_pan_updates` | `std::vector<Value>` | No | Details about the subscription to create |
| `createdAt` | `std::string` | No | When this schedule was created |
| `enabled` | `bool` | No | Whether this schedule is enabled or not |
| `id` | `std::string` | No | The ID of the schedule |
| `periodDate` | `std::string` | No | The date that should be used to calculate when a schedule should run |
| `periodId` | `std::string` | No | How often a specified action should happen. |
| `records` | `std::vector<Value>` | No |  |
| `responseFormat` | `std::string` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `std::string` | No | The ShieldConex template reference |
| `updatedAt` | `std::string` | No | When this record was last updated |

### Operations

#### `create(reqdata, ctrl) -> SdkEntityPtr`

Create a new entity with the given data. Returns the created entity and throws on error.

```cpp
SdkEntityPtr result = client->account_updater_subscription_with_result()->create(vmap({
    {"account_id", Value("example_account_id")},  // std::string
    {"subscription_id", Value("example_subscription_id")},  // std::string
}), Value::undef());
```

### Common Methods

#### `data(arg = Value::undef()) -> Value`

Get the entity data (no argument) or set it (with a map argument).

#### `match(arg = Value::undef()) -> Value`

Get the entity match criteria (no argument) or set it (with a map argument).

#### `make() -> EntityPtr`

Create a new `AccountUpdaterSubscriptionWithResultEntity` instance with the same options.

#### `getName() -> std::string`

Return the entity name.


---

## AccountUpdaterUpdateEntity

```cpp
auto account_updater_update = client->account_updater_update();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `accountUpdaterScheduleRecordId` | `std::string` | No | The Account Updater Schedule record associated with this update |
| `format` | `std::string` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `id` | `std::string` | No | The ID of this specific update |
| `newExpiry` | `std::string` | No | The new expiry that was fetched from the Account Updater |
| `newToken` | `std::string` | No | The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, or a raw PAN, depending on the requested format) |
| `oldExpiry` | `std::string` | No | The old expiry from before the update happened |
| `oldToken` | `std::string` | No | The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, depending on how the schedule was created) |
| `recurringSchedules` | `std::vector<Value>` | No | The list of PayConex recurring schedules associated with this update |
| `status` | `std::string` | No | The status that was returned for a specific update request from the AccountUpdater Service. |
| `updateId` | `std::string` | No | The ID linking updates together |
| `updatedAt` | `std::string` | No | The time that the record was updated at |

### Operations

#### `list(reqmatch, ctrl) -> std::vector<SdkEntityPtr>`

List entities matching the given criteria. The match must include `account_id`, `update_id`. Returns one entity per record and throws on error.

```cpp
std::vector<SdkEntityPtr> results = client->account_updater_update()->list(vmap({{"account_id", Value("example")}, {"update_id", Value("example")}}), Value::undef());
for (const auto& account_updater_update : results) {
  std::cout << Struct::jsonify(account_updater_update->data()) << std::endl;
}
```

### Common Methods

#### `data(arg = Value::undef()) -> Value`

Get the entity data (no argument) or set it (with a map argument).

#### `match(arg = Value::undef()) -> Value`

Get the entity match criteria (no argument) or set it (with a map argument).

#### `make() -> EntityPtr`

Create a new `AccountUpdaterUpdateEntity` instance with the same options.

#### `getName() -> std::string`

Return the entity name.


---

## ApiKeyEntity

```cpp
auto api_key = client->api_key();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `accounts` | `std::vector<Value>` | No |  |
| `enabled` | `bool` | No | Indicates if the key is enabled. |
| `expiresAt` | `std::string` | No | Timestamp at which point this API Key will expire. |
| `expiresIn` | `std::string` | No | How long this key should live for. |
| `id` | `std::string` | No | The ID of this APIKey |
| `label` | `std::string` | No | A word or short phrase that describes an API Key. |
| `methods` | `std::vector<Value>` | No |  |
| `scopes` | `std::vector<Value>` | No |  |
| `secret` | `std::string` | No | Secret Key. |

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

#### `list(reqmatch, ctrl) -> std::vector<SdkEntityPtr>`

List entities matching the given criteria. The match must include `account_id`. Returns one entity per record and throws on error.

```cpp
std::vector<SdkEntityPtr> results = client->api_key()->list(vmap({{"account_id", Value("example")}}), Value::undef());
for (const auto& api_key : results) {
  std::cout << Struct::jsonify(api_key->data()) << std::endl;
}
```

#### `load(reqmatch, ctrl) -> SdkEntityPtr`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, and throws on error.

```cpp
SdkEntityPtr result = client->api_key()->load(vmap({{"id", Value("api_key_id")}, {"account_id", Value("account_id")}}), Value::undef());
std::cout << Struct::jsonify(result->data()) << std::endl;
```

#### `create(reqdata, ctrl) -> SdkEntityPtr`

Create a new entity with the given data. Returns the created entity and throws on error.

```cpp
SdkEntityPtr result = client->api_key()->create(vmap({
    {"account_id", Value("example_account_id")},  // std::string
    {"label", Value("example_label")},  // std::string
    {"scopes", vlist()},  // std::vector<Value>
}), Value::undef());
```

#### `update(reqdata, ctrl) -> SdkEntityPtr`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and throws on error.

```cpp
SdkEntityPtr result = client->api_key()->update(vmap({
    {"id", Value("api_key_id")},
    {"account_id", Value("account_id")},
    // Fields to update
}), Value::undef());
```

#### `remove(reqmatch, ctrl) -> SdkEntityPtr`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and throws on error.

```cpp
SdkEntityPtr result = client->api_key()->remove(vmap({{"id", Value("api_key_id")}, {"account_id", Value("account_id")}}), Value::undef());
std::cout << Struct::jsonify(result->data()) << std::endl;
```

### Common Methods

#### `data(arg = Value::undef()) -> Value`

Get the entity data (no argument) or set it (with a map argument).

#### `match(arg = Value::undef()) -> Value`

Get the entity match criteria (no argument) or set it (with a map argument).

#### `make() -> EntityPtr`

Create a new `ApiKeyEntity` instance with the same options.

#### `getName() -> std::string`

Return the entity name.


---

## ApiKeyScopeEntity

```cpp
auto api_key_scope = client->api_key_scope();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `category` | `std::string` | No | Scoped category |
| `description` | `std::string` | No | A short description for the scope |
| `enabled` | `bool` | No | Indicates if the scope is enabled. |
| `level` | `int64_t` | No | The scopes level. |
| `scope` | `std::string` | No | \| **Scope** \| **Description** \| \|---------------------------------------\|------------------------------------\| \| `pcx:account_updater:results:read` \|View Account Updater results \| \| `pcx:account_updater:schedules:create` \|Create an… |

### Operations

#### `list(reqmatch, ctrl) -> std::vector<SdkEntityPtr>`

List entities matching the given criteria. The match is optional — pass `Value::undef()` to list all records. Returns one entity per record and throws on error.

```cpp
std::vector<SdkEntityPtr> results = client->api_key_scope()->list(Value::undef(), Value::undef());
for (const auto& api_key_scope : results) {
  std::cout << Struct::jsonify(api_key_scope->data()) << std::endl;
}
```

### Common Methods

#### `data(arg = Value::undef()) -> Value`

Get the entity data (no argument) or set it (with a map argument).

#### `match(arg = Value::undef()) -> Value`

Get the entity match criteria (no argument) or set it (with a map argument).

#### `make() -> EntityPtr`

Create a new `ApiKeyScopeEntity` instance with the same options.

#### `getName() -> std::string`

Return the entity name.


---

## ApplePayMerchantDetailEntity

```cpp
auto apple_pay_merchant_detail = client->apple_pay_merchant_detail();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `domains` | `std::vector<Value>` | Yes | The list of domains registered with ApplePay |
| `merchantUrl` | `std::string` | Yes | The Merchant URL |
| `partnerMerchantName` | `std::string` | No | The display name of the merchant |
| `payconexAccountId` | `std::string` | Yes | The Account ID of the account that made the request |

### Field Usage by Operation

| Field | load | create |
| --- | --- | --- |
| `domains` | - | - |
| `merchantUrl` | - | Yes |
| `partnerMerchantName` | - | - |
| `payconexAccountId` | - | - |

### Operations

#### `load(reqmatch, ctrl) -> SdkEntityPtr`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, and throws on error.

```cpp
SdkEntityPtr result = client->apple_pay_merchant_detail()->load(vmap({{"account_id", Value(1)}}), Value::undef());
std::cout << Struct::jsonify(result->data()) << std::endl;
```

#### `create(reqdata, ctrl) -> SdkEntityPtr`

Create a new entity with the given data. Returns the created entity and throws on error.

```cpp
SdkEntityPtr result = client->apple_pay_merchant_detail()->create(vmap({
    {"account_id", Value(1)},  // int64_t
    {"domains", vlist()},  // std::vector<Value>
}), Value::undef());
```

### Common Methods

#### `data(arg = Value::undef()) -> Value`

Get the entity data (no argument) or set it (with a map argument).

#### `match(arg = Value::undef()) -> Value`

Get the entity match criteria (no argument) or set it (with a map argument).

#### `make() -> EntityPtr`

Create a new `ApplePayMerchantDetailEntity` instance with the same options.

#### `getName() -> std::string`

Return the entity name.


---

## ApplePaySessionEntity

```cpp
auto apple_pay_session = client->apple_pay_session();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `displayName` | `std::string` | No | The name that will be printed on the button |
| `display_name` | `std::string` | No | The name to be displayed on the payment sheet |
| `domainName` | `std::string` | No | The domain that requested the payment session |
| `epochTimestamp` | `int64_t` | No | The timestamp for when the session was requested |
| `expiresAt` | `int64_t` | No | When the session expires |
| `merchantIdentifier` | `std::string` | No | The Base64 representation of the merhchant identifier |
| `merchantSessionIdentifier` | `std::string` | No | The identifier for the current session |
| `nonce` | `int64_t` | No | A unique nonce |
| `operationalAnalyticsIdentifier` | `std::string` | No | Identifier for Apple Analytics |
| `referrer` | `std::string` | Yes | The domain that the button will be loaded on |
| `retries` | `int64_t` | No | The number of retries |
| `signature` | `std::string` | No | The signature returned by Apple |

### Operations

#### `create(reqdata, ctrl) -> SdkEntityPtr`

Create a new entity with the given data. Returns the created entity and throws on error.

```cpp
SdkEntityPtr result = client->apple_pay_session()->create(vmap({
    {"account_id", Value(1)},  // int64_t
    {"referrer", Value("example_referrer")},  // std::string
}), Value::undef());
```

### Common Methods

#### `data(arg = Value::undef()) -> Value`

Get the entity data (no argument) or set it (with a map argument).

#### `match(arg = Value::undef()) -> Value`

Get the entity match criteria (no argument) or set it (with a map argument).

#### `make() -> EntityPtr`

Create a new `ApplePaySessionEntity` instance with the same options.

#### `getName() -> std::string`

Return the entity name.


---

## DynamicDescriptorEntity

```cpp
auto dynamic_descriptor = client->dynamic_descriptor();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `city` | `std::string` | No | City for the dynamic descriptor |
| `descriptor` | `std::string` | No | Descriptor content |
| `id` | `std::string` | No | The Alphanumeric ID of the dynamic descriptor |
| `name` | `std::string` | No | Name of the dynamic descriptor |
| `state` | `std::string` | No |  |

### Field Usage by Operation

| Field | load | list | create | update | remove |
| --- | --- | --- | --- | --- | --- |
| `city` | - | - | Yes | - | - |
| `descriptor` | - | - | Yes | - | - |
| `id` | - | - | - | - | - |
| `name` | - | - | Yes | - | - |
| `state` | - | - | Yes | - | - |

### Operations

#### `list(reqmatch, ctrl) -> std::vector<SdkEntityPtr>`

List entities matching the given criteria. The match must include `account_id`. Returns one entity per record and throws on error.

```cpp
std::vector<SdkEntityPtr> results = client->dynamic_descriptor()->list(vmap({{"account_id", Value("example")}}), Value::undef());
for (const auto& dynamic_descriptor : results) {
  std::cout << Struct::jsonify(dynamic_descriptor->data()) << std::endl;
}
```

#### `load(reqmatch, ctrl) -> SdkEntityPtr`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, and throws on error.

```cpp
SdkEntityPtr result = client->dynamic_descriptor()->load(vmap({{"id", Value("dynamic_descriptor_id")}, {"account_id", Value("account_id")}}), Value::undef());
std::cout << Struct::jsonify(result->data()) << std::endl;
```

#### `create(reqdata, ctrl) -> SdkEntityPtr`

Create a new entity with the given data. Returns the created entity and throws on error.

```cpp
SdkEntityPtr result = client->dynamic_descriptor()->create(vmap({
    {"account_id", Value("example_account_id")},  // std::string
    {"city", Value("example_city")},  // std::string
    {"descriptor", Value("example_descriptor")},  // std::string
    {"name", Value("example_name")},  // std::string
    {"state", Value("example_state")},  // std::string
}), Value::undef());
```

#### `update(reqdata, ctrl) -> SdkEntityPtr`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and throws on error.

```cpp
SdkEntityPtr result = client->dynamic_descriptor()->update(vmap({
    {"id", Value("dynamic_descriptor_id")},
    {"account_id", Value("account_id")},
    // Fields to update
}), Value::undef());
```

#### `remove(reqmatch, ctrl) -> SdkEntityPtr`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and throws on error.

```cpp
SdkEntityPtr result = client->dynamic_descriptor()->remove(vmap({{"id", Value("dynamic_descriptor_id")}, {"account_id", Value("account_id")}}), Value::undef());
std::cout << Struct::jsonify(result->data()) << std::endl;
```

### Common Methods

#### `data(arg = Value::undef()) -> Value`

Get the entity data (no argument) or set it (with a map argument).

#### `match(arg = Value::undef()) -> Value`

Get the entity match criteria (no argument) or set it (with a map argument).

#### `make() -> EntityPtr`

Create a new `DynamicDescriptorEntity` instance with the same options.

#### `getName() -> std::string`

Return the entity name.


---

## IframeEntity

```cpp
auto iframe = client->iframe();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `achSettings` | `std::map<std::string, Value>` | No |  |
| `allowedParentDomains` | `std::vector<Value>` | Yes | Only load the iframe if the parent page's domain matches one of the values. |
| `allowedPaymentMethods` | `std::vector<Value>` | Yes |  |
| `cardSettings` | `std::map<std::string, Value>` | No |  |
| `clickToPaySettings` | `std::map<std::string, Value>` | No | Settings for Click to Pay |
| `currency` | `std::string` | No |  |
| `id` | `std::string` | No |  |
| `label` | `std::string` | Yes | A word or short phrase that describes the iframe instance. |
| `language` | `std::string` | No | The language to render the payment form in |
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

#### `list(reqmatch, ctrl) -> std::vector<SdkEntityPtr>`

List entities matching the given criteria. The match must include `account_id`. Returns one entity per record and throws on error.

```cpp
std::vector<SdkEntityPtr> results = client->iframe()->list(vmap({{"account_id", Value("example")}}), Value::undef());
for (const auto& iframe : results) {
  std::cout << Struct::jsonify(iframe->data()) << std::endl;
}
```

#### `load(reqmatch, ctrl) -> SdkEntityPtr`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, and throws on error.

```cpp
SdkEntityPtr result = client->iframe()->load(vmap({{"account_id", Value("account_id")}, {"iframe_id", Value("iframe_id")}}), Value::undef());
std::cout << Struct::jsonify(result->data()) << std::endl;
```

#### `create(reqdata, ctrl) -> SdkEntityPtr`

Create a new entity with the given data. Returns the created entity and throws on error.

```cpp
SdkEntityPtr result = client->iframe()->create(vmap({
    {"account_id", Value("example_account_id")},  // std::string
    {"allowedParentDomains", vlist()},  // std::vector<Value>
    {"allowedPaymentMethods", vlist()},  // std::vector<Value>
    {"label", Value("example_label")},  // std::string
}), Value::undef());
```

#### `update(reqdata, ctrl) -> SdkEntityPtr`

Update an existing entity. Returns the updated entity and throws on error.

```cpp
SdkEntityPtr result = client->iframe()->update(vmap({
    {"account_id", Value("account_id")},
    {"iframe_id", Value("iframe_id")},
    // Fields to update
}), Value::undef());
```

#### `remove(reqmatch, ctrl) -> SdkEntityPtr`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and throws on error.

```cpp
SdkEntityPtr result = client->iframe()->remove(vmap({{"account_id", Value("account_id")}, {"iframe_id", Value("iframe_id")}}), Value::undef());
std::cout << Struct::jsonify(result->data()) << std::endl;
```

### Common Methods

#### `data(arg = Value::undef()) -> Value`

Get the entity data (no argument) or set it (with a map argument).

#### `match(arg = Value::undef()) -> Value`

Get the entity match criteria (no argument) or set it (with a map argument).

#### `make() -> EntityPtr`

Create a new `IframeEntity` instance with the same options.

#### `getName() -> std::string`

Return the entity name.


---

## IframeInstanceEntity

```cpp
auto iframe_instance = client->iframe_instance();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `amount` | `std::string` | No | The amount that the payment iFrame is for |
| `currency` | `std::string` | No |  |
| `customer` | `std::map<std::string, Value>` | No |  |
| `id` | `std::string` | No |  |
| `initializeTransaction` | `bool` | No | Make a tranaction init in the background |
| `label` | `std::string` | Yes | A word or short phrase that describes the iframe instance. |
| `language` | `std::string` | No |  |
| `reference` | `std::string` | No | Merchant reference. |
| `timeout` | `double` | No | timeout in seconds |
| `tokens` | `std::vector<Value>` | No |  |

### Operations

#### `load(reqmatch, ctrl) -> SdkEntityPtr`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, and throws on error.

```cpp
SdkEntityPtr result = client->iframe_instance()->load(vmap({{"id", Value("iframe_instance_id")}, {"account_id", Value("account_id")}, {"payment_iframe_id", Value("payment_iframe_id")}}), Value::undef());
std::cout << Struct::jsonify(result->data()) << std::endl;
```

#### `create(reqdata, ctrl) -> SdkEntityPtr`

Create a new entity with the given data. Returns the created entity and throws on error.

```cpp
SdkEntityPtr result = client->iframe_instance()->create(vmap({
    {"account_id", Value("example_account_id")},  // std::string
    {"payment_iframe_id", Value("example_payment_iframe_id")},  // std::string
    {"label", Value("example_label")},  // std::string
}), Value::undef());
```

### Common Methods

#### `data(arg = Value::undef()) -> Value`

Get the entity data (no argument) or set it (with a map argument).

#### `match(arg = Value::undef()) -> Value`

Get the entity match criteria (no argument) or set it (with a map argument).

#### `make() -> EntityPtr`

Create a new `IframeInstanceEntity` instance with the same options.

#### `getName() -> std::string`

Return the entity name.


---

## N3DEntity

```cpp
auto n3_d = client->n3_d();
```

### Common Methods

#### `data(arg = Value::undef()) -> Value`

Get the entity data (no argument) or set it (with a map argument).

#### `match(arg = Value::undef()) -> Value`

Get the entity match criteria (no argument) or set it (with a map argument).

#### `make() -> EntityPtr`

Create a new `N3DEntity` instance with the same options.

#### `getName() -> std::string`

Return the entity name.


---

## RecordEntity

```cpp
auto record = client->record();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `std::string` | No |  |

### Operations

#### `remove(reqmatch, ctrl) -> SdkEntityPtr`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and throws on error.

```cpp
SdkEntityPtr result = client->record()->remove(vmap({{"id", Value("record_id")}, {"account_id", Value("account_id")}, {"subscription_id", Value("subscription_id")}}), Value::undef());
std::cout << Struct::jsonify(result->data()) << std::endl;
```

### Common Methods

#### `data(arg = Value::undef()) -> Value`

Get the entity data (no argument) or set it (with a map argument).

#### `match(arg = Value::undef()) -> Value`

Get the entity match criteria (no argument) or set it (with a map argument).

#### `make() -> EntityPtr`

Create a new `RecordEntity` instance with the same options.

#### `getName() -> std::string`

Return the entity name.


---

## SubscriptionEntity

```cpp
auto subscription = client->subscription();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `createdAt` | `std::string` | No | When this schedule was created |
| `enabled` | `bool` | No | Whether this schedule is enabled or not |
| `id` | `std::string` | No | The ID of the schedule |
| `periodDate` | `std::string` | No | The date that should be used to calculate when a schedule should run |
| `periodId` | `std::string` | No | How often a specified action should happen. |
| `records` | `std::vector<Value>` | No |  |
| `responseFormat` | `std::string` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `std::string` | No | The ShieldConex template reference |
| `updatedAt` | `std::string` | No | When this record was last updated |

### Operations

#### `load(reqmatch, ctrl) -> SdkEntityPtr`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, and throws on error.

```cpp
SdkEntityPtr result = client->subscription()->load(vmap({{"id", Value("subscription_id")}, {"account_id", Value("account_id")}}), Value::undef());
std::cout << Struct::jsonify(result->data()) << std::endl;
```

#### `update(reqdata, ctrl) -> SdkEntityPtr`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and throws on error.

```cpp
SdkEntityPtr result = client->subscription()->update(vmap({
    {"id", Value("subscription_id")},
    {"account_id", Value("account_id")},
    // Fields to update
}), Value::undef());
```

#### `remove(reqmatch, ctrl) -> SdkEntityPtr`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and throws on error.

```cpp
SdkEntityPtr result = client->subscription()->remove(vmap({{"id", Value("subscription_id")}, {"account_id", Value("account_id")}}), Value::undef());
std::cout << Struct::jsonify(result->data()) << std::endl;
```

### Common Methods

#### `data(arg = Value::undef()) -> Value`

Get the entity data (no argument) or set it (with a map argument).

#### `match(arg = Value::undef()) -> Value`

Get the entity match criteria (no argument) or set it (with a map argument).

#### `make() -> EntityPtr`

Create a new `SubscriptionEntity` instance with the same options.

#### `getName() -> std::string`

Return the entity name.


---

## ThreeDSecureBrowserAuthenticateEntity

```cpp
auto three_d_secure_browser_authenticate = client->three_d_secure_browser_authenticate();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `browser` | `std::map<std::string, Value>` | No |  |
| `card` | `std::map<std::string, Value>` | No |  |
| `challenge` | `std::map<std::string, Value>` | No |  |
| `customer` | `Value` | No |  |
| `purchase` | `std::map<std::string, Value>` | No |  |
| `serverTransactionID` | `std::string` | No | server transaction id |
| `shipping` | `std::map<std::string, Value>` | No |  |
| `status` | `std::string` | No | 3DS Internal status |
| `threeDSecureChallengeIndicator` | `std::string` | No |  |
| `threeDSecureId` | `std::string` | No | 3DSecure transaction id |
| `trace` | `std::map<std::string, Value>` | No |  |

### Operations

#### `create(reqdata, ctrl) -> SdkEntityPtr`

Create a new entity with the given data. Returns the created entity and throws on error.

```cpp
SdkEntityPtr result = client->three_d_secure_browser_authenticate()->create(vmap({
    {"account_id", Value("example_account_id")},  // std::string
    {"resource_id", Value("example_resource_id")},  // std::string
}), Value::undef());
```

### Common Methods

#### `data(arg = Value::undef()) -> Value`

Get the entity data (no argument) or set it (with a map argument).

#### `match(arg = Value::undef()) -> Value`

Get the entity match criteria (no argument) or set it (with a map argument).

#### `make() -> EntityPtr`

Create a new `ThreeDSecureBrowserAuthenticateEntity` instance with the same options.

#### `getName() -> std::string`

Return the entity name.


---

## ThreeDSecureBrowserInitEntity

```cpp
auto three_d_secure_browser_init = client->three_d_secure_browser_init();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `acsResultUrl` | `Value` | No | acs result checker url |
| `acsUrl` | `Value` | No | acs url |
| `cvv` | `std::string` | No |  |
| `expiry` | `std::string` | Yes | The expiration date of the card |
| `pan` | `std::string` | Yes |  |
| `paymentDetailsReference` | `std::string` | No | This is a reference to your payment details, separate to your Bluefin Payment token reference |
| `serverTransactionID` | `std::string` | No | server transaction id |
| `status` | `std::string` | No | 3DS Internal status |
| `threeDSecureData` | `std::string` | No | Acs method base 64 encoded url and token |
| `threeDSecureId` | `std::string` | No | 3DSecure transaction id |

### Operations

#### `create(reqdata, ctrl) -> SdkEntityPtr`

Create a new entity with the given data. Returns the created entity and throws on error.

```cpp
SdkEntityPtr result = client->three_d_secure_browser_init()->create(vmap({
    {"account_id", Value("example_account_id")},  // std::string
    {"expiry", Value("example_expiry")},  // std::string
    {"pan", Value("example_pan")},  // std::string
}), Value::undef());
```

### Common Methods

#### `data(arg = Value::undef()) -> Value`

Get the entity data (no argument) or set it (with a map argument).

#### `match(arg = Value::undef()) -> Value`

Get the entity match criteria (no argument) or set it (with a map argument).

#### `make() -> EntityPtr`

Create a new `ThreeDSecureBrowserInitEntity` instance with the same options.

#### `getName() -> std::string`

Return the entity name.


---

## TransactionDetailEntity

```cpp
auto transaction_detail = client->transaction_detail();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `amounts` | `std::map<std::string, Value>` | No |  |
| `auth` | `std::map<std::string, Value>` | No |  |
| `card` | `std::map<std::string, Value>` | No | Details about the card used for the transaction |
| `customer` | `std::map<std::string, Value>` | No |  |
| `description` | `std::string` | No |  |
| `id` | `std::string` | No | Transaction id. |
| `items` | `std::vector<Value>` | No |  |
| `level2` | `std::map<std::string, Value>` | No |  |
| `level3` | `std::map<std::string, Value>` | No |  |
| `overrides` | `std::map<std::string, Value>` | No |  |
| `shippingAddress` | `std::map<std::string, Value>` | No |  |
| `status` | `std::string` | Yes | The status of the transaction \| Status \| Description \| \| ------------- \| --------------------------------------------- \| \| `APPROVED` \| The transaction was approved \| \| `DECLINED` \| The transaction was declined \| \| `FAILED` \| ??? |
| `timestamp` | `std::string` | No |  |
| `trace` | `std::map<std::string, Value>` | No |  |

### Operations

#### `load(reqmatch, ctrl) -> SdkEntityPtr`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, and throws on error.

```cpp
SdkEntityPtr result = client->transaction_detail()->load(vmap({{"account_id", Value("account_id")}, {"transaction_id", Value("transaction_id")}}), Value::undef());
std::cout << Struct::jsonify(result->data()) << std::endl;
```

#### `update(reqdata, ctrl) -> SdkEntityPtr`

Update an existing entity. Returns the updated entity and throws on error.

```cpp
SdkEntityPtr result = client->transaction_detail()->update(vmap({
    {"account_id", Value("account_id")},
    {"transaction_id", Value("transaction_id")},
    // Fields to update
}), Value::undef());
```

### Common Methods

#### `data(arg = Value::undef()) -> Value`

Get the entity data (no argument) or set it (with a map argument).

#### `match(arg = Value::undef()) -> Value`

Get the entity match criteria (no argument) or set it (with a map argument).

#### `make() -> EntityPtr`

Create a new `TransactionDetailEntity` instance with the same options.

#### `getName() -> std::string`

Return the entity name.


---

## TransactionMetaEntity

```cpp
auto transaction_meta = client->transaction_meta();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `customer` | `std::map<std::string, Value>` | No |  |
| `description` | `std::string` | No |  |
| `items` | `std::vector<Value>` | No |  |
| `level2` | `std::map<std::string, Value>` | No |  |
| `level3` | `std::map<std::string, Value>` | No |  |
| `shippingAddress` | `std::map<std::string, Value>` | No |  |
| `trace` | `std::map<std::string, Value>` | No |  |

### Operations

#### `create(reqdata, ctrl) -> SdkEntityPtr`

Create a new entity with the given data. Returns the created entity and throws on error.

```cpp
SdkEntityPtr result = client->transaction_meta()->create(vmap({
    {"account_id", Value("example_account_id")},  // std::string
}), Value::undef());
```

### Common Methods

#### `data(arg = Value::undef()) -> Value`

Get the entity data (no argument) or set it (with a map argument).

#### `match(arg = Value::undef()) -> Value`

Get the entity match criteria (no argument) or set it (with a map argument).

#### `make() -> EntityPtr`

Create a new `TransactionMetaEntity` instance with the same options.

#### `getName() -> std::string`

Return the entity name.


---

## WebhookEntity

```cpp
auto webhook = client->webhook();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `event` | `std::string` | Yes |  |
| `id` | `std::string` | No |  |
| `url` | `std::string` | Yes | Where we should sent a notification about updates |

### Operations

#### `list(reqmatch, ctrl) -> std::vector<SdkEntityPtr>`

List entities matching the given criteria. The match must include `account_id`. Returns one entity per record and throws on error.

```cpp
std::vector<SdkEntityPtr> results = client->webhook()->list(vmap({{"account_id", Value("example")}}), Value::undef());
for (const auto& webhook : results) {
  std::cout << Struct::jsonify(webhook->data()) << std::endl;
}
```

#### `load(reqmatch, ctrl) -> SdkEntityPtr`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, and throws on error.

```cpp
SdkEntityPtr result = client->webhook()->load(vmap({{"id", Value("webhook_id")}, {"account_id", Value("account_id")}}), Value::undef());
std::cout << Struct::jsonify(result->data()) << std::endl;
```

#### `create(reqdata, ctrl) -> SdkEntityPtr`

Create a new entity with the given data. Returns the created entity and throws on error.

```cpp
SdkEntityPtr result = client->webhook()->create(vmap({
    {"account_id", Value("example_account_id")},  // std::string
    {"event", Value("example_event")},  // std::string
    {"url", Value("example_url")},  // std::string
}), Value::undef());
```

#### `update(reqdata, ctrl) -> SdkEntityPtr`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and throws on error.

```cpp
SdkEntityPtr result = client->webhook()->update(vmap({
    {"id", Value("webhook_id")},
    {"account_id", Value("account_id")},
    // Fields to update
}), Value::undef());
```

#### `remove(reqmatch, ctrl) -> SdkEntityPtr`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and throws on error.

```cpp
SdkEntityPtr result = client->webhook()->remove(vmap({{"id", Value("webhook_id")}, {"account_id", Value("account_id")}}), Value::undef());
std::cout << Struct::jsonify(result->data()) << std::endl;
```

### Common Methods

#### `data(arg = Value::undef()) -> Value`

Get the entity data (no argument) or set it (with a map argument).

#### `match(arg = Value::undef()) -> Value`

Get the entity match criteria (no argument) or set it (with a map argument).

#### `make() -> EntityPtr`

Create a new `WebhookEntity` instance with the same options.

#### `getName() -> std::string`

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

```cpp
auto client = std::make_shared<BluefinPayconexSDK>(vmap({
    {"feature", vmap({
        {"audit", vmap({{"active", Value(true)}})},
        {"clienttrack", vmap({{"active", Value(true)}})},
        {"debug", vmap({{"active", Value(true)}})},
        {"hmac", vmap({{"active", Value(true)}})},
        {"idempotency", vmap({{"active", Value(true)}})},
        {"log", vmap({{"active", Value(true)}})},
        {"metrics", vmap({{"active", Value(true)}})},
        {"paging", vmap({{"active", Value(true)}})},
        {"ratelimit", vmap({{"active", Value(true)}})},
        {"retry", vmap({{"active", Value(true)}})},
        {"telemetry", vmap({{"active", Value(true)}})},
        {"test", vmap({{"active", Value(true)}})},
        {"timeout", vmap({{"active", Value(true)}})},
    })},
}));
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

