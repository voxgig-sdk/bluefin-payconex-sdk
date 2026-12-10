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
| `secret` | `String.t()` | API secret for authentication. |
| `base` | `String.t()` | Base URL of the API server. |
| `prefix` | `String.t()` | URL path prefix prepended to all requests. |
| `suffix` | `String.t()` | URL path suffix appended to all requests. |
| `headers` | `map()` | Headers sent with every request. |
| `params` | `map()` | Defaults for the path and query parameters an operation declares, keyed by the model's name or the API's: used where the call and the entity give none, and for the placeholders of a direct request's path. A parameter no operation declares is never sent. |
| `feature` | `map()` | Feature activation flags. |
| `extend` | `list()` | Additional feature instances to load. |
| `system` | `map()` | System overrides, such as a custom fetch function. |
| `tls` | `map()` | Trust for the transport's TLS: `fingerprint`, the server certificate's SHA-256, bare or colon-paired, or `ca`, a PEM trusted as the authority. Verification stays on. |


### Servers

The API declares these servers. Pass a name from the table as the `server`
option to send each request to that server's URL. A `base` option wins over
it, and with neither the client uses the first server.

| Name | URL |
| --- | --- |
| `prod` | `https://api.payconex.net/` |
| `cert` | `https://api-cert.payconex.net` |


### Constructors

#### `BluefinPayconex.test(testopts \\ nil, sdkopts \\ nil)`

Create a test client with mock features active. Both arguments may be `nil`.

```elixir
sdk = BluefinPayconex.test()
```


### Functions

#### `BluefinPayconex.account(client, entopts \\ nil)`

Create a `BluefinPayconex.Entity.Account` handle.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `BluefinPayconex.account_updater_schedule_with_result(client, entopts \\ nil)`

Create a `BluefinPayconex.Entity.AccountUpdaterScheduleWithResult` handle.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `BluefinPayconex.account_updater_subscription_with_result(client, entopts \\ nil)`

Create a `BluefinPayconex.Entity.AccountUpdaterSubscriptionWithResult` handle.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `BluefinPayconex.account_updater_update(client, entopts \\ nil)`

Create a `BluefinPayconex.Entity.AccountUpdaterUpdate` handle.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `BluefinPayconex.api_key(client, entopts \\ nil)`

Create a `BluefinPayconex.Entity.ApiKey` handle.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `BluefinPayconex.api_key_scope(client, entopts \\ nil)`

Create a `BluefinPayconex.Entity.ApiKeyScope` handle.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `BluefinPayconex.apple_pay_merchant_detail(client, entopts \\ nil)`

Create a `BluefinPayconex.Entity.ApplePayMerchantDetail` handle.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `BluefinPayconex.apple_pay_session(client, entopts \\ nil)`

Create a `BluefinPayconex.Entity.ApplePaySession` handle.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `BluefinPayconex.dynamic_descriptor(client, entopts \\ nil)`

Create a `BluefinPayconex.Entity.DynamicDescriptor` handle.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `BluefinPayconex.iframe(client, entopts \\ nil)`

Create a `BluefinPayconex.Entity.Iframe` handle.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `BluefinPayconex.iframe_instance(client, entopts \\ nil)`

Create a `BluefinPayconex.Entity.IframeInstance` handle.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `BluefinPayconex.n3_d(client, entopts \\ nil)`

Create a `BluefinPayconex.Entity.N3D` handle.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `BluefinPayconex.record(client, entopts \\ nil)`

Create a `BluefinPayconex.Entity.Record` handle.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `BluefinPayconex.subscription(client, entopts \\ nil)`

Create a `BluefinPayconex.Entity.Subscription` handle.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `BluefinPayconex.three_d_secure_browser_authenticate(client, entopts \\ nil)`

Create a `BluefinPayconex.Entity.ThreeDSecureBrowserAuthenticate` handle.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `BluefinPayconex.three_d_secure_browser_init(client, entopts \\ nil)`

Create a `BluefinPayconex.Entity.ThreeDSecureBrowserInit` handle.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `BluefinPayconex.transaction_detail(client, entopts \\ nil)`

Create a `BluefinPayconex.Entity.TransactionDetail` handle.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `BluefinPayconex.transaction_meta(client, entopts \\ nil)`

Create a `BluefinPayconex.Entity.TransactionMeta` handle.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `BluefinPayconex.webhook(client, entopts \\ nil)`

Create a `BluefinPayconex.Entity.Webhook` handle.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `options_map(client) :: map()`

Return a deep copy of the current SDK options.

#### `get_utility(client) :: map()`

Return the SDK utility node.

#### `direct(client, fetchargs) :: map()`

Make a direct HTTP request to any API endpoint. Returns a result node with
`ok`, `status`, `headers`, `data`, and `text` (or `err` on failure). This escape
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

## BluefinPayconex.Entity.Account

```elixir
account = BluefinPayconex.account(sdk)
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `String.t()` | No |  |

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

Create a new `BluefinPayconex.Entity.Account` handle with the same options.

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
| `createdAt` | `String.t()` | Yes | When this record was created |
| `enabled` | `boolean()` | Yes | Whether this record is enabled or not |
| `expiry` | `String.t()` | No | The card expiration of the record |
| `id` | `String.t()` | Yes | The ID of this record |
| `mostRecentUpdate` | `map()` | No |  |
| `token` | `String.t()` | Yes | The token that can be used to fetch the real PAN to be updated |
| `type` | `String.t()` | Yes | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `updatedAt` | `String.t()` | Yes | When this record was updated |

### Operations

#### `list(entity, reqmatch \\ nil, ctrl \\ nil) :: list()`

List entities matching the given criteria. The match must include `account_id`, `schedule_id`. Returns a list of entities, one per record, and raises on error.

```elixir
account_updater_schedule_with_result_list = BluefinPayconex.Entity.AccountUpdaterScheduleWithResult.list(account_updater_schedule_with_result, BluefinPayconex.Helpers.deep(%{"account_id" => "example", "schedule_id" => "example"}))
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

#### `list(entity, reqmatch \\ nil, ctrl \\ nil) :: list()`

List entities matching the given criteria. The match must include `account_id`, `update_id`. Returns a list of entities, one per record, and raises on error.

```elixir
account_updater_update_list = BluefinPayconex.Entity.AccountUpdaterUpdate.list(account_updater_update, BluefinPayconex.Helpers.deep(%{"account_id" => "example", "update_id" => "example"}))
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

#### `list(entity, reqmatch \\ nil, ctrl \\ nil) :: list()`

List entities matching the given criteria. The match must include `account_id`. Returns a list of entities, one per record, and raises on error.

```elixir
api_key_list = BluefinPayconex.Entity.ApiKey.list(api_key, BluefinPayconex.Helpers.deep(%{"account_id" => "example"}))
```

#### `load(entity, reqmatch, ctrl \\ nil) :: entity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get/1` reads, and raises on error.

```elixir
api_key = BluefinPayconex.Entity.ApiKey.load(api_key, BluefinPayconex.Helpers.deep(%{"id" => "api_key_id", "account_id" => "account_id"}))
```

#### `create(entity, reqdata, ctrl \\ nil) :: entity`

Create a new entity with the given data. Returns the created entity and raises on error.

```elixir
api_key = BluefinPayconex.Entity.ApiKey.create(api_key, BluefinPayconex.Helpers.deep(%{
  "account_id" => "example_account_id",  # String.t()
  "label" => "example_label",  # String.t()
  "scopes" => [],  # list()
}))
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

#### `remove(entity, reqmatch, ctrl \\ nil) :: entity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```elixir
api_key = BluefinPayconex.Entity.ApiKey.remove(api_key, BluefinPayconex.Helpers.deep(%{"id" => "api_key_id", "account_id" => "account_id"}))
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

## BluefinPayconex.Entity.ApiKeyScope

```elixir
api_key_scope = BluefinPayconex.api_key_scope(sdk)
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `category` | `String.t()` | No | Scoped category |
| `description` | `String.t()` | No | A short description for the scope |
| `enabled` | `boolean()` | No | Indicates if the scope is enabled. |
| `level` | `integer()` | No | The scopes level. |
| `scope` | `String.t()` | No | \| **Scope** \| **Description** \| \|---------------------------------------\|------------------------------------\| \| `pcx:account_updater:results:read` \|View Account Updater results \| \| `pcx:account_updater:schedules:create` \|Create an… |

### Operations

#### `list(entity, reqmatch \\ nil, ctrl \\ nil) :: list()`

List entities matching the given criteria. The match is optional — call `list(entity)` to list all records. Returns a list of entities, one per record, and raises on error.

```elixir
api_key_scope_list = BluefinPayconex.Entity.ApiKeyScope.list(api_key_scope)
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

Create a new `BluefinPayconex.Entity.ApiKeyScope` handle with the same options.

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

#### `load(entity, reqmatch, ctrl \\ nil) :: entity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get/1` reads, and raises on error.

```elixir
apple_pay_merchant_detail = BluefinPayconex.Entity.ApplePayMerchantDetail.load(apple_pay_merchant_detail, BluefinPayconex.Helpers.deep(%{"account_id" => 1}))
```

#### `create(entity, reqdata, ctrl \\ nil) :: entity`

Create a new entity with the given data. Returns the created entity and raises on error.

```elixir
apple_pay_merchant_detail = BluefinPayconex.Entity.ApplePayMerchantDetail.create(apple_pay_merchant_detail, BluefinPayconex.Helpers.deep(%{
  "account_id" => 1,  # integer()
  "domains" => [],  # list()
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

#### `list(entity, reqmatch \\ nil, ctrl \\ nil) :: list()`

List entities matching the given criteria. The match must include `account_id`. Returns a list of entities, one per record, and raises on error.

```elixir
dynamic_descriptor_list = BluefinPayconex.Entity.DynamicDescriptor.list(dynamic_descriptor, BluefinPayconex.Helpers.deep(%{"account_id" => "example"}))
```

#### `load(entity, reqmatch, ctrl \\ nil) :: entity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get/1` reads, and raises on error.

```elixir
dynamic_descriptor = BluefinPayconex.Entity.DynamicDescriptor.load(dynamic_descriptor, BluefinPayconex.Helpers.deep(%{"id" => "dynamic_descriptor_id", "account_id" => "account_id"}))
```

#### `create(entity, reqdata, ctrl \\ nil) :: entity`

Create a new entity with the given data. Returns the created entity and raises on error.

```elixir
dynamic_descriptor = BluefinPayconex.Entity.DynamicDescriptor.create(dynamic_descriptor, BluefinPayconex.Helpers.deep(%{
  "account_id" => "example_account_id",  # String.t()
  "city" => "example_city",  # String.t()
  "descriptor" => "example_descriptor",  # String.t()
  "name" => "example_name",  # String.t()
  "state" => "example_state",  # String.t()
}))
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

#### `remove(entity, reqmatch, ctrl \\ nil) :: entity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```elixir
dynamic_descriptor = BluefinPayconex.Entity.DynamicDescriptor.remove(dynamic_descriptor, BluefinPayconex.Helpers.deep(%{"id" => "dynamic_descriptor_id", "account_id" => "account_id"}))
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

#### `list(entity, reqmatch \\ nil, ctrl \\ nil) :: list()`

List entities matching the given criteria. The match must include `account_id`. Returns a list of entities, one per record, and raises on error.

```elixir
iframe_list = BluefinPayconex.Entity.Iframe.list(iframe, BluefinPayconex.Helpers.deep(%{"account_id" => "example"}))
```

#### `load(entity, reqmatch, ctrl \\ nil) :: entity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get/1` reads, and raises on error.

```elixir
iframe = BluefinPayconex.Entity.Iframe.load(iframe, BluefinPayconex.Helpers.deep(%{"account_id" => "account_id", "iframe_id" => "iframe_id"}))
```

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

#### `update(entity, reqdata, ctrl \\ nil) :: entity`

Update an existing entity. Returns the updated entity and raises on error.

```elixir
iframe = BluefinPayconex.Entity.Iframe.update(iframe, BluefinPayconex.Helpers.deep(%{
  "account_id" => "account_id",
  "iframe_id" => "iframe_id",
  # Fields to update
}))
```

#### `remove(entity, reqmatch, ctrl \\ nil) :: entity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```elixir
iframe = BluefinPayconex.Entity.Iframe.remove(iframe, BluefinPayconex.Helpers.deep(%{"account_id" => "account_id", "iframe_id" => "iframe_id"}))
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

## BluefinPayconex.Entity.IframeInstance

```elixir
iframe_instance = BluefinPayconex.iframe_instance(sdk)
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `amount` | `String.t()` | No | The amount that the payment iFrame is for |
| `currency` | `String.t()` | No |  |
| `customer` | `map()` | No |  |
| `id` | `String.t()` | No |  |
| `initializeTransaction` | `boolean()` | No | Make a tranaction init in the background |
| `label` | `String.t()` | Yes | A word or short phrase that describes the iframe instance. |
| `language` | `String.t()` | No |  |
| `reference` | `String.t()` | No | Merchant reference. |
| `timeout` | `float()` | No | timeout in seconds |
| `tokens` | `list()` | No |  |

### Operations

#### `load(entity, reqmatch, ctrl \\ nil) :: entity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get/1` reads, and raises on error.

```elixir
iframe_instance = BluefinPayconex.Entity.IframeInstance.load(iframe_instance, BluefinPayconex.Helpers.deep(%{"id" => "iframe_instance_id", "account_id" => "account_id", "payment_iframe_id" => "payment_iframe_id"}))
```

#### `create(entity, reqdata, ctrl \\ nil) :: entity`

Create a new entity with the given data. Returns the created entity and raises on error.

```elixir
iframe_instance = BluefinPayconex.Entity.IframeInstance.create(iframe_instance, BluefinPayconex.Helpers.deep(%{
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

Create a new `BluefinPayconex.Entity.IframeInstance` handle with the same options.

#### `get_name(entity) :: String.t()`

Return the entity name.


---

## BluefinPayconex.Entity.N3D

```elixir
n3_d = BluefinPayconex.n3_d(sdk)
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

Create a new `BluefinPayconex.Entity.N3D` handle with the same options.

#### `get_name(entity) :: String.t()`

Return the entity name.


---

## BluefinPayconex.Entity.Record

```elixir
record = BluefinPayconex.record(sdk)
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `String.t()` | No |  |

### Operations

#### `remove(entity, reqmatch, ctrl \\ nil) :: entity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```elixir
record = BluefinPayconex.Entity.Record.remove(record, BluefinPayconex.Helpers.deep(%{"id" => "record_id", "account_id" => "account_id", "subscription_id" => "subscription_id"}))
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

Create a new `BluefinPayconex.Entity.Record` handle with the same options.

#### `get_name(entity) :: String.t()`

Return the entity name.


---

## BluefinPayconex.Entity.Subscription

```elixir
subscription = BluefinPayconex.subscription(sdk)
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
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

#### `load(entity, reqmatch, ctrl \\ nil) :: entity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get/1` reads, and raises on error.

```elixir
subscription = BluefinPayconex.Entity.Subscription.load(subscription, BluefinPayconex.Helpers.deep(%{"id" => "subscription_id", "account_id" => "account_id"}))
```

#### `update(entity, reqdata, ctrl \\ nil) :: entity`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and raises on error.

```elixir
subscription = BluefinPayconex.Entity.Subscription.update(subscription, BluefinPayconex.Helpers.deep(%{
  "id" => "subscription_id",
  "account_id" => "account_id",
  # Fields to update
}))
```

#### `remove(entity, reqmatch, ctrl \\ nil) :: entity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```elixir
subscription = BluefinPayconex.Entity.Subscription.remove(subscription, BluefinPayconex.Helpers.deep(%{"id" => "subscription_id", "account_id" => "account_id"}))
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

Create a new `BluefinPayconex.Entity.Subscription` handle with the same options.

#### `get_name(entity) :: String.t()`

Return the entity name.


---

## BluefinPayconex.Entity.ThreeDSecureBrowserAuthenticate

```elixir
three_d_secure_browser_authenticate = BluefinPayconex.three_d_secure_browser_authenticate(sdk)
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `browser` | `map()` | No |  |
| `card` | `map()` | No |  |
| `challenge` | `map()` | No |  |
| `customer` | `map() \| nil` | No |  |
| `purchase` | `map()` | No |  |
| `serverTransactionID` | `String.t()` | No | server transaction id |
| `shipping` | `map()` | No |  |
| `status` | `String.t()` | No | 3DS Internal status |
| `threeDSecureChallengeIndicator` | `String.t()` | No |  |
| `threeDSecureId` | `String.t()` | No | 3DSecure transaction id |
| `trace` | `map()` | No |  |

### Operations

#### `create(entity, reqdata, ctrl \\ nil) :: entity`

Create a new entity with the given data. Returns the created entity and raises on error.

```elixir
three_d_secure_browser_authenticate = BluefinPayconex.Entity.ThreeDSecureBrowserAuthenticate.create(three_d_secure_browser_authenticate, BluefinPayconex.Helpers.deep(%{
  "account_id" => "example_account_id",  # String.t()
  "resource_id" => "example_resource_id",  # String.t()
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

Create a new `BluefinPayconex.Entity.ThreeDSecureBrowserAuthenticate` handle with the same options.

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
| `acsResultUrl` | `String.t() \| nil` | No | acs result checker url |
| `acsUrl` | `String.t() \| nil` | No | acs url |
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

## BluefinPayconex.Entity.TransactionDetail

```elixir
transaction_detail = BluefinPayconex.transaction_detail(sdk)
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `amounts` | `map()` | No |  |
| `auth` | `map()` | No |  |
| `card` | `map()` | No | Details about the card used for the transaction |
| `customer` | `map()` | No |  |
| `description` | `String.t()` | No |  |
| `id` | `String.t()` | No | Transaction id. |
| `items` | `list()` | No |  |
| `level2` | `map()` | No |  |
| `level3` | `map()` | No |  |
| `overrides` | `map()` | No |  |
| `shippingAddress` | `map()` | No |  |
| `status` | `String.t()` | Yes | The status of the transaction \| Status \| Description \| \| ------------- \| --------------------------------------------- \| \| `APPROVED` \| The transaction was approved \| \| `DECLINED` \| The transaction was declined \| \| `FAILED` \| ??? |
| `timestamp` | `String.t()` | No |  |
| `trace` | `map()` | No |  |

### Operations

#### `load(entity, reqmatch, ctrl \\ nil) :: entity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get/1` reads, and raises on error.

```elixir
transaction_detail = BluefinPayconex.Entity.TransactionDetail.load(transaction_detail, BluefinPayconex.Helpers.deep(%{"account_id" => "account_id", "transaction_id" => "transaction_id"}))
```

#### `update(entity, reqdata, ctrl \\ nil) :: entity`

Update an existing entity. Returns the updated entity and raises on error.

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

## BluefinPayconex.Entity.TransactionMeta

```elixir
transaction_meta = BluefinPayconex.transaction_meta(sdk)
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `customer` | `map()` | No |  |
| `description` | `String.t()` | No |  |
| `items` | `list()` | No |  |
| `level2` | `map()` | No |  |
| `level3` | `map()` | No |  |
| `shippingAddress` | `map()` | No |  |
| `trace` | `map()` | No |  |

### Operations

#### `create(entity, reqdata, ctrl \\ nil) :: entity`

Create a new entity with the given data. Returns the created entity and raises on error.

```elixir
transaction_meta = BluefinPayconex.Entity.TransactionMeta.create(transaction_meta, BluefinPayconex.Helpers.deep(%{
  "account_id" => "example_account_id",  # String.t()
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

Create a new `BluefinPayconex.Entity.TransactionMeta` handle with the same options.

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

#### `list(entity, reqmatch \\ nil, ctrl \\ nil) :: list()`

List entities matching the given criteria. The match must include `account_id`. Returns a list of entities, one per record, and raises on error.

```elixir
webhook_list = BluefinPayconex.Entity.Webhook.list(webhook, BluefinPayconex.Helpers.deep(%{"account_id" => "example"}))
```

#### `load(entity, reqmatch, ctrl \\ nil) :: entity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get/1` reads, and raises on error.

```elixir
webhook = BluefinPayconex.Entity.Webhook.load(webhook, BluefinPayconex.Helpers.deep(%{"id" => "webhook_id", "account_id" => "account_id"}))
```

#### `create(entity, reqdata, ctrl \\ nil) :: entity`

Create a new entity with the given data. Returns the created entity and raises on error.

```elixir
webhook = BluefinPayconex.Entity.Webhook.create(webhook, BluefinPayconex.Helpers.deep(%{
  "account_id" => "example_account_id",  # String.t()
  "event" => "example_event",  # String.t()
  "url" => "example_url",  # String.t()
}))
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

#### `remove(entity, reqmatch, ctrl \\ nil) :: entity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```elixir
webhook = BluefinPayconex.Entity.Webhook.remove(webhook, BluefinPayconex.Helpers.deep(%{"id" => "webhook_id", "account_id" => "account_id"}))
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
| `extend` | any | none | Feature instances to add to the client, beside those its options switch on. |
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
| `utility` | map | none | Utilities to use in place of the client's own, keyed by utility name. |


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

```elixir
sdk = BluefinPayconex.new(BluefinPayconex.Helpers.deep(%{
  "feature" => %{
    "audit" => %{"active" => true},
    "clienttrack" => %{"active" => true},
    "debug" => %{"active" => true},
    "hmac" => %{"active" => true},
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

