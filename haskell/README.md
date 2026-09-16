# BluefinPayconex Haskell SDK



The Haskell SDK for the BluefinPayconex API — an entity-oriented client following idiomatic Haskell conventions (pure functions, explicit `IO`, and the dependency-free vendored `Value` struct model).

The SDK exposes the API as capitalised, semantic **Entities** — for example `account_updater sdk VNoval` — each
carrying a small, uniform set of operations (`eList`, `eLoad`, `eCreate`, `eUpdate`, `eRemove`) instead of raw URL
paths and query strings. You work with named resources and verbs, which
keeps the cognitive load low.

> Other languages, the CLI, and MCP server live alongside this one — see
> the [top-level README](../README.md).


## Install
This package is not yet published to Hackage. Install it from the GitHub
release tag (`haskell/vX.Y.Z`, see [Releases](https://github.com/voxgig-sdk/bluefin-payconex-sdk/releases)) or
from a source checkout. The runtime has no third-party dependencies (only the
GHC boot libraries: `base`, `containers`, `array`, `time`), so the
bundled Makefile drives stock GHC with no cabal solve:

```bash
cd haskell && make test
```

A `.cabal` file is also generated for use with `cabal`/`stack`:

```bash
cd haskell && cabal build
```


## Tutorial: your first API call

This tutorial walks through creating a client, listing entities, and
loading a specific record.

### 1. Create a client

```haskell
import System.Environment (lookupEnv)
import qualified SdkClient as Sdk
import VoxgigStruct (Value (..), emptyMap)
import SdkHelpers (jo)

main :: IO ()
main = do
  mkey <- lookupEnv "BLUEFIN_PAYCONEX_APIKEY"
  opts <- jo [("apikey", maybe VNoval VStr mkey)]
  sdk <- Sdk.newSdk opts
```

Entity operations raise on error (via `Control.Exception.throwIO`) and
return the bare result `Value`. Wrap a call in `Control.Exception.try`
to recover from failures.

### 3. Load an accountupdatersubscriptionwithresult

AccountUpdaterSubscriptionWithResult is nested under account, so provide the `account_id`.
`eLoad` resolves to the ENTITY and raises on error; `eDataGet` gives the
record.

```haskell
  account_updater_subscription_with_resultEnt <- Sdk.account_updater_subscription_with_result sdk VNoval
  m <- jo [("account_id", VStr "example_account_id"), ("subscription_id", VStr "example_subscription_id")]
  ctrl2 <- emptyMap
  account_updater_subscription_with_result <- Sdk.eLoad account_updater_subscription_with_resultEnt m ctrl2
  print =<< Sdk.eDataGet account_updater_subscription_with_result
```

### 4. Create, update, and remove

```haskell
  removeEnt <- Sdk.account_updater sdk VNoval
  rm <- jo [("account_id", VStr "example_account_id"), ("subscription_id", VStr "example_subscription_id")]
  rctrl <- emptyMap
  -- Resolves to the entity, marked deleted; it keeps the data it held.
  removed <- Sdk.eRemove removeEnt rm rctrl
  print =<< readIORef (Sdk.eDeleted removed)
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

For endpoints not covered by entity accessors, use `direct` — it never
raises and returns a result `Value` you branch on via its `ok` field:

```haskell
import qualified SdkClient as Sdk
import qualified SdkFeatures as F
import VoxgigStruct (Value (..))
import SdkHelpers (jo, getp)

main :: IO ()
main = do
  sdk <- Sdk.newSdk0
  params <- jo [("id", VStr "example")]
  args <- jo [("path", VStr "/api/resource/{id}"), ("method", VStr "GET"), ("params", params)]
  result <- F.direct sdk args
  ok <- getp result "ok"
  case ok of
    VBool True -> do
      status <- getp result "status"   -- e.g. VNum 200
      body <- getp result "data"       -- the response body
      print (status, body)
    _ -> do
      -- A non-2xx response carries status + data (the error body); a
      -- transport-level failure carries err instead.
      status <- getp result "status"
      err <- getp result "err"
      print (status, err)
```

### Prepare a request without sending it

```haskell
import qualified SdkClient as Sdk
import qualified SdkFeatures as F
import VoxgigStruct (Value (..))
import SdkHelpers (jo, getp)

main :: IO ()
main = do
  sdk <- Sdk.newSdk0
  params <- jo [("id", VStr "example")]
  args <- jo [("path", VStr "/api/resource/{id}"), ("method", VStr "DELETE"), ("params", params)]
  -- prepare returns the fetch definition and raises on error.
  fetchdef <- F.prepare sdk args
  url <- getp fetchdef "url"
  method <- getp fetchdef "method"
  print (url, method)
```

### Use test mode

Create a mock client for unit testing — no server required:

```haskell
import qualified SdkClient as Sdk
import qualified SdkFeatures as F
import VoxgigStruct (Value (..), emptyMap)
import SdkHelpers (jo)

main :: IO ()
main = do
  sdk <- Sdk.testSdk0
  ent <- Sdk.three_d_secure_status sdk VNoval
  arg <- emptyMap
  ctrl <- emptyMap
  -- Entity ops return the bare record and raise on error.
  three_d_secure_status <- Sdk.eLoad ent arg ctrl
  print three_d_secure_status
```

### Use a custom fetch function

Replace the HTTP transport with your own `VFunc` under `system.fetch`:

```haskell
import qualified SdkClient as Sdk
import VoxgigStruct (Value (..))
import SdkHelpers (jo, jsonThunk)

customClient :: IO Sdk.Client
customClient = do
  let mockFetch = VFunc (\_ _ _ _ -> do
        body <- jo [("id", VStr "mock01")]
        jo [("status", VNum 200), ("statusText", VStr "OK"), ("json", jsonThunk body)])
  sys <- jo [("fetch", mockFetch)]
  opts <- jo [("base", VStr "http://localhost:8080"), ("system", sys)]
  Sdk.newSdk opts
```

### Run live tests

Create a `.env.local` file at the project root:

```
BLUEFIN_PAYCONEX_TEST_LIVE=TRUE
BLUEFIN_PAYCONEX_APIKEY=<your-key>
```

Then run the suite (stock GHC, no third-party dependencies):

```bash
cd haskell && make test
```


## Reference

### Client constructors

```haskell
import qualified SdkClient as Sdk
import VoxgigStruct (Value (..))
import SdkHelpers (jo)

makeClient :: IO Sdk.Client
makeClient = do
  opts <- jo [("base", VStr "https://api.example.com")]
  Sdk.newSdk opts
```

`newSdk :: Value -> IO Client` constructs a client from an options map;
`newSdk0 :: IO Client` is the no-argument convenience form.

| Option (map key) | Type | Description |
| --- | --- | --- |
| `apikey` | `String` | API key for authentication. |
| `base` | `String` | Base URL of the API server. |
| `prefix` | `String` | URL path prefix prepended to all requests. |
| `suffix` | `String` | URL path suffix appended to all requests. |
| `headers` | `Value` | Custom headers for all requests. |
| `feature` | `Value` | Feature activation flags. |
| `system` | `Value` | System overrides (e.g. custom `fetch` function). |

### Test client

```haskell
client <- Sdk.testSdk testopts sdkopts
```

`testSdk :: Value -> Value -> IO Client` constructs a test-mode client with
mock transport (`testSdk0 :: IO Client` for the no-argument form). Pass
`VNoval` for defaults.

### Client functions

| Function | Signature | Description |
| --- | --- | --- |
| `newSdk` | `Value -> IO Client` | Construct a live client from options. |
| `newSdk0` | `IO Client` | Construct a live client with defaults. |
| `testSdk` | `Value -> Value -> IO Client` | Construct a test-mode client. |
| `prepare` | `Client -> Value -> IO Value` | Build an HTTP request definition without sending. Raises on error. |
| `direct` | `Client -> Value -> IO Value` | Build and send an HTTP request. Returns a result `Value` (branch on `ok`). |
| `account_updater` | `Client -> Value -> IO Entity` | Create an AccountUpdater entity instance. |
| `account_updater_schedule` | `Client -> Value -> IO Entity` | Create an AccountUpdaterSchedule entity instance. |
| `account_updater_schedule_with_result` | `Client -> Value -> IO Entity` | Create an AccountUpdaterScheduleWithResult entity instance. |
| `account_updater_subscription_with_result` | `Client -> Value -> IO Entity` | Create an AccountUpdaterSubscriptionWithResult entity instance. |
| `account_updater_update` | `Client -> Value -> IO Entity` | Create an AccountUpdaterUpdate entity instance. |
| `api_key` | `Client -> Value -> IO Entity` | Create an ApiKey entity instance. |
| `apple_pay_merchant_detail` | `Client -> Value -> IO Entity` | Create an ApplePayMerchantDetail entity instance. |
| `apple_pay_session` | `Client -> Value -> IO Entity` | Create an ApplePaySession entity instance. |
| `dynamic_descriptor` | `Client -> Value -> IO Entity` | Create a DynamicDescriptor entity instance. |
| `i_frame_create_instance` | `Client -> Value -> IO Entity` | Create an IFrameCreateInstance entity instance. |
| `i_frame_instance` | `Client -> Value -> IO Entity` | Create an IFrameInstance entity instance. |
| `iframe` | `Client -> Value -> IO Entity` | Create an Iframe entity instance. |
| `init` | `Client -> Value -> IO Entity` | Create an Init entity instance. |
| `list_api_key_scopes_entry` | `Client -> Value -> IO Entity` | Create a ListApiKeyScopesEntry entity instance. |
| `payment_iframe` | `Client -> Value -> IO Entity` | Create a PaymentIframe entity instance. |
| `three_d_secure_auth` | `Client -> Value -> IO Entity` | Create a ThreeDSecureAuth entity instance. |
| `three_d_secure_browser_init` | `Client -> Value -> IO Entity` | Create a ThreeDSecureBrowserInit entity instance. |
| `three_d_secure_status` | `Client -> Value -> IO Entity` | Create a ThreeDSecureStatus entity instance. |
| `transaction_detail` | `Client -> Value -> IO Entity` | Create a TransactionDetail entity instance. |
| `webhook` | `Client -> Value -> IO Entity` | Create a Webhook entity instance. |

### Entity interface

All entities share the same record interface (fields of the `Entity` type).

| Field | Signature | Description |
| --- | --- | --- |
| `eLoad` | `Value -> Value -> IO Entity` | Load a single entity by match criteria. Resolves to the entity. Raises on error. |
| `eList` | `Value -> Value -> IO [Entity]` | List entities matching the criteria. Resolves to one entity per record. Raises on error. |
| `eCreate` | `Value -> Value -> IO Entity` | Create a new entity. Resolves to the entity. Raises on error. |
| `eUpdate` | `Value -> Value -> IO Entity` | Update an existing entity. Resolves to the entity. Raises on error. |
| `eRemove` | `Value -> Value -> IO Entity` | Remove an entity. Resolves to the entity, marked deleted. Raises on error. |
| `eDataGet` | `IO Value` | Get entity data. |
| `eDataSet` | `Value -> IO ()` | Set entity data. |
| `eStream` | `String -> Value -> Value -> IO [Value]` | Run an op as a lazy stream of items. |
| `eMake` | `IO Entity` | Create a new instance with the same options. |
| `eName` | `String` | The entity name. |

### Result shape

Entity operations resolve to the ENTITY, not the raw record — `eList` to
one entity per record — and raise on error. The record is reached through
`eDataGet`, which returns the entity's data container. `eRemove` resolves to
the entity marked deleted (`eDeleted`); it keeps the data it held. Wrap calls
in `Control.Exception.try` to handle failures.

The `direct` escape hatch never raises — it returns a result `Value`
you branch on via its `ok` field (read with `getp result "ok"`):

| Key | Type | Description |
| --- | --- | --- |
| `ok` | `Bool` | `True` if the HTTP status is 2xx. |
| `status` | `Int` | HTTP status code. |
| `headers` | `Value` | Response headers. |
| `data` | `Value` | Parsed JSON response body. |

On error, `ok` is `False` and `err` carries the error value.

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

Create an instance: `account_updater <- Sdk.account_updater sdk VNoval`

#### Operations

| Method | Description |
| --- | --- |
| `eRemove ent match ctrl` | Remove the matching entity. Resolves to the entity, marked deleted. |


### AccountUpdaterSchedule

Create an instance: `account_updater_schedule <- Sdk.account_updater_schedule sdk VNoval`

#### Operations

| Method | Description |
| --- | --- |
| `eCreate ent data ctrl` | Create a new entity with the given data. Resolves to the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `enabled` | `Bool` | Whether the schedule is enabled or disabled |
| `periodDate` | `String` | The date that should be used for calculating when a token should be sent to card_sync |
| `periodId` | `String` | How often a specified action should happen. |
| `responseFormat` | `String` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `tokens` | `[Value]` |  |

#### Example: Create

```haskell
  ent <- Sdk.account_updater_schedule sdk VNoval
  d <- jo
    [ ("account_id", VStr "example_account_id")   -- String
    , ("periodId", VStr "example_periodId")   -- String
    , ("tokens", VNoval)   -- [Value]
    ]
  ctrl <- emptyMap
  account_updater_schedule <- Sdk.eCreate ent d ctrl
  account_updater_scheduleData <- Sdk.eDataGet account_updater_schedule
```


### AccountUpdaterScheduleWithResult

Create an instance: `account_updater_schedule_with_result <- Sdk.account_updater_schedule_with_result sdk VNoval`

#### Operations

| Method | Description |
| --- | --- |
| `eCreate ent data ctrl` | Create a new entity with the given data. Resolves to the entity. |
| `eList ent match ctrl` | List entities, optionally matching the given criteria. Resolves to one entity per record. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `cards` | `[Value]` |  |
| `createdAt` | `String` | When this record was created |
| `enabled` | `Bool` | Whether the schedule is enabled or disabled |
| `expiry` | `String` | The card expiration of the record |
| `id` | `String` | The ID of this record |
| `mostRecentUpdate` | `Value` |  |
| `periodDate` | `String` | The date that should be used for calculating when a token should be sent to card_sync |
| `periodId` | `String` | How often a specified action should happen. |
| `responseFormat` | `String` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `token` | `String` | The token that can be used to fetch the real PAN to be updated |
| `tokens` | `[Value]` |  |
| `type` | `String` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `updatedAt` | `String` | When this record was updated |

#### Example: List

```haskell
  ent <- Sdk.account_updater_schedule_with_result sdk VNoval
  match <- emptyMap
  ctrl <- emptyMap
  -- One ENTITY per record.
  account_updater_schedule_with_results <- Sdk.eList ent match ctrl
  account_updater_schedule_with_resultDatas <- mapM Sdk.eDataGet account_updater_schedule_with_results
```

#### Example: Create

```haskell
  ent <- Sdk.account_updater_schedule_with_result sdk VNoval
  d <- jo
    [ ("account_id", VStr "example_account_id")   -- String
    , ("cards", VNoval)   -- [Value]
    , ("createdAt", VStr "example_createdAt")   -- String
    , ("id", VStr "example_id")   -- String
    , ("periodId", VStr "example_periodId")   -- String
    , ("token", VStr "example_token")   -- String
    , ("tokens", VNoval)   -- [Value]
    , ("type", VStr "example_type")   -- String
    , ("updatedAt", VStr "example_updatedAt")   -- String
    ]
  ctrl <- emptyMap
  account_updater_schedule_with_result <- Sdk.eCreate ent d ctrl
  account_updater_schedule_with_resultData <- Sdk.eDataGet account_updater_schedule_with_result
```


### AccountUpdaterSubscriptionWithResult

Create an instance: `account_updater_subscription_with_result <- Sdk.account_updater_subscription_with_result sdk VNoval`

#### Operations

| Method | Description |
| --- | --- |
| `eCreate ent data ctrl` | Create a new entity with the given data. Resolves to the entity. |
| `eLoad ent match ctrl` | Load a single entity by match criteria. Resolves to the entity. |
| `eUpdate ent data ctrl` | Update an existing entity. Resolves to the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `createdAt` | `String` | When this schedule was created |
| `enabled` | `Bool` | Whether this schedule is enabled or not |
| `id` | `String` | The ID of the schedule |
| `periodDate` | `String` | The date that should be used to calculate when a schedule should run |
| `periodId` | `String` | How often a specified action should happen. |
| `records` | `[Value]` |  |
| `responseFormat` | `String` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `String` | The ShieldConex template reference |
| `updatedAt` | `String` | When this record was last updated |

#### Example: Load

```haskell
  ent <- Sdk.account_updater_subscription_with_result sdk VNoval
  match <- jo [("account_id", VStr "account_id"), ("subscription_id", VStr "subscription_id")]
  ctrl <- emptyMap
  account_updater_subscription_with_result <- Sdk.eLoad ent match ctrl
  -- The op resolves to the ENTITY; the record is inside it.
  account_updater_subscription_with_resultData <- Sdk.eDataGet account_updater_subscription_with_result
```

#### Example: Create

```haskell
  ent <- Sdk.account_updater_subscription_with_result sdk VNoval
  d <- jo
    [ ("account_id", VStr "example_account_id")   -- String
    , ("subscription_id", VStr "example_subscription_id")   -- String
    ]
  ctrl <- emptyMap
  account_updater_subscription_with_result <- Sdk.eCreate ent d ctrl
  account_updater_subscription_with_resultData <- Sdk.eDataGet account_updater_subscription_with_result
```


### AccountUpdaterUpdate

Create an instance: `account_updater_update <- Sdk.account_updater_update sdk VNoval`

#### Operations

| Method | Description |
| --- | --- |
| `eLoad ent match ctrl` | Load a single entity by match criteria. Resolves to the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `accountUpdaterScheduleRecordId` | `String` | The Account Updater Schedule record associated with this update |
| `format` | `String` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `id` | `String` | The ID of this specific update |
| `newExpiry` | `String` | The new expiry that was fetched from the Account Updater |
| `newToken` | `String` | The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, or a raw PAN, depending on the requested format) |
| `oldExpiry` | `String` | The old expiry from before the update happened |
| `oldToken` | `String` | The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, depending on how the schedule was created) |
| `recurringSchedules` | `[Value]` | The list of PayConex recurring schedules associated with this update |
| `status` | `String` | The status that was returned for a specific update request from the AccountUpdater Service. |
| `updateId` | `String` | The ID linking updates together |
| `updatedAt` | `String` | The time that the record was updated at |

#### Example: Load

```haskell
  ent <- Sdk.account_updater_update sdk VNoval
  match <- jo [("id", VStr "account_updater_update_id"), ("account_id", VStr "account_id")]
  ctrl <- emptyMap
  account_updater_update <- Sdk.eLoad ent match ctrl
  -- The op resolves to the ENTITY; the record is inside it.
  account_updater_updateData <- Sdk.eDataGet account_updater_update
```


### ApiKey

Create an instance: `api_key <- Sdk.api_key sdk VNoval`

#### Operations

| Method | Description |
| --- | --- |
| `eCreate ent data ctrl` | Create a new entity with the given data. Resolves to the entity. |
| `eList ent match ctrl` | List entities, optionally matching the given criteria. Resolves to one entity per record. |
| `eLoad ent match ctrl` | Load a single entity by match criteria. Resolves to the entity. |
| `eRemove ent match ctrl` | Remove the matching entity. Resolves to the entity, marked deleted. |
| `eUpdate ent data ctrl` | Update an existing entity. Resolves to the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `accounts` | `[Value]` |  |
| `enabled` | `Bool` | Indicates if the key is enabled. |
| `expiresAt` | `String` | Timestamp at which point this API Key will expire. |
| `expiresIn` | `String` | How long this key should live for. |
| `id` | `String` | The ID of this APIKey |
| `label` | `String` | A word or short phrase that describes an API Key. |
| `methods` | `[Value]` |  |
| `scopes` | `[Value]` |  |
| `secret` | `String` | Secret Key. |

#### Example: Load

```haskell
  ent <- Sdk.api_key sdk VNoval
  match <- jo [("id", VStr "api_key_id"), ("account_id", VStr "account_id")]
  ctrl <- emptyMap
  api_key <- Sdk.eLoad ent match ctrl
  -- The op resolves to the ENTITY; the record is inside it.
  api_keyData <- Sdk.eDataGet api_key
```

#### Example: List

```haskell
  ent <- Sdk.api_key sdk VNoval
  match <- emptyMap
  ctrl <- emptyMap
  -- One ENTITY per record.
  api_keys <- Sdk.eList ent match ctrl
  api_keyDatas <- mapM Sdk.eDataGet api_keys
```

#### Example: Create

```haskell
  ent <- Sdk.api_key sdk VNoval
  d <- jo
    [ ("account_id", VStr "example_account_id")   -- String
    ]
  ctrl <- emptyMap
  api_key <- Sdk.eCreate ent d ctrl
  api_keyData <- Sdk.eDataGet api_key
```


### ApplePayMerchantDetail

Create an instance: `apple_pay_merchant_detail <- Sdk.apple_pay_merchant_detail sdk VNoval`

#### Operations

| Method | Description |
| --- | --- |
| `eCreate ent data ctrl` | Create a new entity with the given data. Resolves to the entity. |
| `eList ent match ctrl` | List entities, optionally matching the given criteria. Resolves to one entity per record. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `domains` | `[Value]` | The list of domains registered with ApplePay |
| `merchantUrl` | `String` | The Merchant URL |
| `partnerMerchantName` | `String` | The display name of the merchant |
| `payconexAccountId` | `String` | The Account ID of the account that made the request |

#### Example: List

```haskell
  ent <- Sdk.apple_pay_merchant_detail sdk VNoval
  match <- emptyMap
  ctrl <- emptyMap
  -- One ENTITY per record.
  apple_pay_merchant_details <- Sdk.eList ent match ctrl
  apple_pay_merchant_detailDatas <- mapM Sdk.eDataGet apple_pay_merchant_details
```

#### Example: Create

```haskell
  ent <- Sdk.apple_pay_merchant_detail sdk VNoval
  d <- jo
    [ ("account_id", VNum 1)   -- Int
    , ("domains", VNoval)   -- [Value]
    , ("merchantUrl", VStr "example_merchantUrl")   -- String
    , ("payconexAccountId", VStr "example_payconexAccountId")   -- String
    ]
  ctrl <- emptyMap
  apple_pay_merchant_detail <- Sdk.eCreate ent d ctrl
  apple_pay_merchant_detailData <- Sdk.eDataGet apple_pay_merchant_detail
```


### ApplePaySession

Create an instance: `apple_pay_session <- Sdk.apple_pay_session sdk VNoval`

#### Operations

| Method | Description |
| --- | --- |
| `eCreate ent data ctrl` | Create a new entity with the given data. Resolves to the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `displayName` | `String` | The name that will be printed on the button |
| `display_name` | `String` | The name to be displayed on the payment sheet |
| `domainName` | `String` | The domain that requested the payment session |
| `epochTimestamp` | `Int` | The timestamp for when the session was requested |
| `expiresAt` | `Int` | When the session expires |
| `merchantIdentifier` | `String` | The Base64 representation of the merhchant identifier |
| `merchantSessionIdentifier` | `String` | The identifier for the current session |
| `nonce` | `Int` | A unique nonce |
| `operationalAnalyticsIdentifier` | `String` | Identifier for Apple Analytics |
| `referrer` | `String` | The domain that the button will be loaded on |
| `retries` | `Int` | The number of retries |
| `signature` | `String` | The signature returned by Apple |

#### Example: Create

```haskell
  ent <- Sdk.apple_pay_session sdk VNoval
  d <- jo
    [ ("account_id", VNum 1)   -- Int
    , ("referrer", VStr "example_referrer")   -- String
    ]
  ctrl <- emptyMap
  apple_pay_session <- Sdk.eCreate ent d ctrl
  apple_pay_sessionData <- Sdk.eDataGet apple_pay_session
```


### DynamicDescriptor

Create an instance: `dynamic_descriptor <- Sdk.dynamic_descriptor sdk VNoval`

#### Operations

| Method | Description |
| --- | --- |
| `eCreate ent data ctrl` | Create a new entity with the given data. Resolves to the entity. |
| `eList ent match ctrl` | List entities, optionally matching the given criteria. Resolves to one entity per record. |
| `eLoad ent match ctrl` | Load a single entity by match criteria. Resolves to the entity. |
| `eRemove ent match ctrl` | Remove the matching entity. Resolves to the entity, marked deleted. |
| `eUpdate ent data ctrl` | Update an existing entity. Resolves to the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `city` | `String` | City for the dynamic descriptor |
| `descriptor` | `String` | Descriptor content |
| `id` | `String` | The Alphanumeric ID of the dynamic descriptor |
| `name` | `String` | Name of the dynamic descriptor |
| `state` | `String` |  |

#### Example: Load

```haskell
  ent <- Sdk.dynamic_descriptor sdk VNoval
  match <- jo [("id", VStr "dynamic_descriptor_id"), ("account_id", VStr "account_id")]
  ctrl <- emptyMap
  dynamic_descriptor <- Sdk.eLoad ent match ctrl
  -- The op resolves to the ENTITY; the record is inside it.
  dynamic_descriptorData <- Sdk.eDataGet dynamic_descriptor
```

#### Example: List

```haskell
  ent <- Sdk.dynamic_descriptor sdk VNoval
  match <- emptyMap
  ctrl <- emptyMap
  -- One ENTITY per record.
  dynamic_descriptors <- Sdk.eList ent match ctrl
  dynamic_descriptorDatas <- mapM Sdk.eDataGet dynamic_descriptors
```

#### Example: Create

```haskell
  ent <- Sdk.dynamic_descriptor sdk VNoval
  d <- jo
    [ ("account_id", VStr "example_account_id")   -- String
    ]
  ctrl <- emptyMap
  dynamic_descriptor <- Sdk.eCreate ent d ctrl
  dynamic_descriptorData <- Sdk.eDataGet dynamic_descriptor
```


### IFrameCreateInstance

Create an instance: `i_frame_create_instance <- Sdk.i_frame_create_instance sdk VNoval`

#### Operations

| Method | Description |
| --- | --- |
| `eCreate ent data ctrl` | Create a new entity with the given data. Resolves to the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `amount` | `String` | The amount that the payment iFrame is for |
| `currency` | `String` |  |
| `customer` | `Value` |  |
| `initializeTransaction` | `Bool` | Make a tranaction init in the background |
| `label` | `String` | A word or short phrase that describes the iframe instance. |
| `language` | `String` |  |
| `reference` | `String` | Merchant reference. |
| `timeout` | `Double` | timeout in seconds |
| `tokens` | `[Value]` |  |

#### Example: Create

```haskell
  ent <- Sdk.i_frame_create_instance sdk VNoval
  d <- jo
    [ ("account_id", VStr "example_account_id")   -- String
    , ("payment_iframe_id", VStr "example_payment_iframe_id")   -- String
    , ("label", VStr "example_label")   -- String
    ]
  ctrl <- emptyMap
  i_frame_create_instance <- Sdk.eCreate ent d ctrl
  i_frame_create_instanceData <- Sdk.eDataGet i_frame_create_instance
```


### IFrameInstance

Create an instance: `i_frame_instance <- Sdk.i_frame_instance sdk VNoval`

#### Operations

| Method | Description |
| --- | --- |
| `eLoad ent match ctrl` | Load a single entity by match criteria. Resolves to the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `id` | `String` |  |

#### Example: Load

```haskell
  ent <- Sdk.i_frame_instance sdk VNoval
  match <- jo [("id", VStr "i_frame_instance_id"), ("account_id", VStr "account_id"), ("payment_iframe_id", VStr "payment_iframe_id")]
  ctrl <- emptyMap
  i_frame_instance <- Sdk.eLoad ent match ctrl
  -- The op resolves to the ENTITY; the record is inside it.
  i_frame_instanceData <- Sdk.eDataGet i_frame_instance
```


### Iframe

Create an instance: `iframe <- Sdk.iframe sdk VNoval`

#### Operations

| Method | Description |
| --- | --- |
| `eCreate ent data ctrl` | Create a new entity with the given data. Resolves to the entity. |
| `eList ent match ctrl` | List entities, optionally matching the given criteria. Resolves to one entity per record. |
| `eLoad ent match ctrl` | Load a single entity by match criteria. Resolves to the entity. |
| `eUpdate ent data ctrl` | Update an existing entity. Resolves to the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `achSettings` | `Value` |  |
| `allowedParentDomains` | `[Value]` | Only load the iframe if the parent page's domain matches one of the values. |
| `allowedPaymentMethods` | `[Value]` |  |
| `cardSettings` | `Value` |  |
| `clickToPaySettings` | `Value` | Settings for Click to Pay |
| `currency` | `String` |  |
| `id` | `String` |  |
| `label` | `String` | A word or short phrase that describes the iframe instance. |
| `language` | `String` | The language to render the payment form in |
| `timeout` | `Double` | timeout in seconds |

#### Example: Load

```haskell
  ent <- Sdk.iframe sdk VNoval
  match <- jo [("account_id", VStr "account_id"), ("iframe_id", VStr "iframe_id")]
  ctrl <- emptyMap
  iframe <- Sdk.eLoad ent match ctrl
  -- The op resolves to the ENTITY; the record is inside it.
  iframeData <- Sdk.eDataGet iframe
```

#### Example: List

```haskell
  ent <- Sdk.iframe sdk VNoval
  match <- emptyMap
  ctrl <- emptyMap
  -- One ENTITY per record.
  iframes <- Sdk.eList ent match ctrl
  iframeDatas <- mapM Sdk.eDataGet iframes
```

#### Example: Create

```haskell
  ent <- Sdk.iframe sdk VNoval
  d <- jo
    [ ("account_id", VStr "example_account_id")   -- String
    , ("allowedParentDomains", VNoval)   -- [Value]
    , ("allowedPaymentMethods", VNoval)   -- [Value]
    , ("label", VStr "example_label")   -- String
    ]
  ctrl <- emptyMap
  iframe <- Sdk.eCreate ent d ctrl
  iframeData <- Sdk.eDataGet iframe
```


### Init

Create an instance: `init <- Sdk.init sdk VNoval`

#### Operations

| Method | Description |
| --- | --- |
| `eCreate ent data ctrl` | Create a new entity with the given data. Resolves to the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `customer` | `Value` |  |
| `description` | `String` |  |
| `items` | `[Value]` |  |
| `level2` | `Value` |  |
| `level3` | `Value` |  |
| `shippingAddress` | `Value` |  |
| `trace` | `Value` |  |

#### Example: Create

```haskell
  ent <- Sdk.init sdk VNoval
  d <- jo
    [ ("account_id", VStr "example_account_id")   -- String
    , ("shippingAddress", VNoval)   -- Value
    ]
  ctrl <- emptyMap
  init <- Sdk.eCreate ent d ctrl
  initData <- Sdk.eDataGet init
```


### ListApiKeyScopesEntry

Create an instance: `list_api_key_scopes_entry <- Sdk.list_api_key_scopes_entry sdk VNoval`

#### Operations

| Method | Description |
| --- | --- |
| `eList ent match ctrl` | List entities, optionally matching the given criteria. Resolves to one entity per record. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `category` | `String` | Scoped category |
| `description` | `String` | A short description for the scope |
| `enabled` | `Bool` | Indicates if the scope is enabled. |
| `level` | `Int` | The scopes level. |
| `scope` | `String` | | **Scope** | **Description** | |---------------------------------------|------------------------------------| | `pcx:account_updater:results:read` |View Account Updater results | | `pcx:account_updater:schedules:create` |Create an Account… |

#### Example: List

```haskell
  ent <- Sdk.list_api_key_scopes_entry sdk VNoval
  match <- emptyMap
  ctrl <- emptyMap
  -- One ENTITY per record.
  list_api_key_scopes_entrys <- Sdk.eList ent match ctrl
  list_api_key_scopes_entryDatas <- mapM Sdk.eDataGet list_api_key_scopes_entrys
```


### PaymentIframe

Create an instance: `payment_iframe <- Sdk.payment_iframe sdk VNoval`

#### Operations

| Method | Description |
| --- | --- |
| `eRemove ent match ctrl` | Remove the matching entity. Resolves to the entity, marked deleted. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `id` | `String` |  |


### ThreeDSecureAuth

Create an instance: `three_d_secure_auth <- Sdk.three_d_secure_auth sdk VNoval`

#### Operations

| Method | Description |
| --- | --- |
| `eCreate ent data ctrl` | Create a new entity with the given data. Resolves to the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `browser` | `Value` |  |
| `card` | `Value` |  |
| `customer` | `Value` |  |
| `form` | `Value` |  |
| `purchase` | `Value` |  |
| `responseCode` | `String` | Response code |
| `responseMessage` | `String` | Response Message |
| `shipping` | `Value` |  |
| `threeDSecureChallengeIndicator` | `String` |  |
| `trace` | `Value` |  |
| `transactionID` | `String` | 3D Secure Id |

#### Example: Create

```haskell
  ent <- Sdk.three_d_secure_auth sdk VNoval
  d <- jo
    [ ("3_d_id", VStr "example_3_d_id")   -- String
    , ("account_id", VStr "example_account_id")   -- String
    , ("browser", VNoval)   -- Value
    , ("card", VNoval)   -- Value
    , ("purchase", VNoval)   -- Value
    , ("shipping", VNoval)   -- Value
    ]
  ctrl <- emptyMap
  three_d_secure_auth <- Sdk.eCreate ent d ctrl
  three_d_secure_authData <- Sdk.eDataGet three_d_secure_auth
```


### ThreeDSecureBrowserInit

Create an instance: `three_d_secure_browser_init <- Sdk.three_d_secure_browser_init sdk VNoval`

#### Operations

| Method | Description |
| --- | --- |
| `eCreate ent data ctrl` | Create a new entity with the given data. Resolves to the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `acsResultUrl` | `String` | acs result checker url |
| `acsUrl` | `String` | acs url |
| `cvv` | `String` |  |
| `expiry` | `String` | The expiration date of the card |
| `pan` | `String` |  |
| `paymentDetailsReference` | `String` | This is a reference to your payment details, separate to your Bluefin Payment token reference |
| `serverTransactionID` | `String` | server transaction id |
| `status` | `String` | 3DS Internal status |
| `threeDSecureData` | `String` | Acs method base 64 encoded url and token |
| `threeDSecureId` | `String` | 3DSecure transaction id |

#### Example: Create

```haskell
  ent <- Sdk.three_d_secure_browser_init sdk VNoval
  d <- jo
    [ ("account_id", VStr "example_account_id")   -- String
    , ("expiry", VStr "example_expiry")   -- String
    , ("pan", VStr "example_pan")   -- String
    ]
  ctrl <- emptyMap
  three_d_secure_browser_init <- Sdk.eCreate ent d ctrl
  three_d_secure_browser_initData <- Sdk.eDataGet three_d_secure_browser_init
```


### ThreeDSecureStatus

Create an instance: `three_d_secure_status <- Sdk.three_d_secure_status sdk VNoval`

#### Operations

| Method | Description |
| --- | --- |
| `eLoad ent match ctrl` | Load a single entity by match criteria. Resolves to the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `error` | `Value` |  |
| `info` | `Value` |  |
| `serverTransactionID` | `String` | server transaction id |
| `status` | `String` | 3DS Internal status |
| `threeDSecure` | `Value` |  |
| `threeDSecureId` | `String` | 3DSecure transaction id |

#### Example: Load

```haskell
  ent <- Sdk.three_d_secure_status sdk VNoval
  match <- jo [("3_d_id", VStr "3_d_id"), ("account_id", VStr "account_id")]
  ctrl <- emptyMap
  three_d_secure_status <- Sdk.eLoad ent match ctrl
  -- The op resolves to the ENTITY; the record is inside it.
  three_d_secure_statusData <- Sdk.eDataGet three_d_secure_status
```


### TransactionDetail

Create an instance: `transaction_detail <- Sdk.transaction_detail sdk VNoval`

#### Operations

| Method | Description |
| --- | --- |
| `eLoad ent match ctrl` | Load a single entity by match criteria. Resolves to the entity. |
| `eUpdate ent data ctrl` | Update an existing entity. Resolves to the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `amounts` | `Value` |  |
| `auth` | `Value` |  |
| `card` | `Value` | Details about the card used for the transaction |
| `customer` | `Value` |  |
| `description` | `String` |  |
| `id` | `String` | Transaction id. |
| `items` | `[Value]` |  |
| `level2` | `Value` |  |
| `level3` | `Value` |  |
| `overrides` | `Value` |  |
| `shippingAddress` | `Value` |  |
| `status` | `String` | The status of the transaction | Status | Description | | ------------- | --------------------------------------------- | | `APPROVED` | The transaction was approved | | `DECLINED` | The transaction was declined | | `FAILED` | ??? |
| `timestamp` | `String` |  |
| `trace` | `Value` |  |

#### Example: Load

```haskell
  ent <- Sdk.transaction_detail sdk VNoval
  match <- jo [("account_id", VStr "account_id"), ("transaction_id", VStr "transaction_id")]
  ctrl <- emptyMap
  transaction_detail <- Sdk.eLoad ent match ctrl
  -- The op resolves to the ENTITY; the record is inside it.
  transaction_detailData <- Sdk.eDataGet transaction_detail
```


### Webhook

Create an instance: `webhook <- Sdk.webhook sdk VNoval`

#### Operations

| Method | Description |
| --- | --- |
| `eCreate ent data ctrl` | Create a new entity with the given data. Resolves to the entity. |
| `eList ent match ctrl` | List entities, optionally matching the given criteria. Resolves to one entity per record. |
| `eLoad ent match ctrl` | Load a single entity by match criteria. Resolves to the entity. |
| `eRemove ent match ctrl` | Remove the matching entity. Resolves to the entity, marked deleted. |
| `eUpdate ent data ctrl` | Update an existing entity. Resolves to the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `event` | `String` |  |
| `id` | `String` |  |
| `url` | `String` | Where we should sent a notification about updates |

#### Example: Load

```haskell
  ent <- Sdk.webhook sdk VNoval
  match <- jo [("id", VStr "webhook_id"), ("account_id", VStr "account_id")]
  ctrl <- emptyMap
  webhook <- Sdk.eLoad ent match ctrl
  -- The op resolves to the ENTITY; the record is inside it.
  webhookData <- Sdk.eDataGet webhook
```

#### Example: List

```haskell
  ent <- Sdk.webhook sdk VNoval
  match <- emptyMap
  ctrl <- emptyMap
  -- One ENTITY per record.
  webhooks <- Sdk.eList ent match ctrl
  webhookDatas <- mapM Sdk.eDataGet webhooks
```

#### Example: Create

```haskell
  ent <- Sdk.webhook sdk VNoval
  d <- jo
    [ ("account_id", VStr "example_account_id")   -- String
    , ("event", VStr "example_event")   -- String
    , ("url", VStr "example_url")   -- String
    ]
  ctrl <- emptyMap
  webhook <- Sdk.eCreate ent d ctrl
  webhookData <- Sdk.eDataGet webhook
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

### Data as struct Values

The Haskell SDK models every API record as the dynamic `Value` type (from
the vendored `VoxgigStruct` module) rather than bespoke Haskell records.
This mirrors the dynamic nature of the API and keeps the SDK flexible — no
new datatypes or code generation are needed when the API schema changes.

Build request maps with `jo [(key, value)]` and read fields back with
`getp value "field"`; scalars are the `VStr` / `VNum` / `VBool`
constructors, and `VNoval` stands for an absent property.

### Module structure

```
haskell/
├── src/
│   ├── VoxgigStruct.hs   -- vendored dependency-free struct library (Value)
│   ├── Vregex.hs         -- vendored regex support
│   ├── SdkTypes.hs       -- core types (Client, Entity, Feature)
│   ├── SdkHelpers.hs     -- helper functions (jo, getp, ...)
│   ├── SdkRuntime.hs     -- the generic operation pipeline
│   ├── SdkFeatures.hs    -- built-in features + makeEntity
│   ├── SdkConfig.hs      -- generated API configuration + feature factory
│   └── SdkClient.hs      -- generated public client (newSdk, entity accessors)
├── test/                 -- test suites
├── Makefile              -- stock-GHC build/test (no third-party deps)
└── bluefinpayconex-sdk.cabal      -- package manifest (for Hackage)
```

The public module (`SdkClient`) exports the SDK constructors (`newSdk`,
`testSdk`) and one accessor per entity. Import `VoxgigStruct` for the
`Value` constructors and `SdkHelpers` for `jo` / `getp`.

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
