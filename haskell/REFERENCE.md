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
| `base` | `String` | Base URL for API requests. |
| `prefix` | `String` | URL prefix appended after base. |
| `suffix` | `String` | URL suffix appended after path. |
| `headers` | `Value` | Custom headers for all requests. |
| `feature` | `Value` | Feature configuration. |
| `system` | `Value` | System overrides (e.g. custom fetch). |


### Test constructors

```haskell
client <- Sdk.testSdk0
```

`testSdk :: Value -> Value -> IO Client` constructs a test client with mock
features active (`testSdk0 :: IO Client` for the no-argument form). Pass
`VNoval` for defaults.


### Entity accessors

#### `account_updater :: Client -> Value -> IO Entity`

Construct a `AccountUpdater` entity bound to the client. Pass `VNoval` for no initial options.

#### `account_updater_schedule :: Client -> Value -> IO Entity`

Construct a `AccountUpdaterSchedule` entity bound to the client. Pass `VNoval` for no initial options.

#### `account_updater_schedule_with_result :: Client -> Value -> IO Entity`

Construct a `AccountUpdaterScheduleWithResult` entity bound to the client. Pass `VNoval` for no initial options.

#### `account_updater_subscription_with_result :: Client -> Value -> IO Entity`

Construct a `AccountUpdaterSubscriptionWithResult` entity bound to the client. Pass `VNoval` for no initial options.

#### `account_updater_update :: Client -> Value -> IO Entity`

Construct a `AccountUpdaterUpdate` entity bound to the client. Pass `VNoval` for no initial options.

#### `api_key :: Client -> Value -> IO Entity`

Construct a `ApiKey` entity bound to the client. Pass `VNoval` for no initial options.

#### `apple_pay_merchant_detail :: Client -> Value -> IO Entity`

Construct a `ApplePayMerchantDetail` entity bound to the client. Pass `VNoval` for no initial options.

#### `apple_pay_session :: Client -> Value -> IO Entity`

Construct a `ApplePaySession` entity bound to the client. Pass `VNoval` for no initial options.

#### `dynamic_descriptor :: Client -> Value -> IO Entity`

Construct a `DynamicDescriptor` entity bound to the client. Pass `VNoval` for no initial options.

#### `i_frame_create_instance :: Client -> Value -> IO Entity`

Construct a `IFrameCreateInstance` entity bound to the client. Pass `VNoval` for no initial options.

#### `i_frame_instance :: Client -> Value -> IO Entity`

Construct a `IFrameInstance` entity bound to the client. Pass `VNoval` for no initial options.

#### `iframe :: Client -> Value -> IO Entity`

Construct a `Iframe` entity bound to the client. Pass `VNoval` for no initial options.

#### `init :: Client -> Value -> IO Entity`

Construct a `Init` entity bound to the client. Pass `VNoval` for no initial options.

#### `list_api_key_scopes_entry :: Client -> Value -> IO Entity`

Construct a `ListApiKeyScopesEntry` entity bound to the client. Pass `VNoval` for no initial options.

#### `payment_iframe :: Client -> Value -> IO Entity`

Construct a `PaymentIframe` entity bound to the client. Pass `VNoval` for no initial options.

#### `three_d_secure_auth :: Client -> Value -> IO Entity`

Construct a `ThreeDSecureAuth` entity bound to the client. Pass `VNoval` for no initial options.

#### `three_d_secure_browser_init :: Client -> Value -> IO Entity`

Construct a `ThreeDSecureBrowserInit` entity bound to the client. Pass `VNoval` for no initial options.

#### `three_d_secure_status :: Client -> Value -> IO Entity`

Construct a `ThreeDSecureStatus` entity bound to the client. Pass `VNoval` for no initial options.

#### `transaction_detail :: Client -> Value -> IO Entity`

Construct a `TransactionDetail` entity bound to the client. Pass `VNoval` for no initial options.

#### `webhook :: Client -> Value -> IO Entity`

Construct a `Webhook` entity bound to the client. Pass `VNoval` for no initial options.

### HTTP escape hatches

#### `direct :: Client -> Value -> IO Value` (module `SdkFeatures`)

Make a direct HTTP request to any API endpoint. Returns a result `Value` with
`ok`, `status`, `headers`, and `data` (or `err` on failure). This escape
hatch never raises — branch on `getp result "ok"`.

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

## AccountUpdater

```haskell
  ent <- Sdk.account_updater sdk VNoval
```

### Operations

#### `eRemove ent match ctrl :: IO Entity`

Remove the entity matching the given criteria. Resolves to the ENTITY, marked deleted (`eDeleted`); it keeps the data it held. Raises on error.

```haskell
  ent <- Sdk.account_updater sdk VNoval
  match <- jo [("account_id", VStr "account_id"), ("subscription_id", VStr "subscription_id")]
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

Create a new `AccountUpdater` entity with the same options.

#### `eName :: String`

The entity name.


---

## AccountUpdaterSchedule

```haskell
  ent <- Sdk.account_updater_schedule sdk VNoval
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `enabled` | `Bool` | No | Whether the schedule is enabled or disabled |
| `periodDate` | `String` | No | The date that should be used for calculating when a token should be sent to card_sync |
| `periodId` | `String` | Yes | How often a specified action should happen. |
| `responseFormat` | `String` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `tokens` | `[Value]` | Yes |  |

### Operations

#### `eCreate ent data ctrl :: IO Entity`

Create a new entity with the given data. Resolves to the ENTITY (read the record with `eDataGet`) and raises on error.

```haskell
  ent <- Sdk.account_updater_schedule sdk VNoval
  d <- jo
    [ ("account_id", VStr "example_account_id")   -- String
    , ("periodId", VStr "example_periodId")   -- String
    , ("tokens", VNoval)   -- [Value]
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

Create a new `AccountUpdaterSchedule` entity with the same options.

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
| `cards` | `[Value]` | Yes |  |
| `createdAt` | `String` | Yes | When this record was created |
| `enabled` | `Bool` | No | Whether the schedule is enabled or disabled |
| `expiry` | `String` | No | The card expiration of the record |
| `id` | `String` | Yes | The ID of this record |
| `mostRecentUpdate` | `Value` | No |  |
| `periodDate` | `String` | No | The date that should be used for calculating when a token should be sent to card_sync |
| `periodId` | `String` | Yes | How often a specified action should happen. |
| `responseFormat` | `String` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `token` | `String` | Yes | The token that can be used to fetch the real PAN to be updated |
| `tokens` | `[Value]` | Yes |  |
| `type` | `String` | Yes | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `updatedAt` | `String` | Yes | When this record was updated |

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

#### `eCreate ent data ctrl :: IO Entity`

Create a new entity with the given data. Resolves to the ENTITY (read the record with `eDataGet`) and raises on error.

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
  result <- Sdk.eCreate ent d ctrl   -- the ENTITY
  d2 <- Sdk.eDataGet result
```

#### `eList ent match ctrl :: IO [Entity]`

List entities matching the given criteria. The match is optional — pass an empty map to list all records. Resolves to one ENTITY per record and raises on error.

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

Create a new entity with the given data. Resolves to the ENTITY (read the record with `eDataGet`) and raises on error.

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

#### `eLoad ent match ctrl :: IO Entity`

Load a single entity matching the given criteria. Resolves to the ENTITY (read the record with `eDataGet`) and raises on error.

```haskell
  ent <- Sdk.account_updater_subscription_with_result sdk VNoval
  match <- jo [("account_id", VStr "account_id"), ("subscription_id", VStr "subscription_id")]
  ctrl <- emptyMap
  result <- Sdk.eLoad ent match ctrl
```

#### `eUpdate ent data ctrl :: IO Entity`

Update an existing entity. The data must include the entity `id`. Resolves to the ENTITY (read the record with `eDataGet`) and raises on error.

```haskell
  ent <- Sdk.account_updater_subscription_with_result sdk VNoval
  d <- jo
    [ ("account_id", VStr "account_id")
    , ("subscription_id", VStr "subscription_id")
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

#### `eLoad ent match ctrl :: IO Entity`

Load a single entity matching the given criteria. Resolves to the ENTITY (read the record with `eDataGet`) and raises on error.

```haskell
  ent <- Sdk.account_updater_update sdk VNoval
  match <- jo [("id", VStr "account_updater_update_id"), ("account_id", VStr "account_id")]
  ctrl <- emptyMap
  result <- Sdk.eLoad ent match ctrl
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

#### `eCreate ent data ctrl :: IO Entity`

Create a new entity with the given data. Resolves to the ENTITY (read the record with `eDataGet`) and raises on error.

```haskell
  ent <- Sdk.api_key sdk VNoval
  d <- jo
    [ ("account_id", VStr "example_account_id")   -- String
    ]
  ctrl <- emptyMap
  result <- Sdk.eCreate ent d ctrl   -- the ENTITY
  d2 <- Sdk.eDataGet result
```

#### `eList ent match ctrl :: IO [Entity]`

List entities matching the given criteria. The match is optional — pass an empty map to list all records. Resolves to one ENTITY per record and raises on error.

```haskell
  ent <- Sdk.api_key sdk VNoval
  match <- emptyMap
  ctrl <- emptyMap
  results <- Sdk.eList ent match ctrl   -- one ENTITY per record
  datas <- mapM Sdk.eDataGet results
```

#### `eLoad ent match ctrl :: IO Entity`

Load a single entity matching the given criteria. Resolves to the ENTITY (read the record with `eDataGet`) and raises on error.

```haskell
  ent <- Sdk.api_key sdk VNoval
  match <- jo [("id", VStr "api_key_id"), ("account_id", VStr "account_id")]
  ctrl <- emptyMap
  result <- Sdk.eLoad ent match ctrl
```

#### `eRemove ent match ctrl :: IO Entity`

Remove the entity matching the given criteria. Resolves to the ENTITY, marked deleted (`eDeleted`); it keeps the data it held. Raises on error.

```haskell
  ent <- Sdk.api_key sdk VNoval
  match <- jo [("id", VStr "api_key_id"), ("account_id", VStr "account_id")]
  ctrl <- emptyMap
  result <- Sdk.eRemove ent match ctrl
```

#### `eUpdate ent data ctrl :: IO Entity`

Update an existing entity. The data must include the entity `id`. Resolves to the ENTITY (read the record with `eDataGet`) and raises on error.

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

| Field | list | create |
| --- | --- | --- |
| `domains` | - | - |
| `merchantUrl` | - | Yes |
| `partnerMerchantName` | - | - |
| `payconexAccountId` | - | - |

### Operations

#### `eCreate ent data ctrl :: IO Entity`

Create a new entity with the given data. Resolves to the ENTITY (read the record with `eDataGet`) and raises on error.

```haskell
  ent <- Sdk.apple_pay_merchant_detail sdk VNoval
  d <- jo
    [ ("account_id", VNum 1)   -- Int
    , ("domains", VNoval)   -- [Value]
    , ("merchantUrl", VStr "example_merchantUrl")   -- String
    , ("payconexAccountId", VStr "example_payconexAccountId")   -- String
    ]
  ctrl <- emptyMap
  result <- Sdk.eCreate ent d ctrl   -- the ENTITY
  d2 <- Sdk.eDataGet result
```

#### `eList ent match ctrl :: IO [Entity]`

List entities matching the given criteria. The match is optional — pass an empty map to list all records. Resolves to one ENTITY per record and raises on error.

```haskell
  ent <- Sdk.apple_pay_merchant_detail sdk VNoval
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

Create a new entity with the given data. Resolves to the ENTITY (read the record with `eDataGet`) and raises on error.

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

### Operations

#### `eCreate ent data ctrl :: IO Entity`

Create a new entity with the given data. Resolves to the ENTITY (read the record with `eDataGet`) and raises on error.

```haskell
  ent <- Sdk.dynamic_descriptor sdk VNoval
  d <- jo
    [ ("account_id", VStr "example_account_id")   -- String
    ]
  ctrl <- emptyMap
  result <- Sdk.eCreate ent d ctrl   -- the ENTITY
  d2 <- Sdk.eDataGet result
```

#### `eList ent match ctrl :: IO [Entity]`

List entities matching the given criteria. The match is optional — pass an empty map to list all records. Resolves to one ENTITY per record and raises on error.

```haskell
  ent <- Sdk.dynamic_descriptor sdk VNoval
  match <- emptyMap
  ctrl <- emptyMap
  results <- Sdk.eList ent match ctrl   -- one ENTITY per record
  datas <- mapM Sdk.eDataGet results
```

#### `eLoad ent match ctrl :: IO Entity`

Load a single entity matching the given criteria. Resolves to the ENTITY (read the record with `eDataGet`) and raises on error.

```haskell
  ent <- Sdk.dynamic_descriptor sdk VNoval
  match <- jo [("id", VStr "dynamic_descriptor_id"), ("account_id", VStr "account_id")]
  ctrl <- emptyMap
  result <- Sdk.eLoad ent match ctrl
```

#### `eRemove ent match ctrl :: IO Entity`

Remove the entity matching the given criteria. Resolves to the ENTITY, marked deleted (`eDeleted`); it keeps the data it held. Raises on error.

```haskell
  ent <- Sdk.dynamic_descriptor sdk VNoval
  match <- jo [("id", VStr "dynamic_descriptor_id"), ("account_id", VStr "account_id")]
  ctrl <- emptyMap
  result <- Sdk.eRemove ent match ctrl
```

#### `eUpdate ent data ctrl :: IO Entity`

Update an existing entity. The data must include the entity `id`. Resolves to the ENTITY (read the record with `eDataGet`) and raises on error.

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

## IFrameCreateInstance

```haskell
  ent <- Sdk.i_frame_create_instance sdk VNoval
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `amount` | `String` | No | The amount that the payment iFrame is for |
| `currency` | `String` | No |  |
| `customer` | `Value` | No |  |
| `initializeTransaction` | `Bool` | No | Make a tranaction init in the background |
| `label` | `String` | Yes | A word or short phrase that describes the iframe instance. |
| `language` | `String` | No |  |
| `reference` | `String` | No | Merchant reference. |
| `timeout` | `Double` | No | timeout in seconds |
| `tokens` | `[Value]` | No |  |

### Operations

#### `eCreate ent data ctrl :: IO Entity`

Create a new entity with the given data. Resolves to the ENTITY (read the record with `eDataGet`) and raises on error.

```haskell
  ent <- Sdk.i_frame_create_instance sdk VNoval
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

Create a new `IFrameCreateInstance` entity with the same options.

#### `eName :: String`

The entity name.


---

## IFrameInstance

```haskell
  ent <- Sdk.i_frame_instance sdk VNoval
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `String` | No |  |

### Operations

#### `eLoad ent match ctrl :: IO Entity`

Load a single entity matching the given criteria. Resolves to the ENTITY (read the record with `eDataGet`) and raises on error.

```haskell
  ent <- Sdk.i_frame_instance sdk VNoval
  match <- jo [("id", VStr "i_frame_instance_id"), ("account_id", VStr "account_id"), ("payment_iframe_id", VStr "payment_iframe_id")]
  ctrl <- emptyMap
  result <- Sdk.eLoad ent match ctrl
```

### Common Fields

#### `eDataGet :: IO Value`

Get the entity data.

#### `eDataSet :: Value -> IO ()`

Set the entity data.

#### `eStream :: String -> Value -> Value -> IO [Value]`

Run an operation as a lazy stream of result items.

#### `eMake :: IO Entity`

Create a new `IFrameInstance` entity with the same options.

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

#### `eCreate ent data ctrl :: IO Entity`

Create a new entity with the given data. Resolves to the ENTITY (read the record with `eDataGet`) and raises on error.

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

#### `eList ent match ctrl :: IO [Entity]`

List entities matching the given criteria. The match is optional — pass an empty map to list all records. Resolves to one ENTITY per record and raises on error.

```haskell
  ent <- Sdk.iframe sdk VNoval
  match <- emptyMap
  ctrl <- emptyMap
  results <- Sdk.eList ent match ctrl   -- one ENTITY per record
  datas <- mapM Sdk.eDataGet results
```

#### `eLoad ent match ctrl :: IO Entity`

Load a single entity matching the given criteria. Resolves to the ENTITY (read the record with `eDataGet`) and raises on error.

```haskell
  ent <- Sdk.iframe sdk VNoval
  match <- jo [("account_id", VStr "account_id"), ("iframe_id", VStr "iframe_id")]
  ctrl <- emptyMap
  result <- Sdk.eLoad ent match ctrl
```

#### `eUpdate ent data ctrl :: IO Entity`

Update an existing entity. The data must include the entity `id`. Resolves to the ENTITY (read the record with `eDataGet`) and raises on error.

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

## Init

```haskell
  ent <- Sdk.init sdk VNoval
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `customer` | `Value` | No |  |
| `description` | `String` | No |  |
| `items` | `[Value]` | No |  |
| `level2` | `Value` | No |  |
| `level3` | `Value` | No |  |
| `shippingAddress` | `Value` | Yes |  |
| `trace` | `Value` | No |  |

### Operations

#### `eCreate ent data ctrl :: IO Entity`

Create a new entity with the given data. Resolves to the ENTITY (read the record with `eDataGet`) and raises on error.

```haskell
  ent <- Sdk.init sdk VNoval
  d <- jo
    [ ("account_id", VStr "example_account_id")   -- String
    , ("shippingAddress", VNoval)   -- Value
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

Create a new `Init` entity with the same options.

#### `eName :: String`

The entity name.


---

## ListApiKeyScopesEntry

```haskell
  ent <- Sdk.list_api_key_scopes_entry sdk VNoval
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `category` | `String` | No | Scoped category |
| `description` | `String` | No | A short description for the scope |
| `enabled` | `Bool` | No | Indicates if the scope is enabled. |
| `level` | `Int` | No | The scopes level. |
| `scope` | `String` | No | | **Scope** | **Description** | |---------------------------------------|------------------------------------| | `pcx:account_updater:results:read` |View Account Updater results | | `pcx:account_updater:schedules:create` |Create an Account… |

### Operations

#### `eList ent match ctrl :: IO [Entity]`

List entities matching the given criteria. The match is optional — pass an empty map to list all records. Resolves to one ENTITY per record and raises on error.

```haskell
  ent <- Sdk.list_api_key_scopes_entry sdk VNoval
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

Create a new `ListApiKeyScopesEntry` entity with the same options.

#### `eName :: String`

The entity name.


---

## PaymentIframe

```haskell
  ent <- Sdk.payment_iframe sdk VNoval
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `String` | No |  |

### Operations

#### `eRemove ent match ctrl :: IO Entity`

Remove the entity matching the given criteria. Resolves to the ENTITY, marked deleted (`eDeleted`); it keeps the data it held. Raises on error.

```haskell
  ent <- Sdk.payment_iframe sdk VNoval
  match <- jo [("account_id", VStr "account_id"), ("id", VStr "id")]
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

Create a new `PaymentIframe` entity with the same options.

#### `eName :: String`

The entity name.


---

## ThreeDSecureAuth

```haskell
  ent <- Sdk.three_d_secure_auth sdk VNoval
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `browser` | `Value` | Yes |  |
| `card` | `Value` | Yes |  |
| `customer` | `Value` | No |  |
| `form` | `Value` | No |  |
| `purchase` | `Value` | Yes |  |
| `responseCode` | `String` | No | Response code |
| `responseMessage` | `String` | No | Response Message |
| `shipping` | `Value` | Yes |  |
| `threeDSecureChallengeIndicator` | `String` | No |  |
| `trace` | `Value` | No |  |
| `transactionID` | `String` | No | 3D Secure Id |

### Operations

#### `eCreate ent data ctrl :: IO Entity`

Create a new entity with the given data. Resolves to the ENTITY (read the record with `eDataGet`) and raises on error.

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

Create a new `ThreeDSecureAuth` entity with the same options.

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
| `acsResultUrl` | `String` | No | acs result checker url |
| `acsUrl` | `String` | No | acs url |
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

Create a new entity with the given data. Resolves to the ENTITY (read the record with `eDataGet`) and raises on error.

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

## ThreeDSecureStatus

```haskell
  ent <- Sdk.three_d_secure_status sdk VNoval
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `error` | `Value` | No |  |
| `info` | `Value` | No |  |
| `serverTransactionID` | `String` | No | server transaction id |
| `status` | `String` | No | 3DS Internal status |
| `threeDSecure` | `Value` | No |  |
| `threeDSecureId` | `String` | No | 3DSecure transaction id |

### Operations

#### `eLoad ent match ctrl :: IO Entity`

Load a single entity matching the given criteria. Resolves to the ENTITY (read the record with `eDataGet`) and raises on error.

```haskell
  ent <- Sdk.three_d_secure_status sdk VNoval
  match <- jo [("3_d_id", VStr "3_d_id"), ("account_id", VStr "account_id")]
  ctrl <- emptyMap
  result <- Sdk.eLoad ent match ctrl
```

### Common Fields

#### `eDataGet :: IO Value`

Get the entity data.

#### `eDataSet :: Value -> IO ()`

Set the entity data.

#### `eStream :: String -> Value -> Value -> IO [Value]`

Run an operation as a lazy stream of result items.

#### `eMake :: IO Entity`

Create a new `ThreeDSecureStatus` entity with the same options.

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
| `amounts` | `Value` | Yes |  |
| `auth` | `Value` | Yes |  |
| `card` | `Value` | No | Details about the card used for the transaction |
| `customer` | `Value` | No |  |
| `description` | `String` | No |  |
| `id` | `String` | No | Transaction id. |
| `items` | `[Value]` | No |  |
| `level2` | `Value` | No |  |
| `level3` | `Value` | No |  |
| `overrides` | `Value` | No |  |
| `shippingAddress` | `Value` | Yes |  |
| `status` | `String` | Yes | The status of the transaction | Status | Description | | ------------- | --------------------------------------------- | | `APPROVED` | The transaction was approved | | `DECLINED` | The transaction was declined | | `FAILED` | ??? |
| `timestamp` | `String` | No |  |
| `trace` | `Value` | No |  |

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

#### `eLoad ent match ctrl :: IO Entity`

Load a single entity matching the given criteria. Resolves to the ENTITY (read the record with `eDataGet`) and raises on error.

```haskell
  ent <- Sdk.transaction_detail sdk VNoval
  match <- jo [("account_id", VStr "account_id"), ("transaction_id", VStr "transaction_id")]
  ctrl <- emptyMap
  result <- Sdk.eLoad ent match ctrl
```

#### `eUpdate ent data ctrl :: IO Entity`

Update an existing entity. The data must include the entity `id`. Resolves to the ENTITY (read the record with `eDataGet`) and raises on error.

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

#### `eCreate ent data ctrl :: IO Entity`

Create a new entity with the given data. Resolves to the ENTITY (read the record with `eDataGet`) and raises on error.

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

#### `eList ent match ctrl :: IO [Entity]`

List entities matching the given criteria. The match is optional — pass an empty map to list all records. Resolves to one ENTITY per record and raises on error.

```haskell
  ent <- Sdk.webhook sdk VNoval
  match <- emptyMap
  ctrl <- emptyMap
  results <- Sdk.eList ent match ctrl   -- one ENTITY per record
  datas <- mapM Sdk.eDataGet results
```

#### `eLoad ent match ctrl :: IO Entity`

Load a single entity matching the given criteria. Resolves to the ENTITY (read the record with `eDataGet`) and raises on error.

```haskell
  ent <- Sdk.webhook sdk VNoval
  match <- jo [("id", VStr "webhook_id"), ("account_id", VStr "account_id")]
  ctrl <- emptyMap
  result <- Sdk.eLoad ent match ctrl
```

#### `eRemove ent match ctrl :: IO Entity`

Remove the entity matching the given criteria. Resolves to the ENTITY, marked deleted (`eDeleted`); it keeps the data it held. Raises on error.

```haskell
  ent <- Sdk.webhook sdk VNoval
  match <- jo [("id", VStr "webhook_id"), ("account_id", VStr "account_id")]
  ctrl <- emptyMap
  result <- Sdk.eRemove ent match ctrl
```

#### `eUpdate ent data ctrl :: IO Entity`

Update an existing entity. The data must include the entity `id`. Resolves to the ENTITY (read the record with `eDataGet`) and raises on error.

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
| `audit` | 0.0.1 | Structured audit trail of operations |
| `clienttrack` | 0.0.1 | Client identity and per-request correlation headers |
| `debug` | 0.0.1 | Request/response capture ring buffer for debugging |
| `idempotency` | 0.0.1 | Idempotency keys for safe retries of mutating operations |
| `log` | 0.0.1 | Structured request and response logging |
| `metrics` | 0.0.1 | Statistics capture: per-operation counters and latency |
| `paging` | 0.0.1 | Pagination signals for list operations |
| `ratelimit` | 0.0.1 | Client-side rate limiting via a token bucket |
| `retry` | 0.0.1 | Automatic retry of transient failures with exponential backoff |
| `telemetry` | 0.0.1 | Distributed tracing spans with W3C trace-context propagation |
| `test` | 0.0.1 | In-memory mock transport for testing without a live server |
| `timeout` | 0.0.1 | Per-request timeout with transport abort |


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

