# BluefinPayconex Lua SDK



The Lua SDK for the BluefinPayconex API — an entity-oriented client using Lua conventions.

It exposes the API as capitalised, semantic **Entities** — e.g. `client:AccountUpdater()` — each with the same small set of operations (`list`, `load`, `create`, `update`, `remove`) instead of raw URL paths and query strings. You call meaning, not endpoints, which keeps the cognitive load low.

> Other languages, the CLI, and MCP server live alongside this one — see
> the [top-level README](../README.md).


## Install
This package is not yet published to LuaRocks. Install it from the
GitHub release tag (`lua/vX.Y.Z`, see [Releases](https://github.com/voxgig-sdk/bluefin-payconex-sdk/releases)),
or add the source directory to your `LUA_PATH`:

```bash
export LUA_PATH="path/to/lua/?.lua;path/to/lua/?/init.lua;;"
```


## Tutorial: your first API call

This tutorial walks through creating a client, listing entities, and
loading a specific record.

### 1. Create a client

```lua
local sdk = require("bluefin-payconex_sdk")

local client = sdk.new({
  apikey = os.getenv("BLUEFIN_PAYCONEX_APIKEY"),
})
```

### 3. Load an accountupdatersubscriptionwithresult

AccountUpdaterSubscriptionWithResult is nested under account, so provide the `account_id`.

```lua
local accountupdatersubscriptionwithresult, err = client:AccountUpdaterSubscriptionWithResult():load({ account_id = "example_account_id", subscription_id = "example_subscription_id" })
if err then error(err) end
print(accountupdatersubscriptionwithresult)
```

### 4. Create, update, and remove

```lua
-- Remove
client:AccountUpdater():remove({ account_id = "example_account_id", subscription_id = "example_subscription_id" })
```


## Error handling

Entity operations return `(value, err)`. Check `err` before using
the value:

```lua
local threedsecurestatus, err = client:ThreeDSecureStatus():load({ ["3_d_id"] = "example", account_id = "example" })
if err then error(err) end
```

`direct` follows the same `(value, err)` convention:

```lua
local result, err = client:direct({
  path = "/api/resource/{id}",
  method = "GET",
  params = { id = "example_id" },
})
if err then error(err) end
```


## How-to guides

### Make a direct HTTP request

For endpoints not covered by entity methods:

```lua
local result, err = client:direct({
  path = "/api/resource/{id}",
  method = "GET",
  params = { id = "example" },
})
if err then error(err) end

if result["ok"] then
  print(result["status"])  -- 200
  print(result["data"])    -- response body
end
```

### Prepare a request without sending it

```lua
local fetchdef, err = client:prepare({
  path = "/api/resource/{id}",
  method = "DELETE",
  params = { id = "example" },
})
if err then error(err) end

print(fetchdef["url"])
print(fetchdef["method"])
print(fetchdef["headers"])
```

### Use test mode

Create a mock client for unit testing — no server required:

```lua
local client = sdk.test()

local result, err = client:ThreeDSecureStatus():load({ ["3_d_id"] = "example", account_id = "example" })
-- result is the returned data; err is set on failure
```

### Use a custom fetch function

Replace the HTTP transport with your own function:

```lua
local function mock_fetch(url, init)
  return {
    status = 200,
    statusText = "OK",
    headers = {},
    json = function()
      return { id = "mock01" }
    end,
  }, nil
end

local client = sdk.new({
  base = "http://localhost:8080",
  system = {
    fetch = mock_fetch,
  },
})
```

### Run live tests

Create a `.env.local` file at the project root:

```
BLUEFIN_PAYCONEX_TEST_LIVE=TRUE
BLUEFIN_PAYCONEX_APIKEY=<your-key>
```

Then run:

```bash
cd lua && busted test/
```


## Reference

### BluefinPayconexSDK

```lua
local sdk = require("bluefin-payconex_sdk")
local client = sdk.new(options)
```

Creates a new SDK client.

| Option | Type | Description |
| --- | --- | --- |
| `apikey` | `string` | API key for authentication. |
| `base` | `string` | Base URL of the API server. |
| `prefix` | `string` | URL path prefix prepended to all requests. |
| `suffix` | `string` | URL path suffix appended to all requests. |
| `feature` | `table` | Feature activation flags. |
| `extend` | `table` | Additional Feature instances to load. |
| `system` | `table` | System overrides (e.g. custom `fetch` function). |

### test

```lua
local client = sdk.test(testopts, sdkopts)
```

Creates a test-mode client with mock transport. Both arguments may be `nil`.

### BluefinPayconexSDK methods

| Method | Signature | Description |
| --- | --- | --- |
| `options_map` | `() -> table` | Deep copy of current SDK options. |
| `get_utility` | `() -> Utility` | Copy of the SDK utility object. |
| `prepare` | `(fetchargs) -> table, err` | Build an HTTP request definition without sending. |
| `direct` | `(fetchargs) -> table, err` | Build and send an HTTP request. |
| `AccountUpdater` | `(data) -> AccountUpdaterEntity` | Create an AccountUpdater entity instance. |
| `AccountUpdaterSchedule` | `(data) -> AccountUpdaterScheduleEntity` | Create an AccountUpdaterSchedule entity instance. |
| `AccountUpdaterScheduleWithResult` | `(data) -> AccountUpdaterScheduleWithResultEntity` | Create an AccountUpdaterScheduleWithResult entity instance. |
| `AccountUpdaterSubscriptionWithResult` | `(data) -> AccountUpdaterSubscriptionWithResultEntity` | Create an AccountUpdaterSubscriptionWithResult entity instance. |
| `AccountUpdaterUpdate` | `(data) -> AccountUpdaterUpdateEntity` | Create an AccountUpdaterUpdate entity instance. |
| `ApiKey` | `(data) -> ApiKeyEntity` | Create an ApiKey entity instance. |
| `ApplePayMerchantDetail` | `(data) -> ApplePayMerchantDetailEntity` | Create an ApplePayMerchantDetail entity instance. |
| `ApplePaySession` | `(data) -> ApplePaySessionEntity` | Create an ApplePaySession entity instance. |
| `DynamicDescriptor` | `(data) -> DynamicDescriptorEntity` | Create a DynamicDescriptor entity instance. |
| `IFrameCreateInstance` | `(data) -> IFrameCreateInstanceEntity` | Create an IFrameCreateInstance entity instance. |
| `IFrameInstance` | `(data) -> IFrameInstanceEntity` | Create an IFrameInstance entity instance. |
| `Iframe` | `(data) -> IframeEntity` | Create an Iframe entity instance. |
| `Init` | `(data) -> InitEntity` | Create an Init entity instance. |
| `ListApiKeyScopesEntry` | `(data) -> ListApiKeyScopesEntryEntity` | Create a ListApiKeyScopesEntry entity instance. |
| `PaymentIframe` | `(data) -> PaymentIframeEntity` | Create a PaymentIframe entity instance. |
| `ThreeDSecureAuth` | `(data) -> ThreeDSecureAuthEntity` | Create a ThreeDSecureAuth entity instance. |
| `ThreeDSecureBrowserInit` | `(data) -> ThreeDSecureBrowserInitEntity` | Create a ThreeDSecureBrowserInit entity instance. |
| `ThreeDSecureStatus` | `(data) -> ThreeDSecureStatusEntity` | Create a ThreeDSecureStatus entity instance. |
| `TransactionDetail` | `(data) -> TransactionDetailEntity` | Create a TransactionDetail entity instance. |
| `Webhook` | `(data) -> WebhookEntity` | Create a Webhook entity instance. |

### Entity interface

All entities share the same interface.

| Method | Signature | Description |
| --- | --- | --- |
| `load` | `(reqmatch, ctrl) -> any, err` | Load a single entity by match criteria. |
| `list` | `(reqmatch, ctrl) -> any, err` | List entities matching the criteria. |
| `create` | `(reqdata, ctrl) -> any, err` | Create a new entity. |
| `update` | `(reqdata, ctrl) -> any, err` | Update an existing entity. |
| `remove` | `(reqmatch, ctrl) -> any, err` | Remove an entity. |
| `data_get` | `() -> table` | Get entity data. |
| `data_set` | `(data)` | Set entity data. |
| `match_get` | `() -> table` | Get entity match criteria. |
| `match_set` | `(match)` | Set entity match criteria. |
| `make` | `() -> Entity` | Create a new instance with the same options. |
| `get_name` | `() -> string` | Return the entity name. |

### Result shape

Entity operations return `(value, err)`. The `value` is the operation's
data **directly** — there is no wrapper:

| Operation | `value` |
| --- | --- |
| `load` / `create` / `update` / `remove` | the entity record (a `table`) |
| `list` | an array (`table`) of entity records |

Check `err` first (it is non-`nil` on failure), then use `value`:

    local account_updater_subscription_with_result, err = client:AccountUpdaterSubscriptionWithResult():load()
    if err then error(err) end
    -- account_updater_subscription_with_result is the loaded record

Only `direct()` returns a response envelope — a `table` with `ok`,
`status`, `headers`, and `data` keys.

### Entities

#### AccountUpdater

| Field | Description |
| --- | --- |

Operations: Remove.

API path: `/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/records/{recordId}`

#### AccountUpdaterSchedule

| Field | Description |
| --- | --- |
| `enabled` |  |
| `periodDate` |  |
| `periodId` |  |
| `responseFormat` |  |
| `tokens` |  |

Operations: Create.

API path: `/api/v4/accounts/{accountId}/account-updater/payconex/subscribe`

#### AccountUpdaterScheduleWithResult

| Field | Description |
| --- | --- |
| `cards` |  |
| `createdAt` |  |
| `enabled` |  |
| `expiry` |  |
| `id` |  |
| `mostRecentUpdate` |  |
| `periodDate` |  |
| `periodId` |  |
| `responseFormat` |  |
| `token` |  |
| `tokens` |  |
| `type` |  |
| `updatedAt` |  |

Operations: Create, List.

API path: `/api/v4/accounts/{accountId}/account-updater/pan/subscribe`

#### AccountUpdaterSubscriptionWithResult

| Field | Description |
| --- | --- |
| `createdAt` |  |
| `enabled` |  |
| `id` |  |
| `periodDate` |  |
| `periodId` |  |
| `records` |  |
| `responseFormat` |  |
| `templateRef` |  |
| `updatedAt` |  |

Operations: Create, Load, Update.

API path: `/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/pan`

#### AccountUpdaterUpdate

| Field | Description |
| --- | --- |
| `accountUpdaterScheduleRecordId` |  |
| `format` |  |
| `id` |  |
| `newExpiry` |  |
| `newToken` |  |
| `oldExpiry` |  |
| `oldToken` |  |
| `recurringSchedules` |  |
| `status` |  |
| `updateId` |  |
| `updatedAt` |  |

Operations: Load.

API path: `/api/v4/accounts/{account}/account-updater/updates/{updateId}`

#### ApiKey

| Field | Description |
| --- | --- |
| `accounts` |  |
| `enabled` |  |
| `expiresAt` |  |
| `expiresIn` |  |
| `id` |  |
| `label` |  |
| `methods` |  |
| `scopes` |  |
| `secret` |  |

Operations: Create, List, Load, Remove, Update.

API path: `/api/v4/accounts/{accountId}/api-keys`

#### ApplePayMerchantDetail

| Field | Description |
| --- | --- |
| `domains` |  |
| `merchantUrl` |  |
| `partnerMerchantName` |  |
| `payconexAccountId` |  |

Operations: Create, List.

API path: `/api/v4/accounts/{accountId}/applePay/enrollment`

#### ApplePaySession

| Field | Description |
| --- | --- |
| `displayName` |  |
| `display_name` |  |
| `domainName` |  |
| `epochTimestamp` |  |
| `expiresAt` |  |
| `merchantIdentifier` |  |
| `merchantSessionIdentifier` |  |
| `nonce` |  |
| `operationalAnalyticsIdentifier` |  |
| `referrer` |  |
| `retries` |  |
| `signature` |  |

Operations: Create.

API path: `/api/v4/accounts/{accountId}/applePay/session`

#### DynamicDescriptor

| Field | Description |
| --- | --- |
| `city` |  |
| `descriptor` |  |
| `id` |  |
| `name` |  |
| `state` |  |

Operations: Create, List, Load, Remove, Update.

API path: `/api/v4/accounts/{accountId}/dynamic_descriptors`

#### IFrameCreateInstance

| Field | Description |
| --- | --- |
| `amount` |  |
| `currency` |  |
| `customer` |  |
| `initializeTransaction` |  |
| `label` |  |
| `language` |  |
| `reference` |  |
| `timeout` |  |
| `tokens` |  |

Operations: Create.

API path: `/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/init`

#### IFrameInstance

| Field | Description |
| --- | --- |

Operations: Load.

API path: `/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/{iframeInstanceId}`

#### Iframe

| Field | Description |
| --- | --- |
| `achSettings` |  |
| `allowedParentDomains` |  |
| `allowedPaymentMethods` |  |
| `cardSettings` |  |
| `clickToPaySettings` |  |
| `currency` |  |
| `id` |  |
| `label` |  |
| `language` |  |
| `timeout` |  |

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
| `category` |  |
| `description` |  |
| `enabled` |  |
| `level` |  |
| `scope` |  |

Operations: List.

API path: `/api/v4/api-key-scopes`

#### PaymentIframe

| Field | Description |
| --- | --- |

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
| `responseCode` |  |
| `responseMessage` |  |
| `shipping` |  |
| `threeDSecureChallengeIndicator` |  |
| `trace` |  |
| `transactionID` |  |

Operations: Create.

API path: `/api/v4/accounts/{accountId}/3DS/{resourceId}/browser-authenticate`

#### ThreeDSecureBrowserInit

| Field | Description |
| --- | --- |
| `acsResultUrl` |  |
| `acsUrl` |  |
| `cvv` |  |
| `expiry` |  |
| `pan` |  |
| `paymentDetailsReference` |  |
| `serverTransactionID` |  |
| `status` |  |
| `threeDSecureData` |  |
| `threeDSecureId` |  |

Operations: Create.

API path: `/api/v4/accounts/{accountId}/3DS/init-card-details`

#### ThreeDSecureStatus

| Field | Description |
| --- | --- |
| `error` |  |
| `info` |  |
| `serverTransactionID` |  |
| `status` |  |
| `threeDSecure` |  |
| `threeDSecureId` |  |

Operations: Load.

API path: `/api/v4/accounts/{accountId}/3DS/{resourceId}/status`

#### TransactionDetail

| Field | Description |
| --- | --- |
| `amounts` |  |
| `auth` |  |
| `card` |  |
| `customer` |  |
| `description` |  |
| `id` |  |
| `items` |  |
| `level2` |  |
| `level3` |  |
| `overrides` |  |
| `shippingAddress` |  |
| `status` |  |
| `timestamp` |  |
| `trace` |  |

Operations: Load, Update.

API path: `/api/v4/accounts/{accountId}/payments/{transactionId}`

#### Webhook

| Field | Description |
| --- | --- |
| `event` |  |
| `id` |  |
| `url` |  |

Operations: Create, List, Load, Remove, Update.

API path: `/api/v4/accounts/{accountId}/webhooks`



## Entities


### AccountUpdater

Create an instance: `local account_updater = client:AccountUpdater(nil)`

#### Operations

| Method | Description |
| --- | --- |
| `remove(match)` | Remove the matching entity. |


### AccountUpdaterSchedule

Create an instance: `local account_updater_schedule = client:AccountUpdaterSchedule(nil)`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `enabled` | `boolean` |  |
| `periodDate` | `string` |  |
| `periodId` | `string` |  |
| `responseFormat` | `string` |  |
| `tokens` | `table` |  |

#### Example: Create

```lua
local account_updater_schedule, err = client:AccountUpdaterSchedule():create({
  account_id = "example_account_id", -- string
  periodId = "example_periodId", -- string
  tokens = {}, -- table
})
```


### AccountUpdaterScheduleWithResult

Create an instance: `local account_updater_schedule_with_result = client:AccountUpdaterScheduleWithResult(nil)`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. |
| `list(match)` | List entities matching the criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `cards` | `table` |  |
| `createdAt` | `string` |  |
| `enabled` | `boolean` |  |
| `expiry` | `string` |  |
| `id` | `string` |  |
| `mostRecentUpdate` | `table` |  |
| `periodDate` | `string` |  |
| `periodId` | `string` |  |
| `responseFormat` | `string` |  |
| `token` | `string` |  |
| `tokens` | `table` |  |
| `type` | `string` |  |
| `updatedAt` | `string` |  |

#### Example: List

```lua
local account_updater_schedule_with_results, err = client:AccountUpdaterScheduleWithResult():list()
```

#### Example: Create

```lua
local account_updater_schedule_with_result, err = client:AccountUpdaterScheduleWithResult():create({
  account_id = "example_account_id", -- string
  cards = {}, -- table
  createdAt = "example_createdAt", -- string
  id = "example_id", -- string
  periodId = "example_periodId", -- string
  token = "example_token", -- string
  tokens = {}, -- table
  type = "example_type", -- string
  updatedAt = "example_updatedAt", -- string
})
```


### AccountUpdaterSubscriptionWithResult

Create an instance: `local account_updater_subscription_with_result = client:AccountUpdaterSubscriptionWithResult(nil)`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. |
| `load(match)` | Load a single entity by match criteria. |
| `update(data)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `createdAt` | `string` |  |
| `enabled` | `boolean` |  |
| `id` | `string` |  |
| `periodDate` | `string` |  |
| `periodId` | `string` |  |
| `records` | `table` |  |
| `responseFormat` | `string` |  |
| `templateRef` | `string` |  |
| `updatedAt` | `string` |  |

#### Example: Load

```lua
local account_updater_subscription_with_result, err = client:AccountUpdaterSubscriptionWithResult():load({ account_id = "account_id", subscription_id = "subscription_id" })
```

#### Example: Create

```lua
local account_updater_subscription_with_result, err = client:AccountUpdaterSubscriptionWithResult():create({
  account_id = "example_account_id", -- string
  subscription_id = "example_subscription_id", -- string
})
```


### AccountUpdaterUpdate

Create an instance: `local account_updater_update = client:AccountUpdaterUpdate(nil)`

#### Operations

| Method | Description |
| --- | --- |
| `load(match)` | Load a single entity by match criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `accountUpdaterScheduleRecordId` | `string` |  |
| `format` | `string` |  |
| `id` | `string` |  |
| `newExpiry` | `string` |  |
| `newToken` | `string` |  |
| `oldExpiry` | `string` |  |
| `oldToken` | `string` |  |
| `recurringSchedules` | `table` |  |
| `status` | `string` |  |
| `updateId` | `string` |  |
| `updatedAt` | `string` |  |

#### Example: Load

```lua
local account_updater_update, err = client:AccountUpdaterUpdate():load({ id = "account_updater_update_id", account_id = "account_id" })
```


### ApiKey

Create an instance: `local api_key = client:ApiKey(nil)`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. |
| `list(match)` | List entities matching the criteria. |
| `load(match)` | Load a single entity by match criteria. |
| `remove(match)` | Remove the matching entity. |
| `update(data)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `accounts` | `table` |  |
| `enabled` | `boolean` |  |
| `expiresAt` | `string` |  |
| `expiresIn` | `string` |  |
| `id` | `string` |  |
| `label` | `string` |  |
| `methods` | `table` |  |
| `scopes` | `table` |  |
| `secret` | `string` |  |

#### Example: Load

```lua
local api_key, err = client:ApiKey():load({ id = "api_key_id", account_id = "account_id" })
```

#### Example: List

```lua
local api_keys, err = client:ApiKey():list()
```

#### Example: Create

```lua
local api_key, err = client:ApiKey():create({
  account_id = "example_account_id", -- string
})
```


### ApplePayMerchantDetail

Create an instance: `local apple_pay_merchant_detail = client:ApplePayMerchantDetail(nil)`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. |
| `list(match)` | List entities matching the criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `domains` | `table` |  |
| `merchantUrl` | `string` |  |
| `partnerMerchantName` | `string` |  |
| `payconexAccountId` | `string` |  |

#### Example: List

```lua
local apple_pay_merchant_details, err = client:ApplePayMerchantDetail():list()
```

#### Example: Create

```lua
local apple_pay_merchant_detail, err = client:ApplePayMerchantDetail():create({
  account_id = 1, -- number
  domains = {}, -- table
  merchantUrl = "example_merchantUrl", -- string
  payconexAccountId = "example_payconexAccountId", -- string
})
```


### ApplePaySession

Create an instance: `local apple_pay_session = client:ApplePaySession(nil)`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `displayName` | `string` |  |
| `display_name` | `string` |  |
| `domainName` | `string` |  |
| `epochTimestamp` | `number` |  |
| `expiresAt` | `number` |  |
| `merchantIdentifier` | `string` |  |
| `merchantSessionIdentifier` | `string` |  |
| `nonce` | `number` |  |
| `operationalAnalyticsIdentifier` | `string` |  |
| `referrer` | `string` |  |
| `retries` | `number` |  |
| `signature` | `string` |  |

#### Example: Create

```lua
local apple_pay_session, err = client:ApplePaySession():create({
  account_id = 1, -- number
  referrer = "example_referrer", -- string
})
```


### DynamicDescriptor

Create an instance: `local dynamic_descriptor = client:DynamicDescriptor(nil)`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. |
| `list(match)` | List entities matching the criteria. |
| `load(match)` | Load a single entity by match criteria. |
| `remove(match)` | Remove the matching entity. |
| `update(data)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `city` | `string` |  |
| `descriptor` | `string` |  |
| `id` | `string` |  |
| `name` | `string` |  |
| `state` | `string` |  |

#### Example: Load

```lua
local dynamic_descriptor, err = client:DynamicDescriptor():load({ id = "dynamic_descriptor_id", account_id = "account_id" })
```

#### Example: List

```lua
local dynamic_descriptors, err = client:DynamicDescriptor():list()
```

#### Example: Create

```lua
local dynamic_descriptor, err = client:DynamicDescriptor():create({
  account_id = "example_account_id", -- string
})
```


### IFrameCreateInstance

Create an instance: `local i_frame_create_instance = client:IFrameCreateInstance(nil)`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `amount` | `string` |  |
| `currency` | `string` |  |
| `customer` | `table` |  |
| `initializeTransaction` | `boolean` |  |
| `label` | `string` |  |
| `language` | `string` |  |
| `reference` | `string` |  |
| `timeout` | `number` |  |
| `tokens` | `table` |  |

#### Example: Create

```lua
local i_frame_create_instance, err = client:IFrameCreateInstance():create({
  account_id = "example_account_id", -- string
  payment_iframe_id = "example_payment_iframe_id", -- string
  label = "example_label", -- string
})
```


### IFrameInstance

Create an instance: `local i_frame_instance = client:IFrameInstance(nil)`

#### Operations

| Method | Description |
| --- | --- |
| `load(match)` | Load a single entity by match criteria. |

#### Example: Load

```lua
local i_frame_instance, err = client:IFrameInstance():load({ id = "i_frame_instance_id", account_id = "account_id", payment_iframe_id = "payment_iframe_id" })
```


### Iframe

Create an instance: `local iframe = client:Iframe(nil)`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. |
| `list(match)` | List entities matching the criteria. |
| `load(match)` | Load a single entity by match criteria. |
| `update(data)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `achSettings` | `table` |  |
| `allowedParentDomains` | `table` |  |
| `allowedPaymentMethods` | `table` |  |
| `cardSettings` | `table` |  |
| `clickToPaySettings` | `table` |  |
| `currency` | `string` |  |
| `id` | `string` |  |
| `label` | `string` |  |
| `language` | `string` |  |
| `timeout` | `number` |  |

#### Example: Load

```lua
local iframe, err = client:Iframe():load({ account_id = "account_id", iframe_id = "iframe_id" })
```

#### Example: List

```lua
local iframes, err = client:Iframe():list()
```

#### Example: Create

```lua
local iframe, err = client:Iframe():create({
  account_id = "example_account_id", -- string
  allowedParentDomains = {}, -- table
  allowedPaymentMethods = {}, -- table
  label = "example_label", -- string
})
```


### Init

Create an instance: `local init = client:Init(nil)`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `customer` | `table` |  |
| `description` | `string` |  |
| `items` | `table` |  |
| `level2` | `table` |  |
| `level3` | `table` |  |
| `shippingAddress` | `table` |  |
| `trace` | `table` |  |

#### Example: Create

```lua
local init, err = client:Init():create({
  account_id = "example_account_id", -- string
  shippingAddress = {}, -- table
})
```


### ListApiKeyScopesEntry

Create an instance: `local list_api_key_scopes_entry = client:ListApiKeyScopesEntry(nil)`

#### Operations

| Method | Description |
| --- | --- |
| `list(match)` | List entities matching the criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `category` | `string` |  |
| `description` | `string` |  |
| `enabled` | `boolean` |  |
| `level` | `number` |  |
| `scope` | `string` |  |

#### Example: List

```lua
local list_api_key_scopes_entrys, err = client:ListApiKeyScopesEntry():list()
```


### PaymentIframe

Create an instance: `local payment_iframe = client:PaymentIframe(nil)`

#### Operations

| Method | Description |
| --- | --- |
| `remove(match)` | Remove the matching entity. |


### ThreeDSecureAuth

Create an instance: `local three_d_secure_auth = client:ThreeDSecureAuth(nil)`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `browser` | `table` |  |
| `card` | `table` |  |
| `customer` | `table` |  |
| `form` | `any` |  |
| `purchase` | `table` |  |
| `responseCode` | `string` |  |
| `responseMessage` | `string` |  |
| `shipping` | `table` |  |
| `threeDSecureChallengeIndicator` | `string` |  |
| `trace` | `table` |  |
| `transactionID` | `string` |  |

#### Example: Create

```lua
local three_d_secure_auth, err = client:ThreeDSecureAuth():create({
  ["3_d_id"] = "example_3_d_id", -- string
  account_id = "example_account_id", -- string
  browser = {}, -- table
  card = {}, -- table
  purchase = {}, -- table
  shipping = {}, -- table
})
```


### ThreeDSecureBrowserInit

Create an instance: `local three_d_secure_browser_init = client:ThreeDSecureBrowserInit(nil)`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `acsResultUrl` | `string` |  |
| `acsUrl` | `string` |  |
| `cvv` | `string` |  |
| `expiry` | `string` |  |
| `pan` | `string` |  |
| `paymentDetailsReference` | `string` |  |
| `serverTransactionID` | `string` |  |
| `status` | `string` |  |
| `threeDSecureData` | `string` |  |
| `threeDSecureId` | `string` |  |

#### Example: Create

```lua
local three_d_secure_browser_init, err = client:ThreeDSecureBrowserInit():create({
  account_id = "example_account_id", -- string
  expiry = "example_expiry", -- string
  pan = "example_pan", -- string
})
```


### ThreeDSecureStatus

Create an instance: `local three_d_secure_status = client:ThreeDSecureStatus(nil)`

#### Operations

| Method | Description |
| --- | --- |
| `load(match)` | Load a single entity by match criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `error` | `table` |  |
| `info` | `table` |  |
| `serverTransactionID` | `string` |  |
| `status` | `string` |  |
| `threeDSecure` | `table` |  |
| `threeDSecureId` | `string` |  |

#### Example: Load

```lua
local three_d_secure_status, err = client:ThreeDSecureStatus():load({ ["3_d_id"] = "3_d_id", account_id = "account_id" })
```


### TransactionDetail

Create an instance: `local transaction_detail = client:TransactionDetail(nil)`

#### Operations

| Method | Description |
| --- | --- |
| `load(match)` | Load a single entity by match criteria. |
| `update(data)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `amounts` | `table` |  |
| `auth` | `table` |  |
| `card` | `table` |  |
| `customer` | `table` |  |
| `description` | `string` |  |
| `id` | `string` |  |
| `items` | `table` |  |
| `level2` | `table` |  |
| `level3` | `table` |  |
| `overrides` | `table` |  |
| `shippingAddress` | `table` |  |
| `status` | `string` |  |
| `timestamp` | `string` |  |
| `trace` | `table` |  |

#### Example: Load

```lua
local transaction_detail, err = client:TransactionDetail():load({ account_id = "account_id", transaction_id = "transaction_id" })
```


### Webhook

Create an instance: `local webhook = client:Webhook(nil)`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. |
| `list(match)` | List entities matching the criteria. |
| `load(match)` | Load a single entity by match criteria. |
| `remove(match)` | Remove the matching entity. |
| `update(data)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `event` | `string` |  |
| `id` | `string` |  |
| `url` | `string` |  |

#### Example: Load

```lua
local webhook, err = client:Webhook():load({ id = "webhook_id", account_id = "account_id" })
```

#### Example: List

```lua
local webhooks, err = client:Webhook():list()
```

#### Example: Create

```lua
local webhook, err = client:Webhook():create({
  account_id = "example_account_id", -- string
  event = "example_event", -- string
  url = "example_url", -- string
})
```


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

Features are the extension mechanism. A feature is a Lua table
with hook methods named after pipeline stages (e.g. `PrePoint`,
`PreSpec`). Each method receives the context.

The SDK ships with built-in features:

- **TestFeature**: In-memory mock transport for testing without a live server

Features are initialized in order. Hooks fire in the order features
were added, so later features can override earlier ones.

### Data as tables

The Lua SDK uses plain Lua tables throughout rather than typed
objects. This mirrors the dynamic nature of the API and keeps the
SDK flexible — no code generation is needed when the API schema
changes.

Use `helpers.to_map()` to safely validate that a value is a table.

### Module structure

```
lua/
├── bluefin-payconex_sdk.lua    -- Main SDK module
├── config.lua               -- Configuration
├── features.lua             -- Feature factory
├── core/                    -- Core types and context
├── entity/                  -- Entity implementations
├── feature/                 -- Built-in features (Base, Test, Log)
├── utility/                 -- Utility functions and struct library
└── test/                    -- Test suites
```

The main module (`bluefin-payconex_sdk`) exports the SDK constructor
and test helper. Import entity or utility modules directly only
when needed.

### Entity state

Entity instances are stateful. After a successful `load`, the entity
stores the returned data and match criteria internally.

```lua
local threedsecurestatus = client:ThreeDSecureStatus()
threedsecurestatus:load({ ["3_d_id"] = "example", account_id = "example" })

-- threedsecurestatus:data_get() now returns the threedsecurestatus data from the last load
-- threedsecurestatus:match_get() returns the last match criteria
```

Call `make()` to create a fresh instance with the same configuration
but no stored state.

### Direct vs entity access

The entity interface handles URL construction, parameter placement,
and response parsing automatically. Use it for standard CRUD operations.

`direct()` gives full control over the HTTP request. Use it for
non-standard endpoints, bulk operations, or any path not modelled as
an entity. `prepare()` builds the request without sending it — useful
for debugging or custom transport.


## Full Reference

See [REFERENCE.md](REFERENCE.md) for complete API reference
documentation including all method signatures, entity field schemas,
and detailed usage examples.
