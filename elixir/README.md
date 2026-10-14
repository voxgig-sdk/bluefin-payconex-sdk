# BluefinPayconex Elixir SDK



The Elixir SDK for the BluefinPayconex API — an entity-oriented client
following idiomatic, functional Elixir conventions.

The SDK exposes the API as capitalised, semantic **Entities** — for example `BluefinPayconex.account_updater(sdk)` — each
carrying a small, uniform set of operations (`list`, `load`, `create`, `update`, `remove`) instead of raw URL
paths and query strings. You work with named resources and verbs, which
keeps the cognitive load low.

> Other languages, the CLI, and MCP server live alongside this one — see
> the [top-level README](../README.md).


## Install
This package is not yet published to [Hex](https://hex.pm). Install it from
the GitHub release tag (`elixir/vX.Y.Z`, see [Tags](https://github.com/voxgig-sdk/bluefin-payconex-sdk/tags))
by adding a git dependency to your `mix.exs`:

```elixir
def deps do
  [
    {:bluefin_payconex, git: "https://github.com/voxgig-sdk/bluefin-payconex-sdk.git", tag: "elixir/vX.Y.Z"}
  ]
end
```

Or from a local source checkout:

```elixir
def deps do
  [
    {:bluefin_payconex, path: "../bluefin-payconex-sdk/elixir"}
  ]
end
```

Then run `mix deps.get`.


## Tutorial: your first API call

This tutorial walks through creating a client, listing entities, and
loading a specific record.

### 1. Create a client

```elixir
alias BluefinPayconex.Helpers, as: H

sdk = BluefinPayconex.new(H.deep(%{"apikey" => System.get_env("BLUEFIN_PAYCONEX_APIKEY")}))
```

### 3. Load an iframeinstance

IFrameInstance is nested under account, so provide the `account_id`.
`load/2` returns the entity and raises on error; `data_get/1` reads its
record.

```elixir
try do
  i_frame_instance = BluefinPayconex.i_frame_instance(sdk)
  i_frame_instance = BluefinPayconex.Entity.IFrameInstance.load(i_frame_instance, H.deep(%{"account_id" => "example_account_id", "payment_iframe_id" => "example_payment_iframe_id", "id" => "example_id"}))
  IO.puts(Voxgig.Struct.jsonify(BluefinPayconex.Entity.IFrameInstance.data_get(i_frame_instance)))
rescue
  err -> IO.puts("load failed: " <> inspect(err))
end
```

### 4. Create, update, and remove

```elixir
account_updater = BluefinPayconex.account_updater(sdk)

# Remove
BluefinPayconex.Entity.AccountUpdater.remove(account_updater, H.deep(%{"account_id" => "example_account_id", "subscription_id" => "example_subscription_id"}))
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

For endpoints not covered by entity operations. `direct/2` never raises —
it returns a result node you branch on with `Voxgig.Struct.getprop/2`:

```elixir
alias Voxgig.Struct, as: S
alias BluefinPayconex.Helpers, as: H

result = BluefinPayconex.direct(sdk, H.deep(%{
  "path" => "/api/resource/{id}",
  "method" => "GET",
  "params" => %{"id" => "example"}
}))

if S.getprop(result, "ok") do
  IO.inspect(S.getprop(result, "status"))  # 200
  IO.inspect(S.getprop(result, "data"))    # response body
else
  # A non-2xx response carries status + data (the error body); a
  # transport-level failure carries err instead.
  IO.inspect(S.getprop(result, "err"))
end
```

### Prepare a request without sending it

```elixir
alias BluefinPayconex.Helpers, as: H

# prepare/2 returns the fetch definition and raises on error.
fetchdef = BluefinPayconex.prepare(sdk, H.deep(%{
  "path" => "/api/resource/{id}",
  "method" => "DELETE",
  "params" => %{"id" => "example"}
}))

IO.inspect(Voxgig.Struct.getprop(fetchdef, "url"))
IO.inspect(Voxgig.Struct.getprop(fetchdef, "method"))
```

### Use test mode

Create a mock client for unit testing — no server required:

```elixir
alias BluefinPayconex.Helpers, as: H

sdk = BluefinPayconex.test()

# Entity ops return the entity, and list one per record (raise on error).
three_d_secure_status = BluefinPayconex.three_d_secure_status(sdk)
three_d_secure_status = BluefinPayconex.Entity.ThreeDSecureStatus.load(three_d_secure_status, H.deep(%{}))
IO.puts(Voxgig.Struct.jsonify(BluefinPayconex.Entity.ThreeDSecureStatus.data_get(three_d_secure_status)))
```

### Use a custom fetch function

Replace the HTTP transport with your own function. It receives `(url,
fetchdef)` and returns a `{response, error}` tuple:

```elixir
alias Voxgig.Struct, as: S
alias BluefinPayconex.Helpers, as: H

mock_fetch = fn _url, _fetchdef ->
  response = H.deep(%{
    "status" => 200,
    "statusText" => "OK",
    "headers" => %{},
    "json" => fn -> %{"id" => "mock01"} end
  })
  {response, nil}
end

sdk = BluefinPayconex.new(H.deep(%{
  "base" => "http://localhost:8080",
  "system" => %{"fetch" => mock_fetch}
}))
```

### Run live tests

Create a `.env.local` file at the project root:

```
BLUEFIN_PAYCONEX_TEST_LIVE=TRUE
BLUEFIN_PAYCONEX_APIKEY=<your-key>
```

Then run:

```bash
cd elixir && mix test
```


## Reference

### BluefinPayconex

```elixir
sdk = BluefinPayconex.new(options)
```

Creates a new SDK client. `options` is a struct value node — build one from a
native map with `BluefinPayconex.Helpers.deep/1`.

| Option | Type | Description |
| --- | --- | --- |
| `apikey` | `String.t()` | API key for authentication. |
| `base` | `String.t()` | Base URL of the API server. |
| `prefix` | `String.t()` | URL path prefix prepended to all requests. |
| `suffix` | `String.t()` | URL path suffix appended to all requests. |
| `feature` | `map()` | Feature activation flags. |
| `extend` | `list()` | Additional feature instances to load. |
| `system` | `map()` | System overrides (e.g. custom `fetch` function). |

### test

```elixir
sdk = BluefinPayconex.test(testopts, sdkopts)
```

Creates a test-mode client with mock transport. Both arguments may be `nil`.

### BluefinPayconex functions

| Function | Signature | Description |
| --- | --- | --- |
| `options_map` | `(client) :: map()` | Deep copy of current SDK options. |
| `get_utility` | `(client) :: map()` | The SDK utility node. |
| `prepare` | `(client, fetchargs) :: map()` | Build an HTTP request definition without sending. Raises on error. |
| `direct` | `(client, fetchargs) :: map()` | Build and send an HTTP request. Returns a result node (branch on `ok`). |
| `account_updater` | `(client, entopts \\ nil) :: entity` | Create an AccountUpdater entity handle. |
| `account_updater_schedule` | `(client, entopts \\ nil) :: entity` | Create an AccountUpdaterSchedule entity handle. |
| `account_updater_schedule_with_result` | `(client, entopts \\ nil) :: entity` | Create an AccountUpdaterScheduleWithResult entity handle. |
| `account_updater_subscription_with_result` | `(client, entopts \\ nil) :: entity` | Create an AccountUpdaterSubscriptionWithResult entity handle. |
| `account_updater_update` | `(client, entopts \\ nil) :: entity` | Create an AccountUpdaterUpdate entity handle. |
| `api_key` | `(client, entopts \\ nil) :: entity` | Create an ApiKey entity handle. |
| `apple_pay_merchant_detail` | `(client, entopts \\ nil) :: entity` | Create an ApplePayMerchantDetail entity handle. |
| `apple_pay_session` | `(client, entopts \\ nil) :: entity` | Create an ApplePaySession entity handle. |
| `dynamic_descriptor` | `(client, entopts \\ nil) :: entity` | Create a DynamicDescriptor entity handle. |
| `i_frame_create_instance` | `(client, entopts \\ nil) :: entity` | Create an IFrameCreateInstance entity handle. |
| `i_frame_instance` | `(client, entopts \\ nil) :: entity` | Create an IFrameInstance entity handle. |
| `iframe` | `(client, entopts \\ nil) :: entity` | Create an Iframe entity handle. |
| `init` | `(client, entopts \\ nil) :: entity` | Create an Init entity handle. |
| `list_api_key_scopes_entry` | `(client, entopts \\ nil) :: entity` | Create a ListApiKeyScopesEntry entity handle. |
| `payment_iframe` | `(client, entopts \\ nil) :: entity` | Create a PaymentIframe entity handle. |
| `three_d_secure_auth` | `(client, entopts \\ nil) :: entity` | Create a ThreeDSecureAuth entity handle. |
| `three_d_secure_browser_init` | `(client, entopts \\ nil) :: entity` | Create a ThreeDSecureBrowserInit entity handle. |
| `three_d_secure_status` | `(client, entopts \\ nil) :: entity` | Create a ThreeDSecureStatus entity handle. |
| `transaction_detail` | `(client, entopts \\ nil) :: entity` | Create a TransactionDetail entity handle. |
| `webhook` | `(client, entopts \\ nil) :: entity` | Create a Webhook entity handle. |

### Entity interface

Every entity's `BluefinPayconex.Entity.<Name>` module shares the same interface.

| Function | Signature | Description |
| --- | --- | --- |
| `load` | `(entity, reqmatch, ctrl \\ nil) :: entity` | Load a single entity by match criteria, and return it. Raises on error. |
| `list` | `(entity, reqmatch \\ nil, ctrl \\ nil) :: list()` | List entities matching the criteria, one per record. Raises on error. |
| `create` | `(entity, reqdata, ctrl \\ nil) :: entity` | Create a new entity, and return it. Raises on error. |
| `update` | `(entity, reqdata, ctrl \\ nil) :: entity` | Update an existing entity, and return it. Raises on error. |
| `remove` | `(entity, reqmatch \\ nil, ctrl \\ nil) :: entity` | Remove an entity, and return it marked as deleted. Raises on error. |
| `data_get` | `(entity) :: map()` | Get entity data. |
| `data_set` | `(entity, data)` | Set entity data. |
| `match_get` | `(entity) :: map()` | Get entity match criteria. |
| `match_set` | `(entity, match)` | Set entity match criteria. |
| `make` | `(entity) :: entity` | Create a new handle with the same options. |
| `get_name` | `(entity) :: String.t()` | Return the entity name. |

### Result shape

Entity operations return the entity, and `list` a list of entities, one per
record; an entity module's `data_get/1` reads an entity's record. They raise
a `BluefinPayconex.Error` on failure, so wrap calls in `try`/`rescue` to handle
errors.

The `direct/2` escape hatch never raises — it returns a result node you
branch on via `Voxgig.Struct.getprop(result, "ok")`:

| Key | Type | Description |
| --- | --- | --- |
| `ok` | `boolean()` | `true` if the HTTP status is 2xx. |
| `status` | `integer()` | HTTP status code. |
| `headers` | `map()` | Response headers. |
| `data` | `any()` | Parsed JSON response body. |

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

Every operation lives on the entity's `BluefinPayconex.Entity.<Name>` module and
takes an entity handle built from the client:


### AccountUpdater

Create a handle: `account_updater = BluefinPayconex.account_updater(sdk)`

#### Operations

| Method | Description |
| --- | --- |
| `remove(entity, match)` | Remove the matching entity. |


### AccountUpdaterSchedule

Create a handle: `account_updater_schedule = BluefinPayconex.account_updater_schedule(sdk)`

#### Operations

| Method | Description |
| --- | --- |
| `create(entity, data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `enabled` | `boolean()` | Whether the schedule is enabled or disabled |
| `periodDate` | `String.t()` | The date that should be used for calculating when a token should be sent to card_sync |
| `periodId` | `String.t()` | How often a specified action should happen. |
| `responseFormat` | `String.t()` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `tokens` | `list()` |  |

#### Example: Create

```elixir
account_updater_schedule = BluefinPayconex.account_updater_schedule(sdk)
account_updater_schedule = BluefinPayconex.Entity.AccountUpdaterSchedule.create(account_updater_schedule, BluefinPayconex.Helpers.deep(%{
  "account_id" => "example_account_id",  # String.t()
  "periodId" => "example_periodId",  # String.t()
  "tokens" => [],  # list()
}))
```


### AccountUpdaterScheduleWithResult

Create a handle: `account_updater_schedule_with_result = BluefinPayconex.account_updater_schedule_with_result(sdk)`

#### Operations

| Method | Description |
| --- | --- |
| `create(entity, data)` | Create a new entity with the given data. |
| `list(entity)` | List entities, optionally matching the given criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `cards` | `list()` |  |
| `createdAt` | `String.t()` | When this record was created |
| `enabled` | `boolean()` | Whether the schedule is enabled or disabled |
| `expiry` | `String.t()` | The card expiration of the record |
| `id` | `String.t()` | The ID of this record |
| `mostRecentUpdate` | `map()` |  |
| `periodDate` | `String.t()` | The date that should be used for calculating when a token should be sent to card_sync |
| `periodId` | `String.t()` | How often a specified action should happen. |
| `responseFormat` | `String.t()` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `token` | `String.t()` | The token that can be used to fetch the real PAN to be updated |
| `tokens` | `list()` |  |
| `type` | `String.t()` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `updatedAt` | `String.t()` | When this record was updated |

#### Example: List

```elixir
account_updater_schedule_with_result = BluefinPayconex.account_updater_schedule_with_result(sdk)
account_updater_schedule_with_results = BluefinPayconex.Entity.AccountUpdaterScheduleWithResult.list(account_updater_schedule_with_result, BluefinPayconex.Helpers.deep(%{"account_id" => "example", "schedule_id" => "example"}))
```

#### Example: Create

```elixir
account_updater_schedule_with_result = BluefinPayconex.account_updater_schedule_with_result(sdk)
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


### AccountUpdaterSubscriptionWithResult

Create a handle: `account_updater_subscription_with_result = BluefinPayconex.account_updater_subscription_with_result(sdk)`

#### Operations

| Method | Description |
| --- | --- |
| `create(entity, data)` | Create a new entity with the given data. |
| `load(entity, match)` | Load a single entity by match criteria. |
| `update(entity, data)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `account_updater_pan_updates` | `list()` | Details about the subscription to create |
| `account_updater_shieldconex_updates` | `list()` | Details about the records to add to the existing subscription |
| `account_updater_token_updates` | `list()` | Details about the subscription to create |
| `createdAt` | `String.t()` | When this schedule was created |
| `enabled` | `boolean()` | Whether this schedule is enabled or not |
| `id` | `String.t()` | The ID of the schedule |
| `periodDate` | `String.t()` | The date that should be used to calculate when a schedule should run |
| `periodId` | `String.t()` | How often a specified action should happen. |
| `records` | `list()` |  |
| `responseFormat` | `String.t()` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `String.t()` | The ShieldConex template reference |
| `updatedAt` | `String.t()` | When this record was last updated |

#### Example: Load

```elixir
account_updater_subscription_with_result = BluefinPayconex.account_updater_subscription_with_result(sdk)
account_updater_subscription_with_result = BluefinPayconex.Entity.AccountUpdaterSubscriptionWithResult.load(account_updater_subscription_with_result, BluefinPayconex.Helpers.deep(%{"account_id" => "account_id", "subscription_id" => "subscription_id"}))
```

#### Example: Create

```elixir
account_updater_subscription_with_result = BluefinPayconex.account_updater_subscription_with_result(sdk)
account_updater_subscription_with_result = BluefinPayconex.Entity.AccountUpdaterSubscriptionWithResult.create(account_updater_subscription_with_result, BluefinPayconex.Helpers.deep(%{
  "account_id" => "example_account_id",  # String.t()
  "subscription_id" => "example_subscription_id",  # String.t()
}))
```


### AccountUpdaterUpdate

Create a handle: `account_updater_update = BluefinPayconex.account_updater_update(sdk)`

#### Operations

| Method | Description |
| --- | --- |
| `load(entity, match)` | Load a single entity by match criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `accountUpdaterScheduleRecordId` | `String.t()` | The Account Updater Schedule record associated with this update |
| `format` | `String.t()` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `id` | `String.t()` | The ID of this specific update |
| `newExpiry` | `String.t()` | The new expiry that was fetched from the Account Updater |
| `newToken` | `String.t()` | The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, or a raw PAN, depending on the requested format) |
| `oldExpiry` | `String.t()` | The old expiry from before the update happened |
| `oldToken` | `String.t()` | The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, depending on how the schedule was created) |
| `recurringSchedules` | `list()` | The list of PayConex recurring schedules associated with this update |
| `status` | `String.t()` | The status that was returned for a specific update request from the AccountUpdater Service. |
| `updateId` | `String.t()` | The ID linking updates together |
| `updatedAt` | `String.t()` | The time that the record was updated at |

#### Example: Load

```elixir
account_updater_update = BluefinPayconex.account_updater_update(sdk)
account_updater_update = BluefinPayconex.Entity.AccountUpdaterUpdate.load(account_updater_update, BluefinPayconex.Helpers.deep(%{"id" => "account_updater_update_id", "account_id" => "account_id"}))
```


### ApiKey

Create a handle: `api_key = BluefinPayconex.api_key(sdk)`

#### Operations

| Method | Description |
| --- | --- |
| `create(entity, data)` | Create a new entity with the given data. |
| `list(entity)` | List entities, optionally matching the given criteria. |
| `load(entity, match)` | Load a single entity by match criteria. |
| `remove(entity, match)` | Remove the matching entity. |
| `update(entity, data)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `accounts` | `list()` |  |
| `enabled` | `boolean()` | Indicates if the key is enabled. |
| `expiresAt` | `String.t()` | Timestamp at which point this API Key will expire. |
| `expiresIn` | `String.t()` | How long this key should live for. |
| `id` | `String.t()` | The ID of this APIKey |
| `label` | `String.t()` | A word or short phrase that describes an API Key. |
| `methods` | `list()` |  |
| `scopes` | `list()` |  |
| `secret` | `String.t()` | Secret Key. |

#### Example: Load

```elixir
api_key = BluefinPayconex.api_key(sdk)
api_key = BluefinPayconex.Entity.ApiKey.load(api_key, BluefinPayconex.Helpers.deep(%{"id" => "api_key_id", "account_id" => "account_id"}))
```

#### Example: List

```elixir
api_key = BluefinPayconex.api_key(sdk)
api_keys = BluefinPayconex.Entity.ApiKey.list(api_key, BluefinPayconex.Helpers.deep(%{"account_id" => "example"}))
```

#### Example: Create

```elixir
api_key = BluefinPayconex.api_key(sdk)
api_key = BluefinPayconex.Entity.ApiKey.create(api_key, BluefinPayconex.Helpers.deep(%{
  "account_id" => "example_account_id",  # String.t()
}))
```


### ApplePayMerchantDetail

Create a handle: `apple_pay_merchant_detail = BluefinPayconex.apple_pay_merchant_detail(sdk)`

#### Operations

| Method | Description |
| --- | --- |
| `create(entity, data)` | Create a new entity with the given data. |
| `list(entity)` | List entities, optionally matching the given criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `domains` | `list()` | The list of domains registered with ApplePay |
| `merchantUrl` | `String.t()` | The Merchant URL |
| `partnerMerchantName` | `String.t()` | The display name of the merchant |
| `payconexAccountId` | `String.t()` | The Account ID of the account that made the request |

#### Example: List

```elixir
apple_pay_merchant_detail = BluefinPayconex.apple_pay_merchant_detail(sdk)
apple_pay_merchant_details = BluefinPayconex.Entity.ApplePayMerchantDetail.list(apple_pay_merchant_detail, BluefinPayconex.Helpers.deep(%{"account_id" => 1}))
```

#### Example: Create

```elixir
apple_pay_merchant_detail = BluefinPayconex.apple_pay_merchant_detail(sdk)
apple_pay_merchant_detail = BluefinPayconex.Entity.ApplePayMerchantDetail.create(apple_pay_merchant_detail, BluefinPayconex.Helpers.deep(%{
  "account_id" => 1,  # integer()
  "domains" => [],  # list()
  "merchantUrl" => "example_merchantUrl",  # String.t()
  "payconexAccountId" => "example_payconexAccountId",  # String.t()
}))
```


### ApplePaySession

Create a handle: `apple_pay_session = BluefinPayconex.apple_pay_session(sdk)`

#### Operations

| Method | Description |
| --- | --- |
| `create(entity, data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `displayName` | `String.t()` | The name that will be printed on the button |
| `display_name` | `String.t()` | The name to be displayed on the payment sheet |
| `domainName` | `String.t()` | The domain that requested the payment session |
| `epochTimestamp` | `integer()` | The timestamp for when the session was requested |
| `expiresAt` | `integer()` | When the session expires |
| `merchantIdentifier` | `String.t()` | The Base64 representation of the merhchant identifier |
| `merchantSessionIdentifier` | `String.t()` | The identifier for the current session |
| `nonce` | `integer()` | A unique nonce |
| `operationalAnalyticsIdentifier` | `String.t()` | Identifier for Apple Analytics |
| `referrer` | `String.t()` | The domain that the button will be loaded on |
| `retries` | `integer()` | The number of retries |
| `signature` | `String.t()` | The signature returned by Apple |

#### Example: Create

```elixir
apple_pay_session = BluefinPayconex.apple_pay_session(sdk)
apple_pay_session = BluefinPayconex.Entity.ApplePaySession.create(apple_pay_session, BluefinPayconex.Helpers.deep(%{
  "account_id" => 1,  # integer()
  "referrer" => "example_referrer",  # String.t()
}))
```


### DynamicDescriptor

Create a handle: `dynamic_descriptor = BluefinPayconex.dynamic_descriptor(sdk)`

#### Operations

| Method | Description |
| --- | --- |
| `create(entity, data)` | Create a new entity with the given data. |
| `list(entity)` | List entities, optionally matching the given criteria. |
| `load(entity, match)` | Load a single entity by match criteria. |
| `remove(entity, match)` | Remove the matching entity. |
| `update(entity, data)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `city` | `String.t()` | City for the dynamic descriptor |
| `descriptor` | `String.t()` | Descriptor content |
| `id` | `String.t()` | The Alphanumeric ID of the dynamic descriptor |
| `name` | `String.t()` | Name of the dynamic descriptor |
| `state` | `String.t()` |  |

#### Example: Load

```elixir
dynamic_descriptor = BluefinPayconex.dynamic_descriptor(sdk)
dynamic_descriptor = BluefinPayconex.Entity.DynamicDescriptor.load(dynamic_descriptor, BluefinPayconex.Helpers.deep(%{"id" => "dynamic_descriptor_id", "account_id" => "account_id"}))
```

#### Example: List

```elixir
dynamic_descriptor = BluefinPayconex.dynamic_descriptor(sdk)
dynamic_descriptors = BluefinPayconex.Entity.DynamicDescriptor.list(dynamic_descriptor, BluefinPayconex.Helpers.deep(%{"account_id" => "example"}))
```

#### Example: Create

```elixir
dynamic_descriptor = BluefinPayconex.dynamic_descriptor(sdk)
dynamic_descriptor = BluefinPayconex.Entity.DynamicDescriptor.create(dynamic_descriptor, BluefinPayconex.Helpers.deep(%{
  "account_id" => "example_account_id",  # String.t()
}))
```


### IFrameCreateInstance

Create a handle: `i_frame_create_instance = BluefinPayconex.i_frame_create_instance(sdk)`

#### Operations

| Method | Description |
| --- | --- |
| `create(entity, data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `amount` | `String.t()` | The amount that the payment iFrame is for |
| `currency` | `String.t()` |  |
| `customer` | `map()` |  |
| `initializeTransaction` | `boolean()` | Make a tranaction init in the background |
| `label` | `String.t()` | A word or short phrase that describes the iframe instance. |
| `language` | `String.t()` |  |
| `reference` | `String.t()` | Merchant reference. |
| `timeout` | `float()` | timeout in seconds |
| `tokens` | `list()` |  |

#### Example: Create

```elixir
i_frame_create_instance = BluefinPayconex.i_frame_create_instance(sdk)
i_frame_create_instance = BluefinPayconex.Entity.IFrameCreateInstance.create(i_frame_create_instance, BluefinPayconex.Helpers.deep(%{
  "account_id" => "example_account_id",  # String.t()
  "payment_iframe_id" => "example_payment_iframe_id",  # String.t()
  "label" => "example_label",  # String.t()
}))
```


### IFrameInstance

Create a handle: `i_frame_instance = BluefinPayconex.i_frame_instance(sdk)`

#### Operations

| Method | Description |
| --- | --- |
| `load(entity, match)` | Load a single entity by match criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `id` | `String.t()` |  |

#### Example: Load

```elixir
i_frame_instance = BluefinPayconex.i_frame_instance(sdk)
i_frame_instance = BluefinPayconex.Entity.IFrameInstance.load(i_frame_instance, BluefinPayconex.Helpers.deep(%{"id" => "i_frame_instance_id", "account_id" => "account_id", "payment_iframe_id" => "payment_iframe_id"}))
```


### Iframe

Create a handle: `iframe = BluefinPayconex.iframe(sdk)`

#### Operations

| Method | Description |
| --- | --- |
| `create(entity, data)` | Create a new entity with the given data. |
| `list(entity)` | List entities, optionally matching the given criteria. |
| `load(entity, match)` | Load a single entity by match criteria. |
| `update(entity, data)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `achSettings` | `map()` |  |
| `allowedParentDomains` | `list()` | Only load the iframe if the parent page's domain matches one of the values. |
| `allowedPaymentMethods` | `list()` |  |
| `cardSettings` | `map()` |  |
| `clickToPaySettings` | `map()` | Settings for Click to Pay |
| `currency` | `String.t()` |  |
| `id` | `String.t()` |  |
| `label` | `String.t()` | A word or short phrase that describes the iframe instance. |
| `language` | `String.t()` | The language to render the payment form in |
| `timeout` | `float()` | timeout in seconds |

#### Example: Load

```elixir
iframe = BluefinPayconex.iframe(sdk)
iframe = BluefinPayconex.Entity.Iframe.load(iframe, BluefinPayconex.Helpers.deep(%{"account_id" => "account_id", "iframe_id" => "iframe_id"}))
```

#### Example: List

```elixir
iframe = BluefinPayconex.iframe(sdk)
iframes = BluefinPayconex.Entity.Iframe.list(iframe, BluefinPayconex.Helpers.deep(%{"account_id" => "example"}))
```

#### Example: Create

```elixir
iframe = BluefinPayconex.iframe(sdk)
iframe = BluefinPayconex.Entity.Iframe.create(iframe, BluefinPayconex.Helpers.deep(%{
  "account_id" => "example_account_id",  # String.t()
  "allowedParentDomains" => [],  # list()
  "allowedPaymentMethods" => [],  # list()
  "label" => "example_label",  # String.t()
}))
```


### Init

Create a handle: `init = BluefinPayconex.init(sdk)`

#### Operations

| Method | Description |
| --- | --- |
| `create(entity, data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `customer` | `map()` |  |
| `description` | `String.t()` |  |
| `items` | `list()` |  |
| `level2` | `map()` |  |
| `level3` | `map()` |  |
| `shippingAddress` | `map()` |  |
| `trace` | `map()` |  |

#### Example: Create

```elixir
init = BluefinPayconex.init(sdk)
init = BluefinPayconex.Entity.Init.create(init, BluefinPayconex.Helpers.deep(%{
  "account_id" => "example_account_id",  # String.t()
  "shippingAddress" => %{},  # map()
}))
```


### ListApiKeyScopesEntry

Create a handle: `list_api_key_scopes_entry = BluefinPayconex.list_api_key_scopes_entry(sdk)`

#### Operations

| Method | Description |
| --- | --- |
| `list(entity)` | List entities, optionally matching the given criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `category` | `String.t()` | Scoped category |
| `description` | `String.t()` | A short description for the scope |
| `enabled` | `boolean()` | Indicates if the scope is enabled. |
| `level` | `integer()` | The scopes level. |
| `scope` | `String.t()` | | **Scope** | **Description** | |---------------------------------------|------------------------------------| | `pcx:account_updater:results:read` |View Account Updater results | | `pcx:account_updater:schedules:create` |Create an Account… |

#### Example: List

```elixir
list_api_key_scopes_entry = BluefinPayconex.list_api_key_scopes_entry(sdk)
list_api_key_scopes_entrys = BluefinPayconex.Entity.ListApiKeyScopesEntry.list(list_api_key_scopes_entry)
```


### PaymentIframe

Create a handle: `payment_iframe = BluefinPayconex.payment_iframe(sdk)`

#### Operations

| Method | Description |
| --- | --- |
| `remove(entity, match)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `id` | `String.t()` |  |


### ThreeDSecureAuth

Create a handle: `three_d_secure_auth = BluefinPayconex.three_d_secure_auth(sdk)`

#### Operations

| Method | Description |
| --- | --- |
| `create(entity, data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `browser` | `map()` |  |
| `card` | `map()` |  |
| `challenge` | `map()` |  |
| `customer` | `map()` |  |
| `purchase` | `map()` |  |
| `serverTransactionID` | `String.t()` | server transaction id |
| `shipping` | `map()` |  |
| `status` | `String.t()` | 3DS Internal status |
| `threeDSecureChallengeIndicator` | `String.t()` |  |
| `threeDSecureId` | `String.t()` | 3DSecure transaction id |
| `trace` | `map()` |  |

#### Example: Create

```elixir
three_d_secure_auth = BluefinPayconex.three_d_secure_auth(sdk)
three_d_secure_auth = BluefinPayconex.Entity.ThreeDSecureAuth.create(three_d_secure_auth, BluefinPayconex.Helpers.deep(%{
  "account_id" => "example_account_id",  # String.t()
  "resource_id" => "example_resource_id",  # String.t()
  "browser" => %{},  # map()
  "card" => %{},  # map()
  "purchase" => %{},  # map()
  "shipping" => %{},  # map()
}))
```


### ThreeDSecureBrowserInit

Create a handle: `three_d_secure_browser_init = BluefinPayconex.three_d_secure_browser_init(sdk)`

#### Operations

| Method | Description |
| --- | --- |
| `create(entity, data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `acsResultUrl` | `String.t()` | acs result checker url |
| `acsUrl` | `String.t()` | acs url |
| `cvv` | `String.t()` |  |
| `expiry` | `String.t()` | The expiration date of the card |
| `pan` | `String.t()` |  |
| `paymentDetailsReference` | `String.t()` | This is a reference to your payment details, separate to your Bluefin Payment token reference |
| `serverTransactionID` | `String.t()` | server transaction id |
| `status` | `String.t()` | 3DS Internal status |
| `threeDSecureData` | `String.t()` | Acs method base 64 encoded url and token |
| `threeDSecureId` | `String.t()` | 3DSecure transaction id |

#### Example: Create

```elixir
three_d_secure_browser_init = BluefinPayconex.three_d_secure_browser_init(sdk)
three_d_secure_browser_init = BluefinPayconex.Entity.ThreeDSecureBrowserInit.create(three_d_secure_browser_init, BluefinPayconex.Helpers.deep(%{
  "account_id" => "example_account_id",  # String.t()
  "expiry" => "example_expiry",  # String.t()
  "pan" => "example_pan",  # String.t()
}))
```


### ThreeDSecureStatus

Create a handle: `three_d_secure_status = BluefinPayconex.three_d_secure_status(sdk)`

#### Operations

| Method | Description |
| --- | --- |
| `load(entity, match)` | Load a single entity by match criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `error` | `map()` |  |
| `info` | `map()` |  |
| `serverTransactionID` | `String.t()` | server transaction id |
| `status` | `String.t()` | 3DS Internal status |
| `threeDSecure` | `map()` |  |
| `threeDSecureId` | `String.t()` | 3DSecure transaction id |

#### Example: Load

```elixir
three_d_secure_status = BluefinPayconex.three_d_secure_status(sdk)
three_d_secure_status = BluefinPayconex.Entity.ThreeDSecureStatus.load(three_d_secure_status, BluefinPayconex.Helpers.deep(%{"account_id" => "account_id", "resource_id" => "resource_id"}))
```


### TransactionDetail

Create a handle: `transaction_detail = BluefinPayconex.transaction_detail(sdk)`

#### Operations

| Method | Description |
| --- | --- |
| `load(entity, match)` | Load a single entity by match criteria. |
| `update(entity, data)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `amounts` | `map()` |  |
| `auth` | `map()` |  |
| `card` | `map()` | Details about the card used for the transaction |
| `customer` | `map()` |  |
| `description` | `String.t()` |  |
| `id` | `String.t()` | Transaction id. |
| `items` | `list()` |  |
| `level2` | `map()` |  |
| `level3` | `map()` |  |
| `overrides` | `map()` |  |
| `shippingAddress` | `map()` |  |
| `status` | `String.t()` | The status of the transaction | Status | Description | | ------------- | --------------------------------------------- | | `APPROVED` | The transaction was approved | | `DECLINED` | The transaction was declined | | `FAILED` | ??? |
| `timestamp` | `String.t()` |  |
| `trace` | `map()` |  |

#### Example: Load

```elixir
transaction_detail = BluefinPayconex.transaction_detail(sdk)
transaction_detail = BluefinPayconex.Entity.TransactionDetail.load(transaction_detail, BluefinPayconex.Helpers.deep(%{"account_id" => "account_id", "transaction_id" => "transaction_id"}))
```


### Webhook

Create a handle: `webhook = BluefinPayconex.webhook(sdk)`

#### Operations

| Method | Description |
| --- | --- |
| `create(entity, data)` | Create a new entity with the given data. |
| `list(entity)` | List entities, optionally matching the given criteria. |
| `load(entity, match)` | Load a single entity by match criteria. |
| `remove(entity, match)` | Remove the matching entity. |
| `update(entity, data)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `event` | `String.t()` |  |
| `id` | `String.t()` |  |
| `url` | `String.t()` | Where we should sent a notification about updates |

#### Example: Load

```elixir
webhook = BluefinPayconex.webhook(sdk)
webhook = BluefinPayconex.Entity.Webhook.load(webhook, BluefinPayconex.Helpers.deep(%{"id" => "webhook_id", "account_id" => "account_id"}))
```

#### Example: List

```elixir
webhook = BluefinPayconex.webhook(sdk)
webhooks = BluefinPayconex.Entity.Webhook.list(webhook, BluefinPayconex.Helpers.deep(%{"account_id" => "example"}))
```

#### Example: Create

```elixir
webhook = BluefinPayconex.webhook(sdk)
webhook = BluefinPayconex.Entity.Webhook.create(webhook, BluefinPayconex.Helpers.deep(%{
  "account_id" => "example_account_id",  # String.t()
  "event" => "example_event",  # String.t()
  "url" => "example_url",  # String.t()
}))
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

### Data as struct value nodes

The Elixir SDK models every runtime object — clients, contexts, results and
record data — as reference-stable struct value nodes from the vendored
`Voxgig.Struct` library rather than as compile-time structs. This mirrors
the dynamic nature of the API and lets a feature hook mutate a shared node
that every later pipeline stage observes — the immutable-Elixir way to honour
the shared-mutable hook contract.

Build inputs from native Elixir maps with `BluefinPayconex.Helpers.deep/1`,
and read fields off a record, which an entity's `data_get/1` returns, with
`Voxgig.Struct.getprop/2`.

### Module structure

```
elixir/
├── lib/
│   ├── bluefin-payconex.ex                 -- Main SDK module (entity factories)
│   ├── config.ex                 -- Resolved configuration
│   ├── schema.ex                 -- Generated option + entity specs
│   ├── features.ex               -- Feature factory
│   ├── pipeline.ex               -- Operation pipeline
│   └── bluefin-payconex/
│       ├── context.ex            -- Operation context
│       ├── entity_base.ex        -- Shared entity behaviour
│       ├── error.ex              -- SDK error type
│       ├── feature.ex            -- Built-in features
│       ├── helpers.ex            -- Value helpers (deep/1, ...)
│       ├── json.ex               -- JSON encode/decode
│       └── utility.ex            -- Utility functions
│   └── entity/                   -- Per-entity modules
├── mix.exs                       -- Package manifest
└── test/                         -- ExUnit suites
```

The main module `BluefinPayconex` exposes the SDK constructors and one entity
factory function per entity. Call an operation on the matching
`BluefinPayconex.Entity.<Name>` module.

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
