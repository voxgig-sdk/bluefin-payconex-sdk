# BluefinPayconex Clojure SDK



The Clojure SDK for the BluefinPayconex API — an entity-oriented client
following idiomatic Clojure conventions (plain functions, immutable data, and
the vendored `voxgig.struct` value model).

The SDK exposes the API as semantic **Entities** — for example `(api/account client nil)` — each
carrying a small, uniform set of operations (`list`, `load`, `create`, `update`, `remove`) instead of raw URL
paths and query strings. You work with named resources and verbs, which
keeps the cognitive load low.

> Other languages, the CLI, and MCP server live alongside this one — see
> the [top-level README](../README.md).


## Install
This package is not yet published to Clojars. Depend on it directly from the
GitHub release tag (`clojure/vX.Y.Z`, see [Tags](https://github.com/voxgig-sdk/bluefin-payconex-sdk/tags)),
using a `tools.deps` git dependency:

```clojure
;; deps.edn
{:deps {bluefinpayconex/sdk
        {:git/url "https://github.com/voxgig-sdk/bluefin-payconex-sdk"
         :git/tag "clojure/vX.Y.Z"
         :git/sha "..."
         :deps/root "clojure"}}}
```

Or from a local source checkout:

```clojure
;; deps.edn
{:deps {bluefinpayconex/sdk {:local/root "../bluefin-payconex-sdk/clojure"}}}
```


### On Windows

The Makefile's `clean` recipe runs Unix shell commands: on Windows, run
it from Git Bash or WSL. Its other recipes call the toolchain
directly and run from any shell, and each one names the command it runs.

## Set up with a coding agent

To add this SDK to a project with a coding agent, paste this prompt into
the agent in that project:

```text
Add the PayConex 4 SDK for Clojure to this project.
Install it from the release tag at https://github.com/voxgig-sdk/bluefin-payconex-sdk/tags. Its test client is `(api/test-sdk nil nil)`.
Write one test that builds the test client, which answers from an
in-memory mock with no network or credentials, calls one entity
operation and checks the result. Entity operations return the entity,
not plain data. Run the test until it passes.
Then show me how to build the live client with my API key.
```


## Tutorial: your first API call

This tutorial walks through creating a client.

### 1. Create a client

```clojure
(require '[sdk.api :as api]
         '[sdk.entity.account :as e-account]
         '[sdk.entity.api_key :as e-api_key]
         '[voxgig.struct :as vs])

(def client (api/make-sdk (vs/jm "apikey" (System/getenv "BLUEFIN_PAYCONEX_APIKEY") "secret" (System/getenv "BLUEFIN_PAYCONEX_SECRET"))))
```

### 2. Load an api_key

ApiKey is nested under account, so provide the
`account_id`. `load` returns the entity and raises on error;
`((:data-get api_key))` reads its record.

```clojure
(try
  (let [api_key (e-api_key/load (api/api_key client nil) (vs/jm "account_id" "example_account_id" "id" "example_id") nil)]
    (println ((:data-get api_key))))
  (catch Exception err
    (println "load failed:" (.getMessage err))))
```


## Error handling

Entity operations throw on failure, so wrap them in `try` / `catch`:

```clojure
(require '[sdk.api :as api]
         '[sdk.entity.iframe_instance :as e-iframe_instance]
         '[voxgig.struct :as vs])

(try
  (let [iframe_instance (e-iframe_instance/load (api/iframe_instance client nil) (vs/jm "account_id" "example" "id" "example_id" "payment_iframe_id" "example") nil)]
    (println ((:data-get iframe_instance))))
  (catch Exception err
    (println "load failed:" (.getMessage err))))
```

An operation answered `401` or `403` fails with the code
`request_status` and that status. A client made with its
`apikey` or `secret` option unset is refused, so outside test mode the one ending the message can gain
is for a client with auth switched off:
`request: 401: Unauthorized: auth is switched off for this client`.
The ending states a fact about the client's options, not about what
reached the server, so a credential added another way, such as another
header, a cookie, a hook or the caller's own transport, does not change
it. A request gets no ending where it carries a header the caller set in
the `headers` option under the scheme's own header name.

`api/direct` does **not** throw — it
returns the result map. Branch on `ok`; on failure `status` holds the HTTP
status (for error responses) and `err` holds a transport error:

```clojure
(def result
  (api/direct client
    (vs/jm "path" "/api/v4/accounts/{accountId}/account-updater/pan/subscribe"
           "method" "POST"
           "params" (vs/jm "accountId" "example_id"))))

(when-not (vs/getprop result "ok")
  (println "request failed:" (vs/getprop result "status") (vs/getprop result "err")))
```


## How-to guides

### Make a direct HTTP request

For endpoints not covered by entity operations:

```clojure
(def result
  (api/direct client
    (vs/jm "path" "/api/v4/accounts/{accountId}/account-updater/pan/subscribe"
           "method" "POST"
           "params" (vs/jm "accountId" "example"))))

(if (vs/getprop result "ok")
  (do
    (println (vs/getprop result "status"))  ;; 200
    (println (vs/getprop result "data")))   ;; response body
  ;; A non-2xx response carries status + data (the error body); a
  ;; transport-level failure carries err instead. Only one is present.
  (println (vs/getprop result "status") (vs/getprop result "err")))
```

### Prepare a request without sending it

```clojure
;; prepare returns the fetch definition and raises on error.
(def fetchdef
  (api/prepare client
    (vs/jm "path" "/api/v4/accounts/{accountId}/account-updater/pan/subscribe"
           "method" "POST"
           "params" (vs/jm "accountId" "example"))))

(println (vs/getprop fetchdef "url"))
(println (vs/getprop fetchdef "method"))
(println (vs/getprop fetchdef "headers"))
```

### Use test mode

Create a mock client for unit testing — no server required:

```clojure
(require '[sdk.api :as api]
         '[sdk.entity.iframe_instance :as e-iframe_instance]
         '[voxgig.struct :as vs])

(def client (api/test-sdk nil nil))

;; Entity ops return the entity; they raise on error.
(def iframe_instance (e-iframe_instance/load (api/iframe_instance client nil) (vs/jm "id" "test01" "account_id" "example" "payment_iframe_id" "example") nil))
;; ((:data-get iframe_instance)) reads the entity's mock record
(println ((:data-get iframe_instance)))
```

### Use a custom fetch function

Replace the HTTP transport with your own function. A fetch fn takes the
URL and fetch definition and returns a `[response err]` pair; `response`
is a struct map carrying `status`, `headers`, and a `json` thunk:

```clojure
(defn mock-fetch [url fetchdef]
  [(vs/jm "status" 200
          "statusText" "OK"
          "headers" (vs/jm)
          "json" (fn [] (vs/jm "id" "mock01")))
   nil])

(def client
  (api/make-sdk
    (vs/jm "base" "http://localhost:8080"
           "apikey" (System/getenv "BLUEFIN_PAYCONEX_APIKEY")
           "secret" (System/getenv "BLUEFIN_PAYCONEX_SECRET")
           "system" (vs/jm "fetch" mock-fetch))))
```

### Run the test suite

The generated suite (pipeline, features, netsim, primary utility and the
vendored struct corpus) runs offline through a single `tools.deps` entry
point:

```bash
cd clojure && make test
```

To exercise the SDK against the live API, construct a client with real
credentials and call its operations directly.


## Reference

### make-sdk

```clojure
(require '[sdk.api :as api]
         '[voxgig.struct :as vs])

(def client (api/make-sdk options))
```

Creates a new SDK client. `options` is a `voxgig.struct` map (or `nil`).

| Option | Type | Description |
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

### test-sdk

```clojure
(def client (api/test-sdk testopts sdkopts))
```

Creates a test-mode client with mock transport. Both arguments may be `nil`.

### Client functions

| Function | Signature | Description |
| --- | --- | --- |
| `options-map` | `(client) -> map` | Deep copy of current SDK options. |
| `get-utility` | `(client) -> utility` | Copy of the SDK utility object. |
| `prepare` | `(client fetchargs) -> map` | Build an HTTP request definition without sending. Raises on error. |
| `direct` | `(client fetchargs) -> map` | Build and send an HTTP request. Returns a result map (branch on `ok`). |
| `account` | `(client data) -> Account entity` | Create an Account entity instance. |
| `account_updater_schedule_with_result` | `(client data) -> AccountUpdaterScheduleWithResult entity` | Create an AccountUpdaterScheduleWithResult entity instance. |
| `account_updater_subscription_with_result` | `(client data) -> AccountUpdaterSubscriptionWithResult entity` | Create an AccountUpdaterSubscriptionWithResult entity instance. |
| `account_updater_update` | `(client data) -> AccountUpdaterUpdate entity` | Create an AccountUpdaterUpdate entity instance. |
| `api_key` | `(client data) -> ApiKey entity` | Create an ApiKey entity instance. |
| `api_key_scope` | `(client data) -> ApiKeyScope entity` | Create an ApiKeyScope entity instance. |
| `apple_pay_merchant_detail` | `(client data) -> ApplePayMerchantDetail entity` | Create an ApplePayMerchantDetail entity instance. |
| `apple_pay_session` | `(client data) -> ApplePaySession entity` | Create an ApplePaySession entity instance. |
| `dynamic_descriptor` | `(client data) -> DynamicDescriptor entity` | Create a DynamicDescriptor entity instance. |
| `iframe` | `(client data) -> Iframe entity` | Create an Iframe entity instance. |
| `iframe_instance` | `(client data) -> IframeInstance entity` | Create an IframeInstance entity instance. |
| `n3_d` | `(client data) -> N3D entity` | Create a N3D entity instance. |
| `record` | `(client data) -> Record entity` | Create a Record entity instance. |
| `subscription` | `(client data) -> Subscription entity` | Create a Subscription entity instance. |
| `three_d_secure_browser_authenticate` | `(client data) -> ThreeDSecureBrowserAuthenticate entity` | Create a ThreeDSecureBrowserAuthenticate entity instance. |
| `three_d_secure_browser_init` | `(client data) -> ThreeDSecureBrowserInit entity` | Create a ThreeDSecureBrowserInit entity instance. |
| `transaction_detail` | `(client data) -> TransactionDetail entity` | Create a TransactionDetail entity instance. |
| `transaction_meta` | `(client data) -> TransactionMeta entity` | Create a TransactionMeta entity instance. |
| `webhook` | `(client data) -> Webhook entity` | Create a Webhook entity instance. |

### Entity interface

Each entity has only the operations its model declares; see its section below. Operations are functions in the
entity namespace (`sdk.entity.<name>`); state accessors are stored on the
entity map and are called via keyword lookup.

| Member | Signature | Description |
| --- | --- | --- |
| `load` | `(ent reqmatch ctrl) -> entity` | Load a single entity by match criteria, and return it. Raises on error. |
| `list` | `(ent reqmatch ctrl) -> vector` | List entities matching the criteria, one per record. Raises on error. |
| `create` | `(ent reqdata ctrl) -> entity` | Create a new entity, and return it. Raises on error. |
| `update` | `(ent reqdata ctrl) -> entity` | Update an existing entity, and return it. Raises on error. |
| `remove` | `(ent reqmatch ctrl) -> entity` | Remove an entity, and return it marked as deleted. Raises on error. |
| `:data-get` | `() -> map` | Get entity data. |
| `:data-set` | `(data)` | Set entity data. |
| `:match-get` | `() -> map` | Get entity match criteria. |
| `:match-set` | `(match)` | Set entity match criteria. |
| `:make` | `() -> entity` | Create a new instance with the same options. |
| `:get-name` | `() -> string` | Return the entity name. |

State accessors are called by looking up the fn and applying it, e.g.
`((:data-get ent))` or `((:data-set ent) (vs/jm "k" "v"))`.

### Result shape

Entity operations resolve to the entity, and `list` to a `vector` of
entities, one per record. Read an entity's record with
`((:data-get ent))`. They raise (via `ex-info`) on error, so wrap calls
in `try`/`catch` to handle failures.

The `direct` escape hatch never raises — it returns a result `map` you
branch on via `(vs/getprop result "ok")`:

| Key | Type | Description |
| --- | --- | --- |
| `ok` | `boolean` | `true` if the HTTP status is 2xx. |
| `status` | `long` | HTTP status code. |
| `headers` | `map` | Response headers. |
| `data` | `any` | Parsed JSON response body. |
| `text` | `string` | Response body as received, before parsing. |

`text` is empty when the response has no body, and absent when the body is
bytes rather than text or the client is in test mode.
On error, `ok` is `false` and `err` contains the error value.

### Entities

#### Account

| Field | Description |
| --- | --- |
| `id` |  |

API path: `/api/v4/accounts/{accountId}/account-updater/pan/subscribe`

#### AccountUpdaterScheduleWithResult

| Field | Description |
| --- | --- |
| `createdAt` | When this record was created |
| `enabled` | Whether this record is enabled or not |
| `expiry` | The card expiration of the record |
| `id` | The ID of this record |
| `mostRecentUpdate` |  |
| `token` | The token that can be used to fetch the real PAN to be updated |
| `type` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `updatedAt` | When this record was updated |

Operations: list.

API path: `/api/v4/accounts/{account}/account-updater/schedules/{scheduleId}/results`

#### AccountUpdaterSubscriptionWithResult

| Field | Description |
| --- | --- |
| `account_updater_pan_updates` | Details about the subscription to create |
| `createdAt` | When this schedule was created |
| `enabled` | Whether this schedule is enabled or not |
| `id` | The ID of the schedule |
| `periodDate` | The date that should be used to calculate when a schedule should run |
| `periodId` | How often a specified action should happen. |
| `records` |  |
| `responseFormat` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | The ShieldConex template reference |
| `updatedAt` | When this record was last updated |

Operations: create.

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

Operations: list.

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

Operations: list, load, create, update, remove.

API path: `/api/v4/accounts/{accountId}/api-keys`

#### ApiKeyScope

| Field | Description |
| --- | --- |
| `category` | Scoped category |
| `description` | A short description for the scope |
| `enabled` | Indicates if the scope is enabled. |
| `level` | The scopes level. |
| `scope` | \| **Scope** \| **Description** \| \|---------------------------------------\|------------------------------------\| \| `pcx:account_updater:results:read` \|View Account Updater results \| \| `pcx:account_updater:schedules:create` \|Create an… |

Operations: list.

API path: `/api/v4/api-key-scopes`

#### ApplePayMerchantDetail

| Field | Description |
| --- | --- |
| `domains` | The list of domains registered with ApplePay |
| `merchantUrl` | The Merchant URL |
| `partnerMerchantName` | The display name of the merchant |
| `payconexAccountId` | The Account ID of the account that made the request |

Operations: load, create.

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

Operations: create.

API path: `/api/v4/accounts/{accountId}/applePay/session`

#### DynamicDescriptor

| Field | Description |
| --- | --- |
| `city` | City for the dynamic descriptor |
| `descriptor` | Descriptor content |
| `id` | The Alphanumeric ID of the dynamic descriptor |
| `name` | Name of the dynamic descriptor |
| `state` |  |

Operations: list, load, create, update, remove.

API path: `/api/v4/accounts/{accountId}/dynamic_descriptors`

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

Operations: list, load, create, update, remove.

API path: `/api/v4/accounts/{accountId}/payment-iframe`

#### IframeInstance

| Field | Description |
| --- | --- |
| `amount` | The amount that the payment iFrame is for |
| `currency` |  |
| `customer` |  |
| `id` |  |
| `initializeTransaction` | Make a tranaction init in the background |
| `label` | A word or short phrase that describes the iframe instance. |
| `language` |  |
| `reference` | Merchant reference. |
| `timeout` | timeout in seconds |
| `tokens` |  |

Operations: load, create.

API path: `/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/{iframeInstanceId}`

#### N3D


API path: `/api/v4/accounts/{accountId}/3DS/{resourceId}/status`

#### Record

| Field | Description |
| --- | --- |
| `id` |  |

Operations: remove.

API path: `/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/records/{recordId}`

#### Subscription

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

Operations: load, update, remove.

API path: `/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}`

#### ThreeDSecureBrowserAuthenticate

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

Operations: create.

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

Operations: create.

API path: `/api/v4/accounts/{accountId}/3DS/init-card-details`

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
| `status` | The status of the transaction \| Status \| Description \| \| ------------- \| --------------------------------------------- \| \| `APPROVED` \| The transaction was approved \| \| `DECLINED` \| The transaction was declined \| \| `FAILED` \| ??? |
| `timestamp` |  |
| `trace` |  |

Operations: load, update.

API path: `/api/v4/accounts/{accountId}/payments/{transactionId}`

#### TransactionMeta

| Field | Description |
| --- | --- |
| `customer` |  |
| `description` |  |
| `items` |  |
| `level2` |  |
| `level3` |  |
| `shippingAddress` |  |
| `trace` |  |

Operations: create.

API path: `/api/v4/accounts/{accountId}/payments/init`

#### Webhook

| Field | Description |
| --- | --- |
| `event` |  |
| `id` |  |
| `url` | Where we should sent a notification about updates |

Operations: list, load, create, update, remove.

API path: `/api/v4/accounts/{accountId}/webhooks`



## Entities


### Account

Create an instance: `(def account (api/account client nil))`

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `id` | `string` |  |


### AccountUpdaterScheduleWithResult

Create an instance: `(def account_updater_schedule_with_result (api/account_updater_schedule_with_result client nil))`

#### Operations

| Method | Description |
| --- | --- |
| `(list ent match ctrl)` | List entities, optionally matching the given criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `createdAt` | `string` | When this record was created |
| `enabled` | `boolean` | Whether this record is enabled or not |
| `expiry` | `string` | The card expiration of the record |
| `id` | `string` | The ID of this record |
| `mostRecentUpdate` | `map` |  |
| `token` | `string` | The token that can be used to fetch the real PAN to be updated |
| `type` | `string` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `updatedAt` | `string` | When this record was updated |

#### Example: List

```clojure
(require '[sdk.entity.account_updater_schedule_with_result :as e-account_updater_schedule_with_result])

(def account_updater_schedule_with_result-list (e-account_updater_schedule_with_result/list (api/account_updater_schedule_with_result client nil) (vs/jm "account_id" "example" "schedule_id" "example") nil))
```


### AccountUpdaterSubscriptionWithResult

Create an instance: `(def account_updater_subscription_with_result (api/account_updater_subscription_with_result client nil))`

#### Operations

| Method | Description |
| --- | --- |
| `(create ent data ctrl)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `account_updater_pan_updates` | `vector` | Details about the subscription to create |
| `createdAt` | `string` | When this schedule was created |
| `enabled` | `boolean` | Whether this schedule is enabled or not |
| `id` | `string` | The ID of the schedule |
| `periodDate` | `string` | The date that should be used to calculate when a schedule should run |
| `periodId` | `string` | How often a specified action should happen. |
| `records` | `vector` |  |
| `responseFormat` | `string` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `string` | The ShieldConex template reference |
| `updatedAt` | `string` | When this record was last updated |

#### Example: Create

```clojure
(require '[sdk.entity.account_updater_subscription_with_result :as e-account_updater_subscription_with_result])

(def account_updater_subscription_with_result
  (e-account_updater_subscription_with_result/create (api/account_updater_subscription_with_result client nil)
    (vs/jm
      "account_id" "example_account_id"  ;; string
      "subscription_id" "example_subscription_id"  ;; string
      )
    nil))
```


### AccountUpdaterUpdate

Create an instance: `(def account_updater_update (api/account_updater_update client nil))`

#### Operations

| Method | Description |
| --- | --- |
| `(list ent match ctrl)` | List entities, optionally matching the given criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `accountUpdaterScheduleRecordId` | `string` | The Account Updater Schedule record associated with this update |
| `format` | `string` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `id` | `string` | The ID of this specific update |
| `newExpiry` | `string` | The new expiry that was fetched from the Account Updater |
| `newToken` | `string` | The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, or a raw PAN, depending on the requested format) |
| `oldExpiry` | `string` | The old expiry from before the update happened |
| `oldToken` | `string` | The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, depending on how the schedule was created) |
| `recurringSchedules` | `vector` | The list of PayConex recurring schedules associated with this update |
| `status` | `string` | The status that was returned for a specific update request from the AccountUpdater Service. |
| `updateId` | `string` | The ID linking updates together |
| `updatedAt` | `string` | The time that the record was updated at |

#### Example: List

```clojure
(require '[sdk.entity.account_updater_update :as e-account_updater_update])

(def account_updater_update-list (e-account_updater_update/list (api/account_updater_update client nil) (vs/jm "account_id" "example" "update_id" "example") nil))
```


### ApiKey

Create an instance: `(def api_key (api/api_key client nil))`

#### Operations

| Method | Description |
| --- | --- |
| `(list ent match ctrl)` | List entities, optionally matching the given criteria. |
| `(load ent match ctrl)` | Load a single entity by match criteria. |
| `(create ent data ctrl)` | Create a new entity with the given data. |
| `(update ent data ctrl)` | Update an existing entity. |
| `(remove ent match ctrl)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `accounts` | `vector` |  |
| `enabled` | `boolean` | Indicates if the key is enabled. |
| `expiresAt` | `string` | Timestamp at which point this API Key will expire. |
| `expiresIn` | `string` | How long this key should live for. |
| `id` | `string` | The ID of this APIKey |
| `label` | `string` | A word or short phrase that describes an API Key. |
| `methods` | `vector` |  |
| `scopes` | `vector` |  |
| `secret` | `string` | Secret Key. |

#### Example: Load

```clojure
(require '[sdk.entity.api_key :as e-api_key])

(def api_key (e-api_key/load (api/api_key client nil) (vs/jm "id" "api_key_id" "account_id" "account_id") nil))
```

#### Example: List

```clojure
(def api_key-list (e-api_key/list (api/api_key client nil) (vs/jm "account_id" "example") nil))
```

#### Example: Create

```clojure
(def api_key
  (e-api_key/create (api/api_key client nil)
    (vs/jm
      "account_id" "example_account_id"  ;; string
      "label" "example_label"  ;; string
      "scopes" (vs/jt)  ;; vector
      )
    nil))
```


### ApiKeyScope

Create an instance: `(def api_key_scope (api/api_key_scope client nil))`

#### Operations

| Method | Description |
| --- | --- |
| `(list ent match ctrl)` | List entities, optionally matching the given criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `category` | `string` | Scoped category |
| `description` | `string` | A short description for the scope |
| `enabled` | `boolean` | Indicates if the scope is enabled. |
| `level` | `long` | The scopes level. |
| `scope` | `string` | \| **Scope** \| **Description** \| \|---------------------------------------\|------------------------------------\| \| `pcx:account_updater:results:read` \|View Account Updater results \| \| `pcx:account_updater:schedules:create` \|Create an… |

#### Example: List

```clojure
(require '[sdk.entity.api_key_scope :as e-api_key_scope])

(def api_key_scope-list (e-api_key_scope/list (api/api_key_scope client nil) nil nil))
```


### ApplePayMerchantDetail

Create an instance: `(def apple_pay_merchant_detail (api/apple_pay_merchant_detail client nil))`

#### Operations

| Method | Description |
| --- | --- |
| `(load ent match ctrl)` | Load a single entity by match criteria. |
| `(create ent data ctrl)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `domains` | `vector` | The list of domains registered with ApplePay |
| `merchantUrl` | `string` | The Merchant URL |
| `partnerMerchantName` | `string` | The display name of the merchant |
| `payconexAccountId` | `string` | The Account ID of the account that made the request |

#### Example: Load

```clojure
(require '[sdk.entity.apple_pay_merchant_detail :as e-apple_pay_merchant_detail])

(def apple_pay_merchant_detail (e-apple_pay_merchant_detail/load (api/apple_pay_merchant_detail client nil) (vs/jm "account_id" 1) nil))
```

#### Example: Create

```clojure
(def apple_pay_merchant_detail
  (e-apple_pay_merchant_detail/create (api/apple_pay_merchant_detail client nil)
    (vs/jm
      "account_id" 1  ;; long
      "domains" (vs/jt)  ;; vector
      )
    nil))
```


### ApplePaySession

Create an instance: `(def apple_pay_session (api/apple_pay_session client nil))`

#### Operations

| Method | Description |
| --- | --- |
| `(create ent data ctrl)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `displayName` | `string` | The name that will be printed on the button |
| `display_name` | `string` | The name to be displayed on the payment sheet |
| `domainName` | `string` | The domain that requested the payment session |
| `epochTimestamp` | `long` | The timestamp for when the session was requested |
| `expiresAt` | `long` | When the session expires |
| `merchantIdentifier` | `string` | The Base64 representation of the merhchant identifier |
| `merchantSessionIdentifier` | `string` | The identifier for the current session |
| `nonce` | `long` | A unique nonce |
| `operationalAnalyticsIdentifier` | `string` | Identifier for Apple Analytics |
| `referrer` | `string` | The domain that the button will be loaded on |
| `retries` | `long` | The number of retries |
| `signature` | `string` | The signature returned by Apple |

#### Example: Create

```clojure
(require '[sdk.entity.apple_pay_session :as e-apple_pay_session])

(def apple_pay_session
  (e-apple_pay_session/create (api/apple_pay_session client nil)
    (vs/jm
      "account_id" 1  ;; long
      "referrer" "example_referrer"  ;; string
      )
    nil))
```


### DynamicDescriptor

Create an instance: `(def dynamic_descriptor (api/dynamic_descriptor client nil))`

#### Operations

| Method | Description |
| --- | --- |
| `(list ent match ctrl)` | List entities, optionally matching the given criteria. |
| `(load ent match ctrl)` | Load a single entity by match criteria. |
| `(create ent data ctrl)` | Create a new entity with the given data. |
| `(update ent data ctrl)` | Update an existing entity. |
| `(remove ent match ctrl)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `city` | `string` | City for the dynamic descriptor |
| `descriptor` | `string` | Descriptor content |
| `id` | `string` | The Alphanumeric ID of the dynamic descriptor |
| `name` | `string` | Name of the dynamic descriptor |
| `state` | `string` |  |

#### Example: Load

```clojure
(require '[sdk.entity.dynamic_descriptor :as e-dynamic_descriptor])

(def dynamic_descriptor (e-dynamic_descriptor/load (api/dynamic_descriptor client nil) (vs/jm "id" "dynamic_descriptor_id" "account_id" "account_id") nil))
```

#### Example: List

```clojure
(def dynamic_descriptor-list (e-dynamic_descriptor/list (api/dynamic_descriptor client nil) (vs/jm "account_id" "example") nil))
```

#### Example: Create

```clojure
(def dynamic_descriptor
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


### Iframe

Create an instance: `(def iframe (api/iframe client nil))`

#### Operations

| Method | Description |
| --- | --- |
| `(list ent match ctrl)` | List entities, optionally matching the given criteria. |
| `(load ent match ctrl)` | Load a single entity by match criteria. |
| `(create ent data ctrl)` | Create a new entity with the given data. |
| `(update ent data ctrl)` | Update an existing entity. |
| `(remove ent match ctrl)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `achSettings` | `map` |  |
| `allowedParentDomains` | `vector` | Only load the iframe if the parent page's domain matches one of the values. |
| `allowedPaymentMethods` | `vector` |  |
| `cardSettings` | `map` |  |
| `clickToPaySettings` | `map` | Settings for Click to Pay |
| `currency` | `string` |  |
| `id` | `string` |  |
| `label` | `string` | A word or short phrase that describes the iframe instance. |
| `language` | `string` | The language to render the payment form in |
| `timeout` | `double` | timeout in seconds |

#### Example: Load

```clojure
(require '[sdk.entity.iframe :as e-iframe])

(def iframe (e-iframe/load (api/iframe client nil) (vs/jm "account_id" "account_id" "iframe_id" "iframe_id") nil))
```

#### Example: List

```clojure
(def iframe-list (e-iframe/list (api/iframe client nil) (vs/jm "account_id" "example") nil))
```

#### Example: Create

```clojure
(def iframe
  (e-iframe/create (api/iframe client nil)
    (vs/jm
      "account_id" "example_account_id"  ;; string
      "allowedParentDomains" (vs/jt)  ;; vector
      "allowedPaymentMethods" (vs/jt)  ;; vector
      "label" "example_label"  ;; string
      )
    nil))
```


### IframeInstance

Create an instance: `(def iframe_instance (api/iframe_instance client nil))`

#### Operations

| Method | Description |
| --- | --- |
| `(load ent match ctrl)` | Load a single entity by match criteria. |
| `(create ent data ctrl)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `amount` | `string` | The amount that the payment iFrame is for |
| `currency` | `string` |  |
| `customer` | `map` |  |
| `id` | `string` |  |
| `initializeTransaction` | `boolean` | Make a tranaction init in the background |
| `label` | `string` | A word or short phrase that describes the iframe instance. |
| `language` | `string` |  |
| `reference` | `string` | Merchant reference. |
| `timeout` | `double` | timeout in seconds |
| `tokens` | `vector` |  |

#### Example: Load

```clojure
(require '[sdk.entity.iframe_instance :as e-iframe_instance])

(def iframe_instance (e-iframe_instance/load (api/iframe_instance client nil) (vs/jm "id" "iframe_instance_id" "account_id" "account_id" "payment_iframe_id" "payment_iframe_id") nil))
```

#### Example: Create

```clojure
(def iframe_instance
  (e-iframe_instance/create (api/iframe_instance client nil)
    (vs/jm
      "account_id" "example_account_id"  ;; string
      "payment_iframe_id" "example_payment_iframe_id"  ;; string
      "label" "example_label"  ;; string
      )
    nil))
```


### N3D

Create an instance: `(def n3_d (api/n3_d client nil))`


### Record

Create an instance: `(def record (api/record client nil))`

#### Operations

| Method | Description |
| --- | --- |
| `(remove ent match ctrl)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `id` | `string` |  |


### Subscription

Create an instance: `(def subscription (api/subscription client nil))`

#### Operations

| Method | Description |
| --- | --- |
| `(load ent match ctrl)` | Load a single entity by match criteria. |
| `(update ent data ctrl)` | Update an existing entity. |
| `(remove ent match ctrl)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `createdAt` | `string` | When this schedule was created |
| `enabled` | `boolean` | Whether this schedule is enabled or not |
| `id` | `string` | The ID of the schedule |
| `periodDate` | `string` | The date that should be used to calculate when a schedule should run |
| `periodId` | `string` | How often a specified action should happen. |
| `records` | `vector` |  |
| `responseFormat` | `string` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `string` | The ShieldConex template reference |
| `updatedAt` | `string` | When this record was last updated |

#### Example: Load

```clojure
(require '[sdk.entity.subscription :as e-subscription])

(def subscription (e-subscription/load (api/subscription client nil) (vs/jm "id" "subscription_id" "account_id" "account_id") nil))
```


### ThreeDSecureBrowserAuthenticate

Create an instance: `(def three_d_secure_browser_authenticate (api/three_d_secure_browser_authenticate client nil))`

#### Operations

| Method | Description |
| --- | --- |
| `(create ent data ctrl)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `browser` | `map` |  |
| `card` | `map` |  |
| `challenge` | `map` |  |
| `customer` | `any` |  |
| `purchase` | `map` |  |
| `serverTransactionID` | `string` | server transaction id |
| `shipping` | `map` |  |
| `status` | `string` | 3DS Internal status |
| `threeDSecureChallengeIndicator` | `string` |  |
| `threeDSecureId` | `string` | 3DSecure transaction id |
| `trace` | `map` |  |

#### Example: Create

```clojure
(require '[sdk.entity.three_d_secure_browser_authenticate :as e-three_d_secure_browser_authenticate])

(def three_d_secure_browser_authenticate
  (e-three_d_secure_browser_authenticate/create (api/three_d_secure_browser_authenticate client nil)
    (vs/jm
      "account_id" "example_account_id"  ;; string
      "resource_id" "example_resource_id"  ;; string
      )
    nil))
```


### ThreeDSecureBrowserInit

Create an instance: `(def three_d_secure_browser_init (api/three_d_secure_browser_init client nil))`

#### Operations

| Method | Description |
| --- | --- |
| `(create ent data ctrl)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `acsResultUrl` | `any` | acs result checker url |
| `acsUrl` | `any` | acs url |
| `cvv` | `string` |  |
| `expiry` | `string` | The expiration date of the card |
| `pan` | `string` |  |
| `paymentDetailsReference` | `string` | This is a reference to your payment details, separate to your Bluefin Payment token reference |
| `serverTransactionID` | `string` | server transaction id |
| `status` | `string` | 3DS Internal status |
| `threeDSecureData` | `string` | Acs method base 64 encoded url and token |
| `threeDSecureId` | `string` | 3DSecure transaction id |

#### Example: Create

```clojure
(require '[sdk.entity.three_d_secure_browser_init :as e-three_d_secure_browser_init])

(def three_d_secure_browser_init
  (e-three_d_secure_browser_init/create (api/three_d_secure_browser_init client nil)
    (vs/jm
      "account_id" "example_account_id"  ;; string
      "expiry" "example_expiry"  ;; string
      "pan" "example_pan"  ;; string
      )
    nil))
```


### TransactionDetail

Create an instance: `(def transaction_detail (api/transaction_detail client nil))`

#### Operations

| Method | Description |
| --- | --- |
| `(load ent match ctrl)` | Load a single entity by match criteria. |
| `(update ent data ctrl)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `amounts` | `map` |  |
| `auth` | `map` |  |
| `card` | `map` | Details about the card used for the transaction |
| `customer` | `map` |  |
| `description` | `string` |  |
| `id` | `string` | Transaction id. |
| `items` | `vector` |  |
| `level2` | `map` |  |
| `level3` | `map` |  |
| `overrides` | `map` |  |
| `shippingAddress` | `map` |  |
| `status` | `string` | The status of the transaction \| Status \| Description \| \| ------------- \| --------------------------------------------- \| \| `APPROVED` \| The transaction was approved \| \| `DECLINED` \| The transaction was declined \| \| `FAILED` \| ??? |
| `timestamp` | `string` |  |
| `trace` | `map` |  |

#### Example: Load

```clojure
(require '[sdk.entity.transaction_detail :as e-transaction_detail])

(def transaction_detail (e-transaction_detail/load (api/transaction_detail client nil) (vs/jm "account_id" "account_id" "transaction_id" "transaction_id") nil))
```


### TransactionMeta

Create an instance: `(def transaction_meta (api/transaction_meta client nil))`

#### Operations

| Method | Description |
| --- | --- |
| `(create ent data ctrl)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `customer` | `map` |  |
| `description` | `string` |  |
| `items` | `vector` |  |
| `level2` | `map` |  |
| `level3` | `map` |  |
| `shippingAddress` | `map` |  |
| `trace` | `map` |  |

#### Example: Create

```clojure
(require '[sdk.entity.transaction_meta :as e-transaction_meta])

(def transaction_meta
  (e-transaction_meta/create (api/transaction_meta client nil)
    (vs/jm
      "account_id" "example_account_id"  ;; string
      )
    nil))
```


### Webhook

Create an instance: `(def webhook (api/webhook client nil))`

#### Operations

| Method | Description |
| --- | --- |
| `(list ent match ctrl)` | List entities, optionally matching the given criteria. |
| `(load ent match ctrl)` | Load a single entity by match criteria. |
| `(create ent data ctrl)` | Create a new entity with the given data. |
| `(update ent data ctrl)` | Update an existing entity. |
| `(remove ent match ctrl)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `event` | `string` |  |
| `id` | `string` |  |
| `url` | `string` | Where we should sent a notification about updates |

#### Example: Load

```clojure
(require '[sdk.entity.webhook :as e-webhook])

(def webhook (e-webhook/load (api/webhook client nil) (vs/jm "id" "webhook_id" "account_id" "account_id") nil))
```

#### Example: List

```clojure
(def webhook-list (e-webhook/list (api/webhook client nil) (vs/jm "account_id" "example") nil))
```

#### Example: Create

```clojure
(def webhook
  (e-webhook/create (api/webhook client nil)
    (vs/jm
      "account_id" "example_account_id"  ;; string
      "event" "example_event"  ;; string
      "url" "example_url"  ;; string
      )
    nil))
```

## Features

This SDK ships 12 optional features.
Each is **inactive until you switch it on**, so an SDK you have not
configured behaves exactly as if none of them existed, with no measurable overhead.

Activate a feature by name in the `feature` client option:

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

| Option | Type |
|---|---|
| `now` | function |
| `sink` | function |

Set `feature.audit.active` to enable it, then override any of the options above.

### clienttrack

Client tracking.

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

Set `feature.clienttrack.active` to enable it, then override any of the options above.

### debug

Debug capture.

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

Set `feature.debug.active` to enable it, then override any of the options above.

### idempotency

Idempotency.

| Option | Default |
|---|---|
| `active` | `false` |
| `header` | `'Idempotency-Key'` |
| `methods` | `['POST', 'PUT', 'PATCH', 'DELETE']` |
| `ops` | `['create', 'update', 'remove']` |

| Option | Type |
|---|---|
| `keygen` | function |

Set `feature.idempotency.active` to enable it, then override any of the options above.

### log

Logging.

| Option | Default |
|---|---|
| `active` | `false` |

| Option | Type |
|---|---|
| `level` | string |
| `logger` | any |

Set `feature.log.active` to enable it, then override any of the options above.

### metrics

Metrics.

| Option | Default |
|---|---|
| `active` | `false` |

| Option | Type |
|---|---|
| `now` | function |
| `sink` | function |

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
| `next` | `'auto'` |
| `pageParam` | `'page'` |
| `startPage` | `1` |

| Option | Type |
|---|---|
| `limit` | number |
| `ops` | list |

Set `feature.paging.active` to enable it, then override any of the options above.

### ratelimit

Rate limiting.

| Option | Default |
|---|---|
| `active` | `false` |
| `rate` | `5` |

| Option | Type |
|---|---|
| `burst` | number |
| `now` | function |
| `sleep` | function |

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

| Option | Type |
|---|---|
| `jitter` | boolean |
| `sleep` | function |

Set `feature.retry.active` to enable it, then override any of the options above.

`retry` wraps the transport, so its position among the other
transport features decides what it sees. A feature activated later wraps one
activated earlier.

### telemetry

Telemetry.

| Option | Default |
|---|---|
| `active` | `false` |

| Option | Type |
|---|---|
| `exporter` | function |
| `headers` | map |
| `idgen` | function |
| `now` | function |

Set `feature.telemetry.active` to enable it, then override any of the options above.

### test

Test transport.

| Option | Default |
|---|---|
| `active` | `false` |

| Option | Type |
|---|---|
| `binary` | map |
| `entity` | map |
| `net` | map |

Set `feature.test.active` to enable it, then override any of the options above.

### timeout

Timeout.

| Option | Default |
|---|---|
| `active` | `false` |
| `ms` | `30000` |

| Option | Type |
|---|---|
| `clearTimer` | function |
| `now` | function |
| `setTimer` | function |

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

- **PrePoint**: Resolves which API endpoint to call based on the operation name and entity configuration.
- **PreSpec**: Builds the HTTP spec — URL, method, headers, body — from the resolved point and the caller's parameters.
- **PreRequest**: Sends the HTTP request. Features can intercept here to replace the transport.
- **PreResponse**: Parses the raw HTTP response.
- **PreResult**: Extracts the business data from the parsed response.
- **PreDone**: Final stage before returning to the caller. Entity state (match, data) is updated here.

If any stage errors, the pipeline short-circuits and the error surfaces
to the caller — see [Error handling](#error-handling) for how that looks
in this language.

### Features and hooks

Features are the extension mechanism. A feature is an atom wrapping a
map, with a function under the name of each pipeline stage it implements
(e.g. `"PrePoint"`). Each function receives the context.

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

### Data as struct value maps

The Clojure SDK represents API data with the vendored `voxgig.struct`
value model (ordered, Java-backed maps and lists) rather than typed
records. This mirrors the dynamic nature of the API and keeps the SDK
flexible — no code generation is needed when the API schema changes.

Build request maps with `(vs/jm "k" v ...)` and lists with
`(vs/jt v ...)`; read values with `(vs/getprop m "k")`. Use
`(vs/ismap x)` to safely check that a value is a map.

### Namespace structure

```
clojure/
├── src/sdk/api.clj        -- public API namespace (entity accessors)
├── src/sdk/client.clj     -- client constructors (make-sdk, test-sdk)
├── src/sdk/config.clj     -- generated configuration
├── src/sdk/schema.clj     -- generated option + entity specs
├── src/sdk/core.clj       -- core types, context and pipeline
├── src/sdk/features.clj   -- feature factory
├── src/sdk/entity/        -- entity namespaces (one per entity)
├── src/voxgig/struct.clj  -- vendored struct value library
└── test/                  -- test suites
```

Require `[sdk.api :as api]` for the public surface, and an entity
namespace (e.g. `[sdk.entity.account :as e-account]`)
only when you call its operations directly.

### Entity state

Entity instances are stateful. After a successful `load`, the entity
stores the returned data and match criteria internally.

```clojure
(require '[sdk.api :as api]
         '[sdk.entity.iframe_instance :as e-iframe_instance]
         '[voxgig.struct :as vs])

(def iframe_instance (api/iframe_instance client nil))
(e-iframe_instance/load iframe_instance (vs/jm "account_id" "example" "id" "example_id" "payment_iframe_id" "example") nil)

;; ((:data-get iframe_instance)) now returns the iframe_instance data from the last load
;; ((:match-get iframe_instance)) returns the last match criteria
```

Call `((:make iframe_instance))` to create a fresh instance with the same configuration
but no stored state.

### Direct vs entity access

The entity interface handles URL construction, parameter placement,
and response parsing automatically. Use it for the operations each
entity declares.

`api/direct` gives full control over the HTTP request. Use it for
non-standard endpoints, bulk operations, or any path not modelled as
an entity. `api/prepare` builds the request without sending it — useful
for debugging or custom transport.


## Full Reference

See [REFERENCE.md](REFERENCE.md) for complete API reference
documentation including all method signatures, entity field schemas,
and detailed usage examples.
