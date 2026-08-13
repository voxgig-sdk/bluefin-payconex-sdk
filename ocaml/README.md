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
| `enabled` |  |
| `periodDate` |  |
| `periodId` |  |
| `responseFormat` |  |
| `tokens` |  |

Operations: Create.

API path: `/api/v4/accounts/{accountId}/account-updater/payconex/subscribe`

#### AccountUpdaterScheduleWithResult

| Field | Description |
| --- | --- |
| `cards` |  |
| `createdAt` |  |
| `enabled` |  |
| `expiry` |  |
| `id` |  |
| `mostRecentUpdate` |  |
| `periodDate` |  |
| `periodId` |  |
| `responseFormat` |  |
| `token` |  |
| `tokens` |  |
| `type` |  |
| `updatedAt` |  |

Operations: Create, List.

API path: `/api/v4/accounts/{accountId}/account-updater/pan/subscribe`

#### AccountUpdaterSubscriptionWithResult

| Field | Description |
| --- | --- |
| `createdAt` |  |
| `enabled` |  |
| `id` |  |
| `periodDate` |  |
| `periodId` |  |
| `records` |  |
| `responseFormat` |  |
| `templateRef` |  |
| `updatedAt` |  |

Operations: Create, Load, Update.

API path: `/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/pan`

#### AccountUpdaterUpdate

| Field | Description |
| --- | --- |
| `accountUpdaterScheduleRecordId` |  |
| `format` |  |
| `id` |  |
| `newExpiry` |  |
| `newToken` |  |
| `oldExpiry` |  |
| `oldToken` |  |
| `recurringSchedules` |  |
| `status` |  |
| `updateId` |  |
| `updatedAt` |  |

Operations: Load.

API path: `/api/v4/accounts/{account}/account-updater/updates/{updateId}`

#### ApiKey

| Field | Description |
| --- | --- |
| `accounts` |  |
| `enabled` |  |
| `expiresAt` |  |
| `expiresIn` |  |
| `id` |  |
| `label` |  |
| `methods` |  |
| `scopes` |  |
| `secret` |  |

Operations: Create, List, Load, Remove, Update.

API path: `/api/v4/accounts/{accountId}/api-keys`

#### ApplePayMerchantDetail

| Field | Description |
| --- | --- |
| `domains` |  |
| `merchantUrl` |  |
| `partnerMerchantName` |  |
| `payconexAccountId` |  |

Operations: Create, List.

API path: `/api/v4/accounts/{accountId}/applePay/enrollment`

#### ApplePaySession

| Field | Description |
| --- | --- |
| `displayName` |  |
| `display_name` |  |
| `domainName` |  |
| `epochTimestamp` |  |
| `expiresAt` |  |
| `merchantIdentifier` |  |
| `merchantSessionIdentifier` |  |
| `nonce` |  |
| `operationalAnalyticsIdentifier` |  |
| `referrer` |  |
| `retries` |  |
| `signature` |  |

Operations: Create.

API path: `/api/v4/accounts/{accountId}/applePay/session`

#### DynamicDescriptor

| Field | Description |
| --- | --- |
| `city` |  |
| `descriptor` |  |
| `id` |  |
| `name` |  |
| `state` |  |

Operations: Create, List, Load, Remove, Update.

API path: `/api/v4/accounts/{accountId}/dynamic_descriptors`

#### IFrameCreateInstance

| Field | Description |
| --- | --- |
| `amount` |  |
| `currency` |  |
| `customer` |  |
| `initializeTransaction` |  |
| `label` |  |
| `language` |  |
| `reference` |  |
| `timeout` |  |
| `tokens` |  |

Operations: Create.

API path: `/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/init`

#### IFrameInstance

| Field | Description |
| --- | --- |

Operations: Load.

API path: `/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/{iframeInstanceId}`

#### Iframe

| Field | Description |
| --- | --- |
| `achSettings` |  |
| `allowedParentDomains` |  |
| `allowedPaymentMethods` |  |
| `cardSettings` |  |
| `clickToPaySettings` |  |
| `currency` |  |
| `id` |  |
| `label` |  |
| `language` |  |
| `timeout` |  |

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
| `category` |  |
| `description` |  |
| `enabled` |  |
| `level` |  |
| `scope` |  |

Operations: List.

API path: `/api/v4/api-key-scopes`

#### PaymentIframe

| Field | Description |
| --- | --- |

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
| `responseCode` |  |
| `responseMessage` |  |
| `shipping` |  |
| `threeDSecureChallengeIndicator` |  |
| `trace` |  |
| `transactionID` |  |

Operations: Create.

API path: `/api/v4/accounts/{accountId}/3DS/{resourceId}/browser-authenticate`

#### ThreeDSecureBrowserInit

| Field | Description |
| --- | --- |
| `acsResultUrl` |  |
| `acsUrl` |  |
| `cvv` |  |
| `expiry` |  |
| `pan` |  |
| `paymentDetailsReference` |  |
| `serverTransactionID` |  |
| `status` |  |
| `threeDSecureData` |  |
| `threeDSecureId` |  |

Operations: Create.

API path: `/api/v4/accounts/{accountId}/3DS/init-card-details`

#### ThreeDSecureStatus

| Field | Description |
| --- | --- |
| `error` |  |
| `info` |  |
| `serverTransactionID` |  |
| `status` |  |
| `threeDSecure` |  |
| `threeDSecureId` |  |

Operations: Load.

API path: `/api/v4/accounts/{accountId}/3DS/{resourceId}/status`

#### TransactionDetail

| Field | Description |
| --- | --- |
| `amounts` |  |
| `auth` |  |
| `card` |  |
| `customer` |  |
| `description` |  |
| `id` |  |
| `items` |  |
| `level2` |  |
| `level3` |  |
| `overrides` |  |
| `shippingAddress` |  |
| `status` |  |
| `timestamp` |  |
| `trace` |  |

Operations: Load, Update.

API path: `/api/v4/accounts/{accountId}/payments/{transactionId}`

#### Webhook

| Field | Description |
| --- | --- |
| `event` |  |
| `id` |  |
| `url` |  |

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
| `enabled` | `bool` |  |
| `periodDate` | `string` |  |
| `periodId` | `string` |  |
| `responseFormat` | `string` |  |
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
| `createdAt` | `string` |  |
| `enabled` | `bool` |  |
| `expiry` | `string` |  |
| `id` | `string` |  |
| `mostRecentUpdate` | `value map` |  |
| `periodDate` | `string` |  |
| `periodId` | `string` |  |
| `responseFormat` | `string` |  |
| `token` | `string` |  |
| `tokens` | `value list` |  |
| `type` | `string` |  |
| `updatedAt` | `string` |  |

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
| `createdAt` | `string` |  |
| `enabled` | `bool` |  |
| `id` | `string` |  |
| `periodDate` | `string` |  |
| `periodId` | `string` |  |
| `records` | `value list` |  |
| `responseFormat` | `string` |  |
| `templateRef` | `string` |  |
| `updatedAt` | `string` |  |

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
| `accountUpdaterScheduleRecordId` | `string` |  |
| `format` | `string` |  |
| `id` | `string` |  |
| `newExpiry` | `string` |  |
| `newToken` | `string` |  |
| `oldExpiry` | `string` |  |
| `oldToken` | `string` |  |
| `recurringSchedules` | `value list` |  |
| `status` | `string` |  |
| `updateId` | `string` |  |
| `updatedAt` | `string` |  |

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
| `enabled` | `bool` |  |
| `expiresAt` | `string` |  |
| `expiresIn` | `string` |  |
| `id` | `string` |  |
| `label` | `string` |  |
| `methods` | `value list` |  |
| `scopes` | `value list` |  |
| `secret` | `string` |  |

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
| `domains` | `value list` |  |
| `merchantUrl` | `string` |  |
| `partnerMerchantName` | `string` |  |
| `payconexAccountId` | `string` |  |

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
| `displayName` | `string` |  |
| `display_name` | `string` |  |
| `domainName` | `string` |  |
| `epochTimestamp` | `int` |  |
| `expiresAt` | `int` |  |
| `merchantIdentifier` | `string` |  |
| `merchantSessionIdentifier` | `string` |  |
| `nonce` | `int` |  |
| `operationalAnalyticsIdentifier` | `string` |  |
| `referrer` | `string` |  |
| `retries` | `int` |  |
| `signature` | `string` |  |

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
| `city` | `string` |  |
| `descriptor` | `string` |  |
| `id` | `string` |  |
| `name` | `string` |  |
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
| `amount` | `string` |  |
| `currency` | `string` |  |
| `customer` | `value map` |  |
| `initializeTransaction` | `bool` |  |
| `label` | `string` |  |
| `language` | `string` |  |
| `reference` | `string` |  |
| `timeout` | `float` |  |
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
| `allowedParentDomains` | `value list` |  |
| `allowedPaymentMethods` | `value list` |  |
| `cardSettings` | `value map` |  |
| `clickToPaySettings` | `value map` |  |
| `currency` | `string` |  |
| `id` | `string` |  |
| `label` | `string` |  |
| `language` | `string` |  |
| `timeout` | `float` |  |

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
| `category` | `string` |  |
| `description` | `string` |  |
| `enabled` | `bool` |  |
| `level` | `int` |  |
| `scope` | `string` |  |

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
| `responseCode` | `string` |  |
| `responseMessage` | `string` |  |
| `shipping` | `value map` |  |
| `threeDSecureChallengeIndicator` | `string` |  |
| `trace` | `value map` |  |
| `transactionID` | `string` |  |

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
| `acsResultUrl` | `string` |  |
| `acsUrl` | `string` |  |
| `cvv` | `string` |  |
| `expiry` | `string` |  |
| `pan` | `string` |  |
| `paymentDetailsReference` | `string` |  |
| `serverTransactionID` | `string` |  |
| `status` | `string` |  |
| `threeDSecureData` | `string` |  |
| `threeDSecureId` | `string` |  |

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
| `serverTransactionID` | `string` |  |
| `status` | `string` |  |
| `threeDSecure` | `value map` |  |
| `threeDSecureId` | `string` |  |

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
| `card` | `value map` |  |
| `customer` | `value map` |  |
| `description` | `string` |  |
| `id` | `string` |  |
| `items` | `value list` |  |
| `level2` | `value map` |  |
| `level3` | `value map` |  |
| `overrides` | `value map` |  |
| `shippingAddress` | `value map` |  |
| `status` | `string` |  |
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
| `url` | `string` |  |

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

- **TestFeature**: In-memory mock transport for testing without a live server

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
