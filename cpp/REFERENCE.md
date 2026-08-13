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
| `options["base"]` | `std::string` | Base URL for API requests. |
| `options["prefix"]` | `std::string` | URL prefix appended after base. |
| `options["suffix"]` | `std::string` | URL suffix appended after path. |
| `options["headers"]` | `Value` | Custom headers for all requests. |
| `options["feature"]` | `Value` | Feature configuration. |
| `options["system"]` | `Value` | System overrides. |


### Static Methods

#### `BluefinPayconexSDK::testSDK(testopts, sdkopts)`

Create a test client with mock features active. Both arguments may be
`Value::undef()`; a no-arg overload is also provided.

```cpp
auto client = BluefinPayconexSDK::testSDK();
```


### Instance Methods

#### `account_updater(entopts = Value::undef()) -> std::shared_ptr<AccountUpdaterEntity>`

Create a new `AccountUpdaterEntity` instance bound to this client.

#### `account_updater_schedule(entopts = Value::undef()) -> std::shared_ptr<AccountUpdaterScheduleEntity>`

Create a new `AccountUpdaterScheduleEntity` instance bound to this client.

#### `account_updater_schedule_with_result(entopts = Value::undef()) -> std::shared_ptr<AccountUpdaterScheduleWithResultEntity>`

Create a new `AccountUpdaterScheduleWithResultEntity` instance bound to this client.

#### `account_updater_subscription_with_result(entopts = Value::undef()) -> std::shared_ptr<AccountUpdaterSubscriptionWithResultEntity>`

Create a new `AccountUpdaterSubscriptionWithResultEntity` instance bound to this client.

#### `account_updater_update(entopts = Value::undef()) -> std::shared_ptr<AccountUpdaterUpdateEntity>`

Create a new `AccountUpdaterUpdateEntity` instance bound to this client.

#### `api_key(entopts = Value::undef()) -> std::shared_ptr<ApiKeyEntity>`

Create a new `ApiKeyEntity` instance bound to this client.

#### `apple_pay_merchant_detail(entopts = Value::undef()) -> std::shared_ptr<ApplePayMerchantDetailEntity>`

Create a new `ApplePayMerchantDetailEntity` instance bound to this client.

#### `apple_pay_session(entopts = Value::undef()) -> std::shared_ptr<ApplePaySessionEntity>`

Create a new `ApplePaySessionEntity` instance bound to this client.

#### `dynamic_descriptor(entopts = Value::undef()) -> std::shared_ptr<DynamicDescriptorEntity>`

Create a new `DynamicDescriptorEntity` instance bound to this client.

#### `i_frame_create_instance(entopts = Value::undef()) -> std::shared_ptr<IFrameCreateInstanceEntity>`

Create a new `IFrameCreateInstanceEntity` instance bound to this client.

#### `i_frame_instance(entopts = Value::undef()) -> std::shared_ptr<IFrameInstanceEntity>`

Create a new `IFrameInstanceEntity` instance bound to this client.

#### `iframe(entopts = Value::undef()) -> std::shared_ptr<IframeEntity>`

Create a new `IframeEntity` instance bound to this client.

#### `init(entopts = Value::undef()) -> std::shared_ptr<InitEntity>`

Create a new `InitEntity` instance bound to this client.

#### `list_api_key_scopes_entry(entopts = Value::undef()) -> std::shared_ptr<ListApiKeyScopesEntryEntity>`

Create a new `ListApiKeyScopesEntryEntity` instance bound to this client.

#### `payment_iframe(entopts = Value::undef()) -> std::shared_ptr<PaymentIframeEntity>`

Create a new `PaymentIframeEntity` instance bound to this client.

#### `three_d_secure_auth(entopts = Value::undef()) -> std::shared_ptr<ThreeDSecureAuthEntity>`

Create a new `ThreeDSecureAuthEntity` instance bound to this client.

#### `three_d_secure_browser_init(entopts = Value::undef()) -> std::shared_ptr<ThreeDSecureBrowserInitEntity>`

Create a new `ThreeDSecureBrowserInitEntity` instance bound to this client.

#### `three_d_secure_status(entopts = Value::undef()) -> std::shared_ptr<ThreeDSecureStatusEntity>`

Create a new `ThreeDSecureStatusEntity` instance bound to this client.

#### `transaction_detail(entopts = Value::undef()) -> std::shared_ptr<TransactionDetailEntity>`

Create a new `TransactionDetailEntity` instance bound to this client.

#### `webhook(entopts = Value::undef()) -> std::shared_ptr<WebhookEntity>`

Create a new `WebhookEntity` instance bound to this client.

#### `optionsMap() -> Value`

Return a deep copy of the current SDK options.

#### `getUtility() -> UtilityPtr`

Return a copy of the SDK utility object.

#### `direct(fetchargs) -> Value`

Make a direct HTTP request to any API endpoint. Returns a result `Value` with `ok`, `status`, `headers`, and `data` (or `err` on failure). This escape hatch never throws — branch on `getp(result, "ok")`.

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

## AccountUpdaterEntity

```cpp
auto account_updater = client->account_updater();
```

### Operations

#### `remove(reqmatch, ctrl) -> Value`

Remove the entity matching the given criteria. Throws on error.

```cpp
Value result = client->account_updater()->remove(vmap({{"account_id", Value("account_id")}, {"subscription_id", Value("subscription_id")}}), Value::undef());
```

### Common Methods

#### `data(arg = Value::undef()) -> Value`

Get the entity data (no argument) or set it (with a map argument).

#### `match(arg = Value::undef()) -> Value`

Get the entity match criteria (no argument) or set it (with a map argument).

#### `make() -> EntityPtr`

Create a new `AccountUpdaterEntity` instance with the same options.

#### `getName() -> std::string`

Return the entity name.


---

## AccountUpdaterScheduleEntity

```cpp
auto account_updater_schedule = client->account_updater_schedule();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `enabled` | `bool` | No |  |
| `periodDate` | `std::string` | No |  |
| `periodId` | `std::string` | Yes |  |
| `responseFormat` | `std::string` | No |  |
| `tokens` | `std::vector<Value>` | Yes |  |

### Operations

#### `create(reqdata, ctrl) -> Value`

Create a new entity with the given data. Returns the created entity data and throws on error.

```cpp
Value result = client->account_updater_schedule()->create(vmap({
    {"account_id", Value("example_account_id")},  // std::string
    {"periodId", Value("example_periodId")},  // std::string
    {"tokens", vlist()},  // std::vector<Value>
}), Value::undef());
```

### Common Methods

#### `data(arg = Value::undef()) -> Value`

Get the entity data (no argument) or set it (with a map argument).

#### `match(arg = Value::undef()) -> Value`

Get the entity match criteria (no argument) or set it (with a map argument).

#### `make() -> EntityPtr`

Create a new `AccountUpdaterScheduleEntity` instance with the same options.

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
| `cards` | `std::vector<Value>` | Yes |  |
| `createdAt` | `std::string` | Yes |  |
| `enabled` | `bool` | No |  |
| `expiry` | `std::string` | No |  |
| `id` | `std::string` | Yes |  |
| `mostRecentUpdate` | `std::map<std::string, Value>` | No |  |
| `periodDate` | `std::string` | No |  |
| `periodId` | `std::string` | Yes |  |
| `responseFormat` | `std::string` | No |  |
| `token` | `std::string` | Yes |  |
| `tokens` | `std::vector<Value>` | Yes |  |
| `type` | `std::string` | Yes |  |
| `updatedAt` | `std::string` | Yes |  |

### Field Usage by Operation

| Field | list | create |
| --- | --- | --- |
| `cards` | - | - |
| `createdAt` | - | - |
| `enabled` | Yes | - |
| `expiry` | - | - |
| `id` | - | - |
| `mostRecentUpdate` | - | - |
| `periodDate` | - | - |
| `periodId` | - | - |
| `responseFormat` | - | - |
| `token` | - | - |
| `tokens` | - | - |
| `type` | - | - |
| `updatedAt` | - | - |

### Operations

#### `create(reqdata, ctrl) -> Value`

Create a new entity with the given data. Returns the created entity data and throws on error.

```cpp
Value result = client->account_updater_schedule_with_result()->create(vmap({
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

#### `list(reqmatch, ctrl) -> Value`

List entities matching the given criteria. The match is optional — pass `Value::undef()` to list all records. Returns a Value list and throws on error.

```cpp
Value results = client->account_updater_schedule_with_result()->list(Value::undef(), Value::undef());
for (const auto& account_updater_schedule_with_result : *results.as_list()) {
  std::cout << Struct::jsonify(account_updater_schedule_with_result) << std::endl;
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
| `createdAt` | `std::string` | No |  |
| `enabled` | `bool` | No |  |
| `id` | `std::string` | No |  |
| `periodDate` | `std::string` | No |  |
| `periodId` | `std::string` | No |  |
| `records` | `std::vector<Value>` | No |  |
| `responseFormat` | `std::string` | No |  |
| `templateRef` | `std::string` | No |  |
| `updatedAt` | `std::string` | No |  |

### Operations

#### `create(reqdata, ctrl) -> Value`

Create a new entity with the given data. Returns the created entity data and throws on error.

```cpp
Value result = client->account_updater_subscription_with_result()->create(vmap({
    {"account_id", Value("example_account_id")},  // std::string
    {"subscription_id", Value("example_subscription_id")},  // std::string
}), Value::undef());
```

#### `load(reqmatch, ctrl) -> Value`

Load a single entity matching the given criteria. Returns the entity data and throws on error.

```cpp
Value result = client->account_updater_subscription_with_result()->load(vmap({{"account_id", Value("account_id")}, {"subscription_id", Value("subscription_id")}}), Value::undef());
```

#### `update(reqdata, ctrl) -> Value`

Update an existing entity. The data must include the entity `id`. Returns the updated entity data and throws on error.

```cpp
Value result = client->account_updater_subscription_with_result()->update(vmap({
    {"account_id", Value("account_id")},
    {"subscription_id", Value("subscription_id")},
    // Fields to update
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
| `accountUpdaterScheduleRecordId` | `std::string` | No |  |
| `format` | `std::string` | No |  |
| `id` | `std::string` | No |  |
| `newExpiry` | `std::string` | No |  |
| `newToken` | `std::string` | No |  |
| `oldExpiry` | `std::string` | No |  |
| `oldToken` | `std::string` | No |  |
| `recurringSchedules` | `std::vector<Value>` | No |  |
| `status` | `std::string` | No |  |
| `updateId` | `std::string` | No |  |
| `updatedAt` | `std::string` | No |  |

### Operations

#### `load(reqmatch, ctrl) -> Value`

Load a single entity matching the given criteria. Returns the entity data and throws on error.

```cpp
Value result = client->account_updater_update()->load(vmap({{"id", Value("account_updater_update_id")}, {"account_id", Value("account_id")}}), Value::undef());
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
| `enabled` | `bool` | No |  |
| `expiresAt` | `std::string` | No |  |
| `expiresIn` | `std::string` | No |  |
| `id` | `std::string` | No |  |
| `label` | `std::string` | No |  |
| `methods` | `std::vector<Value>` | No |  |
| `scopes` | `std::vector<Value>` | No |  |
| `secret` | `std::string` | No |  |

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

#### `create(reqdata, ctrl) -> Value`

Create a new entity with the given data. Returns the created entity data and throws on error.

```cpp
Value result = client->api_key()->create(vmap({
    {"account_id", Value("example_account_id")},  // std::string
}), Value::undef());
```

#### `list(reqmatch, ctrl) -> Value`

List entities matching the given criteria. The match is optional — pass `Value::undef()` to list all records. Returns a Value list and throws on error.

```cpp
Value results = client->api_key()->list(Value::undef(), Value::undef());
for (const auto& api_key : *results.as_list()) {
  std::cout << Struct::jsonify(api_key) << std::endl;
}
```

#### `load(reqmatch, ctrl) -> Value`

Load a single entity matching the given criteria. Returns the entity data and throws on error.

```cpp
Value result = client->api_key()->load(vmap({{"id", Value("api_key_id")}, {"account_id", Value("account_id")}}), Value::undef());
```

#### `remove(reqmatch, ctrl) -> Value`

Remove the entity matching the given criteria. Throws on error.

```cpp
Value result = client->api_key()->remove(vmap({{"id", Value("api_key_id")}, {"account_id", Value("account_id")}}), Value::undef());
```

#### `update(reqdata, ctrl) -> Value`

Update an existing entity. The data must include the entity `id`. Returns the updated entity data and throws on error.

```cpp
Value result = client->api_key()->update(vmap({
    {"id", Value("api_key_id")},
    {"account_id", Value("account_id")},
    // Fields to update
}), Value::undef());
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

## ApplePayMerchantDetailEntity

```cpp
auto apple_pay_merchant_detail = client->apple_pay_merchant_detail();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `domains` | `std::vector<Value>` | Yes |  |
| `merchantUrl` | `std::string` | Yes |  |
| `partnerMerchantName` | `std::string` | No |  |
| `payconexAccountId` | `std::string` | Yes |  |

### Field Usage by Operation

| Field | list | create |
| --- | --- | --- |
| `domains` | - | - |
| `merchantUrl` | - | Yes |
| `partnerMerchantName` | - | - |
| `payconexAccountId` | - | - |

### Operations

#### `create(reqdata, ctrl) -> Value`

Create a new entity with the given data. Returns the created entity data and throws on error.

```cpp
Value result = client->apple_pay_merchant_detail()->create(vmap({
    {"account_id", Value(1)},  // int64_t
    {"domains", vlist()},  // std::vector<Value>
    {"merchantUrl", Value("example_merchantUrl")},  // std::string
    {"payconexAccountId", Value("example_payconexAccountId")},  // std::string
}), Value::undef());
```

#### `list(reqmatch, ctrl) -> Value`

List entities matching the given criteria. The match is optional — pass `Value::undef()` to list all records. Returns a Value list and throws on error.

```cpp
Value results = client->apple_pay_merchant_detail()->list(Value::undef(), Value::undef());
for (const auto& apple_pay_merchant_detail : *results.as_list()) {
  std::cout << Struct::jsonify(apple_pay_merchant_detail) << std::endl;
}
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
| `displayName` | `std::string` | No |  |
| `display_name` | `std::string` | No |  |
| `domainName` | `std::string` | No |  |
| `epochTimestamp` | `int64_t` | No |  |
| `expiresAt` | `int64_t` | No |  |
| `merchantIdentifier` | `std::string` | No |  |
| `merchantSessionIdentifier` | `std::string` | No |  |
| `nonce` | `int64_t` | No |  |
| `operationalAnalyticsIdentifier` | `std::string` | No |  |
| `referrer` | `std::string` | Yes |  |
| `retries` | `int64_t` | No |  |
| `signature` | `std::string` | No |  |

### Operations

#### `create(reqdata, ctrl) -> Value`

Create a new entity with the given data. Returns the created entity data and throws on error.

```cpp
Value result = client->apple_pay_session()->create(vmap({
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
| `city` | `std::string` | No |  |
| `descriptor` | `std::string` | No |  |
| `id` | `std::string` | No |  |
| `name` | `std::string` | No |  |
| `state` | `std::string` | No |  |

### Operations

#### `create(reqdata, ctrl) -> Value`

Create a new entity with the given data. Returns the created entity data and throws on error.

```cpp
Value result = client->dynamic_descriptor()->create(vmap({
    {"account_id", Value("example_account_id")},  // std::string
}), Value::undef());
```

#### `list(reqmatch, ctrl) -> Value`

List entities matching the given criteria. The match is optional — pass `Value::undef()` to list all records. Returns a Value list and throws on error.

```cpp
Value results = client->dynamic_descriptor()->list(Value::undef(), Value::undef());
for (const auto& dynamic_descriptor : *results.as_list()) {
  std::cout << Struct::jsonify(dynamic_descriptor) << std::endl;
}
```

#### `load(reqmatch, ctrl) -> Value`

Load a single entity matching the given criteria. Returns the entity data and throws on error.

```cpp
Value result = client->dynamic_descriptor()->load(vmap({{"id", Value("dynamic_descriptor_id")}, {"account_id", Value("account_id")}}), Value::undef());
```

#### `remove(reqmatch, ctrl) -> Value`

Remove the entity matching the given criteria. Throws on error.

```cpp
Value result = client->dynamic_descriptor()->remove(vmap({{"id", Value("dynamic_descriptor_id")}, {"account_id", Value("account_id")}}), Value::undef());
```

#### `update(reqdata, ctrl) -> Value`

Update an existing entity. The data must include the entity `id`. Returns the updated entity data and throws on error.

```cpp
Value result = client->dynamic_descriptor()->update(vmap({
    {"id", Value("dynamic_descriptor_id")},
    {"account_id", Value("account_id")},
    // Fields to update
}), Value::undef());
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

## IFrameCreateInstanceEntity

```cpp
auto i_frame_create_instance = client->i_frame_create_instance();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `amount` | `std::string` | No |  |
| `currency` | `std::string` | No |  |
| `customer` | `std::map<std::string, Value>` | No |  |
| `initializeTransaction` | `bool` | No |  |
| `label` | `std::string` | Yes |  |
| `language` | `std::string` | No |  |
| `reference` | `std::string` | No |  |
| `timeout` | `double` | No |  |
| `tokens` | `std::vector<Value>` | No |  |

### Operations

#### `create(reqdata, ctrl) -> Value`

Create a new entity with the given data. Returns the created entity data and throws on error.

```cpp
Value result = client->i_frame_create_instance()->create(vmap({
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

Create a new `IFrameCreateInstanceEntity` instance with the same options.

#### `getName() -> std::string`

Return the entity name.


---

## IFrameInstanceEntity

```cpp
auto i_frame_instance = client->i_frame_instance();
```

### Operations

#### `load(reqmatch, ctrl) -> Value`

Load a single entity matching the given criteria. Returns the entity data and throws on error.

```cpp
Value result = client->i_frame_instance()->load(vmap({{"id", Value("i_frame_instance_id")}, {"account_id", Value("account_id")}, {"payment_iframe_id", Value("payment_iframe_id")}}), Value::undef());
```

### Common Methods

#### `data(arg = Value::undef()) -> Value`

Get the entity data (no argument) or set it (with a map argument).

#### `match(arg = Value::undef()) -> Value`

Get the entity match criteria (no argument) or set it (with a map argument).

#### `make() -> EntityPtr`

Create a new `IFrameInstanceEntity` instance with the same options.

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
| `allowedParentDomains` | `std::vector<Value>` | Yes |  |
| `allowedPaymentMethods` | `std::vector<Value>` | Yes |  |
| `cardSettings` | `std::map<std::string, Value>` | No |  |
| `clickToPaySettings` | `std::map<std::string, Value>` | No |  |
| `currency` | `std::string` | No |  |
| `id` | `std::string` | No |  |
| `label` | `std::string` | Yes |  |
| `language` | `std::string` | No |  |
| `timeout` | `double` | No |  |

### Field Usage by Operation

| Field | load | list | create | update |
| --- | --- | --- | --- | --- |
| `achSettings` | - | - | - | - |
| `allowedParentDomains` | - | Yes | - | Yes |
| `allowedPaymentMethods` | - | Yes | - | Yes |
| `cardSettings` | - | - | - | - |
| `clickToPaySettings` | - | - | - | - |
| `currency` | - | - | - | - |
| `id` | - | - | - | - |
| `label` | - | Yes | - | Yes |
| `language` | - | - | - | - |
| `timeout` | - | - | - | - |

### Operations

#### `create(reqdata, ctrl) -> Value`

Create a new entity with the given data. Returns the created entity data and throws on error.

```cpp
Value result = client->iframe()->create(vmap({
    {"account_id", Value("example_account_id")},  // std::string
    {"allowedParentDomains", vlist()},  // std::vector<Value>
    {"allowedPaymentMethods", vlist()},  // std::vector<Value>
    {"label", Value("example_label")},  // std::string
}), Value::undef());
```

#### `list(reqmatch, ctrl) -> Value`

List entities matching the given criteria. The match is optional — pass `Value::undef()` to list all records. Returns a Value list and throws on error.

```cpp
Value results = client->iframe()->list(Value::undef(), Value::undef());
for (const auto& iframe : *results.as_list()) {
  std::cout << Struct::jsonify(iframe) << std::endl;
}
```

#### `load(reqmatch, ctrl) -> Value`

Load a single entity matching the given criteria. Returns the entity data and throws on error.

```cpp
Value result = client->iframe()->load(vmap({{"account_id", Value("account_id")}, {"iframe_id", Value("iframe_id")}}), Value::undef());
```

#### `update(reqdata, ctrl) -> Value`

Update an existing entity. The data must include the entity `id`. Returns the updated entity data and throws on error.

```cpp
Value result = client->iframe()->update(vmap({
    {"account_id", Value("account_id")},
    {"iframe_id", Value("iframe_id")},
    // Fields to update
}), Value::undef());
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

## InitEntity

```cpp
auto init = client->init();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `customer` | `std::map<std::string, Value>` | No |  |
| `description` | `std::string` | No |  |
| `items` | `std::vector<Value>` | No |  |
| `level2` | `std::map<std::string, Value>` | No |  |
| `level3` | `std::map<std::string, Value>` | No |  |
| `shippingAddress` | `std::map<std::string, Value>` | Yes |  |
| `trace` | `std::map<std::string, Value>` | No |  |

### Operations

#### `create(reqdata, ctrl) -> Value`

Create a new entity with the given data. Returns the created entity data and throws on error.

```cpp
Value result = client->init()->create(vmap({
    {"account_id", Value("example_account_id")},  // std::string
    {"shippingAddress", vmap()},  // std::map<std::string, Value>
}), Value::undef());
```

### Common Methods

#### `data(arg = Value::undef()) -> Value`

Get the entity data (no argument) or set it (with a map argument).

#### `match(arg = Value::undef()) -> Value`

Get the entity match criteria (no argument) or set it (with a map argument).

#### `make() -> EntityPtr`

Create a new `InitEntity` instance with the same options.

#### `getName() -> std::string`

Return the entity name.


---

## ListApiKeyScopesEntryEntity

```cpp
auto list_api_key_scopes_entry = client->list_api_key_scopes_entry();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `category` | `std::string` | No |  |
| `description` | `std::string` | No |  |
| `enabled` | `bool` | No |  |
| `level` | `int64_t` | No |  |
| `scope` | `std::string` | No |  |

### Operations

#### `list(reqmatch, ctrl) -> Value`

List entities matching the given criteria. The match is optional — pass `Value::undef()` to list all records. Returns a Value list and throws on error.

```cpp
Value results = client->list_api_key_scopes_entry()->list(Value::undef(), Value::undef());
for (const auto& list_api_key_scopes_entry : *results.as_list()) {
  std::cout << Struct::jsonify(list_api_key_scopes_entry) << std::endl;
}
```

### Common Methods

#### `data(arg = Value::undef()) -> Value`

Get the entity data (no argument) or set it (with a map argument).

#### `match(arg = Value::undef()) -> Value`

Get the entity match criteria (no argument) or set it (with a map argument).

#### `make() -> EntityPtr`

Create a new `ListApiKeyScopesEntryEntity` instance with the same options.

#### `getName() -> std::string`

Return the entity name.


---

## PaymentIframeEntity

```cpp
auto payment_iframe = client->payment_iframe();
```

### Operations

#### `remove(reqmatch, ctrl) -> Value`

Remove the entity matching the given criteria. Throws on error.

```cpp
Value result = client->payment_iframe()->remove(vmap({{"account_id", Value("account_id")}, {"id", Value("id")}}), Value::undef());
```

### Common Methods

#### `data(arg = Value::undef()) -> Value`

Get the entity data (no argument) or set it (with a map argument).

#### `match(arg = Value::undef()) -> Value`

Get the entity match criteria (no argument) or set it (with a map argument).

#### `make() -> EntityPtr`

Create a new `PaymentIframeEntity` instance with the same options.

#### `getName() -> std::string`

Return the entity name.


---

## ThreeDSecureAuthEntity

```cpp
auto three_d_secure_auth = client->three_d_secure_auth();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `browser` | `std::map<std::string, Value>` | Yes |  |
| `card` | `std::map<std::string, Value>` | Yes |  |
| `customer` | `std::map<std::string, Value>` | No |  |
| `form` | `Value` | No |  |
| `purchase` | `std::map<std::string, Value>` | Yes |  |
| `responseCode` | `std::string` | No |  |
| `responseMessage` | `std::string` | No |  |
| `shipping` | `std::map<std::string, Value>` | Yes |  |
| `threeDSecureChallengeIndicator` | `std::string` | No |  |
| `trace` | `std::map<std::string, Value>` | No |  |
| `transactionID` | `std::string` | No |  |

### Operations

#### `create(reqdata, ctrl) -> Value`

Create a new entity with the given data. Returns the created entity data and throws on error.

```cpp
Value result = client->three_d_secure_auth()->create(vmap({
    {"3_d_id", Value("example_3_d_id")},  // std::string
    {"account_id", Value("example_account_id")},  // std::string
    {"browser", vmap()},  // std::map<std::string, Value>
    {"card", vmap()},  // std::map<std::string, Value>
    {"purchase", vmap()},  // std::map<std::string, Value>
    {"shipping", vmap()},  // std::map<std::string, Value>
}), Value::undef());
```

### Common Methods

#### `data(arg = Value::undef()) -> Value`

Get the entity data (no argument) or set it (with a map argument).

#### `match(arg = Value::undef()) -> Value`

Get the entity match criteria (no argument) or set it (with a map argument).

#### `make() -> EntityPtr`

Create a new `ThreeDSecureAuthEntity` instance with the same options.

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
| `acsResultUrl` | `std::string` | No |  |
| `acsUrl` | `std::string` | No |  |
| `cvv` | `std::string` | No |  |
| `expiry` | `std::string` | Yes |  |
| `pan` | `std::string` | Yes |  |
| `paymentDetailsReference` | `std::string` | No |  |
| `serverTransactionID` | `std::string` | No |  |
| `status` | `std::string` | No |  |
| `threeDSecureData` | `std::string` | No |  |
| `threeDSecureId` | `std::string` | No |  |

### Operations

#### `create(reqdata, ctrl) -> Value`

Create a new entity with the given data. Returns the created entity data and throws on error.

```cpp
Value result = client->three_d_secure_browser_init()->create(vmap({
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

## ThreeDSecureStatusEntity

```cpp
auto three_d_secure_status = client->three_d_secure_status();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `error` | `std::map<std::string, Value>` | No |  |
| `info` | `std::map<std::string, Value>` | No |  |
| `serverTransactionID` | `std::string` | No |  |
| `status` | `std::string` | No |  |
| `threeDSecure` | `std::map<std::string, Value>` | No |  |
| `threeDSecureId` | `std::string` | No |  |

### Operations

#### `load(reqmatch, ctrl) -> Value`

Load a single entity matching the given criteria. Returns the entity data and throws on error.

```cpp
Value result = client->three_d_secure_status()->load(vmap({{"3_d_id", Value("3_d_id")}, {"account_id", Value("account_id")}}), Value::undef());
```

### Common Methods

#### `data(arg = Value::undef()) -> Value`

Get the entity data (no argument) or set it (with a map argument).

#### `match(arg = Value::undef()) -> Value`

Get the entity match criteria (no argument) or set it (with a map argument).

#### `make() -> EntityPtr`

Create a new `ThreeDSecureStatusEntity` instance with the same options.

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
| `amounts` | `std::map<std::string, Value>` | Yes |  |
| `auth` | `std::map<std::string, Value>` | Yes |  |
| `card` | `std::map<std::string, Value>` | No |  |
| `customer` | `std::map<std::string, Value>` | No |  |
| `description` | `std::string` | No |  |
| `id` | `std::string` | No |  |
| `items` | `std::vector<Value>` | No |  |
| `level2` | `std::map<std::string, Value>` | No |  |
| `level3` | `std::map<std::string, Value>` | No |  |
| `overrides` | `std::map<std::string, Value>` | No |  |
| `shippingAddress` | `std::map<std::string, Value>` | Yes |  |
| `status` | `std::string` | Yes |  |
| `timestamp` | `std::string` | No |  |
| `trace` | `std::map<std::string, Value>` | No |  |

### Field Usage by Operation

| Field | load | update |
| --- | --- | --- |
| `amounts` | - | - |
| `auth` | - | - |
| `card` | - | - |
| `customer` | - | - |
| `description` | - | - |
| `id` | - | - |
| `items` | - | - |
| `level2` | - | - |
| `level3` | - | - |
| `overrides` | - | - |
| `shippingAddress` | - | Yes |
| `status` | - | - |
| `timestamp` | - | - |
| `trace` | - | - |

### Operations

#### `load(reqmatch, ctrl) -> Value`

Load a single entity matching the given criteria. Returns the entity data and throws on error.

```cpp
Value result = client->transaction_detail()->load(vmap({{"account_id", Value("account_id")}, {"transaction_id", Value("transaction_id")}}), Value::undef());
```

#### `update(reqdata, ctrl) -> Value`

Update an existing entity. The data must include the entity `id`. Returns the updated entity data and throws on error.

```cpp
Value result = client->transaction_detail()->update(vmap({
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

## WebhookEntity

```cpp
auto webhook = client->webhook();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `event` | `std::string` | Yes |  |
| `id` | `std::string` | No |  |
| `url` | `std::string` | Yes |  |

### Operations

#### `create(reqdata, ctrl) -> Value`

Create a new entity with the given data. Returns the created entity data and throws on error.

```cpp
Value result = client->webhook()->create(vmap({
    {"account_id", Value("example_account_id")},  // std::string
    {"event", Value("example_event")},  // std::string
    {"url", Value("example_url")},  // std::string
}), Value::undef());
```

#### `list(reqmatch, ctrl) -> Value`

List entities matching the given criteria. The match is optional — pass `Value::undef()` to list all records. Returns a Value list and throws on error.

```cpp
Value results = client->webhook()->list(Value::undef(), Value::undef());
for (const auto& webhook : *results.as_list()) {
  std::cout << Struct::jsonify(webhook) << std::endl;
}
```

#### `load(reqmatch, ctrl) -> Value`

Load a single entity matching the given criteria. Returns the entity data and throws on error.

```cpp
Value result = client->webhook()->load(vmap({{"id", Value("webhook_id")}, {"account_id", Value("account_id")}}), Value::undef());
```

#### `remove(reqmatch, ctrl) -> Value`

Remove the entity matching the given criteria. Throws on error.

```cpp
Value result = client->webhook()->remove(vmap({{"id", Value("webhook_id")}, {"account_id", Value("account_id")}}), Value::undef());
```

#### `update(reqdata, ctrl) -> Value`

Update an existing entity. The data must include the entity `id`. Returns the updated entity data and throws on error.

```cpp
Value result = client->webhook()->update(vmap({
    {"id", Value("webhook_id")},
    {"account_id", Value("account_id")},
    // Fields to update
}), Value::undef());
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

## Features

| Feature | Version | Description |
| --- | --- | --- |
| `test` | 0.0.1 | In-memory mock transport for testing without a live server |


Features are activated via the `feature` option:

```cpp
auto client = std::make_shared<BluefinPayconexSDK>(vmap({
    {"feature", vmap({
        {"test", vmap({{"active", Value(true)}})},
    })},
}));
```

