# BluefinPayconex OCaml SDK



The OCaml SDK for the BluefinPayconex API — an entity-oriented client
following idiomatic OCaml conventions (a dependency-free library that compiles
with the stock `ocamlc`).

The SDK exposes the API as capitalised, semantic **Entities** — for example `Sdk_client.account_updater client Noval` — each
carrying a small, uniform set of operations (`list`, `load`, `create`, `update`, `remove`) instead of raw URL
paths and query strings. You work with named resources and verbs, which
keeps the cognitive load low.

> Other languages, the CLI, and MCP server live alongside this one — see
> the [top-level README](../README.md).


## Install
This package is not yet published to the opam registry. Install it from the
GitHub release tag (`ocaml/vX.Y.Z`, see [Releases](https://github.com/voxgig-sdk/bluefin-payconex-sdk/releases))
or from a source checkout. The SDK is dependency-free and compiles with the
stock `ocamlc` — no opam packages, no dune:

```bash
cd ocaml && make build
```


## Tutorial: your first API call

This tutorial walks through creating a client, listing entities, and
loading a specific record.

### 1. Create a client

```ocaml
open Voxgig_struct
open Sdk_helpers

let client = Sdk_client.make (jo [("apikey", Str (Sys.getenv "BLUEFIN_PAYCONEX_APIKEY"))])
```

### 3. Load an account_updater_subscription_with_result

AccountUpdaterSubscriptionWithResult is nested under account, so provide the `account_id`.
`e_load` resolves to the ENTITY and raises on error; `e_data_get` gives the
record.

```ocaml
(try
   let account_updater_subscription_with_result = (Sdk_client.account_updater_subscription_with_result client Noval).e_load (jo [("account_id", (Str "example_account_id")); ("subscription_id", (Str "example_subscription_id"))]) Noval in
   print_endline (stringify (account_updater_subscription_with_result.e_data_get ()))
 with Sdk_error.E err -> Printf.eprintf "load failed: %s\n" (Sdk_error.message err))
```

### 4. Create, update, and remove

```ocaml
(* Remove — resolves to the entity, marked deleted; it keeps its data *)
let removed = (Sdk_client.account_updater client Noval).e_remove (jo [("account_id", (Str "example_account_id")); ("subscription_id", (Str "example_subscription_id"))]) Noval in
Printf.printf "deleted: %b\n" removed.e_deleted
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

For endpoints not covered by entity methods:

```ocaml
let result = Sdk_client.direct client (jo [
    ("path", Str "/api/resource/{id}");
    ("method", Str "GET");
    ("params", jo [("id", Str "example")]);
]) in
(match getp result "ok" with
 | Bool true ->
   print_endline (stringify (getp result "status"));  (* 200 *)
   print_endline (stringify (getp result "data"))      (* response body *)
 | _ ->
   (* A non-2xx response carries status + data (the error body); a transport
      failure carries err instead. Read whichever is present. *)
   print_endline (stringify (getp result "status"));
   print_endline (stringify (getp result "err")))
```

### Prepare a request without sending it

```ocaml
(* prepare returns the fetch definition and raises on error. *)
let fetchdef = Sdk_client.prepare client (jo [
    ("path", Str "/api/resource/{id}");
    ("method", Str "DELETE");
    ("params", jo [("id", Str "example")]);
]) in
print_endline (stringify (getp fetchdef "url"));
print_endline (stringify (getp fetchdef "method"));
print_endline (stringify (getp fetchdef "headers"))
```

### Use test mode

Create a mock client for unit testing — no server required:

```ocaml
let () =
  let client = Sdk_client.test () in
  (* Entity ops resolve to the ENTITY and raise on error. *)
  let three_d_secure_status = (Sdk_client.three_d_secure_status client Noval).e_load (empty_map ()) Noval in
  print_endline (stringify (three_d_secure_status.e_data_get ()))  (* the mock response record *)
```

### Use a custom fetch function

Replace the HTTP transport with your own function:

```ocaml
let mock_fetch = Func (fun _ _args _ _ ->
    jo [("status", Num 200.); ("statusText", Str "OK"); ("headers", empty_map ());
        ("json", json_thunk (jo [("id", Str "mock01")]))]) in
let client = Sdk_client.make (jo [
    ("base", Str "http://localhost:8080");
    ("system", jo [("fetch", mock_fetch)]);
]) in
ignore client
```

### Run live tests

Create a `.env.local` file at the project root:

```
BLUEFIN_PAYCONEX_TEST_LIVE=TRUE
BLUEFIN_PAYCONEX_APIKEY=<your-key>
```

Then run:

```bash
cd ocaml && make test
```


## Reference

### Sdk_client

```ocaml
open Voxgig_struct
open Sdk_helpers

let client = Sdk_client.make options
```

Creates a new SDK client from a `value` options map. Use `Sdk_client.make0 ()`
for defaults.

| Option | Type | Description |
| --- | --- | --- |
| `apikey` | `string` | API key for authentication. |
| `base` | `string` | Base URL of the API server. |
| `prefix` | `string` | URL path prefix prepended to all requests. |
| `suffix` | `string` | URL path suffix appended to all requests. |
| `feature` | `map` | Feature activation flags. |
| `extend` | `list` | Additional feature instances to load. |
| `system` | `map` | System overrides (e.g. custom `fetch` function). |

### Sdk_client.test

```ocaml
let client = Sdk_client.test_with testopts sdkopts
```

Creates a test-mode client with mock transport. Both arguments may be `Noval`
(`Sdk_client.test ()` uses defaults).

### Sdk_client functions

| Function | Signature | Description |
| --- | --- | --- |
| `make` | `value -> sdk_client` | Construct a client from options. |
| `make0` | `unit -> sdk_client` | Construct a client with defaults. |
| `prepare` | `sdk_client -> value -> value` | Build an HTTP request definition without sending. Raises on error. |
| `direct` | `sdk_client -> value -> value` | Build and send an HTTP request. Returns a result map (branch on `ok`). |
| `account_updater` | `sdk_client -> value -> entity_obj` | An AccountUpdater entity accessor. |
| `account_updater_schedule` | `sdk_client -> value -> entity_obj` | An AccountUpdaterSchedule entity accessor. |
| `account_updater_schedule_with_result` | `sdk_client -> value -> entity_obj` | An AccountUpdaterScheduleWithResult entity accessor. |
| `account_updater_subscription_with_result` | `sdk_client -> value -> entity_obj` | An AccountUpdaterSubscriptionWithResult entity accessor. |
| `account_updater_update` | `sdk_client -> value -> entity_obj` | An AccountUpdaterUpdate entity accessor. |
| `api_key` | `sdk_client -> value -> entity_obj` | An ApiKey entity accessor. |
| `apple_pay_merchant_detail` | `sdk_client -> value -> entity_obj` | An ApplePayMerchantDetail entity accessor. |
| `apple_pay_session` | `sdk_client -> value -> entity_obj` | An ApplePaySession entity accessor. |
| `dynamic_descriptor` | `sdk_client -> value -> entity_obj` | A DynamicDescriptor entity accessor. |
| `i_frame_create_instance` | `sdk_client -> value -> entity_obj` | An IFrameCreateInstance entity accessor. |
| `i_frame_instance` | `sdk_client -> value -> entity_obj` | An IFrameInstance entity accessor. |
| `iframe` | `sdk_client -> value -> entity_obj` | An Iframe entity accessor. |
| `init` | `sdk_client -> value -> entity_obj` | An Init entity accessor. |
| `list_api_key_scopes_entry` | `sdk_client -> value -> entity_obj` | A ListApiKeyScopesEntry entity accessor. |
| `payment_iframe` | `sdk_client -> value -> entity_obj` | A PaymentIframe entity accessor. |
| `three_d_secure_auth` | `sdk_client -> value -> entity_obj` | A ThreeDSecureAuth entity accessor. |
| `three_d_secure_browser_init` | `sdk_client -> value -> entity_obj` | A ThreeDSecureBrowserInit entity accessor. |
| `three_d_secure_status` | `sdk_client -> value -> entity_obj` | A ThreeDSecureStatus entity accessor. |
| `transaction_detail` | `sdk_client -> value -> entity_obj` | A TransactionDetail entity accessor. |
| `webhook` | `sdk_client -> value -> entity_obj` | A Webhook entity accessor. |

### Entity interface

All entities are `entity_obj` records sharing the same fields.

| Field | Signature | Description |
| --- | --- | --- |
| `e_load` | `value -> value -> entity_obj` | Load a single entity by match criteria. Resolves to the entity. Raises on error. |
| `e_list` | `value -> value -> entity_obj list` | List entities matching the criteria. Resolves to one entity per record. Raises on error. |
| `e_create` | `value -> value -> entity_obj` | Create a new entity. Resolves to the entity. Raises on error. |
| `e_update` | `value -> value -> entity_obj` | Update an existing entity. Resolves to the entity. Raises on error. |
| `e_remove` | `value -> value -> entity_obj` | Remove an entity. Resolves to the entity, marked deleted. Raises on error. |
| `e_data_get` | `unit -> value` | Get entity data. |
| `e_data_set` | `value -> unit` | Set entity data. |
| `e_match_get` | `unit -> value` | Get entity match criteria. |
| `e_match_set` | `value -> unit` | Set entity match criteria. |
| `e_make` | `unit -> entity_obj` | Create a new instance with the same options. |
| `e_name` | `string` | The entity name. |

### Result shape

Entity operations resolve to the ENTITY, not the raw record — `e_list` to
one entity per record — and raise `Sdk_error.E` on error. The record is
reached through `e_data_get`, which returns the entity's data container.
`e_remove` resolves to the entity marked deleted (`e_deleted`); it keeps the
data it held. Wrap calls in `try`/`with` to handle failures.

The `direct` escape hatch never raises — it returns a result `value` map
you branch on via `getp result "ok"`:

| Key | Type | Description |
| --- | --- | --- |
| `ok` | `Bool` | `Bool true` if the HTTP status is 2xx. |
| `status` | `Num` | HTTP status code. |
| `headers` | `Map` | Response headers. |
| `data` | `value` | Parsed JSON response body. |

On error, `ok` is `Bool false` and `err` carries the error value.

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

Create an instance: `let account_updater = Sdk_client.account_updater client Noval`

#### Operations

| Method | Description |
| --- | --- |
| `e_remove reqmatch ctrl` | Remove the matching entity. Resolves to the entity, marked deleted. |


### AccountUpdaterSchedule

Create an instance: `let account_updater_schedule = Sdk_client.account_updater_schedule client Noval`

#### Operations

| Method | Description |
| --- | --- |
| `e_create reqdata ctrl` | Create a new entity with the given data. Resolves to the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `enabled` | `bool` | Whether the schedule is enabled or disabled |
| `periodDate` | `string` | The date that should be used for calculating when a token should be sent to card_sync |
| `periodId` | `string` | How often a specified action should happen. |
| `responseFormat` | `string` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `tokens` | `value list` |  |

#### Example: Create

```ocaml
let account_updater_schedule = (Sdk_client.account_updater_schedule client Noval).e_create (jo [
    ("account_id", (Str "example_account_id"));  (* string *)
    ("periodId", (Str "example_periodId"));  (* string *)
    ("tokens", (empty_list ()));  (* value list *)
]) Noval
let account_updater_schedule_data = account_updater_schedule.e_data_get ()
```


### AccountUpdaterScheduleWithResult

Create an instance: `let account_updater_schedule_with_result = Sdk_client.account_updater_schedule_with_result client Noval`

#### Operations

| Method | Description |
| --- | --- |
| `e_create reqdata ctrl` | Create a new entity with the given data. Resolves to the entity. |
| `e_list reqmatch ctrl` | List entities, optionally matching the given criteria. Resolves to one entity per record. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `cards` | `value list` |  |
| `createdAt` | `string` | When this record was created |
| `enabled` | `bool` | Whether the schedule is enabled or disabled |
| `expiry` | `string` | The card expiration of the record |
| `id` | `string` | The ID of this record |
| `mostRecentUpdate` | `value map` |  |
| `periodDate` | `string` | The date that should be used for calculating when a token should be sent to card_sync |
| `periodId` | `string` | How often a specified action should happen. |
| `responseFormat` | `string` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `token` | `string` | The token that can be used to fetch the real PAN to be updated |
| `tokens` | `value list` |  |
| `type` | `string` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `updatedAt` | `string` | When this record was updated |

#### Example: List

```ocaml
(* One ENTITY per record. *)
let account_updater_schedule_with_results = (Sdk_client.account_updater_schedule_with_result client Noval).e_list (empty_map ()) Noval
let account_updater_schedule_with_result_datas = List.map (fun e -> e.e_data_get ()) account_updater_schedule_with_results
```

#### Example: Create

```ocaml
let account_updater_schedule_with_result = (Sdk_client.account_updater_schedule_with_result client Noval).e_create (jo [
    ("account_id", (Str "example_account_id"));  (* string *)
    ("cards", (empty_list ()));  (* value list *)
    ("createdAt", (Str "example_createdAt"));  (* string *)
    ("id", (Str "example_id"));  (* string *)
    ("periodId", (Str "example_periodId"));  (* string *)
    ("token", (Str "example_token"));  (* string *)
    ("tokens", (empty_list ()));  (* value list *)
    ("type", (Str "example_type"));  (* string *)
    ("updatedAt", (Str "example_updatedAt"));  (* string *)
]) Noval
let account_updater_schedule_with_result_data = account_updater_schedule_with_result.e_data_get ()
```


### AccountUpdaterSubscriptionWithResult

Create an instance: `let account_updater_subscription_with_result = Sdk_client.account_updater_subscription_with_result client Noval`

#### Operations

| Method | Description |
| --- | --- |
| `e_create reqdata ctrl` | Create a new entity with the given data. Resolves to the entity. |
| `e_load reqmatch ctrl` | Load a single entity by match criteria. Resolves to the entity. |
| `e_update reqdata ctrl` | Update an existing entity. Resolves to the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `createdAt` | `string` | When this schedule was created |
| `enabled` | `bool` | Whether this schedule is enabled or not |
| `id` | `string` | The ID of the schedule |
| `periodDate` | `string` | The date that should be used to calculate when a schedule should run |
| `periodId` | `string` | How often a specified action should happen. |
| `records` | `value list` |  |
| `responseFormat` | `string` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `string` | The ShieldConex template reference |
| `updatedAt` | `string` | When this record was last updated |

#### Example: Load

```ocaml
(* The op resolves to the ENTITY; the record is inside it. *)
let account_updater_subscription_with_result = (Sdk_client.account_updater_subscription_with_result client Noval).e_load (jo [("account_id", (Str "account_id")); ("subscription_id", (Str "subscription_id"))]) Noval
let account_updater_subscription_with_result_data = account_updater_subscription_with_result.e_data_get ()
```

#### Example: Create

```ocaml
let account_updater_subscription_with_result = (Sdk_client.account_updater_subscription_with_result client Noval).e_create (jo [
    ("account_id", (Str "example_account_id"));  (* string *)
    ("subscription_id", (Str "example_subscription_id"));  (* string *)
]) Noval
let account_updater_subscription_with_result_data = account_updater_subscription_with_result.e_data_get ()
```


### AccountUpdaterUpdate

Create an instance: `let account_updater_update = Sdk_client.account_updater_update client Noval`

#### Operations

| Method | Description |
| --- | --- |
| `e_load reqmatch ctrl` | Load a single entity by match criteria. Resolves to the entity. |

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
| `recurringSchedules` | `value list` | The list of PayConex recurring schedules associated with this update |
| `status` | `string` | The status that was returned for a specific update request from the AccountUpdater Service. |
| `updateId` | `string` | The ID linking updates together |
| `updatedAt` | `string` | The time that the record was updated at |

#### Example: Load

```ocaml
(* The op resolves to the ENTITY; the record is inside it. *)
let account_updater_update = (Sdk_client.account_updater_update client Noval).e_load (jo [("id", (Str "account_updater_update_id")); ("account_id", (Str "account_id"))]) Noval
let account_updater_update_data = account_updater_update.e_data_get ()
```


### ApiKey

Create an instance: `let api_key = Sdk_client.api_key client Noval`

#### Operations

| Method | Description |
| --- | --- |
| `e_create reqdata ctrl` | Create a new entity with the given data. Resolves to the entity. |
| `e_list reqmatch ctrl` | List entities, optionally matching the given criteria. Resolves to one entity per record. |
| `e_load reqmatch ctrl` | Load a single entity by match criteria. Resolves to the entity. |
| `e_remove reqmatch ctrl` | Remove the matching entity. Resolves to the entity, marked deleted. |
| `e_update reqdata ctrl` | Update an existing entity. Resolves to the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `accounts` | `value list` |  |
| `enabled` | `bool` | Indicates if the key is enabled. |
| `expiresAt` | `string` | Timestamp at which point this API Key will expire. |
| `expiresIn` | `string` | How long this key should live for. |
| `id` | `string` | The ID of this APIKey |
| `label` | `string` | A word or short phrase that describes an API Key. |
| `methods` | `value list` |  |
| `scopes` | `value list` |  |
| `secret` | `string` | Secret Key. |

#### Example: Load

```ocaml
(* The op resolves to the ENTITY; the record is inside it. *)
let api_key = (Sdk_client.api_key client Noval).e_load (jo [("id", (Str "api_key_id")); ("account_id", (Str "account_id"))]) Noval
let api_key_data = api_key.e_data_get ()
```

#### Example: List

```ocaml
(* One ENTITY per record. *)
let api_keys = (Sdk_client.api_key client Noval).e_list (empty_map ()) Noval
let api_key_datas = List.map (fun e -> e.e_data_get ()) api_keys
```

#### Example: Create

```ocaml
let api_key = (Sdk_client.api_key client Noval).e_create (jo [
    ("account_id", (Str "example_account_id"));  (* string *)
]) Noval
let api_key_data = api_key.e_data_get ()
```


### ApplePayMerchantDetail

Create an instance: `let apple_pay_merchant_detail = Sdk_client.apple_pay_merchant_detail client Noval`

#### Operations

| Method | Description |
| --- | --- |
| `e_create reqdata ctrl` | Create a new entity with the given data. Resolves to the entity. |
| `e_list reqmatch ctrl` | List entities, optionally matching the given criteria. Resolves to one entity per record. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `domains` | `value list` | The list of domains registered with ApplePay |
| `merchantUrl` | `string` | The Merchant URL |
| `partnerMerchantName` | `string` | The display name of the merchant |
| `payconexAccountId` | `string` | The Account ID of the account that made the request |

#### Example: List

```ocaml
(* One ENTITY per record. *)
let apple_pay_merchant_details = (Sdk_client.apple_pay_merchant_detail client Noval).e_list (empty_map ()) Noval
let apple_pay_merchant_detail_datas = List.map (fun e -> e.e_data_get ()) apple_pay_merchant_details
```

#### Example: Create

```ocaml
let apple_pay_merchant_detail = (Sdk_client.apple_pay_merchant_detail client Noval).e_create (jo [
    ("account_id", (Num 1.));  (* int *)
    ("domains", (empty_list ()));  (* value list *)
    ("merchantUrl", (Str "example_merchantUrl"));  (* string *)
    ("payconexAccountId", (Str "example_payconexAccountId"));  (* string *)
]) Noval
let apple_pay_merchant_detail_data = apple_pay_merchant_detail.e_data_get ()
```


### ApplePaySession

Create an instance: `let apple_pay_session = Sdk_client.apple_pay_session client Noval`

#### Operations

| Method | Description |
| --- | --- |
| `e_create reqdata ctrl` | Create a new entity with the given data. Resolves to the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `displayName` | `string` | The name that will be printed on the button |
| `display_name` | `string` | The name to be displayed on the payment sheet |
| `domainName` | `string` | The domain that requested the payment session |
| `epochTimestamp` | `int` | The timestamp for when the session was requested |
| `expiresAt` | `int` | When the session expires |
| `merchantIdentifier` | `string` | The Base64 representation of the merhchant identifier |
| `merchantSessionIdentifier` | `string` | The identifier for the current session |
| `nonce` | `int` | A unique nonce |
| `operationalAnalyticsIdentifier` | `string` | Identifier for Apple Analytics |
| `referrer` | `string` | The domain that the button will be loaded on |
| `retries` | `int` | The number of retries |
| `signature` | `string` | The signature returned by Apple |

#### Example: Create

```ocaml
let apple_pay_session = (Sdk_client.apple_pay_session client Noval).e_create (jo [
    ("account_id", (Num 1.));  (* int *)
    ("referrer", (Str "example_referrer"));  (* string *)
]) Noval
let apple_pay_session_data = apple_pay_session.e_data_get ()
```


### DynamicDescriptor

Create an instance: `let dynamic_descriptor = Sdk_client.dynamic_descriptor client Noval`

#### Operations

| Method | Description |
| --- | --- |
| `e_create reqdata ctrl` | Create a new entity with the given data. Resolves to the entity. |
| `e_list reqmatch ctrl` | List entities, optionally matching the given criteria. Resolves to one entity per record. |
| `e_load reqmatch ctrl` | Load a single entity by match criteria. Resolves to the entity. |
| `e_remove reqmatch ctrl` | Remove the matching entity. Resolves to the entity, marked deleted. |
| `e_update reqdata ctrl` | Update an existing entity. Resolves to the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `city` | `string` | City for the dynamic descriptor |
| `descriptor` | `string` | Descriptor content |
| `id` | `string` | The Alphanumeric ID of the dynamic descriptor |
| `name` | `string` | Name of the dynamic descriptor |
| `state` | `string` |  |

#### Example: Load

```ocaml
(* The op resolves to the ENTITY; the record is inside it. *)
let dynamic_descriptor = (Sdk_client.dynamic_descriptor client Noval).e_load (jo [("id", (Str "dynamic_descriptor_id")); ("account_id", (Str "account_id"))]) Noval
let dynamic_descriptor_data = dynamic_descriptor.e_data_get ()
```

#### Example: List

```ocaml
(* One ENTITY per record. *)
let dynamic_descriptors = (Sdk_client.dynamic_descriptor client Noval).e_list (empty_map ()) Noval
let dynamic_descriptor_datas = List.map (fun e -> e.e_data_get ()) dynamic_descriptors
```

#### Example: Create

```ocaml
let dynamic_descriptor = (Sdk_client.dynamic_descriptor client Noval).e_create (jo [
    ("account_id", (Str "example_account_id"));  (* string *)
]) Noval
let dynamic_descriptor_data = dynamic_descriptor.e_data_get ()
```


### IFrameCreateInstance

Create an instance: `let i_frame_create_instance = Sdk_client.i_frame_create_instance client Noval`

#### Operations

| Method | Description |
| --- | --- |
| `e_create reqdata ctrl` | Create a new entity with the given data. Resolves to the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `amount` | `string` | The amount that the payment iFrame is for |
| `currency` | `string` |  |
| `customer` | `value map` |  |
| `initializeTransaction` | `bool` | Make a tranaction init in the background |
| `label` | `string` | A word or short phrase that describes the iframe instance. |
| `language` | `string` |  |
| `reference` | `string` | Merchant reference. |
| `timeout` | `float` | timeout in seconds |
| `tokens` | `value list` |  |

#### Example: Create

```ocaml
let i_frame_create_instance = (Sdk_client.i_frame_create_instance client Noval).e_create (jo [
    ("account_id", (Str "example_account_id"));  (* string *)
    ("payment_iframe_id", (Str "example_payment_iframe_id"));  (* string *)
    ("label", (Str "example_label"));  (* string *)
]) Noval
let i_frame_create_instance_data = i_frame_create_instance.e_data_get ()
```


### IFrameInstance

Create an instance: `let i_frame_instance = Sdk_client.i_frame_instance client Noval`

#### Operations

| Method | Description |
| --- | --- |
| `e_load reqmatch ctrl` | Load a single entity by match criteria. Resolves to the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `id` | `string` |  |

#### Example: Load

```ocaml
(* The op resolves to the ENTITY; the record is inside it. *)
let i_frame_instance = (Sdk_client.i_frame_instance client Noval).e_load (jo [("id", (Str "i_frame_instance_id")); ("account_id", (Str "account_id")); ("payment_iframe_id", (Str "payment_iframe_id"))]) Noval
let i_frame_instance_data = i_frame_instance.e_data_get ()
```


### Iframe

Create an instance: `let iframe = Sdk_client.iframe client Noval`

#### Operations

| Method | Description |
| --- | --- |
| `e_create reqdata ctrl` | Create a new entity with the given data. Resolves to the entity. |
| `e_list reqmatch ctrl` | List entities, optionally matching the given criteria. Resolves to one entity per record. |
| `e_load reqmatch ctrl` | Load a single entity by match criteria. Resolves to the entity. |
| `e_update reqdata ctrl` | Update an existing entity. Resolves to the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `achSettings` | `value map` |  |
| `allowedParentDomains` | `value list` | Only load the iframe if the parent page's domain matches one of the values. |
| `allowedPaymentMethods` | `value list` |  |
| `cardSettings` | `value map` |  |
| `clickToPaySettings` | `value map` | Settings for Click to Pay |
| `currency` | `string` |  |
| `id` | `string` |  |
| `label` | `string` | A word or short phrase that describes the iframe instance. |
| `language` | `string` | The language to render the payment form in |
| `timeout` | `float` | timeout in seconds |

#### Example: Load

```ocaml
(* The op resolves to the ENTITY; the record is inside it. *)
let iframe = (Sdk_client.iframe client Noval).e_load (jo [("account_id", (Str "account_id")); ("iframe_id", (Str "iframe_id"))]) Noval
let iframe_data = iframe.e_data_get ()
```

#### Example: List

```ocaml
(* One ENTITY per record. *)
let iframes = (Sdk_client.iframe client Noval).e_list (empty_map ()) Noval
let iframe_datas = List.map (fun e -> e.e_data_get ()) iframes
```

#### Example: Create

```ocaml
let iframe = (Sdk_client.iframe client Noval).e_create (jo [
    ("account_id", (Str "example_account_id"));  (* string *)
    ("allowedParentDomains", (empty_list ()));  (* value list *)
    ("allowedPaymentMethods", (empty_list ()));  (* value list *)
    ("label", (Str "example_label"));  (* string *)
]) Noval
let iframe_data = iframe.e_data_get ()
```


### Init

Create an instance: `let init = Sdk_client.init client Noval`

#### Operations

| Method | Description |
| --- | --- |
| `e_create reqdata ctrl` | Create a new entity with the given data. Resolves to the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `customer` | `value map` |  |
| `description` | `string` |  |
| `items` | `value list` |  |
| `level2` | `value map` |  |
| `level3` | `value map` |  |
| `shippingAddress` | `value map` |  |
| `trace` | `value map` |  |

#### Example: Create

```ocaml
let init = (Sdk_client.init client Noval).e_create (jo [
    ("account_id", (Str "example_account_id"));  (* string *)
    ("shippingAddress", (empty_map ()));  (* value map *)
]) Noval
let init_data = init.e_data_get ()
```


### ListApiKeyScopesEntry

Create an instance: `let list_api_key_scopes_entry = Sdk_client.list_api_key_scopes_entry client Noval`

#### Operations

| Method | Description |
| --- | --- |
| `e_list reqmatch ctrl` | List entities, optionally matching the given criteria. Resolves to one entity per record. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `category` | `string` | Scoped category |
| `description` | `string` | A short description for the scope |
| `enabled` | `bool` | Indicates if the scope is enabled. |
| `level` | `int` | The scopes level. |
| `scope` | `string` | | **Scope** | **Description** | |---------------------------------------|------------------------------------| | `pcx:account_updater:results:read` |View Account Updater results | | `pcx:account_updater:schedules:create` |Create an Account… |

#### Example: List

```ocaml
(* One ENTITY per record. *)
let list_api_key_scopes_entrys = (Sdk_client.list_api_key_scopes_entry client Noval).e_list (empty_map ()) Noval
let list_api_key_scopes_entry_datas = List.map (fun e -> e.e_data_get ()) list_api_key_scopes_entrys
```


### PaymentIframe

Create an instance: `let payment_iframe = Sdk_client.payment_iframe client Noval`

#### Operations

| Method | Description |
| --- | --- |
| `e_remove reqmatch ctrl` | Remove the matching entity. Resolves to the entity, marked deleted. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `id` | `string` |  |


### ThreeDSecureAuth

Create an instance: `let three_d_secure_auth = Sdk_client.three_d_secure_auth client Noval`

#### Operations

| Method | Description |
| --- | --- |
| `e_create reqdata ctrl` | Create a new entity with the given data. Resolves to the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `browser` | `value map` |  |
| `card` | `value map` |  |
| `customer` | `value map` |  |
| `form` | `value` |  |
| `purchase` | `value map` |  |
| `responseCode` | `string` | Response code |
| `responseMessage` | `string` | Response Message |
| `shipping` | `value map` |  |
| `threeDSecureChallengeIndicator` | `string` |  |
| `trace` | `value map` |  |
| `transactionID` | `string` | 3D Secure Id |

#### Example: Create

```ocaml
let three_d_secure_auth = (Sdk_client.three_d_secure_auth client Noval).e_create (jo [
    ("3_d_id", (Str "example_3_d_id"));  (* string *)
    ("account_id", (Str "example_account_id"));  (* string *)
    ("browser", (empty_map ()));  (* value map *)
    ("card", (empty_map ()));  (* value map *)
    ("purchase", (empty_map ()));  (* value map *)
    ("shipping", (empty_map ()));  (* value map *)
]) Noval
let three_d_secure_auth_data = three_d_secure_auth.e_data_get ()
```


### ThreeDSecureBrowserInit

Create an instance: `let three_d_secure_browser_init = Sdk_client.three_d_secure_browser_init client Noval`

#### Operations

| Method | Description |
| --- | --- |
| `e_create reqdata ctrl` | Create a new entity with the given data. Resolves to the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `acsResultUrl` | `string` | acs result checker url |
| `acsUrl` | `string` | acs url |
| `cvv` | `string` |  |
| `expiry` | `string` | The expiration date of the card |
| `pan` | `string` |  |
| `paymentDetailsReference` | `string` | This is a reference to your payment details, separate to your Bluefin Payment token reference |
| `serverTransactionID` | `string` | server transaction id |
| `status` | `string` | 3DS Internal status |
| `threeDSecureData` | `string` | Acs method base 64 encoded url and token |
| `threeDSecureId` | `string` | 3DSecure transaction id |

#### Example: Create

```ocaml
let three_d_secure_browser_init = (Sdk_client.three_d_secure_browser_init client Noval).e_create (jo [
    ("account_id", (Str "example_account_id"));  (* string *)
    ("expiry", (Str "example_expiry"));  (* string *)
    ("pan", (Str "example_pan"));  (* string *)
]) Noval
let three_d_secure_browser_init_data = three_d_secure_browser_init.e_data_get ()
```


### ThreeDSecureStatus

Create an instance: `let three_d_secure_status = Sdk_client.three_d_secure_status client Noval`

#### Operations

| Method | Description |
| --- | --- |
| `e_load reqmatch ctrl` | Load a single entity by match criteria. Resolves to the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `error` | `value map` |  |
| `info` | `value map` |  |
| `serverTransactionID` | `string` | server transaction id |
| `status` | `string` | 3DS Internal status |
| `threeDSecure` | `value map` |  |
| `threeDSecureId` | `string` | 3DSecure transaction id |

#### Example: Load

```ocaml
(* The op resolves to the ENTITY; the record is inside it. *)
let three_d_secure_status = (Sdk_client.three_d_secure_status client Noval).e_load (jo [("3_d_id", (Str "3_d_id")); ("account_id", (Str "account_id"))]) Noval
let three_d_secure_status_data = three_d_secure_status.e_data_get ()
```


### TransactionDetail

Create an instance: `let transaction_detail = Sdk_client.transaction_detail client Noval`

#### Operations

| Method | Description |
| --- | --- |
| `e_load reqmatch ctrl` | Load a single entity by match criteria. Resolves to the entity. |
| `e_update reqdata ctrl` | Update an existing entity. Resolves to the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `amounts` | `value map` |  |
| `auth` | `value map` |  |
| `card` | `value map` | Details about the card used for the transaction |
| `customer` | `value map` |  |
| `description` | `string` |  |
| `id` | `string` | Transaction id. |
| `items` | `value list` |  |
| `level2` | `value map` |  |
| `level3` | `value map` |  |
| `overrides` | `value map` |  |
| `shippingAddress` | `value map` |  |
| `status` | `string` | The status of the transaction | Status | Description | | ------------- | --------------------------------------------- | | `APPROVED` | The transaction was approved | | `DECLINED` | The transaction was declined | | `FAILED` | ??? |
| `timestamp` | `string` |  |
| `trace` | `value map` |  |

#### Example: Load

```ocaml
(* The op resolves to the ENTITY; the record is inside it. *)
let transaction_detail = (Sdk_client.transaction_detail client Noval).e_load (jo [("account_id", (Str "account_id")); ("transaction_id", (Str "transaction_id"))]) Noval
let transaction_detail_data = transaction_detail.e_data_get ()
```


### Webhook

Create an instance: `let webhook = Sdk_client.webhook client Noval`

#### Operations

| Method | Description |
| --- | --- |
| `e_create reqdata ctrl` | Create a new entity with the given data. Resolves to the entity. |
| `e_list reqmatch ctrl` | List entities, optionally matching the given criteria. Resolves to one entity per record. |
| `e_load reqmatch ctrl` | Load a single entity by match criteria. Resolves to the entity. |
| `e_remove reqmatch ctrl` | Remove the matching entity. Resolves to the entity, marked deleted. |
| `e_update reqdata ctrl` | Update an existing entity. Resolves to the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `event` | `string` |  |
| `id` | `string` |  |
| `url` | `string` | Where we should sent a notification about updates |

#### Example: Load

```ocaml
(* The op resolves to the ENTITY; the record is inside it. *)
let webhook = (Sdk_client.webhook client Noval).e_load (jo [("id", (Str "webhook_id")); ("account_id", (Str "account_id"))]) Noval
let webhook_data = webhook.e_data_get ()
```

#### Example: List

```ocaml
(* One ENTITY per record. *)
let webhooks = (Sdk_client.webhook client Noval).e_list (empty_map ()) Noval
let webhook_datas = List.map (fun e -> e.e_data_get ()) webhooks
```

#### Example: Create

```ocaml
let webhook = (Sdk_client.webhook client Noval).e_create (jo [
    ("account_id", (Str "example_account_id"));  (* string *)
    ("event", (Str "example_event"));  (* string *)
    ("url", (Str "example_url"));  (* string *)
]) Noval
let webhook_data = webhook.e_data_get ()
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

### Data as `value`

The OCaml SDK uses a single dynamic `value` type throughout rather than a
typed record per entity. `value` is the vendored voxgig struct port (a
JSON-shaped variant: `Str`, `Num`, `Bool`, `List`, `Map`, `Null`,
`Noval`). This mirrors the dynamic nature of the API and keeps the SDK
flexible — no code generation is needed when the API schema changes.

Build request maps with the `jo` / `ja` helpers and read fields back with
`getp`; use `to_map` to safely coerce a value to a map.

### Module structure

```
ocaml/
├── sdk_client.ml               -- Main SDK client (constructors + accessors)
├── sdk_config.ml               -- Embedded API config + feature factory
├── sdk_error.ml                -- Branded error re-exports
├── sdk_entity_*.ml             -- Per-entity implementations (one each)
├── sdk_types.ml                -- Core pipeline types
├── sdk_helpers.ml              -- jo / ja / getp and friends
├── sdk_runtime.ml              -- Operation pipeline runner
├── sdk_features.ml             -- Built-in features (base, test, log)
├── utility/                    -- Vendored voxgig struct port
└── test/                       -- Test suites
```

The public surface lives in `Sdk_client` (the constructors and per-entity
accessors); `Sdk_helpers` carries the `jo` / `ja` / `getp` value
helpers. Open the runtime modules directly only when needed.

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
