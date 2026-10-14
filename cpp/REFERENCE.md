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

#### `remove(reqmatch, ctrl) -> SdkEntityPtr`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and throws on error.

```cpp
SdkEntityPtr result = client->account_updater()->remove(vmap({{"account_id", Value("account_id")}, {"subscription_id", Value("subscription_id")}}), Value::undef());
std::cout << Struct::jsonify(result->data()) << std::endl;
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
| `enabled` | `bool` | No | Whether the schedule is enabled or disabled |
| `periodDate` | `std::string` | No | The date that should be used for calculating when a token should be sent to card_sync |
| `periodId` | `std::string` | Yes | How often a specified action should happen. |
| `responseFormat` | `std::string` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `tokens` | `std::vector<Value>` | Yes |  |

### Operations

#### `create(reqdata, ctrl) -> SdkEntityPtr`

Create a new entity with the given data. Returns the created entity and throws on error.

```cpp
SdkEntityPtr result = client->account_updater_schedule()->create(vmap({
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
| `createdAt` | `std::string` | Yes | When this record was created |
| `enabled` | `bool` | No | Whether the schedule is enabled or disabled |
| `expiry` | `std::string` | No | The card expiration of the record |
| `id` | `std::string` | Yes | The ID of this record |
| `mostRecentUpdate` | `std::map<std::string, Value>` | No |  |
| `periodDate` | `std::string` | No | The date that should be used for calculating when a token should be sent to card_sync |
| `periodId` | `std::string` | Yes | How often a specified action should happen. |
| `responseFormat` | `std::string` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `token` | `std::string` | Yes | The token that can be used to fetch the real PAN to be updated |
| `tokens` | `std::vector<Value>` | Yes |  |
| `type` | `std::string` | Yes | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `updatedAt` | `std::string` | Yes | When this record was updated |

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

#### `create(reqdata, ctrl) -> SdkEntityPtr`

Create a new entity with the given data. Returns the created entity and throws on error.

```cpp
SdkEntityPtr result = client->account_updater_schedule_with_result()->create(vmap({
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

#### `list(reqmatch, ctrl) -> std::vector<SdkEntityPtr>`

List entities matching the given criteria. The match is optional — pass `Value::undef()` to list all records. Returns one entity per record and throws on error.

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
| `account_updater_shieldconex_updates` | `std::vector<Value>` | No | Details about the records to add to the existing subscription |
| `account_updater_token_updates` | `std::vector<Value>` | No | Details about the subscription to create |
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

#### `load(reqmatch, ctrl) -> SdkEntityPtr`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, and throws on error.

```cpp
SdkEntityPtr result = client->account_updater_subscription_with_result()->load(vmap({{"account_id", Value("account_id")}, {"subscription_id", Value("subscription_id")}}), Value::undef());
std::cout << Struct::jsonify(result->data()) << std::endl;
```

#### `update(reqdata, ctrl) -> SdkEntityPtr`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and throws on error.

```cpp
SdkEntityPtr result = client->account_updater_subscription_with_result()->update(vmap({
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

#### `load(reqmatch, ctrl) -> SdkEntityPtr`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, and throws on error.

```cpp
SdkEntityPtr result = client->account_updater_update()->load(vmap({{"id", Value("account_updater_update_id")}, {"account_id", Value("account_id")}}), Value::undef());
std::cout << Struct::jsonify(result->data()) << std::endl;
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

#### `create(reqdata, ctrl) -> SdkEntityPtr`

Create a new entity with the given data. Returns the created entity and throws on error.

```cpp
SdkEntityPtr result = client->api_key()->create(vmap({
    {"account_id", Value("example_account_id")},  // std::string
}), Value::undef());
```

#### `list(reqmatch, ctrl) -> std::vector<SdkEntityPtr>`

List entities matching the given criteria. The match is optional — pass `Value::undef()` to list all records. Returns one entity per record and throws on error.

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

#### `remove(reqmatch, ctrl) -> SdkEntityPtr`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and throws on error.

```cpp
SdkEntityPtr result = client->api_key()->remove(vmap({{"id", Value("api_key_id")}, {"account_id", Value("account_id")}}), Value::undef());
std::cout << Struct::jsonify(result->data()) << std::endl;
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
| `domains` | `std::vector<Value>` | Yes | The list of domains registered with ApplePay |
| `merchantUrl` | `std::string` | Yes | The Merchant URL |
| `partnerMerchantName` | `std::string` | No | The display name of the merchant |
| `payconexAccountId` | `std::string` | Yes | The Account ID of the account that made the request |

### Field Usage by Operation

| Field | list | create |
| --- | --- | --- |
| `domains` | - | - |
| `merchantUrl` | - | Yes |
| `partnerMerchantName` | - | - |
| `payconexAccountId` | - | - |

### Operations

#### `create(reqdata, ctrl) -> SdkEntityPtr`

Create a new entity with the given data. Returns the created entity and throws on error.

```cpp
SdkEntityPtr result = client->apple_pay_merchant_detail()->create(vmap({
    {"account_id", Value(1)},  // int64_t
    {"domains", vlist()},  // std::vector<Value>
    {"merchantUrl", Value("example_merchantUrl")},  // std::string
    {"payconexAccountId", Value("example_payconexAccountId")},  // std::string
}), Value::undef());
```

#### `list(reqmatch, ctrl) -> std::vector<SdkEntityPtr>`

List entities matching the given criteria. The match is optional — pass `Value::undef()` to list all records. Returns one entity per record and throws on error.

```cpp
std::vector<SdkEntityPtr> results = client->apple_pay_merchant_detail()->list(vmap({{"account_id", Value(1)}}), Value::undef());
for (const auto& apple_pay_merchant_detail : results) {
  std::cout << Struct::jsonify(apple_pay_merchant_detail->data()) << std::endl;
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

#### `create(reqdata, ctrl) -> SdkEntityPtr`

Create a new entity with the given data. Returns the created entity and throws on error.

```cpp
SdkEntityPtr result = client->dynamic_descriptor()->create(vmap({
    {"account_id", Value("example_account_id")},  // std::string
}), Value::undef());
```

#### `list(reqmatch, ctrl) -> std::vector<SdkEntityPtr>`

List entities matching the given criteria. The match is optional — pass `Value::undef()` to list all records. Returns one entity per record and throws on error.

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

#### `remove(reqmatch, ctrl) -> SdkEntityPtr`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and throws on error.

```cpp
SdkEntityPtr result = client->dynamic_descriptor()->remove(vmap({{"id", Value("dynamic_descriptor_id")}, {"account_id", Value("account_id")}}), Value::undef());
std::cout << Struct::jsonify(result->data()) << std::endl;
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
| `amount` | `std::string` | No | The amount that the payment iFrame is for |
| `currency` | `std::string` | No |  |
| `customer` | `std::map<std::string, Value>` | No |  |
| `initializeTransaction` | `bool` | No | Make a tranaction init in the background |
| `label` | `std::string` | Yes | A word or short phrase that describes the iframe instance. |
| `language` | `std::string` | No |  |
| `reference` | `std::string` | No | Merchant reference. |
| `timeout` | `double` | No | timeout in seconds |
| `tokens` | `std::vector<Value>` | No |  |

### Operations

#### `create(reqdata, ctrl) -> SdkEntityPtr`

Create a new entity with the given data. Returns the created entity and throws on error.

```cpp
SdkEntityPtr result = client->i_frame_create_instance()->create(vmap({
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

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `std::string` | No |  |

### Operations

#### `load(reqmatch, ctrl) -> SdkEntityPtr`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, and throws on error.

```cpp
SdkEntityPtr result = client->i_frame_instance()->load(vmap({{"id", Value("i_frame_instance_id")}, {"account_id", Value("account_id")}, {"payment_iframe_id", Value("payment_iframe_id")}}), Value::undef());
std::cout << Struct::jsonify(result->data()) << std::endl;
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

#### `list(reqmatch, ctrl) -> std::vector<SdkEntityPtr>`

List entities matching the given criteria. The match is optional — pass `Value::undef()` to list all records. Returns one entity per record and throws on error.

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

#### `update(reqdata, ctrl) -> SdkEntityPtr`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and throws on error.

```cpp
SdkEntityPtr result = client->iframe()->update(vmap({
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

#### `create(reqdata, ctrl) -> SdkEntityPtr`

Create a new entity with the given data. Returns the created entity and throws on error.

```cpp
SdkEntityPtr result = client->init()->create(vmap({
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
| `category` | `std::string` | No | Scoped category |
| `description` | `std::string` | No | A short description for the scope |
| `enabled` | `bool` | No | Indicates if the scope is enabled. |
| `level` | `int64_t` | No | The scopes level. |
| `scope` | `std::string` | No | | **Scope** | **Description** | |---------------------------------------|------------------------------------| | `pcx:account_updater:results:read` |View Account Updater results | | `pcx:account_updater:schedules:create` |Create an Account… |

### Operations

#### `list(reqmatch, ctrl) -> std::vector<SdkEntityPtr>`

List entities matching the given criteria. The match is optional — pass `Value::undef()` to list all records. Returns one entity per record and throws on error.

```cpp
std::vector<SdkEntityPtr> results = client->list_api_key_scopes_entry()->list(Value::undef(), Value::undef());
for (const auto& list_api_key_scopes_entry : results) {
  std::cout << Struct::jsonify(list_api_key_scopes_entry->data()) << std::endl;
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

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `std::string` | No |  |

### Operations

#### `remove(reqmatch, ctrl) -> SdkEntityPtr`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and throws on error.

```cpp
SdkEntityPtr result = client->payment_iframe()->remove(vmap({{"id", Value("payment_iframe_id")}, {"account_id", Value("account_id")}}), Value::undef());
std::cout << Struct::jsonify(result->data()) << std::endl;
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
| `challenge` | `std::map<std::string, Value>` | No |  |
| `customer` | `std::map<std::string, Value>` | No |  |
| `purchase` | `std::map<std::string, Value>` | Yes |  |
| `serverTransactionID` | `std::string` | No | server transaction id |
| `shipping` | `std::map<std::string, Value>` | Yes |  |
| `status` | `std::string` | No | 3DS Internal status |
| `threeDSecureChallengeIndicator` | `std::string` | No |  |
| `threeDSecureId` | `std::string` | No | 3DSecure transaction id |
| `trace` | `std::map<std::string, Value>` | No |  |

### Operations

#### `create(reqdata, ctrl) -> SdkEntityPtr`

Create a new entity with the given data. Returns the created entity and throws on error.

```cpp
SdkEntityPtr result = client->three_d_secure_auth()->create(vmap({
    {"account_id", Value("example_account_id")},  // std::string
    {"resource_id", Value("example_resource_id")},  // std::string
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
| `acsResultUrl` | `std::string` | No | acs result checker url |
| `acsUrl` | `std::string` | No | acs url |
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

## ThreeDSecureStatusEntity

```cpp
auto three_d_secure_status = client->three_d_secure_status();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `error` | `std::map<std::string, Value>` | No |  |
| `info` | `std::map<std::string, Value>` | No |  |
| `serverTransactionID` | `std::string` | No | server transaction id |
| `status` | `std::string` | No | 3DS Internal status |
| `threeDSecure` | `std::map<std::string, Value>` | No |  |
| `threeDSecureId` | `std::string` | No | 3DSecure transaction id |

### Operations

#### `load(reqmatch, ctrl) -> SdkEntityPtr`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, and throws on error.

```cpp
SdkEntityPtr result = client->three_d_secure_status()->load(vmap({{"account_id", Value("account_id")}, {"resource_id", Value("resource_id")}}), Value::undef());
std::cout << Struct::jsonify(result->data()) << std::endl;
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
| `card` | `std::map<std::string, Value>` | No | Details about the card used for the transaction |
| `customer` | `std::map<std::string, Value>` | No |  |
| `description` | `std::string` | No |  |
| `id` | `std::string` | No | Transaction id. |
| `items` | `std::vector<Value>` | No |  |
| `level2` | `std::map<std::string, Value>` | No |  |
| `level3` | `std::map<std::string, Value>` | No |  |
| `overrides` | `std::map<std::string, Value>` | No |  |
| `shippingAddress` | `std::map<std::string, Value>` | Yes |  |
| `status` | `std::string` | Yes | The status of the transaction | Status | Description | | ------------- | --------------------------------------------- | | `APPROVED` | The transaction was approved | | `DECLINED` | The transaction was declined | | `FAILED` | ??? |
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

#### `load(reqmatch, ctrl) -> SdkEntityPtr`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, and throws on error.

```cpp
SdkEntityPtr result = client->transaction_detail()->load(vmap({{"account_id", Value("account_id")}, {"transaction_id", Value("transaction_id")}}), Value::undef());
std::cout << Struct::jsonify(result->data()) << std::endl;
```

#### `update(reqdata, ctrl) -> SdkEntityPtr`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and throws on error.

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

#### `create(reqdata, ctrl) -> SdkEntityPtr`

Create a new entity with the given data. Returns the created entity and throws on error.

```cpp
SdkEntityPtr result = client->webhook()->create(vmap({
    {"account_id", Value("example_account_id")},  // std::string
    {"event", Value("example_event")},  // std::string
    {"url", Value("example_url")},  // std::string
}), Value::undef());
```

#### `list(reqmatch, ctrl) -> std::vector<SdkEntityPtr>`

List entities matching the given criteria. The match is optional — pass `Value::undef()` to list all records. Returns one entity per record and throws on error.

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

#### `remove(reqmatch, ctrl) -> SdkEntityPtr`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and throws on error.

```cpp
SdkEntityPtr result = client->webhook()->remove(vmap({{"id", Value("webhook_id")}, {"account_id", Value("account_id")}}), Value::undef());
std::cout << Struct::jsonify(result->data()) << std::endl;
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
| `audit` | 0.0.1 | Audit trail |
| `clienttrack` | 0.0.1 | Client tracking |
| `debug` | 0.0.1 | Debug capture |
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

Each feature is inactive until switched on, and an SDK with no feature
configured does no feature work at all. Every option below keeps its default
unless you name it.

The array form of \`feature\` is significant: several features wrap the
transport, and the order you list them in is the order they nest.

#### Ordering

`ratelimit`, `retry`, `timeout` wrap the transport. Each
wraps whatever is already installed, so **activation order is nesting order**:
a feature activated later sits OUTSIDE one activated earlier, and sees the call
first.

That decides behaviour, not just sequence: a feature that short-circuits the
call, such as a cache serving a hit, stops every feature nested inside it from
ever seeing that call.

`audit`, `clienttrack`, `debug`, `idempotency`, `log`, `metrics`, `paging`, `telemetry`, `test` attach to pipeline hooks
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
| `active` | `true` |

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
| `burst` | `5` |
| `rate` | `5` |

| Option | Type |
|---|---|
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
| `entity` | map |
| `net` | map |

These take no default: the feature behaves one way when you supply them and
another when you do not.

**Usage**

Set `feature.test.active` to true in the client options, and override any option above in the same entry. Every option keeps
its default unless you name it.

**Considerations**

- Attaches to pipeline hooks, not the transport, so activation order does
  not change what it observes.
- Installs the BASE transport that the wrapping features wrap, so it must be
  activated before them.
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

