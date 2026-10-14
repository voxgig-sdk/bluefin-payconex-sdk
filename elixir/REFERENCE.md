# BluefinPayconex Elixir SDK Reference

Complete API reference for the BluefinPayconex Elixir SDK.


## BluefinPayconex

### Constructor

```elixir
sdk = BluefinPayconex.new(options)
```

Create a new SDK client. `options` is a struct value node — build one from a
native map with `BluefinPayconex.Helpers.deep/1`.

**Options:**

| Name | Type | Description |
| --- | --- | --- |
| `apikey` | `String.t()` | API key for authentication. |
| `base` | `String.t()` | Base URL for API requests. |
| `prefix` | `String.t()` | URL prefix appended after base. |
| `suffix` | `String.t()` | URL suffix appended after path. |
| `headers` | `map()` | Custom headers for all requests. |
| `feature` | `map()` | Feature configuration. |
| `system` | `map()` | System overrides (e.g. custom fetch). |


### Constructors

#### `BluefinPayconex.test(testopts \\ nil, sdkopts \\ nil)`

Create a test client with mock features active. Both arguments may be `nil`.

```elixir
sdk = BluefinPayconex.test()
```


### Functions

#### `BluefinPayconex.account_updater(client, entopts \\ nil)`

Create a `BluefinPayconex.Entity.AccountUpdater` handle.

#### `BluefinPayconex.account_updater_schedule(client, entopts \\ nil)`

Create a `BluefinPayconex.Entity.AccountUpdaterSchedule` handle.

#### `BluefinPayconex.account_updater_schedule_with_result(client, entopts \\ nil)`

Create a `BluefinPayconex.Entity.AccountUpdaterScheduleWithResult` handle.

#### `BluefinPayconex.account_updater_subscription_with_result(client, entopts \\ nil)`

Create a `BluefinPayconex.Entity.AccountUpdaterSubscriptionWithResult` handle.

#### `BluefinPayconex.account_updater_update(client, entopts \\ nil)`

Create a `BluefinPayconex.Entity.AccountUpdaterUpdate` handle.

#### `BluefinPayconex.api_key(client, entopts \\ nil)`

Create a `BluefinPayconex.Entity.ApiKey` handle.

#### `BluefinPayconex.apple_pay_merchant_detail(client, entopts \\ nil)`

Create a `BluefinPayconex.Entity.ApplePayMerchantDetail` handle.

#### `BluefinPayconex.apple_pay_session(client, entopts \\ nil)`

Create a `BluefinPayconex.Entity.ApplePaySession` handle.

#### `BluefinPayconex.dynamic_descriptor(client, entopts \\ nil)`

Create a `BluefinPayconex.Entity.DynamicDescriptor` handle.

#### `BluefinPayconex.i_frame_create_instance(client, entopts \\ nil)`

Create a `BluefinPayconex.Entity.IFrameCreateInstance` handle.

#### `BluefinPayconex.i_frame_instance(client, entopts \\ nil)`

Create a `BluefinPayconex.Entity.IFrameInstance` handle.

#### `BluefinPayconex.iframe(client, entopts \\ nil)`

Create a `BluefinPayconex.Entity.Iframe` handle.

#### `BluefinPayconex.init(client, entopts \\ nil)`

Create a `BluefinPayconex.Entity.Init` handle.

#### `BluefinPayconex.list_api_key_scopes_entry(client, entopts \\ nil)`

Create a `BluefinPayconex.Entity.ListApiKeyScopesEntry` handle.

#### `BluefinPayconex.payment_iframe(client, entopts \\ nil)`

Create a `BluefinPayconex.Entity.PaymentIframe` handle.

#### `BluefinPayconex.three_d_secure_auth(client, entopts \\ nil)`

Create a `BluefinPayconex.Entity.ThreeDSecureAuth` handle.

#### `BluefinPayconex.three_d_secure_browser_init(client, entopts \\ nil)`

Create a `BluefinPayconex.Entity.ThreeDSecureBrowserInit` handle.

#### `BluefinPayconex.three_d_secure_status(client, entopts \\ nil)`

Create a `BluefinPayconex.Entity.ThreeDSecureStatus` handle.

#### `BluefinPayconex.transaction_detail(client, entopts \\ nil)`

Create a `BluefinPayconex.Entity.TransactionDetail` handle.

#### `BluefinPayconex.webhook(client, entopts \\ nil)`

Create a `BluefinPayconex.Entity.Webhook` handle.

#### `options_map(client) :: map()`

Return a deep copy of the current SDK options.

#### `get_utility(client) :: map()`

Return the SDK utility node.

#### `direct(client, fetchargs) :: map()`

Make a direct HTTP request to any API endpoint. Returns a result node with
`ok`, `status`, `headers`, and `data` (or `err` on failure). This escape
hatch never raises — branch on `Voxgig.Struct.getprop(result, "ok")`.

**fetchargs keys:**

| Key | Type | Description |
| --- | --- | --- |
| `path` | `String.t()` | URL path with optional `{param}` placeholders. |
| `method` | `String.t()` | HTTP method (default: `"GET"`). |
| `params` | `map()` | Path parameter values. |
| `query` | `map()` | Query string parameters. |
| `headers` | `map()` | Request headers (merged with defaults). |
| `body` | `any()` | Request body (maps are JSON-serialized). |

#### `prepare(client, fetchargs) :: map()`

Prepare a fetch definition without sending. Returns the `fetchdef` and raises
on error.


---

## BluefinPayconex.Entity.AccountUpdater

```elixir
account_updater = BluefinPayconex.account_updater(sdk)
```

### Operations

#### `remove(entity, reqmatch, ctrl \\ nil) :: entity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```elixir
account_updater = BluefinPayconex.Entity.AccountUpdater.remove(account_updater, BluefinPayconex.Helpers.deep(%{"account_id" => "account_id", "subscription_id" => "subscription_id"}))
```

### Common Functions

#### `data_get(entity) :: map()`

Get the entity data.

#### `data_set(entity, data)`

Set the entity data.

#### `match_get(entity) :: map()`

Get the entity match criteria.

#### `match_set(entity, match)`

Set the entity match criteria.

#### `make(entity) :: entity`

Create a new `BluefinPayconex.Entity.AccountUpdater` handle with the same options.

#### `get_name(entity) :: String.t()`

Return the entity name.


---

## BluefinPayconex.Entity.AccountUpdaterSchedule

```elixir
account_updater_schedule = BluefinPayconex.account_updater_schedule(sdk)
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `enabled` | `boolean()` | No | Whether the schedule is enabled or disabled |
| `periodDate` | `String.t()` | No | The date that should be used for calculating when a token should be sent to card_sync |
| `periodId` | `String.t()` | Yes | How often a specified action should happen. |
| `responseFormat` | `String.t()` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `tokens` | `list()` | Yes |  |

### Operations

#### `create(entity, reqdata, ctrl \\ nil) :: entity`

Create a new entity with the given data. Returns the created entity and raises on error.

```elixir
account_updater_schedule = BluefinPayconex.Entity.AccountUpdaterSchedule.create(account_updater_schedule, BluefinPayconex.Helpers.deep(%{
  "account_id" => "example_account_id",  # String.t()
  "periodId" => "example_periodId",  # String.t()
  "tokens" => [],  # list()
}))
```

### Common Functions

#### `data_get(entity) :: map()`

Get the entity data.

#### `data_set(entity, data)`

Set the entity data.

#### `match_get(entity) :: map()`

Get the entity match criteria.

#### `match_set(entity, match)`

Set the entity match criteria.

#### `make(entity) :: entity`

Create a new `BluefinPayconex.Entity.AccountUpdaterSchedule` handle with the same options.

#### `get_name(entity) :: String.t()`

Return the entity name.


---

## BluefinPayconex.Entity.AccountUpdaterScheduleWithResult

```elixir
account_updater_schedule_with_result = BluefinPayconex.account_updater_schedule_with_result(sdk)
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `cards` | `list()` | Yes |  |
| `createdAt` | `String.t()` | Yes | When this record was created |
| `enabled` | `boolean()` | No | Whether the schedule is enabled or disabled |
| `expiry` | `String.t()` | No | The card expiration of the record |
| `id` | `String.t()` | Yes | The ID of this record |
| `mostRecentUpdate` | `map()` | No |  |
| `periodDate` | `String.t()` | No | The date that should be used for calculating when a token should be sent to card_sync |
| `periodId` | `String.t()` | Yes | How often a specified action should happen. |
| `responseFormat` | `String.t()` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `token` | `String.t()` | Yes | The token that can be used to fetch the real PAN to be updated |
| `tokens` | `list()` | Yes |  |
| `type` | `String.t()` | Yes | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `updatedAt` | `String.t()` | Yes | When this record was updated |

### Operations

#### `create(entity, reqdata, ctrl \\ nil) :: entity`

Create a new entity with the given data. Returns the created entity and raises on error.

```elixir
account_updater_schedule_with_result = BluefinPayconex.Entity.AccountUpdaterScheduleWithResult.create(account_updater_schedule_with_result, BluefinPayconex.Helpers.deep(%{
  "account_id" => "example_account_id",  # String.t()
  "cards" => [],  # list()
  "createdAt" => "example_createdAt",  # String.t()
  "id" => "example_id",  # String.t()
  "periodId" => "example_periodId",  # String.t()
  "token" => "example_token",  # String.t()
  "tokens" => [],  # list()
  "type" => "example_type",  # String.t()
  "updatedAt" => "example_updatedAt",  # String.t()
}))
```

#### `list(entity, reqmatch \\ nil, ctrl \\ nil) :: list()`

List entities matching the given criteria. The match is optional — call `list(entity)` to list all records. Returns a list of entities, one per record, and raises on error.

```elixir
account_updater_schedule_with_results = BluefinPayconex.Entity.AccountUpdaterScheduleWithResult.list(account_updater_schedule_with_result, BluefinPayconex.Helpers.deep(%{"account_id" => "example", "schedule_id" => "example"}))
```

### Common Functions

#### `data_get(entity) :: map()`

Get the entity data.

#### `data_set(entity, data)`

Set the entity data.

#### `match_get(entity) :: map()`

Get the entity match criteria.

#### `match_set(entity, match)`

Set the entity match criteria.

#### `make(entity) :: entity`

Create a new `BluefinPayconex.Entity.AccountUpdaterScheduleWithResult` handle with the same options.

#### `get_name(entity) :: String.t()`

Return the entity name.


---

## BluefinPayconex.Entity.AccountUpdaterSubscriptionWithResult

```elixir
account_updater_subscription_with_result = BluefinPayconex.account_updater_subscription_with_result(sdk)
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `account_updater_pan_updates` | `list()` | No | Details about the subscription to create |
| `account_updater_shieldconex_updates` | `list()` | No | Details about the records to add to the existing subscription |
| `account_updater_token_updates` | `list()` | No | Details about the subscription to create |
| `createdAt` | `String.t()` | No | When this schedule was created |
| `enabled` | `boolean()` | No | Whether this schedule is enabled or not |
| `id` | `String.t()` | No | The ID of the schedule |
| `periodDate` | `String.t()` | No | The date that should be used to calculate when a schedule should run |
| `periodId` | `String.t()` | No | How often a specified action should happen. |
| `records` | `list()` | No |  |
| `responseFormat` | `String.t()` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `String.t()` | No | The ShieldConex template reference |
| `updatedAt` | `String.t()` | No | When this record was last updated |

### Operations

#### `create(entity, reqdata, ctrl \\ nil) :: entity`

Create a new entity with the given data. Returns the created entity and raises on error.

```elixir
account_updater_subscription_with_result = BluefinPayconex.Entity.AccountUpdaterSubscriptionWithResult.create(account_updater_subscription_with_result, BluefinPayconex.Helpers.deep(%{
  "account_id" => "example_account_id",  # String.t()
  "subscription_id" => "example_subscription_id",  # String.t()
}))
```

#### `load(entity, reqmatch, ctrl \\ nil) :: entity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get/1` reads, and raises on error.

```elixir
account_updater_subscription_with_result = BluefinPayconex.Entity.AccountUpdaterSubscriptionWithResult.load(account_updater_subscription_with_result, BluefinPayconex.Helpers.deep(%{"account_id" => "account_id", "subscription_id" => "subscription_id"}))
```

#### `update(entity, reqdata, ctrl \\ nil) :: entity`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and raises on error.

```elixir
account_updater_subscription_with_result = BluefinPayconex.Entity.AccountUpdaterSubscriptionWithResult.update(account_updater_subscription_with_result, BluefinPayconex.Helpers.deep(%{
  "account_id" => "account_id",
  "subscription_id" => "subscription_id",
  # Fields to update
}))
```

### Common Functions

#### `data_get(entity) :: map()`

Get the entity data.

#### `data_set(entity, data)`

Set the entity data.

#### `match_get(entity) :: map()`

Get the entity match criteria.

#### `match_set(entity, match)`

Set the entity match criteria.

#### `make(entity) :: entity`

Create a new `BluefinPayconex.Entity.AccountUpdaterSubscriptionWithResult` handle with the same options.

#### `get_name(entity) :: String.t()`

Return the entity name.


---

## BluefinPayconex.Entity.AccountUpdaterUpdate

```elixir
account_updater_update = BluefinPayconex.account_updater_update(sdk)
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `accountUpdaterScheduleRecordId` | `String.t()` | No | The Account Updater Schedule record associated with this update |
| `format` | `String.t()` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `id` | `String.t()` | No | The ID of this specific update |
| `newExpiry` | `String.t()` | No | The new expiry that was fetched from the Account Updater |
| `newToken` | `String.t()` | No | The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, or a raw PAN, depending on the requested format) |
| `oldExpiry` | `String.t()` | No | The old expiry from before the update happened |
| `oldToken` | `String.t()` | No | The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, depending on how the schedule was created) |
| `recurringSchedules` | `list()` | No | The list of PayConex recurring schedules associated with this update |
| `status` | `String.t()` | No | The status that was returned for a specific update request from the AccountUpdater Service. |
| `updateId` | `String.t()` | No | The ID linking updates together |
| `updatedAt` | `String.t()` | No | The time that the record was updated at |

### Operations

#### `load(entity, reqmatch, ctrl \\ nil) :: entity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get/1` reads, and raises on error.

```elixir
account_updater_update = BluefinPayconex.Entity.AccountUpdaterUpdate.load(account_updater_update, BluefinPayconex.Helpers.deep(%{"id" => "account_updater_update_id", "account_id" => "account_id"}))
```

### Common Functions

#### `data_get(entity) :: map()`

Get the entity data.

#### `data_set(entity, data)`

Set the entity data.

#### `match_get(entity) :: map()`

Get the entity match criteria.

#### `match_set(entity, match)`

Set the entity match criteria.

#### `make(entity) :: entity`

Create a new `BluefinPayconex.Entity.AccountUpdaterUpdate` handle with the same options.

#### `get_name(entity) :: String.t()`

Return the entity name.


---

## BluefinPayconex.Entity.ApiKey

```elixir
api_key = BluefinPayconex.api_key(sdk)
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `accounts` | `list()` | No |  |
| `enabled` | `boolean()` | No | Indicates if the key is enabled. |
| `expiresAt` | `String.t()` | No | Timestamp at which point this API Key will expire. |
| `expiresIn` | `String.t()` | No | How long this key should live for. |
| `id` | `String.t()` | No | The ID of this APIKey |
| `label` | `String.t()` | No | A word or short phrase that describes an API Key. |
| `methods` | `list()` | No |  |
| `scopes` | `list()` | No |  |
| `secret` | `String.t()` | No | Secret Key. |

### Operations

#### `create(entity, reqdata, ctrl \\ nil) :: entity`

Create a new entity with the given data. Returns the created entity and raises on error.

```elixir
api_key = BluefinPayconex.Entity.ApiKey.create(api_key, BluefinPayconex.Helpers.deep(%{
  "account_id" => "example_account_id",  # String.t()
}))
```

#### `list(entity, reqmatch \\ nil, ctrl \\ nil) :: list()`

List entities matching the given criteria. The match is optional — call `list(entity)` to list all records. Returns a list of entities, one per record, and raises on error.

```elixir
api_keys = BluefinPayconex.Entity.ApiKey.list(api_key, BluefinPayconex.Helpers.deep(%{"account_id" => "example"}))
```

#### `load(entity, reqmatch, ctrl \\ nil) :: entity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get/1` reads, and raises on error.

```elixir
api_key = BluefinPayconex.Entity.ApiKey.load(api_key, BluefinPayconex.Helpers.deep(%{"id" => "api_key_id", "account_id" => "account_id"}))
```

#### `remove(entity, reqmatch, ctrl \\ nil) :: entity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```elixir
api_key = BluefinPayconex.Entity.ApiKey.remove(api_key, BluefinPayconex.Helpers.deep(%{"id" => "api_key_id", "account_id" => "account_id"}))
```

#### `update(entity, reqdata, ctrl \\ nil) :: entity`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and raises on error.

```elixir
api_key = BluefinPayconex.Entity.ApiKey.update(api_key, BluefinPayconex.Helpers.deep(%{
  "id" => "api_key_id",
  "account_id" => "account_id",
  # Fields to update
}))
```

### Common Functions

#### `data_get(entity) :: map()`

Get the entity data.

#### `data_set(entity, data)`

Set the entity data.

#### `match_get(entity) :: map()`

Get the entity match criteria.

#### `match_set(entity, match)`

Set the entity match criteria.

#### `make(entity) :: entity`

Create a new `BluefinPayconex.Entity.ApiKey` handle with the same options.

#### `get_name(entity) :: String.t()`

Return the entity name.


---

## BluefinPayconex.Entity.ApplePayMerchantDetail

```elixir
apple_pay_merchant_detail = BluefinPayconex.apple_pay_merchant_detail(sdk)
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `domains` | `list()` | Yes | The list of domains registered with ApplePay |
| `merchantUrl` | `String.t()` | Yes | The Merchant URL |
| `partnerMerchantName` | `String.t()` | No | The display name of the merchant |
| `payconexAccountId` | `String.t()` | Yes | The Account ID of the account that made the request |

### Operations

#### `create(entity, reqdata, ctrl \\ nil) :: entity`

Create a new entity with the given data. Returns the created entity and raises on error.

```elixir
apple_pay_merchant_detail = BluefinPayconex.Entity.ApplePayMerchantDetail.create(apple_pay_merchant_detail, BluefinPayconex.Helpers.deep(%{
  "account_id" => 1,  # integer()
  "domains" => [],  # list()
  "merchantUrl" => "example_merchantUrl",  # String.t()
  "payconexAccountId" => "example_payconexAccountId",  # String.t()
}))
```

#### `list(entity, reqmatch \\ nil, ctrl \\ nil) :: list()`

List entities matching the given criteria. The match is optional — call `list(entity)` to list all records. Returns a list of entities, one per record, and raises on error.

```elixir
apple_pay_merchant_details = BluefinPayconex.Entity.ApplePayMerchantDetail.list(apple_pay_merchant_detail, BluefinPayconex.Helpers.deep(%{"account_id" => 1}))
```

### Common Functions

#### `data_get(entity) :: map()`

Get the entity data.

#### `data_set(entity, data)`

Set the entity data.

#### `match_get(entity) :: map()`

Get the entity match criteria.

#### `match_set(entity, match)`

Set the entity match criteria.

#### `make(entity) :: entity`

Create a new `BluefinPayconex.Entity.ApplePayMerchantDetail` handle with the same options.

#### `get_name(entity) :: String.t()`

Return the entity name.


---

## BluefinPayconex.Entity.ApplePaySession

```elixir
apple_pay_session = BluefinPayconex.apple_pay_session(sdk)
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `displayName` | `String.t()` | No | The name that will be printed on the button |
| `display_name` | `String.t()` | No | The name to be displayed on the payment sheet |
| `domainName` | `String.t()` | No | The domain that requested the payment session |
| `epochTimestamp` | `integer()` | No | The timestamp for when the session was requested |
| `expiresAt` | `integer()` | No | When the session expires |
| `merchantIdentifier` | `String.t()` | No | The Base64 representation of the merhchant identifier |
| `merchantSessionIdentifier` | `String.t()` | No | The identifier for the current session |
| `nonce` | `integer()` | No | A unique nonce |
| `operationalAnalyticsIdentifier` | `String.t()` | No | Identifier for Apple Analytics |
| `referrer` | `String.t()` | Yes | The domain that the button will be loaded on |
| `retries` | `integer()` | No | The number of retries |
| `signature` | `String.t()` | No | The signature returned by Apple |

### Operations

#### `create(entity, reqdata, ctrl \\ nil) :: entity`

Create a new entity with the given data. Returns the created entity and raises on error.

```elixir
apple_pay_session = BluefinPayconex.Entity.ApplePaySession.create(apple_pay_session, BluefinPayconex.Helpers.deep(%{
  "account_id" => 1,  # integer()
  "referrer" => "example_referrer",  # String.t()
}))
```

### Common Functions

#### `data_get(entity) :: map()`

Get the entity data.

#### `data_set(entity, data)`

Set the entity data.

#### `match_get(entity) :: map()`

Get the entity match criteria.

#### `match_set(entity, match)`

Set the entity match criteria.

#### `make(entity) :: entity`

Create a new `BluefinPayconex.Entity.ApplePaySession` handle with the same options.

#### `get_name(entity) :: String.t()`

Return the entity name.


---

## BluefinPayconex.Entity.DynamicDescriptor

```elixir
dynamic_descriptor = BluefinPayconex.dynamic_descriptor(sdk)
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `city` | `String.t()` | No | City for the dynamic descriptor |
| `descriptor` | `String.t()` | No | Descriptor content |
| `id` | `String.t()` | No | The Alphanumeric ID of the dynamic descriptor |
| `name` | `String.t()` | No | Name of the dynamic descriptor |
| `state` | `String.t()` | No |  |

### Operations

#### `create(entity, reqdata, ctrl \\ nil) :: entity`

Create a new entity with the given data. Returns the created entity and raises on error.

```elixir
dynamic_descriptor = BluefinPayconex.Entity.DynamicDescriptor.create(dynamic_descriptor, BluefinPayconex.Helpers.deep(%{
  "account_id" => "example_account_id",  # String.t()
}))
```

#### `list(entity, reqmatch \\ nil, ctrl \\ nil) :: list()`

List entities matching the given criteria. The match is optional — call `list(entity)` to list all records. Returns a list of entities, one per record, and raises on error.

```elixir
dynamic_descriptors = BluefinPayconex.Entity.DynamicDescriptor.list(dynamic_descriptor, BluefinPayconex.Helpers.deep(%{"account_id" => "example"}))
```

#### `load(entity, reqmatch, ctrl \\ nil) :: entity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get/1` reads, and raises on error.

```elixir
dynamic_descriptor = BluefinPayconex.Entity.DynamicDescriptor.load(dynamic_descriptor, BluefinPayconex.Helpers.deep(%{"id" => "dynamic_descriptor_id", "account_id" => "account_id"}))
```

#### `remove(entity, reqmatch, ctrl \\ nil) :: entity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```elixir
dynamic_descriptor = BluefinPayconex.Entity.DynamicDescriptor.remove(dynamic_descriptor, BluefinPayconex.Helpers.deep(%{"id" => "dynamic_descriptor_id", "account_id" => "account_id"}))
```

#### `update(entity, reqdata, ctrl \\ nil) :: entity`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and raises on error.

```elixir
dynamic_descriptor = BluefinPayconex.Entity.DynamicDescriptor.update(dynamic_descriptor, BluefinPayconex.Helpers.deep(%{
  "id" => "dynamic_descriptor_id",
  "account_id" => "account_id",
  # Fields to update
}))
```

### Common Functions

#### `data_get(entity) :: map()`

Get the entity data.

#### `data_set(entity, data)`

Set the entity data.

#### `match_get(entity) :: map()`

Get the entity match criteria.

#### `match_set(entity, match)`

Set the entity match criteria.

#### `make(entity) :: entity`

Create a new `BluefinPayconex.Entity.DynamicDescriptor` handle with the same options.

#### `get_name(entity) :: String.t()`

Return the entity name.


---

## BluefinPayconex.Entity.IFrameCreateInstance

```elixir
i_frame_create_instance = BluefinPayconex.i_frame_create_instance(sdk)
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `amount` | `String.t()` | No | The amount that the payment iFrame is for |
| `currency` | `String.t()` | No |  |
| `customer` | `map()` | No |  |
| `initializeTransaction` | `boolean()` | No | Make a tranaction init in the background |
| `label` | `String.t()` | Yes | A word or short phrase that describes the iframe instance. |
| `language` | `String.t()` | No |  |
| `reference` | `String.t()` | No | Merchant reference. |
| `timeout` | `float()` | No | timeout in seconds |
| `tokens` | `list()` | No |  |

### Operations

#### `create(entity, reqdata, ctrl \\ nil) :: entity`

Create a new entity with the given data. Returns the created entity and raises on error.

```elixir
i_frame_create_instance = BluefinPayconex.Entity.IFrameCreateInstance.create(i_frame_create_instance, BluefinPayconex.Helpers.deep(%{
  "account_id" => "example_account_id",  # String.t()
  "payment_iframe_id" => "example_payment_iframe_id",  # String.t()
  "label" => "example_label",  # String.t()
}))
```

### Common Functions

#### `data_get(entity) :: map()`

Get the entity data.

#### `data_set(entity, data)`

Set the entity data.

#### `match_get(entity) :: map()`

Get the entity match criteria.

#### `match_set(entity, match)`

Set the entity match criteria.

#### `make(entity) :: entity`

Create a new `BluefinPayconex.Entity.IFrameCreateInstance` handle with the same options.

#### `get_name(entity) :: String.t()`

Return the entity name.


---

## BluefinPayconex.Entity.IFrameInstance

```elixir
i_frame_instance = BluefinPayconex.i_frame_instance(sdk)
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `String.t()` | No |  |

### Operations

#### `load(entity, reqmatch, ctrl \\ nil) :: entity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get/1` reads, and raises on error.

```elixir
i_frame_instance = BluefinPayconex.Entity.IFrameInstance.load(i_frame_instance, BluefinPayconex.Helpers.deep(%{"id" => "i_frame_instance_id", "account_id" => "account_id", "payment_iframe_id" => "payment_iframe_id"}))
```

### Common Functions

#### `data_get(entity) :: map()`

Get the entity data.

#### `data_set(entity, data)`

Set the entity data.

#### `match_get(entity) :: map()`

Get the entity match criteria.

#### `match_set(entity, match)`

Set the entity match criteria.

#### `make(entity) :: entity`

Create a new `BluefinPayconex.Entity.IFrameInstance` handle with the same options.

#### `get_name(entity) :: String.t()`

Return the entity name.


---

## BluefinPayconex.Entity.Iframe

```elixir
iframe = BluefinPayconex.iframe(sdk)
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `achSettings` | `map()` | No |  |
| `allowedParentDomains` | `list()` | Yes | Only load the iframe if the parent page's domain matches one of the values. |
| `allowedPaymentMethods` | `list()` | Yes |  |
| `cardSettings` | `map()` | No |  |
| `clickToPaySettings` | `map()` | No | Settings for Click to Pay |
| `currency` | `String.t()` | No |  |
| `id` | `String.t()` | No |  |
| `label` | `String.t()` | Yes | A word or short phrase that describes the iframe instance. |
| `language` | `String.t()` | No | The language to render the payment form in |
| `timeout` | `float()` | No | timeout in seconds |

### Operations

#### `create(entity, reqdata, ctrl \\ nil) :: entity`

Create a new entity with the given data. Returns the created entity and raises on error.

```elixir
iframe = BluefinPayconex.Entity.Iframe.create(iframe, BluefinPayconex.Helpers.deep(%{
  "account_id" => "example_account_id",  # String.t()
  "allowedParentDomains" => [],  # list()
  "allowedPaymentMethods" => [],  # list()
  "label" => "example_label",  # String.t()
}))
```

#### `list(entity, reqmatch \\ nil, ctrl \\ nil) :: list()`

List entities matching the given criteria. The match is optional — call `list(entity)` to list all records. Returns a list of entities, one per record, and raises on error.

```elixir
iframes = BluefinPayconex.Entity.Iframe.list(iframe, BluefinPayconex.Helpers.deep(%{"account_id" => "example"}))
```

#### `load(entity, reqmatch, ctrl \\ nil) :: entity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get/1` reads, and raises on error.

```elixir
iframe = BluefinPayconex.Entity.Iframe.load(iframe, BluefinPayconex.Helpers.deep(%{"account_id" => "account_id", "iframe_id" => "iframe_id"}))
```

#### `update(entity, reqdata, ctrl \\ nil) :: entity`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and raises on error.

```elixir
iframe = BluefinPayconex.Entity.Iframe.update(iframe, BluefinPayconex.Helpers.deep(%{
  "account_id" => "account_id",
  "iframe_id" => "iframe_id",
  # Fields to update
}))
```

### Common Functions

#### `data_get(entity) :: map()`

Get the entity data.

#### `data_set(entity, data)`

Set the entity data.

#### `match_get(entity) :: map()`

Get the entity match criteria.

#### `match_set(entity, match)`

Set the entity match criteria.

#### `make(entity) :: entity`

Create a new `BluefinPayconex.Entity.Iframe` handle with the same options.

#### `get_name(entity) :: String.t()`

Return the entity name.


---

## BluefinPayconex.Entity.Init

```elixir
init = BluefinPayconex.init(sdk)
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `customer` | `map()` | No |  |
| `description` | `String.t()` | No |  |
| `items` | `list()` | No |  |
| `level2` | `map()` | No |  |
| `level3` | `map()` | No |  |
| `shippingAddress` | `map()` | Yes |  |
| `trace` | `map()` | No |  |

### Operations

#### `create(entity, reqdata, ctrl \\ nil) :: entity`

Create a new entity with the given data. Returns the created entity and raises on error.

```elixir
init = BluefinPayconex.Entity.Init.create(init, BluefinPayconex.Helpers.deep(%{
  "account_id" => "example_account_id",  # String.t()
  "shippingAddress" => %{},  # map()
}))
```

### Common Functions

#### `data_get(entity) :: map()`

Get the entity data.

#### `data_set(entity, data)`

Set the entity data.

#### `match_get(entity) :: map()`

Get the entity match criteria.

#### `match_set(entity, match)`

Set the entity match criteria.

#### `make(entity) :: entity`

Create a new `BluefinPayconex.Entity.Init` handle with the same options.

#### `get_name(entity) :: String.t()`

Return the entity name.


---

## BluefinPayconex.Entity.ListApiKeyScopesEntry

```elixir
list_api_key_scopes_entry = BluefinPayconex.list_api_key_scopes_entry(sdk)
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `category` | `String.t()` | No | Scoped category |
| `description` | `String.t()` | No | A short description for the scope |
| `enabled` | `boolean()` | No | Indicates if the scope is enabled. |
| `level` | `integer()` | No | The scopes level. |
| `scope` | `String.t()` | No | | **Scope** | **Description** | |---------------------------------------|------------------------------------| | `pcx:account_updater:results:read` |View Account Updater results | | `pcx:account_updater:schedules:create` |Create an Account… |

### Operations

#### `list(entity, reqmatch \\ nil, ctrl \\ nil) :: list()`

List entities matching the given criteria. The match is optional — call `list(entity)` to list all records. Returns a list of entities, one per record, and raises on error.

```elixir
list_api_key_scopes_entrys = BluefinPayconex.Entity.ListApiKeyScopesEntry.list(list_api_key_scopes_entry)
```

### Common Functions

#### `data_get(entity) :: map()`

Get the entity data.

#### `data_set(entity, data)`

Set the entity data.

#### `match_get(entity) :: map()`

Get the entity match criteria.

#### `match_set(entity, match)`

Set the entity match criteria.

#### `make(entity) :: entity`

Create a new `BluefinPayconex.Entity.ListApiKeyScopesEntry` handle with the same options.

#### `get_name(entity) :: String.t()`

Return the entity name.


---

## BluefinPayconex.Entity.PaymentIframe

```elixir
payment_iframe = BluefinPayconex.payment_iframe(sdk)
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `String.t()` | No |  |

### Operations

#### `remove(entity, reqmatch, ctrl \\ nil) :: entity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```elixir
payment_iframe = BluefinPayconex.Entity.PaymentIframe.remove(payment_iframe, BluefinPayconex.Helpers.deep(%{"id" => "payment_iframe_id", "account_id" => "account_id"}))
```

### Common Functions

#### `data_get(entity) :: map()`

Get the entity data.

#### `data_set(entity, data)`

Set the entity data.

#### `match_get(entity) :: map()`

Get the entity match criteria.

#### `match_set(entity, match)`

Set the entity match criteria.

#### `make(entity) :: entity`

Create a new `BluefinPayconex.Entity.PaymentIframe` handle with the same options.

#### `get_name(entity) :: String.t()`

Return the entity name.


---

## BluefinPayconex.Entity.ThreeDSecureAuth

```elixir
three_d_secure_auth = BluefinPayconex.three_d_secure_auth(sdk)
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `browser` | `map()` | Yes |  |
| `card` | `map()` | Yes |  |
| `challenge` | `map()` | No |  |
| `customer` | `map()` | No |  |
| `purchase` | `map()` | Yes |  |
| `serverTransactionID` | `String.t()` | No | server transaction id |
| `shipping` | `map()` | Yes |  |
| `status` | `String.t()` | No | 3DS Internal status |
| `threeDSecureChallengeIndicator` | `String.t()` | No |  |
| `threeDSecureId` | `String.t()` | No | 3DSecure transaction id |
| `trace` | `map()` | No |  |

### Operations

#### `create(entity, reqdata, ctrl \\ nil) :: entity`

Create a new entity with the given data. Returns the created entity and raises on error.

```elixir
three_d_secure_auth = BluefinPayconex.Entity.ThreeDSecureAuth.create(three_d_secure_auth, BluefinPayconex.Helpers.deep(%{
  "account_id" => "example_account_id",  # String.t()
  "resource_id" => "example_resource_id",  # String.t()
  "browser" => %{},  # map()
  "card" => %{},  # map()
  "purchase" => %{},  # map()
  "shipping" => %{},  # map()
}))
```

### Common Functions

#### `data_get(entity) :: map()`

Get the entity data.

#### `data_set(entity, data)`

Set the entity data.

#### `match_get(entity) :: map()`

Get the entity match criteria.

#### `match_set(entity, match)`

Set the entity match criteria.

#### `make(entity) :: entity`

Create a new `BluefinPayconex.Entity.ThreeDSecureAuth` handle with the same options.

#### `get_name(entity) :: String.t()`

Return the entity name.


---

## BluefinPayconex.Entity.ThreeDSecureBrowserInit

```elixir
three_d_secure_browser_init = BluefinPayconex.three_d_secure_browser_init(sdk)
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `acsResultUrl` | `String.t()` | No | acs result checker url |
| `acsUrl` | `String.t()` | No | acs url |
| `cvv` | `String.t()` | No |  |
| `expiry` | `String.t()` | Yes | The expiration date of the card |
| `pan` | `String.t()` | Yes |  |
| `paymentDetailsReference` | `String.t()` | No | This is a reference to your payment details, separate to your Bluefin Payment token reference |
| `serverTransactionID` | `String.t()` | No | server transaction id |
| `status` | `String.t()` | No | 3DS Internal status |
| `threeDSecureData` | `String.t()` | No | Acs method base 64 encoded url and token |
| `threeDSecureId` | `String.t()` | No | 3DSecure transaction id |

### Operations

#### `create(entity, reqdata, ctrl \\ nil) :: entity`

Create a new entity with the given data. Returns the created entity and raises on error.

```elixir
three_d_secure_browser_init = BluefinPayconex.Entity.ThreeDSecureBrowserInit.create(three_d_secure_browser_init, BluefinPayconex.Helpers.deep(%{
  "account_id" => "example_account_id",  # String.t()
  "expiry" => "example_expiry",  # String.t()
  "pan" => "example_pan",  # String.t()
}))
```

### Common Functions

#### `data_get(entity) :: map()`

Get the entity data.

#### `data_set(entity, data)`

Set the entity data.

#### `match_get(entity) :: map()`

Get the entity match criteria.

#### `match_set(entity, match)`

Set the entity match criteria.

#### `make(entity) :: entity`

Create a new `BluefinPayconex.Entity.ThreeDSecureBrowserInit` handle with the same options.

#### `get_name(entity) :: String.t()`

Return the entity name.


---

## BluefinPayconex.Entity.ThreeDSecureStatus

```elixir
three_d_secure_status = BluefinPayconex.three_d_secure_status(sdk)
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `error` | `map()` | No |  |
| `info` | `map()` | No |  |
| `serverTransactionID` | `String.t()` | No | server transaction id |
| `status` | `String.t()` | No | 3DS Internal status |
| `threeDSecure` | `map()` | No |  |
| `threeDSecureId` | `String.t()` | No | 3DSecure transaction id |

### Operations

#### `load(entity, reqmatch, ctrl \\ nil) :: entity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get/1` reads, and raises on error.

```elixir
three_d_secure_status = BluefinPayconex.Entity.ThreeDSecureStatus.load(three_d_secure_status, BluefinPayconex.Helpers.deep(%{"account_id" => "account_id", "resource_id" => "resource_id"}))
```

### Common Functions

#### `data_get(entity) :: map()`

Get the entity data.

#### `data_set(entity, data)`

Set the entity data.

#### `match_get(entity) :: map()`

Get the entity match criteria.

#### `match_set(entity, match)`

Set the entity match criteria.

#### `make(entity) :: entity`

Create a new `BluefinPayconex.Entity.ThreeDSecureStatus` handle with the same options.

#### `get_name(entity) :: String.t()`

Return the entity name.


---

## BluefinPayconex.Entity.TransactionDetail

```elixir
transaction_detail = BluefinPayconex.transaction_detail(sdk)
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `amounts` | `map()` | Yes |  |
| `auth` | `map()` | Yes |  |
| `card` | `map()` | No | Details about the card used for the transaction |
| `customer` | `map()` | No |  |
| `description` | `String.t()` | No |  |
| `id` | `String.t()` | No | Transaction id. |
| `items` | `list()` | No |  |
| `level2` | `map()` | No |  |
| `level3` | `map()` | No |  |
| `overrides` | `map()` | No |  |
| `shippingAddress` | `map()` | Yes |  |
| `status` | `String.t()` | Yes | The status of the transaction | Status | Description | | ------------- | --------------------------------------------- | | `APPROVED` | The transaction was approved | | `DECLINED` | The transaction was declined | | `FAILED` | ??? |
| `timestamp` | `String.t()` | No |  |
| `trace` | `map()` | No |  |

### Operations

#### `load(entity, reqmatch, ctrl \\ nil) :: entity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get/1` reads, and raises on error.

```elixir
transaction_detail = BluefinPayconex.Entity.TransactionDetail.load(transaction_detail, BluefinPayconex.Helpers.deep(%{"account_id" => "account_id", "transaction_id" => "transaction_id"}))
```

#### `update(entity, reqdata, ctrl \\ nil) :: entity`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and raises on error.

```elixir
transaction_detail = BluefinPayconex.Entity.TransactionDetail.update(transaction_detail, BluefinPayconex.Helpers.deep(%{
  "account_id" => "account_id",
  "transaction_id" => "transaction_id",
  # Fields to update
}))
```

### Common Functions

#### `data_get(entity) :: map()`

Get the entity data.

#### `data_set(entity, data)`

Set the entity data.

#### `match_get(entity) :: map()`

Get the entity match criteria.

#### `match_set(entity, match)`

Set the entity match criteria.

#### `make(entity) :: entity`

Create a new `BluefinPayconex.Entity.TransactionDetail` handle with the same options.

#### `get_name(entity) :: String.t()`

Return the entity name.


---

## BluefinPayconex.Entity.Webhook

```elixir
webhook = BluefinPayconex.webhook(sdk)
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `event` | `String.t()` | Yes |  |
| `id` | `String.t()` | No |  |
| `url` | `String.t()` | Yes | Where we should sent a notification about updates |

### Operations

#### `create(entity, reqdata, ctrl \\ nil) :: entity`

Create a new entity with the given data. Returns the created entity and raises on error.

```elixir
webhook = BluefinPayconex.Entity.Webhook.create(webhook, BluefinPayconex.Helpers.deep(%{
  "account_id" => "example_account_id",  # String.t()
  "event" => "example_event",  # String.t()
  "url" => "example_url",  # String.t()
}))
```

#### `list(entity, reqmatch \\ nil, ctrl \\ nil) :: list()`

List entities matching the given criteria. The match is optional — call `list(entity)` to list all records. Returns a list of entities, one per record, and raises on error.

```elixir
webhooks = BluefinPayconex.Entity.Webhook.list(webhook, BluefinPayconex.Helpers.deep(%{"account_id" => "example"}))
```

#### `load(entity, reqmatch, ctrl \\ nil) :: entity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get/1` reads, and raises on error.

```elixir
webhook = BluefinPayconex.Entity.Webhook.load(webhook, BluefinPayconex.Helpers.deep(%{"id" => "webhook_id", "account_id" => "account_id"}))
```

#### `remove(entity, reqmatch, ctrl \\ nil) :: entity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```elixir
webhook = BluefinPayconex.Entity.Webhook.remove(webhook, BluefinPayconex.Helpers.deep(%{"id" => "webhook_id", "account_id" => "account_id"}))
```

#### `update(entity, reqdata, ctrl \\ nil) :: entity`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and raises on error.

```elixir
webhook = BluefinPayconex.Entity.Webhook.update(webhook, BluefinPayconex.Helpers.deep(%{
  "id" => "webhook_id",
  "account_id" => "account_id",
  # Fields to update
}))
```

### Common Functions

#### `data_get(entity) :: map()`

Get the entity data.

#### `data_set(entity, data)`

Set the entity data.

#### `match_get(entity) :: map()`

Get the entity match criteria.

#### `match_set(entity, match)`

Set the entity match criteria.

#### `make(entity) :: entity`

Create a new `BluefinPayconex.Entity.Webhook` handle with the same options.

#### `get_name(entity) :: String.t()`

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

```elixir
sdk = BluefinPayconex.new(BluefinPayconex.Helpers.deep(%{
  "feature" => %{
    "audit" => %{"active" => true},
    "clienttrack" => %{"active" => true},
    "debug" => %{"active" => true},
    "idempotency" => %{"active" => true},
    "log" => %{"active" => true},
    "metrics" => %{"active" => true},
    "paging" => %{"active" => true},
    "ratelimit" => %{"active" => true},
    "retry" => %{"active" => true},
    "telemetry" => %{"active" => true},
    "test" => %{"active" => true},
    "timeout" => %{"active" => true},
  }
}))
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

