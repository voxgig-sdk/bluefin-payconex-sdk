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
| `secret` | `string` | API secret for authentication. |
| `base` | `string` | Base URL of the API server. |
| `prefix` | `string` | URL path prefix prepended to all requests. |
| `suffix` | `string` | URL path suffix appended to all requests. |
| `headers` | `map` | Headers sent with every request. |
| `params` | `map` | Defaults for the path and query parameters an operation declares, keyed by the model's name or the API's: used where the call and the entity give none, and for the placeholders of a direct request's path. A parameter no operation declares is never sent. |
| `feature` | `map` | Feature activation flags. |
| `extend` | `vector` | Additional feature instances to load. |
| `system` | `map` | System overrides, such as a custom fetch function. |
| `tls` | `map` | Trust for the transport's TLS: `fingerprint`, the server certificate's SHA-256, bare or colon-paired, or `ca`, a PEM trusted as the authority. Verification stays on. |


### Servers

The API declares these servers. Pass a name from the table as the `server`
option to send each request to that server's URL. A `base` option wins over
it, and with neither the client uses the first server.

| Name | URL |
| --- | --- |
| `prod` | `https://api.payconex.net/` |
| `cert` | `https://api-cert.payconex.net` |


### Test client

#### `(api/test-sdk testopts sdkopts)`

Create a test client with mock features active. Both arguments may be `nil`.

```clojure
(def client (api/test-sdk nil nil))
```


### Client functions

#### `(api/account client data)`

Create a new `Account` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `(api/account_updater_schedule_with_result client data)`

Create a new `AccountUpdaterScheduleWithResult` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `(api/account_updater_subscription_with_result client data)`

Create a new `AccountUpdaterSubscriptionWithResult` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `(api/account_updater_update client data)`

Create a new `AccountUpdaterUpdate` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `(api/api_key client data)`

Create a new `ApiKey` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `(api/api_key_scope client data)`

Create a new `ApiKeyScope` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `(api/apple_pay_merchant_detail client data)`

Create a new `ApplePayMerchantDetail` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `(api/apple_pay_session client data)`

Create a new `ApplePaySession` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `(api/dynamic_descriptor client data)`

Create a new `DynamicDescriptor` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `(api/iframe client data)`

Create a new `Iframe` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `(api/iframe_instance client data)`

Create a new `IframeInstance` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `(api/n3_d client data)`

Create a new `N3D` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `(api/record client data)`

Create a new `Record` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `(api/subscription client data)`

Create a new `Subscription` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `(api/three_d_secure_browser_authenticate client data)`

Create a new `ThreeDSecureBrowserAuthenticate` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `(api/three_d_secure_browser_init client data)`

Create a new `ThreeDSecureBrowserInit` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `(api/transaction_detail client data)`

Create a new `TransactionDetail` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `(api/transaction_meta client data)`

Create a new `TransactionMeta` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `(api/webhook client data)`

Create a new `Webhook` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `(api/options-map client) -> map`

Return a deep copy of the current SDK options.

#### `(api/get-utility client) -> utility`

Return a copy of the SDK utility object.

#### `(api/direct client fetchargs) -> map`

Make a direct HTTP request to any API endpoint. Returns a result `map` with `ok`, `status`, `headers`, `data`, and `text` (or `err` on failure). This escape hatch never raises — branch on `(vs/getprop result "ok")`.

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

## Account

```clojure
(require '[sdk.entity.account :as e-account])

(def account (api/account client nil))
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `string` | No |  |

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

Create a new `Account` entity instance with the same options.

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
| `createdAt` | `string` | Yes | When this record was created |
| `enabled` | `boolean` | Yes | Whether this record is enabled or not |
| `expiry` | `string` | No | The card expiration of the record |
| `id` | `string` | Yes | The ID of this record |
| `mostRecentUpdate` | `map` | No |  |
| `token` | `string` | Yes | The token that can be used to fetch the real PAN to be updated |
| `type` | `string` | Yes | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `updatedAt` | `string` | Yes | When this record was updated |

### Operations

#### `(list ent reqmatch ctrl) -> vector`

List entities matching the given criteria. The match must include `account_id`, `schedule_id`. Returns a vector of entities, one per record, and raises on error.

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

#### `(list ent reqmatch ctrl) -> vector`

List entities matching the given criteria. The match must include `account_id`, `update_id`. Returns a vector of entities, one per record, and raises on error.

```clojure
(doseq [account_updater_update (e-account_updater_update/list (api/account_updater_update client nil) (vs/jm "account_id" "example" "update_id" "example") nil)]
  (println ((:data-get account_updater_update))))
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

#### `(list ent reqmatch ctrl) -> vector`

List entities matching the given criteria. The match must include `account_id`. Returns a vector of entities, one per record, and raises on error.

```clojure
(doseq [api_key (e-api_key/list (api/api_key client nil) (vs/jm "account_id" "example") nil)]
  (println ((:data-get api_key))))
```

#### `(load ent reqmatch ctrl) -> entity`

Load a single entity matching the given criteria. Returns the entity, whose record `((:data-get ent))` reads, and raises on error.

```clojure
(def result (e-api_key/load (api/api_key client nil) (vs/jm "id" "api_key_id" "account_id" "account_id") nil))
```

#### `(create ent reqdata ctrl) -> entity`

Create a new entity with the given data. Returns the created entity and raises on error.

```clojure
(def result
  (e-api_key/create (api/api_key client nil)
    (vs/jm
      "account_id" "example_account_id"  ;; string
      "label" "example_label"  ;; string
      "scopes" (vs/jt)  ;; vector
      )
    nil))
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

#### `(remove ent reqmatch ctrl) -> entity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```clojure
(def result (e-api_key/remove (api/api_key client nil) (vs/jm "id" "api_key_id" "account_id" "account_id") nil))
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

## ApiKeyScope

```clojure
(require '[sdk.entity.api_key_scope :as e-api_key_scope])

(def api_key_scope (api/api_key_scope client nil))
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `category` | `string` | No | Scoped category |
| `description` | `string` | No | A short description for the scope |
| `enabled` | `boolean` | No | Indicates if the scope is enabled. |
| `level` | `long` | No | The scopes level. |
| `scope` | `string` | No | \| **Scope** \| **Description** \| \|---------------------------------------\|------------------------------------\| \| `pcx:account_updater:results:read` \|View Account Updater results \| \| `pcx:account_updater:schedules:create` \|Create an… |

### Operations

#### `(list ent reqmatch ctrl) -> vector`

List entities matching the given criteria. The match is optional — call with `nil` to list all records. Returns a vector of entities, one per record, and raises on error.

```clojure
(doseq [api_key_scope (e-api_key_scope/list (api/api_key_scope client nil) nil nil)]
  (println ((:data-get api_key_scope))))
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

Create a new `ApiKeyScope` entity instance with the same options.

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

| Field | load | create |
| --- | --- | --- |
| `domains` | - | - |
| `merchantUrl` | - | Yes |
| `partnerMerchantName` | - | - |
| `payconexAccountId` | - | - |

### Operations

#### `(load ent reqmatch ctrl) -> entity`

Load a single entity matching the given criteria. Returns the entity, whose record `((:data-get ent))` reads, and raises on error.

```clojure
(def result (e-apple_pay_merchant_detail/load (api/apple_pay_merchant_detail client nil) (vs/jm "account_id" 1) nil))
```

#### `(create ent reqdata ctrl) -> entity`

Create a new entity with the given data. Returns the created entity and raises on error.

```clojure
(def result
  (e-apple_pay_merchant_detail/create (api/apple_pay_merchant_detail client nil)
    (vs/jm
      "account_id" 1  ;; long
      "domains" (vs/jt)  ;; vector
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

#### `(list ent reqmatch ctrl) -> vector`

List entities matching the given criteria. The match must include `account_id`. Returns a vector of entities, one per record, and raises on error.

```clojure
(doseq [dynamic_descriptor (e-dynamic_descriptor/list (api/dynamic_descriptor client nil) (vs/jm "account_id" "example") nil)]
  (println ((:data-get dynamic_descriptor))))
```

#### `(load ent reqmatch ctrl) -> entity`

Load a single entity matching the given criteria. Returns the entity, whose record `((:data-get ent))` reads, and raises on error.

```clojure
(def result (e-dynamic_descriptor/load (api/dynamic_descriptor client nil) (vs/jm "id" "dynamic_descriptor_id" "account_id" "account_id") nil))
```

#### `(create ent reqdata ctrl) -> entity`

Create a new entity with the given data. Returns the created entity and raises on error.

```clojure
(def result
  (e-dynamic_descriptor/create (api/dynamic_descriptor client nil)
    (vs/jm
      "account_id" "example_account_id"  ;; string
      "city" "example_city"  ;; string
      "descriptor" "example_descriptor"  ;; string
      "name" "example_name"  ;; string
      "state" "example_state"  ;; string
      )
    nil))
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

#### `(remove ent reqmatch ctrl) -> entity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```clojure
(def result (e-dynamic_descriptor/remove (api/dynamic_descriptor client nil) (vs/jm "id" "dynamic_descriptor_id" "account_id" "account_id") nil))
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

#### `(list ent reqmatch ctrl) -> vector`

List entities matching the given criteria. The match must include `account_id`. Returns a vector of entities, one per record, and raises on error.

```clojure
(doseq [iframe (e-iframe/list (api/iframe client nil) (vs/jm "account_id" "example") nil)]
  (println ((:data-get iframe))))
```

#### `(load ent reqmatch ctrl) -> entity`

Load a single entity matching the given criteria. Returns the entity, whose record `((:data-get ent))` reads, and raises on error.

```clojure
(def result (e-iframe/load (api/iframe client nil) (vs/jm "account_id" "account_id" "iframe_id" "iframe_id") nil))
```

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

#### `(update ent reqdata ctrl) -> entity`

Update an existing entity. Returns the updated entity and raises on error.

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

#### `(remove ent reqmatch ctrl) -> entity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```clojure
(def result (e-iframe/remove (api/iframe client nil) (vs/jm "account_id" "account_id" "iframe_id" "iframe_id") nil))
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

## IframeInstance

```clojure
(require '[sdk.entity.iframe_instance :as e-iframe_instance])

(def iframe_instance (api/iframe_instance client nil))
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `amount` | `string` | No | The amount that the payment iFrame is for |
| `currency` | `string` | No |  |
| `customer` | `map` | No |  |
| `id` | `string` | No |  |
| `initializeTransaction` | `boolean` | No | Make a tranaction init in the background |
| `label` | `string` | Yes | A word or short phrase that describes the iframe instance. |
| `language` | `string` | No |  |
| `reference` | `string` | No | Merchant reference. |
| `timeout` | `double` | No | timeout in seconds |
| `tokens` | `vector` | No |  |

### Operations

#### `(load ent reqmatch ctrl) -> entity`

Load a single entity matching the given criteria. Returns the entity, whose record `((:data-get ent))` reads, and raises on error.

```clojure
(def result (e-iframe_instance/load (api/iframe_instance client nil) (vs/jm "id" "iframe_instance_id" "account_id" "account_id" "payment_iframe_id" "payment_iframe_id") nil))
```

#### `(create ent reqdata ctrl) -> entity`

Create a new entity with the given data. Returns the created entity and raises on error.

```clojure
(def result
  (e-iframe_instance/create (api/iframe_instance client nil)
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

Create a new `IframeInstance` entity instance with the same options.

#### `((:get-name ent)) -> string`

Return the entity name.


---

## N3D

```clojure
(require '[sdk.entity.n3_d :as e-n3_d])

(def n3_d (api/n3_d client nil))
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

Create a new `N3D` entity instance with the same options.

#### `((:get-name ent)) -> string`

Return the entity name.


---

## Record

```clojure
(require '[sdk.entity.record :as e-record])

(def record (api/record client nil))
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `string` | No |  |

### Operations

#### `(remove ent reqmatch ctrl) -> entity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```clojure
(def result (e-record/remove (api/record client nil) (vs/jm "id" "record_id" "account_id" "account_id" "subscription_id" "subscription_id") nil))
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

Create a new `Record` entity instance with the same options.

#### `((:get-name ent)) -> string`

Return the entity name.


---

## Subscription

```clojure
(require '[sdk.entity.subscription :as e-subscription])

(def subscription (api/subscription client nil))
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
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

#### `(load ent reqmatch ctrl) -> entity`

Load a single entity matching the given criteria. Returns the entity, whose record `((:data-get ent))` reads, and raises on error.

```clojure
(def result (e-subscription/load (api/subscription client nil) (vs/jm "id" "subscription_id" "account_id" "account_id") nil))
```

#### `(update ent reqdata ctrl) -> entity`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and raises on error.

```clojure
(def result
  (e-subscription/update (api/subscription client nil)
    (vs/jm
      "id" "subscription_id"
      "account_id" "account_id"
      ;; Fields to update
      )
    nil))
```

#### `(remove ent reqmatch ctrl) -> entity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```clojure
(def result (e-subscription/remove (api/subscription client nil) (vs/jm "id" "subscription_id" "account_id" "account_id") nil))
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

Create a new `Subscription` entity instance with the same options.

#### `((:get-name ent)) -> string`

Return the entity name.


---

## ThreeDSecureBrowserAuthenticate

```clojure
(require '[sdk.entity.three_d_secure_browser_authenticate :as e-three_d_secure_browser_authenticate])

(def three_d_secure_browser_authenticate (api/three_d_secure_browser_authenticate client nil))
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `browser` | `map` | No |  |
| `card` | `map` | No |  |
| `challenge` | `map` | No |  |
| `customer` | `any` | No |  |
| `purchase` | `map` | No |  |
| `serverTransactionID` | `string` | No | server transaction id |
| `shipping` | `map` | No |  |
| `status` | `string` | No | 3DS Internal status |
| `threeDSecureChallengeIndicator` | `string` | No |  |
| `threeDSecureId` | `string` | No | 3DSecure transaction id |
| `trace` | `map` | No |  |

### Operations

#### `(create ent reqdata ctrl) -> entity`

Create a new entity with the given data. Returns the created entity and raises on error.

```clojure
(def result
  (e-three_d_secure_browser_authenticate/create (api/three_d_secure_browser_authenticate client nil)
    (vs/jm
      "account_id" "example_account_id"  ;; string
      "resource_id" "example_resource_id"  ;; string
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

Create a new `ThreeDSecureBrowserAuthenticate` entity instance with the same options.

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
| `acsResultUrl` | `any` | No | acs result checker url |
| `acsUrl` | `any` | No | acs url |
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

## TransactionDetail

```clojure
(require '[sdk.entity.transaction_detail :as e-transaction_detail])

(def transaction_detail (api/transaction_detail client nil))
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `amounts` | `map` | No |  |
| `auth` | `map` | No |  |
| `card` | `map` | No | Details about the card used for the transaction |
| `customer` | `map` | No |  |
| `description` | `string` | No |  |
| `id` | `string` | No | Transaction id. |
| `items` | `vector` | No |  |
| `level2` | `map` | No |  |
| `level3` | `map` | No |  |
| `overrides` | `map` | No |  |
| `shippingAddress` | `map` | No |  |
| `status` | `string` | Yes | The status of the transaction \| Status \| Description \| \| ------------- \| --------------------------------------------- \| \| `APPROVED` \| The transaction was approved \| \| `DECLINED` \| The transaction was declined \| \| `FAILED` \| ??? |
| `timestamp` | `string` | No |  |
| `trace` | `map` | No |  |

### Operations

#### `(load ent reqmatch ctrl) -> entity`

Load a single entity matching the given criteria. Returns the entity, whose record `((:data-get ent))` reads, and raises on error.

```clojure
(def result (e-transaction_detail/load (api/transaction_detail client nil) (vs/jm "account_id" "account_id" "transaction_id" "transaction_id") nil))
```

#### `(update ent reqdata ctrl) -> entity`

Update an existing entity. Returns the updated entity and raises on error.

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

## TransactionMeta

```clojure
(require '[sdk.entity.transaction_meta :as e-transaction_meta])

(def transaction_meta (api/transaction_meta client nil))
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `customer` | `map` | No |  |
| `description` | `string` | No |  |
| `items` | `vector` | No |  |
| `level2` | `map` | No |  |
| `level3` | `map` | No |  |
| `shippingAddress` | `map` | No |  |
| `trace` | `map` | No |  |

### Operations

#### `(create ent reqdata ctrl) -> entity`

Create a new entity with the given data. Returns the created entity and raises on error.

```clojure
(def result
  (e-transaction_meta/create (api/transaction_meta client nil)
    (vs/jm
      "account_id" "example_account_id"  ;; string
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

Create a new `TransactionMeta` entity instance with the same options.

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

#### `(list ent reqmatch ctrl) -> vector`

List entities matching the given criteria. The match must include `account_id`. Returns a vector of entities, one per record, and raises on error.

```clojure
(doseq [webhook (e-webhook/list (api/webhook client nil) (vs/jm "account_id" "example") nil)]
  (println ((:data-get webhook))))
```

#### `(load ent reqmatch ctrl) -> entity`

Load a single entity matching the given criteria. Returns the entity, whose record `((:data-get ent))` reads, and raises on error.

```clojure
(def result (e-webhook/load (api/webhook client nil) (vs/jm "id" "webhook_id" "account_id" "account_id") nil))
```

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

#### `(remove ent reqmatch ctrl) -> entity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```clojure
(def result (e-webhook/remove (api/webhook client nil) (vs/jm "id" "webhook_id" "account_id" "account_id") nil))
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

```clojure
(def client
  (api/make-sdk
    (vs/jm "feature"
      (vs/jm
        "audit" (vs/jm "active" true)
        "clienttrack" (vs/jm "active" true)
        "debug" (vs/jm "active" true)
        "hmac" (vs/jm "active" true)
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

