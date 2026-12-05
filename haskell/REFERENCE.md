# BluefinPayconex Haskell SDK Reference

Complete API reference for the BluefinPayconex Haskell SDK.


## Client

### Constructors

```haskell
import qualified SdkClient as Sdk
import VoxgigStruct (Value (..))
import SdkHelpers (jo)

makeClient :: IO Sdk.Client
makeClient = do
  opts <- jo [("base", VStr "https://api.example.com")]
  Sdk.newSdk opts
```

Construct a live SDK client.

**Functions:**

| Function | Signature | Description |
| --- | --- | --- |
| `newSdk` | `Value -> IO Client` | Construct a client from an options map. |
| `newSdk0` | `IO Client` | Construct a client with defaults. |

**Options (map keys):**

| Key | Type | Description |
| --- | --- | --- |
| `apikey` | `String` | API key for authentication. |
| `secret` | `String` | API secret for authentication. |
| `base` | `String` | Base URL of the API server. |
| `prefix` | `String` | URL path prefix prepended to all requests. |
| `suffix` | `String` | URL path suffix appended to all requests. |
| `headers` | `Value` | Headers sent with every request. |
| `feature` | `Value` | Feature activation flags. |
| `system` | `Value` | System overrides, such as a custom fetch function. |


### Test constructors

```haskell
client <- Sdk.testSdk0
```

`testSdk :: Value -> Value -> IO Client` constructs a test client with mock
features active (`testSdk0 :: IO Client` for the no-argument form). Pass
`VNoval` for defaults.


### Entity accessors

#### `account :: Client -> Value -> IO Entity`

Construct a `Account` entity bound to the client. Pass `VNoval` for no initial options.

#### `account_updater_schedule_with_result :: Client -> Value -> IO Entity`

Construct a `AccountUpdaterScheduleWithResult` entity bound to the client. Pass `VNoval` for no initial options.

#### `account_updater_subscription_with_result :: Client -> Value -> IO Entity`

Construct a `AccountUpdaterSubscriptionWithResult` entity bound to the client. Pass `VNoval` for no initial options.

#### `account_updater_update :: Client -> Value -> IO Entity`

Construct a `AccountUpdaterUpdate` entity bound to the client. Pass `VNoval` for no initial options.

#### `api_key :: Client -> Value -> IO Entity`

Construct a `ApiKey` entity bound to the client. Pass `VNoval` for no initial options.

#### `api_key_scope :: Client -> Value -> IO Entity`

Construct a `ApiKeyScope` entity bound to the client. Pass `VNoval` for no initial options.

#### `apple_pay_merchant_detail :: Client -> Value -> IO Entity`

Construct a `ApplePayMerchantDetail` entity bound to the client. Pass `VNoval` for no initial options.

#### `apple_pay_session :: Client -> Value -> IO Entity`

Construct a `ApplePaySession` entity bound to the client. Pass `VNoval` for no initial options.

#### `dynamic_descriptor :: Client -> Value -> IO Entity`

Construct a `DynamicDescriptor` entity bound to the client. Pass `VNoval` for no initial options.

#### `iframe :: Client -> Value -> IO Entity`

Construct a `Iframe` entity bound to the client. Pass `VNoval` for no initial options.

#### `iframe_instance :: Client -> Value -> IO Entity`

Construct a `IframeInstance` entity bound to the client. Pass `VNoval` for no initial options.

#### `n3_d :: Client -> Value -> IO Entity`

Construct a `N3D` entity bound to the client. Pass `VNoval` for no initial options.

#### `record :: Client -> Value -> IO Entity`

Construct a `Record` entity bound to the client. Pass `VNoval` for no initial options.

#### `subscription :: Client -> Value -> IO Entity`

Construct a `Subscription` entity bound to the client. Pass `VNoval` for no initial options.

#### `three_d_secure_browser_authenticate :: Client -> Value -> IO Entity`

Construct a `ThreeDSecureBrowserAuthenticate` entity bound to the client. Pass `VNoval` for no initial options.

#### `three_d_secure_browser_init :: Client -> Value -> IO Entity`

Construct a `ThreeDSecureBrowserInit` entity bound to the client. Pass `VNoval` for no initial options.

#### `transaction_detail :: Client -> Value -> IO Entity`

Construct a `TransactionDetail` entity bound to the client. Pass `VNoval` for no initial options.

#### `transaction_meta :: Client -> Value -> IO Entity`

Construct a `TransactionMeta` entity bound to the client. Pass `VNoval` for no initial options.

#### `webhook :: Client -> Value -> IO Entity`

Construct a `Webhook` entity bound to the client. Pass `VNoval` for no initial options.

### HTTP escape hatches

#### `direct :: Client -> Value -> IO Value` (module `SdkFeatures`)

Make a direct HTTP request to any API endpoint. Returns a result `Value` with
`ok`, `status`, `headers`, `data`, and `text` (or `err` on failure). This
escape hatch never raises — branch on `getp result "ok"`.

**Argument (map keys):**

| Key | Type | Description |
| --- | --- | --- |
| `path` | `String` | URL path with optional `{param}` placeholders. |
| `method` | `String` | HTTP method (default: `"GET"`). |
| `params` | `Value` | Path parameter values. |
| `query` | `Value` | Query string parameters. |
| `headers` | `Value` | Request headers (merged with defaults). |
| `body` | `Value` | Request body (maps are JSON-serialized). |

#### `prepare :: Client -> Value -> IO Value` (module `SdkFeatures`)

Prepare a fetch definition without sending. Returns the `fetchdef` and raises on error.


---

## Account

```haskell
  ent <- Sdk.account sdk VNoval
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `String` | No |  |

### Common Fields

#### `eDataGet :: IO Value`

Get the entity data.

#### `eDataSet :: Value -> IO ()`

Set the entity data.

#### `eStream :: String -> Value -> Value -> IO [Value]`

Run an operation as a lazy stream of result items.

#### `eMake :: IO Entity`

Create a new `Account` entity with the same options.

#### `eName :: String`

The entity name.


---

## AccountUpdaterScheduleWithResult

```haskell
  ent <- Sdk.account_updater_schedule_with_result sdk VNoval
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `createdAt` | `String` | Yes | When this record was created |
| `enabled` | `Bool` | Yes | Whether this record is enabled or not |
| `expiry` | `String` | No | The card expiration of the record |
| `id` | `String` | Yes | The ID of this record |
| `mostRecentUpdate` | `Value` | No |  |
| `token` | `String` | Yes | The token that can be used to fetch the real PAN to be updated |
| `type` | `String` | Yes | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `updatedAt` | `String` | Yes | When this record was updated |

### Operations

#### `eList ent match ctrl :: IO [Entity]`

List entities matching the given criteria. The match must include `account_id`, `schedule_id`. Resolves to one entity per record and raises on error.

```haskell
  ent <- Sdk.account_updater_schedule_with_result sdk VNoval
  match <- emptyMap
  ctrl <- emptyMap
  results <- Sdk.eList ent match ctrl   -- one ENTITY per record
  datas <- mapM Sdk.eDataGet results
```

### Common Fields

#### `eDataGet :: IO Value`

Get the entity data.

#### `eDataSet :: Value -> IO ()`

Set the entity data.

#### `eStream :: String -> Value -> Value -> IO [Value]`

Run an operation as a lazy stream of result items.

#### `eMake :: IO Entity`

Create a new `AccountUpdaterScheduleWithResult` entity with the same options.

#### `eName :: String`

The entity name.


---

## AccountUpdaterSubscriptionWithResult

```haskell
  ent <- Sdk.account_updater_subscription_with_result sdk VNoval
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `account_updater_pan_updates` | `[Value]` | No | Details about the subscription to create |
| `createdAt` | `String` | No | When this schedule was created |
| `enabled` | `Bool` | No | Whether this schedule is enabled or not |
| `id` | `String` | No | The ID of the schedule |
| `periodDate` | `String` | No | The date that should be used to calculate when a schedule should run |
| `periodId` | `String` | No | How often a specified action should happen. |
| `records` | `[Value]` | No |  |
| `responseFormat` | `String` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `String` | No | The ShieldConex template reference |
| `updatedAt` | `String` | No | When this record was last updated |

### Operations

#### `eCreate ent data ctrl :: IO Entity`

Create a new entity with the given data. Resolves to the created entity and raises on error.

```haskell
  ent <- Sdk.account_updater_subscription_with_result sdk VNoval
  d <- jo
    [ ("account_id", VStr "example_account_id")   -- String
    , ("subscription_id", VStr "example_subscription_id")   -- String
    ]
  ctrl <- emptyMap
  result <- Sdk.eCreate ent d ctrl   -- the ENTITY
  d2 <- Sdk.eDataGet result
```

### Common Fields

#### `eDataGet :: IO Value`

Get the entity data.

#### `eDataSet :: Value -> IO ()`

Set the entity data.

#### `eStream :: String -> Value -> Value -> IO [Value]`

Run an operation as a lazy stream of result items.

#### `eMake :: IO Entity`

Create a new `AccountUpdaterSubscriptionWithResult` entity with the same options.

#### `eName :: String`

The entity name.


---

## AccountUpdaterUpdate

```haskell
  ent <- Sdk.account_updater_update sdk VNoval
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `accountUpdaterScheduleRecordId` | `String` | No | The Account Updater Schedule record associated with this update |
| `format` | `String` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `id` | `String` | No | The ID of this specific update |
| `newExpiry` | `String` | No | The new expiry that was fetched from the Account Updater |
| `newToken` | `String` | No | The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, or a raw PAN, depending on the requested format) |
| `oldExpiry` | `String` | No | The old expiry from before the update happened |
| `oldToken` | `String` | No | The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, depending on how the schedule was created) |
| `recurringSchedules` | `[Value]` | No | The list of PayConex recurring schedules associated with this update |
| `status` | `String` | No | The status that was returned for a specific update request from the AccountUpdater Service. |
| `updateId` | `String` | No | The ID linking updates together |
| `updatedAt` | `String` | No | The time that the record was updated at |

### Operations

#### `eList ent match ctrl :: IO [Entity]`

List entities matching the given criteria. The match must include `account_id`, `update_id`. Resolves to one entity per record and raises on error.

```haskell
  ent <- Sdk.account_updater_update sdk VNoval
  match <- emptyMap
  ctrl <- emptyMap
  results <- Sdk.eList ent match ctrl   -- one ENTITY per record
  datas <- mapM Sdk.eDataGet results
```

### Common Fields

#### `eDataGet :: IO Value`

Get the entity data.

#### `eDataSet :: Value -> IO ()`

Set the entity data.

#### `eStream :: String -> Value -> Value -> IO [Value]`

Run an operation as a lazy stream of result items.

#### `eMake :: IO Entity`

Create a new `AccountUpdaterUpdate` entity with the same options.

#### `eName :: String`

The entity name.


---

## ApiKey

```haskell
  ent <- Sdk.api_key sdk VNoval
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `accounts` | `[Value]` | No |  |
| `enabled` | `Bool` | No | Indicates if the key is enabled. |
| `expiresAt` | `String` | No | Timestamp at which point this API Key will expire. |
| `expiresIn` | `String` | No | How long this key should live for. |
| `id` | `String` | No | The ID of this APIKey |
| `label` | `String` | No | A word or short phrase that describes an API Key. |
| `methods` | `[Value]` | No |  |
| `scopes` | `[Value]` | No |  |
| `secret` | `String` | No | Secret Key. |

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

#### `eList ent match ctrl :: IO [Entity]`

List entities matching the given criteria. The match must include `account_id`. Resolves to one entity per record and raises on error.

```haskell
  ent <- Sdk.api_key sdk VNoval
  match <- emptyMap
  ctrl <- emptyMap
  results <- Sdk.eList ent match ctrl   -- one ENTITY per record
  datas <- mapM Sdk.eDataGet results
```

#### `eLoad ent match ctrl :: IO Entity`

Load a single entity matching the given criteria. Resolves to the entity, whose record `eDataGet` reads, and raises on error.

```haskell
  ent <- Sdk.api_key sdk VNoval
  match <- jo [("id", VStr "api_key_id"), ("account_id", VStr "account_id")]
  ctrl <- emptyMap
  result <- Sdk.eLoad ent match ctrl
```

#### `eCreate ent data ctrl :: IO Entity`

Create a new entity with the given data. Resolves to the created entity and raises on error.

```haskell
  ent <- Sdk.api_key sdk VNoval
  d <- jo
    [ ("account_id", VStr "example_account_id")   -- String
    , ("label", VStr "example_label")   -- String
    , ("scopes", VNoval)   -- [Value]
    ]
  ctrl <- emptyMap
  result <- Sdk.eCreate ent d ctrl   -- the ENTITY
  d2 <- Sdk.eDataGet result
```

#### `eUpdate ent data ctrl :: IO Entity`

Update an existing entity. The data must include the entity `id`. Resolves to the updated entity and raises on error.

```haskell
  ent <- Sdk.api_key sdk VNoval
  d <- jo
    [ ("id", VStr "api_key_id")
    , ("account_id", VStr "account_id")
    ]  -- fields to update
  ctrl <- emptyMap
  result <- Sdk.eUpdate ent d ctrl   -- the ENTITY
  d2 <- Sdk.eDataGet result
```

#### `eRemove ent match ctrl :: IO Entity`

Remove the entity matching the given criteria. Resolves to the entity, marked as deleted (`eDeleted`); it keeps the data it held. Raises on error.

```haskell
  ent <- Sdk.api_key sdk VNoval
  match <- jo [("id", VStr "api_key_id"), ("account_id", VStr "account_id")]
  ctrl <- emptyMap
  result <- Sdk.eRemove ent match ctrl
```

### Common Fields

#### `eDataGet :: IO Value`

Get the entity data.

#### `eDataSet :: Value -> IO ()`

Set the entity data.

#### `eStream :: String -> Value -> Value -> IO [Value]`

Run an operation as a lazy stream of result items.

#### `eMake :: IO Entity`

Create a new `ApiKey` entity with the same options.

#### `eName :: String`

The entity name.


---

## ApiKeyScope

```haskell
  ent <- Sdk.api_key_scope sdk VNoval
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `category` | `String` | No | Scoped category |
| `description` | `String` | No | A short description for the scope |
| `enabled` | `Bool` | No | Indicates if the scope is enabled. |
| `level` | `Int` | No | The scopes level. |
| `scope` | `String` | No | \| **Scope** \| **Description** \| \|---------------------------------------\|------------------------------------\| \| `pcx:account_updater:results:read` \|View Account Updater results \| \| `pcx:account_updater:schedules:create` \|Create an… |

### Operations

#### `eList ent match ctrl :: IO [Entity]`

List entities matching the given criteria. The match is optional — pass an empty map to list all records. Resolves to one entity per record and raises on error.

```haskell
  ent <- Sdk.api_key_scope sdk VNoval
  match <- emptyMap
  ctrl <- emptyMap
  results <- Sdk.eList ent match ctrl   -- one ENTITY per record
  datas <- mapM Sdk.eDataGet results
```

### Common Fields

#### `eDataGet :: IO Value`

Get the entity data.

#### `eDataSet :: Value -> IO ()`

Set the entity data.

#### `eStream :: String -> Value -> Value -> IO [Value]`

Run an operation as a lazy stream of result items.

#### `eMake :: IO Entity`

Create a new `ApiKeyScope` entity with the same options.

#### `eName :: String`

The entity name.


---

## ApplePayMerchantDetail

```haskell
  ent <- Sdk.apple_pay_merchant_detail sdk VNoval
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `domains` | `[Value]` | Yes | The list of domains registered with ApplePay |
| `merchantUrl` | `String` | Yes | The Merchant URL |
| `partnerMerchantName` | `String` | No | The display name of the merchant |
| `payconexAccountId` | `String` | Yes | The Account ID of the account that made the request |

### Field Usage by Operation

| Field | load | create |
| --- | --- | --- |
| `domains` | - | - |
| `merchantUrl` | - | Yes |
| `partnerMerchantName` | - | - |
| `payconexAccountId` | - | - |

### Operations

#### `eLoad ent match ctrl :: IO Entity`

Load a single entity matching the given criteria. Resolves to the entity, whose record `eDataGet` reads, and raises on error.

```haskell
  ent <- Sdk.apple_pay_merchant_detail sdk VNoval
  match <- jo [("account_id", VNum 1)]
  ctrl <- emptyMap
  result <- Sdk.eLoad ent match ctrl
```

#### `eCreate ent data ctrl :: IO Entity`

Create a new entity with the given data. Resolves to the created entity and raises on error.

```haskell
  ent <- Sdk.apple_pay_merchant_detail sdk VNoval
  d <- jo
    [ ("account_id", VNum 1)   -- Int
    , ("domains", VNoval)   -- [Value]
    ]
  ctrl <- emptyMap
  result <- Sdk.eCreate ent d ctrl   -- the ENTITY
  d2 <- Sdk.eDataGet result
```

### Common Fields

#### `eDataGet :: IO Value`

Get the entity data.

#### `eDataSet :: Value -> IO ()`

Set the entity data.

#### `eStream :: String -> Value -> Value -> IO [Value]`

Run an operation as a lazy stream of result items.

#### `eMake :: IO Entity`

Create a new `ApplePayMerchantDetail` entity with the same options.

#### `eName :: String`

The entity name.


---

## ApplePaySession

```haskell
  ent <- Sdk.apple_pay_session sdk VNoval
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `displayName` | `String` | No | The name that will be printed on the button |
| `display_name` | `String` | No | The name to be displayed on the payment sheet |
| `domainName` | `String` | No | The domain that requested the payment session |
| `epochTimestamp` | `Int` | No | The timestamp for when the session was requested |
| `expiresAt` | `Int` | No | When the session expires |
| `merchantIdentifier` | `String` | No | The Base64 representation of the merhchant identifier |
| `merchantSessionIdentifier` | `String` | No | The identifier for the current session |
| `nonce` | `Int` | No | A unique nonce |
| `operationalAnalyticsIdentifier` | `String` | No | Identifier for Apple Analytics |
| `referrer` | `String` | Yes | The domain that the button will be loaded on |
| `retries` | `Int` | No | The number of retries |
| `signature` | `String` | No | The signature returned by Apple |

### Operations

#### `eCreate ent data ctrl :: IO Entity`

Create a new entity with the given data. Resolves to the created entity and raises on error.

```haskell
  ent <- Sdk.apple_pay_session sdk VNoval
  d <- jo
    [ ("account_id", VNum 1)   -- Int
    , ("referrer", VStr "example_referrer")   -- String
    ]
  ctrl <- emptyMap
  result <- Sdk.eCreate ent d ctrl   -- the ENTITY
  d2 <- Sdk.eDataGet result
```

### Common Fields

#### `eDataGet :: IO Value`

Get the entity data.

#### `eDataSet :: Value -> IO ()`

Set the entity data.

#### `eStream :: String -> Value -> Value -> IO [Value]`

Run an operation as a lazy stream of result items.

#### `eMake :: IO Entity`

Create a new `ApplePaySession` entity with the same options.

#### `eName :: String`

The entity name.


---

## DynamicDescriptor

```haskell
  ent <- Sdk.dynamic_descriptor sdk VNoval
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `city` | `String` | No | City for the dynamic descriptor |
| `descriptor` | `String` | No | Descriptor content |
| `id` | `String` | No | The Alphanumeric ID of the dynamic descriptor |
| `name` | `String` | No | Name of the dynamic descriptor |
| `state` | `String` | No |  |

### Field Usage by Operation

| Field | load | list | create | update | remove |
| --- | --- | --- | --- | --- | --- |
| `city` | - | - | Yes | - | - |
| `descriptor` | - | - | Yes | - | - |
| `id` | - | - | - | - | - |
| `name` | - | - | Yes | - | - |
| `state` | - | - | Yes | - | - |

### Operations

#### `eList ent match ctrl :: IO [Entity]`

List entities matching the given criteria. The match must include `account_id`. Resolves to one entity per record and raises on error.

```haskell
  ent <- Sdk.dynamic_descriptor sdk VNoval
  match <- emptyMap
  ctrl <- emptyMap
  results <- Sdk.eList ent match ctrl   -- one ENTITY per record
  datas <- mapM Sdk.eDataGet results
```

#### `eLoad ent match ctrl :: IO Entity`

Load a single entity matching the given criteria. Resolves to the entity, whose record `eDataGet` reads, and raises on error.

```haskell
  ent <- Sdk.dynamic_descriptor sdk VNoval
  match <- jo [("id", VStr "dynamic_descriptor_id"), ("account_id", VStr "account_id")]
  ctrl <- emptyMap
  result <- Sdk.eLoad ent match ctrl
```

#### `eCreate ent data ctrl :: IO Entity`

Create a new entity with the given data. Resolves to the created entity and raises on error.

```haskell
  ent <- Sdk.dynamic_descriptor sdk VNoval
  d <- jo
    [ ("account_id", VStr "example_account_id")   -- String
    , ("city", VStr "example_city")   -- String
    , ("descriptor", VStr "example_descriptor")   -- String
    , ("name", VStr "example_name")   -- String
    , ("state", VStr "example_state")   -- String
    ]
  ctrl <- emptyMap
  result <- Sdk.eCreate ent d ctrl   -- the ENTITY
  d2 <- Sdk.eDataGet result
```

#### `eUpdate ent data ctrl :: IO Entity`

Update an existing entity. The data must include the entity `id`. Resolves to the updated entity and raises on error.

```haskell
  ent <- Sdk.dynamic_descriptor sdk VNoval
  d <- jo
    [ ("id", VStr "dynamic_descriptor_id")
    , ("account_id", VStr "account_id")
    ]  -- fields to update
  ctrl <- emptyMap
  result <- Sdk.eUpdate ent d ctrl   -- the ENTITY
  d2 <- Sdk.eDataGet result
```

#### `eRemove ent match ctrl :: IO Entity`

Remove the entity matching the given criteria. Resolves to the entity, marked as deleted (`eDeleted`); it keeps the data it held. Raises on error.

```haskell
  ent <- Sdk.dynamic_descriptor sdk VNoval
  match <- jo [("id", VStr "dynamic_descriptor_id"), ("account_id", VStr "account_id")]
  ctrl <- emptyMap
  result <- Sdk.eRemove ent match ctrl
```

### Common Fields

#### `eDataGet :: IO Value`

Get the entity data.

#### `eDataSet :: Value -> IO ()`

Set the entity data.

#### `eStream :: String -> Value -> Value -> IO [Value]`

Run an operation as a lazy stream of result items.

#### `eMake :: IO Entity`

Create a new `DynamicDescriptor` entity with the same options.

#### `eName :: String`

The entity name.


---

## Iframe

```haskell
  ent <- Sdk.iframe sdk VNoval
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `achSettings` | `Value` | No |  |
| `allowedParentDomains` | `[Value]` | Yes | Only load the iframe if the parent page's domain matches one of the values. |
| `allowedPaymentMethods` | `[Value]` | Yes |  |
| `cardSettings` | `Value` | No |  |
| `clickToPaySettings` | `Value` | No | Settings for Click to Pay |
| `currency` | `String` | No |  |
| `id` | `String` | No |  |
| `label` | `String` | Yes | A word or short phrase that describes the iframe instance. |
| `language` | `String` | No | The language to render the payment form in |
| `timeout` | `Double` | No | timeout in seconds |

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

#### `eList ent match ctrl :: IO [Entity]`

List entities matching the given criteria. The match must include `account_id`. Resolves to one entity per record and raises on error.

```haskell
  ent <- Sdk.iframe sdk VNoval
  match <- emptyMap
  ctrl <- emptyMap
  results <- Sdk.eList ent match ctrl   -- one ENTITY per record
  datas <- mapM Sdk.eDataGet results
```

#### `eLoad ent match ctrl :: IO Entity`

Load a single entity matching the given criteria. Resolves to the entity, whose record `eDataGet` reads, and raises on error.

```haskell
  ent <- Sdk.iframe sdk VNoval
  match <- jo [("account_id", VStr "account_id"), ("iframe_id", VStr "iframe_id")]
  ctrl <- emptyMap
  result <- Sdk.eLoad ent match ctrl
```

#### `eCreate ent data ctrl :: IO Entity`

Create a new entity with the given data. Resolves to the created entity and raises on error.

```haskell
  ent <- Sdk.iframe sdk VNoval
  d <- jo
    [ ("account_id", VStr "example_account_id")   -- String
    , ("allowedParentDomains", VNoval)   -- [Value]
    , ("allowedPaymentMethods", VNoval)   -- [Value]
    , ("label", VStr "example_label")   -- String
    ]
  ctrl <- emptyMap
  result <- Sdk.eCreate ent d ctrl   -- the ENTITY
  d2 <- Sdk.eDataGet result
```

#### `eUpdate ent data ctrl :: IO Entity`

Update an existing entity. Resolves to the updated entity and raises on error.

```haskell
  ent <- Sdk.iframe sdk VNoval
  d <- jo
    [ ("account_id", VStr "account_id")
    , ("iframe_id", VStr "iframe_id")
    ]  -- fields to update
  ctrl <- emptyMap
  result <- Sdk.eUpdate ent d ctrl   -- the ENTITY
  d2 <- Sdk.eDataGet result
```

#### `eRemove ent match ctrl :: IO Entity`

Remove the entity matching the given criteria. Resolves to the entity, marked as deleted (`eDeleted`); it keeps the data it held. Raises on error.

```haskell
  ent <- Sdk.iframe sdk VNoval
  match <- jo [("account_id", VStr "account_id"), ("iframe_id", VStr "iframe_id")]
  ctrl <- emptyMap
  result <- Sdk.eRemove ent match ctrl
```

### Common Fields

#### `eDataGet :: IO Value`

Get the entity data.

#### `eDataSet :: Value -> IO ()`

Set the entity data.

#### `eStream :: String -> Value -> Value -> IO [Value]`

Run an operation as a lazy stream of result items.

#### `eMake :: IO Entity`

Create a new `Iframe` entity with the same options.

#### `eName :: String`

The entity name.


---

## IframeInstance

```haskell
  ent <- Sdk.iframe_instance sdk VNoval
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `amount` | `String` | No | The amount that the payment iFrame is for |
| `currency` | `String` | No |  |
| `customer` | `Value` | No |  |
| `id` | `String` | No |  |
| `initializeTransaction` | `Bool` | No | Make a tranaction init in the background |
| `label` | `String` | Yes | A word or short phrase that describes the iframe instance. |
| `language` | `String` | No |  |
| `reference` | `String` | No | Merchant reference. |
| `timeout` | `Double` | No | timeout in seconds |
| `tokens` | `[Value]` | No |  |

### Operations

#### `eLoad ent match ctrl :: IO Entity`

Load a single entity matching the given criteria. Resolves to the entity, whose record `eDataGet` reads, and raises on error.

```haskell
  ent <- Sdk.iframe_instance sdk VNoval
  match <- jo [("id", VStr "iframe_instance_id"), ("account_id", VStr "account_id"), ("payment_iframe_id", VStr "payment_iframe_id")]
  ctrl <- emptyMap
  result <- Sdk.eLoad ent match ctrl
```

#### `eCreate ent data ctrl :: IO Entity`

Create a new entity with the given data. Resolves to the created entity and raises on error.

```haskell
  ent <- Sdk.iframe_instance sdk VNoval
  d <- jo
    [ ("account_id", VStr "example_account_id")   -- String
    , ("payment_iframe_id", VStr "example_payment_iframe_id")   -- String
    , ("label", VStr "example_label")   -- String
    ]
  ctrl <- emptyMap
  result <- Sdk.eCreate ent d ctrl   -- the ENTITY
  d2 <- Sdk.eDataGet result
```

### Common Fields

#### `eDataGet :: IO Value`

Get the entity data.

#### `eDataSet :: Value -> IO ()`

Set the entity data.

#### `eStream :: String -> Value -> Value -> IO [Value]`

Run an operation as a lazy stream of result items.

#### `eMake :: IO Entity`

Create a new `IframeInstance` entity with the same options.

#### `eName :: String`

The entity name.


---

## N3D

```haskell
  ent <- Sdk.n3_d sdk VNoval
```

### Common Fields

#### `eDataGet :: IO Value`

Get the entity data.

#### `eDataSet :: Value -> IO ()`

Set the entity data.

#### `eStream :: String -> Value -> Value -> IO [Value]`

Run an operation as a lazy stream of result items.

#### `eMake :: IO Entity`

Create a new `N3D` entity with the same options.

#### `eName :: String`

The entity name.


---

## Record

```haskell
  ent <- Sdk.record sdk VNoval
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `String` | No |  |

### Operations

#### `eRemove ent match ctrl :: IO Entity`

Remove the entity matching the given criteria. Resolves to the entity, marked as deleted (`eDeleted`); it keeps the data it held. Raises on error.

```haskell
  ent <- Sdk.record sdk VNoval
  match <- jo [("id", VStr "record_id"), ("account_id", VStr "account_id"), ("subscription_id", VStr "subscription_id")]
  ctrl <- emptyMap
  result <- Sdk.eRemove ent match ctrl
```

### Common Fields

#### `eDataGet :: IO Value`

Get the entity data.

#### `eDataSet :: Value -> IO ()`

Set the entity data.

#### `eStream :: String -> Value -> Value -> IO [Value]`

Run an operation as a lazy stream of result items.

#### `eMake :: IO Entity`

Create a new `Record` entity with the same options.

#### `eName :: String`

The entity name.


---

## Subscription

```haskell
  ent <- Sdk.subscription sdk VNoval
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `createdAt` | `String` | No | When this schedule was created |
| `enabled` | `Bool` | No | Whether this schedule is enabled or not |
| `id` | `String` | No | The ID of the schedule |
| `periodDate` | `String` | No | The date that should be used to calculate when a schedule should run |
| `periodId` | `String` | No | How often a specified action should happen. |
| `records` | `[Value]` | No |  |
| `responseFormat` | `String` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `String` | No | The ShieldConex template reference |
| `updatedAt` | `String` | No | When this record was last updated |

### Operations

#### `eLoad ent match ctrl :: IO Entity`

Load a single entity matching the given criteria. Resolves to the entity, whose record `eDataGet` reads, and raises on error.

```haskell
  ent <- Sdk.subscription sdk VNoval
  match <- jo [("id", VStr "subscription_id"), ("account_id", VStr "account_id")]
  ctrl <- emptyMap
  result <- Sdk.eLoad ent match ctrl
```

#### `eUpdate ent data ctrl :: IO Entity`

Update an existing entity. The data must include the entity `id`. Resolves to the updated entity and raises on error.

```haskell
  ent <- Sdk.subscription sdk VNoval
  d <- jo
    [ ("id", VStr "subscription_id")
    , ("account_id", VStr "account_id")
    ]  -- fields to update
  ctrl <- emptyMap
  result <- Sdk.eUpdate ent d ctrl   -- the ENTITY
  d2 <- Sdk.eDataGet result
```

#### `eRemove ent match ctrl :: IO Entity`

Remove the entity matching the given criteria. Resolves to the entity, marked as deleted (`eDeleted`); it keeps the data it held. Raises on error.

```haskell
  ent <- Sdk.subscription sdk VNoval
  match <- jo [("id", VStr "subscription_id"), ("account_id", VStr "account_id")]
  ctrl <- emptyMap
  result <- Sdk.eRemove ent match ctrl
```

### Common Fields

#### `eDataGet :: IO Value`

Get the entity data.

#### `eDataSet :: Value -> IO ()`

Set the entity data.

#### `eStream :: String -> Value -> Value -> IO [Value]`

Run an operation as a lazy stream of result items.

#### `eMake :: IO Entity`

Create a new `Subscription` entity with the same options.

#### `eName :: String`

The entity name.


---

## ThreeDSecureBrowserAuthenticate

```haskell
  ent <- Sdk.three_d_secure_browser_authenticate sdk VNoval
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `browser` | `Value` | No |  |
| `card` | `Value` | No |  |
| `challenge` | `Value` | No |  |
| `customer` | `Value` | No |  |
| `purchase` | `Value` | No |  |
| `serverTransactionID` | `String` | No | server transaction id |
| `shipping` | `Value` | No |  |
| `status` | `String` | No | 3DS Internal status |
| `threeDSecureChallengeIndicator` | `String` | No |  |
| `threeDSecureId` | `String` | No | 3DSecure transaction id |
| `trace` | `Value` | No |  |

### Operations

#### `eCreate ent data ctrl :: IO Entity`

Create a new entity with the given data. Resolves to the created entity and raises on error.

```haskell
  ent <- Sdk.three_d_secure_browser_authenticate sdk VNoval
  d <- jo
    [ ("account_id", VStr "example_account_id")   -- String
    , ("resource_id", VStr "example_resource_id")   -- String
    ]
  ctrl <- emptyMap
  result <- Sdk.eCreate ent d ctrl   -- the ENTITY
  d2 <- Sdk.eDataGet result
```

### Common Fields

#### `eDataGet :: IO Value`

Get the entity data.

#### `eDataSet :: Value -> IO ()`

Set the entity data.

#### `eStream :: String -> Value -> Value -> IO [Value]`

Run an operation as a lazy stream of result items.

#### `eMake :: IO Entity`

Create a new `ThreeDSecureBrowserAuthenticate` entity with the same options.

#### `eName :: String`

The entity name.


---

## ThreeDSecureBrowserInit

```haskell
  ent <- Sdk.three_d_secure_browser_init sdk VNoval
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `acsResultUrl` | `Value` | No | acs result checker url |
| `acsUrl` | `Value` | No | acs url |
| `cvv` | `String` | No |  |
| `expiry` | `String` | Yes | The expiration date of the card |
| `pan` | `String` | Yes |  |
| `paymentDetailsReference` | `String` | No | This is a reference to your payment details, separate to your Bluefin Payment token reference |
| `serverTransactionID` | `String` | No | server transaction id |
| `status` | `String` | No | 3DS Internal status |
| `threeDSecureData` | `String` | No | Acs method base 64 encoded url and token |
| `threeDSecureId` | `String` | No | 3DSecure transaction id |

### Operations

#### `eCreate ent data ctrl :: IO Entity`

Create a new entity with the given data. Resolves to the created entity and raises on error.

```haskell
  ent <- Sdk.three_d_secure_browser_init sdk VNoval
  d <- jo
    [ ("account_id", VStr "example_account_id")   -- String
    , ("expiry", VStr "example_expiry")   -- String
    , ("pan", VStr "example_pan")   -- String
    ]
  ctrl <- emptyMap
  result <- Sdk.eCreate ent d ctrl   -- the ENTITY
  d2 <- Sdk.eDataGet result
```

### Common Fields

#### `eDataGet :: IO Value`

Get the entity data.

#### `eDataSet :: Value -> IO ()`

Set the entity data.

#### `eStream :: String -> Value -> Value -> IO [Value]`

Run an operation as a lazy stream of result items.

#### `eMake :: IO Entity`

Create a new `ThreeDSecureBrowserInit` entity with the same options.

#### `eName :: String`

The entity name.


---

## TransactionDetail

```haskell
  ent <- Sdk.transaction_detail sdk VNoval
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `amounts` | `Value` | No |  |
| `auth` | `Value` | No |  |
| `card` | `Value` | No | Details about the card used for the transaction |
| `customer` | `Value` | No |  |
| `description` | `String` | No |  |
| `id` | `String` | No | Transaction id. |
| `items` | `[Value]` | No |  |
| `level2` | `Value` | No |  |
| `level3` | `Value` | No |  |
| `overrides` | `Value` | No |  |
| `shippingAddress` | `Value` | No |  |
| `status` | `String` | Yes | The status of the transaction \| Status \| Description \| \| ------------- \| --------------------------------------------- \| \| `APPROVED` \| The transaction was approved \| \| `DECLINED` \| The transaction was declined \| \| `FAILED` \| ??? |
| `timestamp` | `String` | No |  |
| `trace` | `Value` | No |  |

### Operations

#### `eLoad ent match ctrl :: IO Entity`

Load a single entity matching the given criteria. Resolves to the entity, whose record `eDataGet` reads, and raises on error.

```haskell
  ent <- Sdk.transaction_detail sdk VNoval
  match <- jo [("account_id", VStr "account_id"), ("transaction_id", VStr "transaction_id")]
  ctrl <- emptyMap
  result <- Sdk.eLoad ent match ctrl
```

#### `eUpdate ent data ctrl :: IO Entity`

Update an existing entity. Resolves to the updated entity and raises on error.

```haskell
  ent <- Sdk.transaction_detail sdk VNoval
  d <- jo
    [ ("account_id", VStr "account_id")
    , ("transaction_id", VStr "transaction_id")
    ]  -- fields to update
  ctrl <- emptyMap
  result <- Sdk.eUpdate ent d ctrl   -- the ENTITY
  d2 <- Sdk.eDataGet result
```

### Common Fields

#### `eDataGet :: IO Value`

Get the entity data.

#### `eDataSet :: Value -> IO ()`

Set the entity data.

#### `eStream :: String -> Value -> Value -> IO [Value]`

Run an operation as a lazy stream of result items.

#### `eMake :: IO Entity`

Create a new `TransactionDetail` entity with the same options.

#### `eName :: String`

The entity name.


---

## TransactionMeta

```haskell
  ent <- Sdk.transaction_meta sdk VNoval
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `customer` | `Value` | No |  |
| `description` | `String` | No |  |
| `items` | `[Value]` | No |  |
| `level2` | `Value` | No |  |
| `level3` | `Value` | No |  |
| `shippingAddress` | `Value` | No |  |
| `trace` | `Value` | No |  |

### Operations

#### `eCreate ent data ctrl :: IO Entity`

Create a new entity with the given data. Resolves to the created entity and raises on error.

```haskell
  ent <- Sdk.transaction_meta sdk VNoval
  d <- jo
    [ ("account_id", VStr "example_account_id")   -- String
    ]
  ctrl <- emptyMap
  result <- Sdk.eCreate ent d ctrl   -- the ENTITY
  d2 <- Sdk.eDataGet result
```

### Common Fields

#### `eDataGet :: IO Value`

Get the entity data.

#### `eDataSet :: Value -> IO ()`

Set the entity data.

#### `eStream :: String -> Value -> Value -> IO [Value]`

Run an operation as a lazy stream of result items.

#### `eMake :: IO Entity`

Create a new `TransactionMeta` entity with the same options.

#### `eName :: String`

The entity name.


---

## Webhook

```haskell
  ent <- Sdk.webhook sdk VNoval
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `event` | `String` | Yes |  |
| `id` | `String` | No |  |
| `url` | `String` | Yes | Where we should sent a notification about updates |

### Operations

#### `eList ent match ctrl :: IO [Entity]`

List entities matching the given criteria. The match must include `account_id`. Resolves to one entity per record and raises on error.

```haskell
  ent <- Sdk.webhook sdk VNoval
  match <- emptyMap
  ctrl <- emptyMap
  results <- Sdk.eList ent match ctrl   -- one ENTITY per record
  datas <- mapM Sdk.eDataGet results
```

#### `eLoad ent match ctrl :: IO Entity`

Load a single entity matching the given criteria. Resolves to the entity, whose record `eDataGet` reads, and raises on error.

```haskell
  ent <- Sdk.webhook sdk VNoval
  match <- jo [("id", VStr "webhook_id"), ("account_id", VStr "account_id")]
  ctrl <- emptyMap
  result <- Sdk.eLoad ent match ctrl
```

#### `eCreate ent data ctrl :: IO Entity`

Create a new entity with the given data. Resolves to the created entity and raises on error.

```haskell
  ent <- Sdk.webhook sdk VNoval
  d <- jo
    [ ("account_id", VStr "example_account_id")   -- String
    , ("event", VStr "example_event")   -- String
    , ("url", VStr "example_url")   -- String
    ]
  ctrl <- emptyMap
  result <- Sdk.eCreate ent d ctrl   -- the ENTITY
  d2 <- Sdk.eDataGet result
```

#### `eUpdate ent data ctrl :: IO Entity`

Update an existing entity. The data must include the entity `id`. Resolves to the updated entity and raises on error.

```haskell
  ent <- Sdk.webhook sdk VNoval
  d <- jo
    [ ("id", VStr "webhook_id")
    , ("account_id", VStr "account_id")
    ]  -- fields to update
  ctrl <- emptyMap
  result <- Sdk.eUpdate ent d ctrl   -- the ENTITY
  d2 <- Sdk.eDataGet result
```

#### `eRemove ent match ctrl :: IO Entity`

Remove the entity matching the given criteria. Resolves to the entity, marked as deleted (`eDeleted`); it keeps the data it held. Raises on error.

```haskell
  ent <- Sdk.webhook sdk VNoval
  match <- jo [("id", VStr "webhook_id"), ("account_id", VStr "account_id")]
  ctrl <- emptyMap
  result <- Sdk.eRemove ent match ctrl
```

### Common Fields

#### `eDataGet :: IO Value`

Get the entity data.

#### `eDataSet :: Value -> IO ()`

Set the entity data.

#### `eStream :: String -> Value -> Value -> IO [Value]`

Run an operation as a lazy stream of result items.

#### `eMake :: IO Entity`

Create a new `Webhook` entity with the same options.

#### `eName :: String`

The entity name.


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

```haskell
  active <- jo [("active", VBool True)]
  featureCfg <- jo
    [ ("audit", active)
    , ("clienttrack", active)
    , ("debug", active)
    , ("idempotency", active)
    , ("log", active)
    , ("metrics", active)
    , ("paging", active)
    , ("ratelimit", active)
    , ("retry", active)
    , ("telemetry", active)
    , ("test", active)
    , ("timeout", active)
    ]
  opts <- jo [("feature", featureCfg)]
  client <- Sdk.newSdk opts
```

