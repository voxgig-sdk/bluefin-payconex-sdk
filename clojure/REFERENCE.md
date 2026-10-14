# BluefinPayconex Clojure SDK Reference

Complete API reference for the BluefinPayconex Clojure SDK.


## Client

### make-sdk

```clojure
(require '[sdk.api :as api]
         '[voxgig.struct :as vs])

(def client (api/make-sdk options))
```

Create a new SDK client instance. `options` is a `voxgig.struct` map.

**Options:**

| Key | Type | Description |
| --- | --- | --- |
| `apikey` | `string` | API key for authentication. |
| `base` | `string` | Base URL for API requests. |
| `prefix` | `string` | URL prefix appended after base. |
| `suffix` | `string` | URL suffix appended after path. |
| `headers` | `map` | Custom headers for all requests. |
| `feature` | `map` | Feature configuration. |
| `system` | `map` | System overrides (e.g. custom fetch). |


### Test client

#### `(api/test-sdk testopts sdkopts)`

Create a test client with mock features active. Both arguments may be `nil`.

```clojure
(def client (api/test-sdk nil nil))
```


### Client functions

#### `(api/account_updater client data)`

Create a new `AccountUpdater` entity instance. Pass `nil` for no initial data.

#### `(api/account_updater_schedule client data)`

Create a new `AccountUpdaterSchedule` entity instance. Pass `nil` for no initial data.

#### `(api/account_updater_schedule_with_result client data)`

Create a new `AccountUpdaterScheduleWithResult` entity instance. Pass `nil` for no initial data.

#### `(api/account_updater_subscription_with_result client data)`

Create a new `AccountUpdaterSubscriptionWithResult` entity instance. Pass `nil` for no initial data.

#### `(api/account_updater_update client data)`

Create a new `AccountUpdaterUpdate` entity instance. Pass `nil` for no initial data.

#### `(api/api_key client data)`

Create a new `ApiKey` entity instance. Pass `nil` for no initial data.

#### `(api/apple_pay_merchant_detail client data)`

Create a new `ApplePayMerchantDetail` entity instance. Pass `nil` for no initial data.

#### `(api/apple_pay_session client data)`

Create a new `ApplePaySession` entity instance. Pass `nil` for no initial data.

#### `(api/dynamic_descriptor client data)`

Create a new `DynamicDescriptor` entity instance. Pass `nil` for no initial data.

#### `(api/i_frame_create_instance client data)`

Create a new `IFrameCreateInstance` entity instance. Pass `nil` for no initial data.

#### `(api/i_frame_instance client data)`

Create a new `IFrameInstance` entity instance. Pass `nil` for no initial data.

#### `(api/iframe client data)`

Create a new `Iframe` entity instance. Pass `nil` for no initial data.

#### `(api/init client data)`

Create a new `Init` entity instance. Pass `nil` for no initial data.

#### `(api/list_api_key_scopes_entry client data)`

Create a new `ListApiKeyScopesEntry` entity instance. Pass `nil` for no initial data.

#### `(api/payment_iframe client data)`

Create a new `PaymentIframe` entity instance. Pass `nil` for no initial data.

#### `(api/three_d_secure_auth client data)`

Create a new `ThreeDSecureAuth` entity instance. Pass `nil` for no initial data.

#### `(api/three_d_secure_browser_init client data)`

Create a new `ThreeDSecureBrowserInit` entity instance. Pass `nil` for no initial data.

#### `(api/three_d_secure_status client data)`

Create a new `ThreeDSecureStatus` entity instance. Pass `nil` for no initial data.

#### `(api/transaction_detail client data)`

Create a new `TransactionDetail` entity instance. Pass `nil` for no initial data.

#### `(api/webhook client data)`

Create a new `Webhook` entity instance. Pass `nil` for no initial data.

#### `(api/options-map client) -> map`

Return a deep copy of the current SDK options.

#### `(api/get-utility client) -> utility`

Return a copy of the SDK utility object.

#### `(api/direct client fetchargs) -> map`

Make a direct HTTP request to any API endpoint. Returns a result `map` with `ok`, `status`, `headers`, and `data` (or `err` on failure). This escape hatch never raises — branch on `(vs/getprop result "ok")`.

**Fetch args:**

| Key | Type | Description |
| --- | --- | --- |
| `path` | `string` | URL path with optional `{param}` placeholders. |
| `method` | `string` | HTTP method (default: `"GET"`). |
| `params` | `map` | Path parameter values. |
| `query` | `map` | Query string parameters. |
| `headers` | `map` | Request headers (merged with defaults). |
| `body` | `any` | Request body (maps are JSON-serialized). |

**Returns:** a result `map`.

#### `(api/prepare client fetchargs) -> map`

Prepare a fetch definition without sending. Returns the `fetchdef` and raises on error.


---

## AccountUpdater

```clojure
(require '[sdk.entity.account_updater :as e-account_updater])

(def account_updater (api/account_updater client nil))
```

### Operations

#### `(remove ent reqmatch ctrl) -> entity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```clojure
(def result (e-account_updater/remove (api/account_updater client nil) (vs/jm "account_id" "account_id" "subscription_id" "subscription_id") nil))
```

### Common Members

State accessors are stored on the entity map and called via keyword lookup.

#### `((:data-get ent)) -> map`

Get the entity data.

#### `((:data-set ent) data)`

Set the entity data.

#### `((:match-get ent)) -> map`

Get the entity match criteria.

#### `((:match-set ent) match)`

Set the entity match criteria.

#### `((:make ent)) -> entity`

Create a new `AccountUpdater` entity instance with the same options.

#### `((:get-name ent)) -> string`

Return the entity name.


---

## AccountUpdaterSchedule

```clojure
(require '[sdk.entity.account_updater_schedule :as e-account_updater_schedule])

(def account_updater_schedule (api/account_updater_schedule client nil))
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `enabled` | `boolean` | No | Whether the schedule is enabled or disabled |
| `periodDate` | `string` | No | The date that should be used for calculating when a token should be sent to card_sync |
| `periodId` | `string` | Yes | How often a specified action should happen. |
| `responseFormat` | `string` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `tokens` | `vector` | Yes |  |

### Operations

#### `(create ent reqdata ctrl) -> entity`

Create a new entity with the given data. Returns the created entity and raises on error.

```clojure
(def result
  (e-account_updater_schedule/create (api/account_updater_schedule client nil)
    (vs/jm
      "account_id" "example_account_id"  ;; string
      "periodId" "example_periodId"  ;; string
      "tokens" (vs/jt)  ;; vector
      )
    nil))
```

### Common Members

State accessors are stored on the entity map and called via keyword lookup.

#### `((:data-get ent)) -> map`

Get the entity data.

#### `((:data-set ent) data)`

Set the entity data.

#### `((:match-get ent)) -> map`

Get the entity match criteria.

#### `((:match-set ent) match)`

Set the entity match criteria.

#### `((:make ent)) -> entity`

Create a new `AccountUpdaterSchedule` entity instance with the same options.

#### `((:get-name ent)) -> string`

Return the entity name.


---

## AccountUpdaterScheduleWithResult

```clojure
(require '[sdk.entity.account_updater_schedule_with_result :as e-account_updater_schedule_with_result])

(def account_updater_schedule_with_result (api/account_updater_schedule_with_result client nil))
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `cards` | `vector` | Yes |  |
| `createdAt` | `string` | Yes | When this record was created |
| `enabled` | `boolean` | No | Whether the schedule is enabled or disabled |
| `expiry` | `string` | No | The card expiration of the record |
| `id` | `string` | Yes | The ID of this record |
| `mostRecentUpdate` | `map` | No |  |
| `periodDate` | `string` | No | The date that should be used for calculating when a token should be sent to card_sync |
| `periodId` | `string` | Yes | How often a specified action should happen. |
| `responseFormat` | `string` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `token` | `string` | Yes | The token that can be used to fetch the real PAN to be updated |
| `tokens` | `vector` | Yes |  |
| `type` | `string` | Yes | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `updatedAt` | `string` | Yes | When this record was updated |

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

#### `(create ent reqdata ctrl) -> entity`

Create a new entity with the given data. Returns the created entity and raises on error.

```clojure
(def result
  (e-account_updater_schedule_with_result/create (api/account_updater_schedule_with_result client nil)
    (vs/jm
      "account_id" "example_account_id"  ;; string
      "cards" (vs/jt)  ;; vector
      "createdAt" "example_createdAt"  ;; string
      "id" "example_id"  ;; string
      "periodId" "example_periodId"  ;; string
      "token" "example_token"  ;; string
      "tokens" (vs/jt)  ;; vector
      "type" "example_type"  ;; string
      "updatedAt" "example_updatedAt"  ;; string
      )
    nil))
```

#### `(list ent reqmatch ctrl) -> vector`

List entities matching the given criteria. The match is optional — call with `nil` to list all records. Returns a vector of entities, one per record, and raises on error.

```clojure
(doseq [account_updater_schedule_with_result (e-account_updater_schedule_with_result/list (api/account_updater_schedule_with_result client nil) (vs/jm "account_id" "example" "schedule_id" "example") nil)]
  (println ((:data-get account_updater_schedule_with_result))))
```

### Common Members

State accessors are stored on the entity map and called via keyword lookup.

#### `((:data-get ent)) -> map`

Get the entity data.

#### `((:data-set ent) data)`

Set the entity data.

#### `((:match-get ent)) -> map`

Get the entity match criteria.

#### `((:match-set ent) match)`

Set the entity match criteria.

#### `((:make ent)) -> entity`

Create a new `AccountUpdaterScheduleWithResult` entity instance with the same options.

#### `((:get-name ent)) -> string`

Return the entity name.


---

## AccountUpdaterSubscriptionWithResult

```clojure
(require '[sdk.entity.account_updater_subscription_with_result :as e-account_updater_subscription_with_result])

(def account_updater_subscription_with_result (api/account_updater_subscription_with_result client nil))
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `account_updater_pan_updates` | `vector` | No | Details about the subscription to create |
| `account_updater_shieldconex_updates` | `vector` | No | Details about the records to add to the existing subscription |
| `account_updater_token_updates` | `vector` | No | Details about the subscription to create |
| `createdAt` | `string` | No | When this schedule was created |
| `enabled` | `boolean` | No | Whether this schedule is enabled or not |
| `id` | `string` | No | The ID of the schedule |
| `periodDate` | `string` | No | The date that should be used to calculate when a schedule should run |
| `periodId` | `string` | No | How often a specified action should happen. |
| `records` | `vector` | No |  |
| `responseFormat` | `string` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `string` | No | The ShieldConex template reference |
| `updatedAt` | `string` | No | When this record was last updated |

### Operations

#### `(create ent reqdata ctrl) -> entity`

Create a new entity with the given data. Returns the created entity and raises on error.

```clojure
(def result
  (e-account_updater_subscription_with_result/create (api/account_updater_subscription_with_result client nil)
    (vs/jm
      "account_id" "example_account_id"  ;; string
      "subscription_id" "example_subscription_id"  ;; string
      )
    nil))
```

#### `(load ent reqmatch ctrl) -> entity`

Load a single entity matching the given criteria. Returns the entity, whose record `((:data-get ent))` reads, and raises on error.

```clojure
(def result (e-account_updater_subscription_with_result/load (api/account_updater_subscription_with_result client nil) (vs/jm "account_id" "account_id" "subscription_id" "subscription_id") nil))
```

#### `(update ent reqdata ctrl) -> entity`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and raises on error.

```clojure
(def result
  (e-account_updater_subscription_with_result/update (api/account_updater_subscription_with_result client nil)
    (vs/jm
      "account_id" "account_id"
      "subscription_id" "subscription_id"
      ;; Fields to update
      )
    nil))
```

### Common Members

State accessors are stored on the entity map and called via keyword lookup.

#### `((:data-get ent)) -> map`

Get the entity data.

#### `((:data-set ent) data)`

Set the entity data.

#### `((:match-get ent)) -> map`

Get the entity match criteria.

#### `((:match-set ent) match)`

Set the entity match criteria.

#### `((:make ent)) -> entity`

Create a new `AccountUpdaterSubscriptionWithResult` entity instance with the same options.

#### `((:get-name ent)) -> string`

Return the entity name.


---

## AccountUpdaterUpdate

```clojure
(require '[sdk.entity.account_updater_update :as e-account_updater_update])

(def account_updater_update (api/account_updater_update client nil))
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `accountUpdaterScheduleRecordId` | `string` | No | The Account Updater Schedule record associated with this update |
| `format` | `string` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `id` | `string` | No | The ID of this specific update |
| `newExpiry` | `string` | No | The new expiry that was fetched from the Account Updater |
| `newToken` | `string` | No | The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, or a raw PAN, depending on the requested format) |
| `oldExpiry` | `string` | No | The old expiry from before the update happened |
| `oldToken` | `string` | No | The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, depending on how the schedule was created) |
| `recurringSchedules` | `vector` | No | The list of PayConex recurring schedules associated with this update |
| `status` | `string` | No | The status that was returned for a specific update request from the AccountUpdater Service. |
| `updateId` | `string` | No | The ID linking updates together |
| `updatedAt` | `string` | No | The time that the record was updated at |

### Operations

#### `(load ent reqmatch ctrl) -> entity`

Load a single entity matching the given criteria. Returns the entity, whose record `((:data-get ent))` reads, and raises on error.

```clojure
(def result (e-account_updater_update/load (api/account_updater_update client nil) (vs/jm "id" "account_updater_update_id" "account_id" "account_id") nil))
```

### Common Members

State accessors are stored on the entity map and called via keyword lookup.

#### `((:data-get ent)) -> map`

Get the entity data.

#### `((:data-set ent) data)`

Set the entity data.

#### `((:match-get ent)) -> map`

Get the entity match criteria.

#### `((:match-set ent) match)`

Set the entity match criteria.

#### `((:make ent)) -> entity`

Create a new `AccountUpdaterUpdate` entity instance with the same options.

#### `((:get-name ent)) -> string`

Return the entity name.


---

## ApiKey

```clojure
(require '[sdk.entity.api_key :as e-api_key])

(def api_key (api/api_key client nil))
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `accounts` | `vector` | No |  |
| `enabled` | `boolean` | No | Indicates if the key is enabled. |
| `expiresAt` | `string` | No | Timestamp at which point this API Key will expire. |
| `expiresIn` | `string` | No | How long this key should live for. |
| `id` | `string` | No | The ID of this APIKey |
| `label` | `string` | No | A word or short phrase that describes an API Key. |
| `methods` | `vector` | No |  |
| `scopes` | `vector` | No |  |
| `secret` | `string` | No | Secret Key. |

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

#### `(create ent reqdata ctrl) -> entity`

Create a new entity with the given data. Returns the created entity and raises on error.

```clojure
(def result
  (e-api_key/create (api/api_key client nil)
    (vs/jm
      "account_id" "example_account_id"  ;; string
      )
    nil))
```

#### `(list ent reqmatch ctrl) -> vector`

List entities matching the given criteria. The match is optional — call with `nil` to list all records. Returns a vector of entities, one per record, and raises on error.

```clojure
(doseq [api_key (e-api_key/list (api/api_key client nil) (vs/jm "account_id" "example") nil)]
  (println ((:data-get api_key))))
```

#### `(load ent reqmatch ctrl) -> entity`

Load a single entity matching the given criteria. Returns the entity, whose record `((:data-get ent))` reads, and raises on error.

```clojure
(def result (e-api_key/load (api/api_key client nil) (vs/jm "id" "api_key_id" "account_id" "account_id") nil))
```

#### `(remove ent reqmatch ctrl) -> entity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```clojure
(def result (e-api_key/remove (api/api_key client nil) (vs/jm "id" "api_key_id" "account_id" "account_id") nil))
```

#### `(update ent reqdata ctrl) -> entity`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and raises on error.

```clojure
(def result
  (e-api_key/update (api/api_key client nil)
    (vs/jm
      "id" "api_key_id"
      "account_id" "account_id"
      ;; Fields to update
      )
    nil))
```

### Common Members

State accessors are stored on the entity map and called via keyword lookup.

#### `((:data-get ent)) -> map`

Get the entity data.

#### `((:data-set ent) data)`

Set the entity data.

#### `((:match-get ent)) -> map`

Get the entity match criteria.

#### `((:match-set ent) match)`

Set the entity match criteria.

#### `((:make ent)) -> entity`

Create a new `ApiKey` entity instance with the same options.

#### `((:get-name ent)) -> string`

Return the entity name.


---

## ApplePayMerchantDetail

```clojure
(require '[sdk.entity.apple_pay_merchant_detail :as e-apple_pay_merchant_detail])

(def apple_pay_merchant_detail (api/apple_pay_merchant_detail client nil))
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `domains` | `vector` | Yes | The list of domains registered with ApplePay |
| `merchantUrl` | `string` | Yes | The Merchant URL |
| `partnerMerchantName` | `string` | No | The display name of the merchant |
| `payconexAccountId` | `string` | Yes | The Account ID of the account that made the request |

### Field Usage by Operation

| Field | list | create |
| --- | --- | --- |
| `domains` | - | - |
| `merchantUrl` | - | Yes |
| `partnerMerchantName` | - | - |
| `payconexAccountId` | - | - |

### Operations

#### `(create ent reqdata ctrl) -> entity`

Create a new entity with the given data. Returns the created entity and raises on error.

```clojure
(def result
  (e-apple_pay_merchant_detail/create (api/apple_pay_merchant_detail client nil)
    (vs/jm
      "account_id" 1  ;; long
      "domains" (vs/jt)  ;; vector
      "merchantUrl" "example_merchantUrl"  ;; string
      "payconexAccountId" "example_payconexAccountId"  ;; string
      )
    nil))
```

#### `(list ent reqmatch ctrl) -> vector`

List entities matching the given criteria. The match is optional — call with `nil` to list all records. Returns a vector of entities, one per record, and raises on error.

```clojure
(doseq [apple_pay_merchant_detail (e-apple_pay_merchant_detail/list (api/apple_pay_merchant_detail client nil) (vs/jm "account_id" 1) nil)]
  (println ((:data-get apple_pay_merchant_detail))))
```

### Common Members

State accessors are stored on the entity map and called via keyword lookup.

#### `((:data-get ent)) -> map`

Get the entity data.

#### `((:data-set ent) data)`

Set the entity data.

#### `((:match-get ent)) -> map`

Get the entity match criteria.

#### `((:match-set ent) match)`

Set the entity match criteria.

#### `((:make ent)) -> entity`

Create a new `ApplePayMerchantDetail` entity instance with the same options.

#### `((:get-name ent)) -> string`

Return the entity name.


---

## ApplePaySession

```clojure
(require '[sdk.entity.apple_pay_session :as e-apple_pay_session])

(def apple_pay_session (api/apple_pay_session client nil))
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `displayName` | `string` | No | The name that will be printed on the button |
| `display_name` | `string` | No | The name to be displayed on the payment sheet |
| `domainName` | `string` | No | The domain that requested the payment session |
| `epochTimestamp` | `long` | No | The timestamp for when the session was requested |
| `expiresAt` | `long` | No | When the session expires |
| `merchantIdentifier` | `string` | No | The Base64 representation of the merhchant identifier |
| `merchantSessionIdentifier` | `string` | No | The identifier for the current session |
| `nonce` | `long` | No | A unique nonce |
| `operationalAnalyticsIdentifier` | `string` | No | Identifier for Apple Analytics |
| `referrer` | `string` | Yes | The domain that the button will be loaded on |
| `retries` | `long` | No | The number of retries |
| `signature` | `string` | No | The signature returned by Apple |

### Operations

#### `(create ent reqdata ctrl) -> entity`

Create a new entity with the given data. Returns the created entity and raises on error.

```clojure
(def result
  (e-apple_pay_session/create (api/apple_pay_session client nil)
    (vs/jm
      "account_id" 1  ;; long
      "referrer" "example_referrer"  ;; string
      )
    nil))
```

### Common Members

State accessors are stored on the entity map and called via keyword lookup.

#### `((:data-get ent)) -> map`

Get the entity data.

#### `((:data-set ent) data)`

Set the entity data.

#### `((:match-get ent)) -> map`

Get the entity match criteria.

#### `((:match-set ent) match)`

Set the entity match criteria.

#### `((:make ent)) -> entity`

Create a new `ApplePaySession` entity instance with the same options.

#### `((:get-name ent)) -> string`

Return the entity name.


---

## DynamicDescriptor

```clojure
(require '[sdk.entity.dynamic_descriptor :as e-dynamic_descriptor])

(def dynamic_descriptor (api/dynamic_descriptor client nil))
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `city` | `string` | No | City for the dynamic descriptor |
| `descriptor` | `string` | No | Descriptor content |
| `id` | `string` | No | The Alphanumeric ID of the dynamic descriptor |
| `name` | `string` | No | Name of the dynamic descriptor |
| `state` | `string` | No |  |

### Field Usage by Operation

| Field | load | list | create | update | remove |
| --- | --- | --- | --- | --- | --- |
| `city` | - | - | Yes | - | - |
| `descriptor` | - | - | Yes | - | - |
| `id` | - | - | - | - | - |
| `name` | - | - | Yes | - | - |
| `state` | - | - | Yes | - | - |

### Operations

#### `(create ent reqdata ctrl) -> entity`

Create a new entity with the given data. Returns the created entity and raises on error.

```clojure
(def result
  (e-dynamic_descriptor/create (api/dynamic_descriptor client nil)
    (vs/jm
      "account_id" "example_account_id"  ;; string
      )
    nil))
```

#### `(list ent reqmatch ctrl) -> vector`

List entities matching the given criteria. The match is optional — call with `nil` to list all records. Returns a vector of entities, one per record, and raises on error.

```clojure
(doseq [dynamic_descriptor (e-dynamic_descriptor/list (api/dynamic_descriptor client nil) (vs/jm "account_id" "example") nil)]
  (println ((:data-get dynamic_descriptor))))
```

#### `(load ent reqmatch ctrl) -> entity`

Load a single entity matching the given criteria. Returns the entity, whose record `((:data-get ent))` reads, and raises on error.

```clojure
(def result (e-dynamic_descriptor/load (api/dynamic_descriptor client nil) (vs/jm "id" "dynamic_descriptor_id" "account_id" "account_id") nil))
```

#### `(remove ent reqmatch ctrl) -> entity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```clojure
(def result (e-dynamic_descriptor/remove (api/dynamic_descriptor client nil) (vs/jm "id" "dynamic_descriptor_id" "account_id" "account_id") nil))
```

#### `(update ent reqdata ctrl) -> entity`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and raises on error.

```clojure
(def result
  (e-dynamic_descriptor/update (api/dynamic_descriptor client nil)
    (vs/jm
      "id" "dynamic_descriptor_id"
      "account_id" "account_id"
      ;; Fields to update
      )
    nil))
```

### Common Members

State accessors are stored on the entity map and called via keyword lookup.

#### `((:data-get ent)) -> map`

Get the entity data.

#### `((:data-set ent) data)`

Set the entity data.

#### `((:match-get ent)) -> map`

Get the entity match criteria.

#### `((:match-set ent) match)`

Set the entity match criteria.

#### `((:make ent)) -> entity`

Create a new `DynamicDescriptor` entity instance with the same options.

#### `((:get-name ent)) -> string`

Return the entity name.


---

## IFrameCreateInstance

```clojure
(require '[sdk.entity.i_frame_create_instance :as e-i_frame_create_instance])

(def i_frame_create_instance (api/i_frame_create_instance client nil))
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `amount` | `string` | No | The amount that the payment iFrame is for |
| `currency` | `string` | No |  |
| `customer` | `map` | No |  |
| `initializeTransaction` | `boolean` | No | Make a tranaction init in the background |
| `label` | `string` | Yes | A word or short phrase that describes the iframe instance. |
| `language` | `string` | No |  |
| `reference` | `string` | No | Merchant reference. |
| `timeout` | `double` | No | timeout in seconds |
| `tokens` | `vector` | No |  |

### Operations

#### `(create ent reqdata ctrl) -> entity`

Create a new entity with the given data. Returns the created entity and raises on error.

```clojure
(def result
  (e-i_frame_create_instance/create (api/i_frame_create_instance client nil)
    (vs/jm
      "account_id" "example_account_id"  ;; string
      "payment_iframe_id" "example_payment_iframe_id"  ;; string
      "label" "example_label"  ;; string
      )
    nil))
```

### Common Members

State accessors are stored on the entity map and called via keyword lookup.

#### `((:data-get ent)) -> map`

Get the entity data.

#### `((:data-set ent) data)`

Set the entity data.

#### `((:match-get ent)) -> map`

Get the entity match criteria.

#### `((:match-set ent) match)`

Set the entity match criteria.

#### `((:make ent)) -> entity`

Create a new `IFrameCreateInstance` entity instance with the same options.

#### `((:get-name ent)) -> string`

Return the entity name.


---

## IFrameInstance

```clojure
(require '[sdk.entity.i_frame_instance :as e-i_frame_instance])

(def i_frame_instance (api/i_frame_instance client nil))
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `string` | No |  |

### Operations

#### `(load ent reqmatch ctrl) -> entity`

Load a single entity matching the given criteria. Returns the entity, whose record `((:data-get ent))` reads, and raises on error.

```clojure
(def result (e-i_frame_instance/load (api/i_frame_instance client nil) (vs/jm "id" "i_frame_instance_id" "account_id" "account_id" "payment_iframe_id" "payment_iframe_id") nil))
```

### Common Members

State accessors are stored on the entity map and called via keyword lookup.

#### `((:data-get ent)) -> map`

Get the entity data.

#### `((:data-set ent) data)`

Set the entity data.

#### `((:match-get ent)) -> map`

Get the entity match criteria.

#### `((:match-set ent) match)`

Set the entity match criteria.

#### `((:make ent)) -> entity`

Create a new `IFrameInstance` entity instance with the same options.

#### `((:get-name ent)) -> string`

Return the entity name.


---

## Iframe

```clojure
(require '[sdk.entity.iframe :as e-iframe])

(def iframe (api/iframe client nil))
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `achSettings` | `map` | No |  |
| `allowedParentDomains` | `vector` | Yes | Only load the iframe if the parent page's domain matches one of the values. |
| `allowedPaymentMethods` | `vector` | Yes |  |
| `cardSettings` | `map` | No |  |
| `clickToPaySettings` | `map` | No | Settings for Click to Pay |
| `currency` | `string` | No |  |
| `id` | `string` | No |  |
| `label` | `string` | Yes | A word or short phrase that describes the iframe instance. |
| `language` | `string` | No | The language to render the payment form in |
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

#### `(create ent reqdata ctrl) -> entity`

Create a new entity with the given data. Returns the created entity and raises on error.

```clojure
(def result
  (e-iframe/create (api/iframe client nil)
    (vs/jm
      "account_id" "example_account_id"  ;; string
      "allowedParentDomains" (vs/jt)  ;; vector
      "allowedPaymentMethods" (vs/jt)  ;; vector
      "label" "example_label"  ;; string
      )
    nil))
```

#### `(list ent reqmatch ctrl) -> vector`

List entities matching the given criteria. The match is optional — call with `nil` to list all records. Returns a vector of entities, one per record, and raises on error.

```clojure
(doseq [iframe (e-iframe/list (api/iframe client nil) (vs/jm "account_id" "example") nil)]
  (println ((:data-get iframe))))
```

#### `(load ent reqmatch ctrl) -> entity`

Load a single entity matching the given criteria. Returns the entity, whose record `((:data-get ent))` reads, and raises on error.

```clojure
(def result (e-iframe/load (api/iframe client nil) (vs/jm "account_id" "account_id" "iframe_id" "iframe_id") nil))
```

#### `(update ent reqdata ctrl) -> entity`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and raises on error.

```clojure
(def result
  (e-iframe/update (api/iframe client nil)
    (vs/jm
      "account_id" "account_id"
      "iframe_id" "iframe_id"
      ;; Fields to update
      )
    nil))
```

### Common Members

State accessors are stored on the entity map and called via keyword lookup.

#### `((:data-get ent)) -> map`

Get the entity data.

#### `((:data-set ent) data)`

Set the entity data.

#### `((:match-get ent)) -> map`

Get the entity match criteria.

#### `((:match-set ent) match)`

Set the entity match criteria.

#### `((:make ent)) -> entity`

Create a new `Iframe` entity instance with the same options.

#### `((:get-name ent)) -> string`

Return the entity name.


---

## Init

```clojure
(require '[sdk.entity.init :as e-init])

(def init (api/init client nil))
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `customer` | `map` | No |  |
| `description` | `string` | No |  |
| `items` | `vector` | No |  |
| `level2` | `map` | No |  |
| `level3` | `map` | No |  |
| `shippingAddress` | `map` | Yes |  |
| `trace` | `map` | No |  |

### Operations

#### `(create ent reqdata ctrl) -> entity`

Create a new entity with the given data. Returns the created entity and raises on error.

```clojure
(def result
  (e-init/create (api/init client nil)
    (vs/jm
      "account_id" "example_account_id"  ;; string
      "shippingAddress" (vs/jm)  ;; map
      )
    nil))
```

### Common Members

State accessors are stored on the entity map and called via keyword lookup.

#### `((:data-get ent)) -> map`

Get the entity data.

#### `((:data-set ent) data)`

Set the entity data.

#### `((:match-get ent)) -> map`

Get the entity match criteria.

#### `((:match-set ent) match)`

Set the entity match criteria.

#### `((:make ent)) -> entity`

Create a new `Init` entity instance with the same options.

#### `((:get-name ent)) -> string`

Return the entity name.


---

## ListApiKeyScopesEntry

```clojure
(require '[sdk.entity.list_api_key_scopes_entry :as e-list_api_key_scopes_entry])

(def list_api_key_scopes_entry (api/list_api_key_scopes_entry client nil))
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `category` | `string` | No | Scoped category |
| `description` | `string` | No | A short description for the scope |
| `enabled` | `boolean` | No | Indicates if the scope is enabled. |
| `level` | `long` | No | The scopes level. |
| `scope` | `string` | No | | **Scope** | **Description** | |---------------------------------------|------------------------------------| | `pcx:account_updater:results:read` |View Account Updater results | | `pcx:account_updater:schedules:create` |Create an Account… |

### Operations

#### `(list ent reqmatch ctrl) -> vector`

List entities matching the given criteria. The match is optional — call with `nil` to list all records. Returns a vector of entities, one per record, and raises on error.

```clojure
(doseq [list_api_key_scopes_entry (e-list_api_key_scopes_entry/list (api/list_api_key_scopes_entry client nil) nil nil)]
  (println ((:data-get list_api_key_scopes_entry))))
```

### Common Members

State accessors are stored on the entity map and called via keyword lookup.

#### `((:data-get ent)) -> map`

Get the entity data.

#### `((:data-set ent) data)`

Set the entity data.

#### `((:match-get ent)) -> map`

Get the entity match criteria.

#### `((:match-set ent) match)`

Set the entity match criteria.

#### `((:make ent)) -> entity`

Create a new `ListApiKeyScopesEntry` entity instance with the same options.

#### `((:get-name ent)) -> string`

Return the entity name.


---

## PaymentIframe

```clojure
(require '[sdk.entity.payment_iframe :as e-payment_iframe])

(def payment_iframe (api/payment_iframe client nil))
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `string` | No |  |

### Operations

#### `(remove ent reqmatch ctrl) -> entity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```clojure
(def result (e-payment_iframe/remove (api/payment_iframe client nil) (vs/jm "id" "payment_iframe_id" "account_id" "account_id") nil))
```

### Common Members

State accessors are stored on the entity map and called via keyword lookup.

#### `((:data-get ent)) -> map`

Get the entity data.

#### `((:data-set ent) data)`

Set the entity data.

#### `((:match-get ent)) -> map`

Get the entity match criteria.

#### `((:match-set ent) match)`

Set the entity match criteria.

#### `((:make ent)) -> entity`

Create a new `PaymentIframe` entity instance with the same options.

#### `((:get-name ent)) -> string`

Return the entity name.


---

## ThreeDSecureAuth

```clojure
(require '[sdk.entity.three_d_secure_auth :as e-three_d_secure_auth])

(def three_d_secure_auth (api/three_d_secure_auth client nil))
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `browser` | `map` | Yes |  |
| `card` | `map` | Yes |  |
| `challenge` | `map` | No |  |
| `customer` | `map` | No |  |
| `purchase` | `map` | Yes |  |
| `serverTransactionID` | `string` | No | server transaction id |
| `shipping` | `map` | Yes |  |
| `status` | `string` | No | 3DS Internal status |
| `threeDSecureChallengeIndicator` | `string` | No |  |
| `threeDSecureId` | `string` | No | 3DSecure transaction id |
| `trace` | `map` | No |  |

### Operations

#### `(create ent reqdata ctrl) -> entity`

Create a new entity with the given data. Returns the created entity and raises on error.

```clojure
(def result
  (e-three_d_secure_auth/create (api/three_d_secure_auth client nil)
    (vs/jm
      "account_id" "example_account_id"  ;; string
      "resource_id" "example_resource_id"  ;; string
      "browser" (vs/jm)  ;; map
      "card" (vs/jm)  ;; map
      "purchase" (vs/jm)  ;; map
      "shipping" (vs/jm)  ;; map
      )
    nil))
```

### Common Members

State accessors are stored on the entity map and called via keyword lookup.

#### `((:data-get ent)) -> map`

Get the entity data.

#### `((:data-set ent) data)`

Set the entity data.

#### `((:match-get ent)) -> map`

Get the entity match criteria.

#### `((:match-set ent) match)`

Set the entity match criteria.

#### `((:make ent)) -> entity`

Create a new `ThreeDSecureAuth` entity instance with the same options.

#### `((:get-name ent)) -> string`

Return the entity name.


---

## ThreeDSecureBrowserInit

```clojure
(require '[sdk.entity.three_d_secure_browser_init :as e-three_d_secure_browser_init])

(def three_d_secure_browser_init (api/three_d_secure_browser_init client nil))
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `acsResultUrl` | `string` | No | acs result checker url |
| `acsUrl` | `string` | No | acs url |
| `cvv` | `string` | No |  |
| `expiry` | `string` | Yes | The expiration date of the card |
| `pan` | `string` | Yes |  |
| `paymentDetailsReference` | `string` | No | This is a reference to your payment details, separate to your Bluefin Payment token reference |
| `serverTransactionID` | `string` | No | server transaction id |
| `status` | `string` | No | 3DS Internal status |
| `threeDSecureData` | `string` | No | Acs method base 64 encoded url and token |
| `threeDSecureId` | `string` | No | 3DSecure transaction id |

### Operations

#### `(create ent reqdata ctrl) -> entity`

Create a new entity with the given data. Returns the created entity and raises on error.

```clojure
(def result
  (e-three_d_secure_browser_init/create (api/three_d_secure_browser_init client nil)
    (vs/jm
      "account_id" "example_account_id"  ;; string
      "expiry" "example_expiry"  ;; string
      "pan" "example_pan"  ;; string
      )
    nil))
```

### Common Members

State accessors are stored on the entity map and called via keyword lookup.

#### `((:data-get ent)) -> map`

Get the entity data.

#### `((:data-set ent) data)`

Set the entity data.

#### `((:match-get ent)) -> map`

Get the entity match criteria.

#### `((:match-set ent) match)`

Set the entity match criteria.

#### `((:make ent)) -> entity`

Create a new `ThreeDSecureBrowserInit` entity instance with the same options.

#### `((:get-name ent)) -> string`

Return the entity name.


---

## ThreeDSecureStatus

```clojure
(require '[sdk.entity.three_d_secure_status :as e-three_d_secure_status])

(def three_d_secure_status (api/three_d_secure_status client nil))
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `error` | `map` | No |  |
| `info` | `map` | No |  |
| `serverTransactionID` | `string` | No | server transaction id |
| `status` | `string` | No | 3DS Internal status |
| `threeDSecure` | `map` | No |  |
| `threeDSecureId` | `string` | No | 3DSecure transaction id |

### Operations

#### `(load ent reqmatch ctrl) -> entity`

Load a single entity matching the given criteria. Returns the entity, whose record `((:data-get ent))` reads, and raises on error.

```clojure
(def result (e-three_d_secure_status/load (api/three_d_secure_status client nil) (vs/jm "account_id" "account_id" "resource_id" "resource_id") nil))
```

### Common Members

State accessors are stored on the entity map and called via keyword lookup.

#### `((:data-get ent)) -> map`

Get the entity data.

#### `((:data-set ent) data)`

Set the entity data.

#### `((:match-get ent)) -> map`

Get the entity match criteria.

#### `((:match-set ent) match)`

Set the entity match criteria.

#### `((:make ent)) -> entity`

Create a new `ThreeDSecureStatus` entity instance with the same options.

#### `((:get-name ent)) -> string`

Return the entity name.


---

## TransactionDetail

```clojure
(require '[sdk.entity.transaction_detail :as e-transaction_detail])

(def transaction_detail (api/transaction_detail client nil))
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `amounts` | `map` | Yes |  |
| `auth` | `map` | Yes |  |
| `card` | `map` | No | Details about the card used for the transaction |
| `customer` | `map` | No |  |
| `description` | `string` | No |  |
| `id` | `string` | No | Transaction id. |
| `items` | `vector` | No |  |
| `level2` | `map` | No |  |
| `level3` | `map` | No |  |
| `overrides` | `map` | No |  |
| `shippingAddress` | `map` | Yes |  |
| `status` | `string` | Yes | The status of the transaction | Status | Description | | ------------- | --------------------------------------------- | | `APPROVED` | The transaction was approved | | `DECLINED` | The transaction was declined | | `FAILED` | ??? |
| `timestamp` | `string` | No |  |
| `trace` | `map` | No |  |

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

#### `(load ent reqmatch ctrl) -> entity`

Load a single entity matching the given criteria. Returns the entity, whose record `((:data-get ent))` reads, and raises on error.

```clojure
(def result (e-transaction_detail/load (api/transaction_detail client nil) (vs/jm "account_id" "account_id" "transaction_id" "transaction_id") nil))
```

#### `(update ent reqdata ctrl) -> entity`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and raises on error.

```clojure
(def result
  (e-transaction_detail/update (api/transaction_detail client nil)
    (vs/jm
      "account_id" "account_id"
      "transaction_id" "transaction_id"
      ;; Fields to update
      )
    nil))
```

### Common Members

State accessors are stored on the entity map and called via keyword lookup.

#### `((:data-get ent)) -> map`

Get the entity data.

#### `((:data-set ent) data)`

Set the entity data.

#### `((:match-get ent)) -> map`

Get the entity match criteria.

#### `((:match-set ent) match)`

Set the entity match criteria.

#### `((:make ent)) -> entity`

Create a new `TransactionDetail` entity instance with the same options.

#### `((:get-name ent)) -> string`

Return the entity name.


---

## Webhook

```clojure
(require '[sdk.entity.webhook :as e-webhook])

(def webhook (api/webhook client nil))
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `event` | `string` | Yes |  |
| `id` | `string` | No |  |
| `url` | `string` | Yes | Where we should sent a notification about updates |

### Operations

#### `(create ent reqdata ctrl) -> entity`

Create a new entity with the given data. Returns the created entity and raises on error.

```clojure
(def result
  (e-webhook/create (api/webhook client nil)
    (vs/jm
      "account_id" "example_account_id"  ;; string
      "event" "example_event"  ;; string
      "url" "example_url"  ;; string
      )
    nil))
```

#### `(list ent reqmatch ctrl) -> vector`

List entities matching the given criteria. The match is optional — call with `nil` to list all records. Returns a vector of entities, one per record, and raises on error.

```clojure
(doseq [webhook (e-webhook/list (api/webhook client nil) (vs/jm "account_id" "example") nil)]
  (println ((:data-get webhook))))
```

#### `(load ent reqmatch ctrl) -> entity`

Load a single entity matching the given criteria. Returns the entity, whose record `((:data-get ent))` reads, and raises on error.

```clojure
(def result (e-webhook/load (api/webhook client nil) (vs/jm "id" "webhook_id" "account_id" "account_id") nil))
```

#### `(remove ent reqmatch ctrl) -> entity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```clojure
(def result (e-webhook/remove (api/webhook client nil) (vs/jm "id" "webhook_id" "account_id" "account_id") nil))
```

#### `(update ent reqdata ctrl) -> entity`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and raises on error.

```clojure
(def result
  (e-webhook/update (api/webhook client nil)
    (vs/jm
      "id" "webhook_id"
      "account_id" "account_id"
      ;; Fields to update
      )
    nil))
```

### Common Members

State accessors are stored on the entity map and called via keyword lookup.

#### `((:data-get ent)) -> map`

Get the entity data.

#### `((:data-set ent) data)`

Set the entity data.

#### `((:match-get ent)) -> map`

Get the entity match criteria.

#### `((:match-set ent) match)`

Set the entity match criteria.

#### `((:make ent)) -> entity`

Create a new `Webhook` entity instance with the same options.

#### `((:get-name ent)) -> string`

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

```clojure
(def client
  (api/make-sdk
    (vs/jm "feature"
      (vs/jm
        "audit" (vs/jm "active" true)
        "clienttrack" (vs/jm "active" true)
        "debug" (vs/jm "active" true)
        "idempotency" (vs/jm "active" true)
        "log" (vs/jm "active" true)
        "metrics" (vs/jm "active" true)
        "paging" (vs/jm "active" true)
        "ratelimit" (vs/jm "active" true)
        "retry" (vs/jm "active" true)
        "telemetry" (vs/jm "active" true)
        "test" (vs/jm "active" true)
        "timeout" (vs/jm "active" true)
        ))))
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

