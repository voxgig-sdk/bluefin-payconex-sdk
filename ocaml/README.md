# BluefinPayconex OCaml SDK



The OCaml SDK for the BluefinPayconex API — an entity-oriented client
following idiomatic OCaml conventions (a dependency-free library that compiles
with the stock `ocamlc`).

The SDK exposes the API as semantic **Entities** — for example `Sdk_client.account client Noval` — each
carrying a small, uniform set of operations (`list`, `load`, `create`, `update`, `remove`) instead of raw URL
paths and query strings. You work with named resources and verbs, which
keeps the cognitive load low.

> Other languages, the CLI, and MCP server live alongside this one — see
> the [top-level README](../README.md).


## Install
This package is not yet published to opam. Install it from the
GitHub release tag (`ocaml/vX.Y.Z`, see [Tags](https://github.com/voxgig-sdk/bluefin-payconex-sdk/tags))
or from a source checkout. The SDK is dependency-free and compiles with the
stock `ocamlc` — no opam packages, no dune:

```bash
cd ocaml && make build
```


### On Windows

The Makefile's `clean`, `test`, `test-binary`, `test-codec`, `test-concurrency`, `test-corpus`, `test-feature`, `test-omni`, `test-primary`, and `test-sdk` recipes run Unix shell commands: on Windows, run
them from Git Bash or WSL. Its other recipes call the toolchain
directly and run from any shell, and each one names the command it runs.

## Set up with a coding agent

To add this SDK to a project with a coding agent, paste this prompt into
the agent in that project:

```text
Add the PayConex 4 SDK for OCaml to this project.
Install it from the release tag at https://github.com/voxgig-sdk/bluefin-payconex-sdk/tags. Its test client is `Sdk_client.test ()`.
Write one test that builds the test client, which answers from an
in-memory mock with no network or credentials, calls one entity
operation and checks the result. Entity operations return the entity,
not plain data. Run the test until it passes.
Then show me how to build the live client with my API key.
```


## Tutorial: your first API call

This tutorial walks through creating a client.

### 1. Create a client

```ocaml
open Voxgig_struct
open Sdk_helpers
open Sdk_types

let client = Sdk_client.make (jo [("apikey", Str (Sys.getenv "BLUEFIN_PAYCONEX_APIKEY")); ("secret", Str (Sys.getenv "BLUEFIN_PAYCONEX_SECRET"))])
```

### 2. Load an api_key

ApiKey is nested under account, so provide the `account_id`.
`e_load` resolves to the ENTITY and raises on error; `e_data_get` gives the
record.

```ocaml
(try
   let api_key = (Sdk_client.api_key client Noval).e_load (jo [("account_id", (Str "example_account_id")); ("id", (Str "example_id"))]) Noval in
   print_endline (stringify (api_key.e_data_get ()))
 with Sdk_error.E err -> Printf.eprintf "load failed: %s\n" (Sdk_error.message err))
```


## Error handling

Entity operations raise `Sdk_error.E` on failure, so wrap them in `try` ... `with`:

```ocaml
(try
   let iframe_instance = (Sdk_client.iframe_instance client Noval).e_load (jo [("account_id", (Str "example")); ("id", (Str "example_id")); ("payment_iframe_id", (Str "example"))]) Noval in
   print_endline (stringify (iframe_instance.e_data_get ()))
 with Sdk_error.E err -> Printf.eprintf "load failed: %s\n" (Sdk_error.message err))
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

`Sdk_client.direct` does **not** raise — it
returns the result map. Branch on `ok`; on failure `status` holds the HTTP
status (for error responses) and `err` holds a transport error:

```ocaml
let result = Sdk_client.direct client (jo [
    ("path", Str "/api/v4/accounts/{accountId}/account-updater/pan/subscribe");
    ("method", Str "POST");
    ("params", jo [("accountId", Str "example_id")]);
]) in
(match getp result "ok" with
 | Bool true -> ()
 | _ ->
   Printf.eprintf "request failed: %s %s\n"
     (stringify (getp result "status")) (stringify (getp result "err")))
```


## How-to guides

### Make a direct HTTP request

For endpoints not covered by entity methods:

```ocaml
let result = Sdk_client.direct client (jo [
    ("path", Str "/api/v4/accounts/{accountId}/account-updater/pan/subscribe");
    ("method", Str "POST");
    ("params", jo [("accountId", Str "example")]);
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
    ("path", Str "/api/v4/accounts/{accountId}/account-updater/pan/subscribe");
    ("method", Str "POST");
    ("params", jo [("accountId", Str "example")]);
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
  let iframe_instance = (Sdk_client.iframe_instance client Noval).e_load (jo [("id", Str "test01"); ("account_id", (Str "example")); ("payment_iframe_id", (Str "example"))]) Noval in
  print_endline (stringify (iframe_instance.e_data_get ()))  (* the mock response record *)
```

### Use a custom fetch function

Replace the HTTP transport with your own function:

```ocaml
let mock_fetch = Func (fun _ _args _ _ ->
    jo [("status", Num 200.); ("statusText", Str "OK"); ("headers", empty_map ());
        ("json", json_thunk (jo [("id", Str "mock01")]))]) in
let client = Sdk_client.make (jo [
    ("apikey", Str (Sys.getenv "BLUEFIN_PAYCONEX_APIKEY"));
    ("secret", Str (Sys.getenv "BLUEFIN_PAYCONEX_SECRET"));
    ("base", Str "http://localhost:8080");
    ("system", jo [("fetch", mock_fetch)]);
]) in
ignore client
```

### Run the test suite

The generated suite runs offline, against the mock transport. This SDK
has no live tests.

```bash
cd ocaml && make test
```


## Reference

### Sdk_client

```ocaml
open Voxgig_struct
open Sdk_helpers
open Sdk_types

let client = Sdk_client.make options
```

Creates a new SDK client from a `value` options map. Use `Sdk_client.make0 ()`
for defaults.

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
| `system` | `map` | System overrides, such as a custom fetch function. |
| `tls` | `map` | Trust for the transport's TLS: `fingerprint`, the server certificate's SHA-256, bare or colon-paired, or `ca`, a PEM trusted as the authority. Verification stays on. |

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
| `account` | `sdk_client -> value -> entity_obj` | An Account entity accessor. |
| `account_updater_schedule_with_result` | `sdk_client -> value -> entity_obj` | An AccountUpdaterScheduleWithResult entity accessor. |
| `account_updater_subscription_with_result` | `sdk_client -> value -> entity_obj` | An AccountUpdaterSubscriptionWithResult entity accessor. |
| `account_updater_update` | `sdk_client -> value -> entity_obj` | An AccountUpdaterUpdate entity accessor. |
| `api_key` | `sdk_client -> value -> entity_obj` | An ApiKey entity accessor. |
| `api_key_scope` | `sdk_client -> value -> entity_obj` | An ApiKeyScope entity accessor. |
| `apple_pay_merchant_detail` | `sdk_client -> value -> entity_obj` | An ApplePayMerchantDetail entity accessor. |
| `apple_pay_session` | `sdk_client -> value -> entity_obj` | An ApplePaySession entity accessor. |
| `dynamic_descriptor` | `sdk_client -> value -> entity_obj` | A DynamicDescriptor entity accessor. |
| `iframe` | `sdk_client -> value -> entity_obj` | An Iframe entity accessor. |
| `iframe_instance` | `sdk_client -> value -> entity_obj` | An IframeInstance entity accessor. |
| `n3_d` | `sdk_client -> value -> entity_obj` | A N3D entity accessor. |
| `record` | `sdk_client -> value -> entity_obj` | A Record entity accessor. |
| `subscription` | `sdk_client -> value -> entity_obj` | A Subscription entity accessor. |
| `three_d_secure_browser_authenticate` | `sdk_client -> value -> entity_obj` | A ThreeDSecureBrowserAuthenticate entity accessor. |
| `three_d_secure_browser_init` | `sdk_client -> value -> entity_obj` | A ThreeDSecureBrowserInit entity accessor. |
| `transaction_detail` | `sdk_client -> value -> entity_obj` | A TransactionDetail entity accessor. |
| `transaction_meta` | `sdk_client -> value -> entity_obj` | A TransactionMeta entity accessor. |
| `webhook` | `sdk_client -> value -> entity_obj` | A Webhook entity accessor. |

### Entity interface

All entities are `entity_obj` records sharing the same fields.

| Field | Signature | Description |
| --- | --- | --- |
| `e_load` | `value -> value -> entity_obj` | Load a single entity by match criteria. Resolves to the entity. Raises on error. |
| `e_list` | `value -> value -> entity_obj list` | List entities matching the criteria. Resolves to one entity per record. Raises on error. |
| `e_create` | `?sources:(string * binary_source) list -> value -> value -> entity_obj` | Create a new entity. Resolves to the entity. Raises on error. |
| `e_update` | `?sources:(string * binary_source) list -> value -> value -> entity_obj` | Update an existing entity. Resolves to the entity. Raises on error. |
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
| `text` | `Str` | Response body as received, before parsing. |

`text` is empty when the response has no body, and absent when the body is
bytes rather than text or the client is in test mode.
On error, `ok` is `Bool false` and `err` carries the error value.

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

Operations: e_list.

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

Operations: e_create.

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

Operations: e_list.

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

Operations: e_list, e_load, e_create, e_update, e_remove.

API path: `/api/v4/accounts/{accountId}/api-keys`

#### ApiKeyScope

| Field | Description |
| --- | --- |
| `category` | Scoped category |
| `description` | A short description for the scope |
| `enabled` | Indicates if the scope is enabled. |
| `level` | The scopes level. |
| `scope` | \| **Scope** \| **Description** \| \|---------------------------------------\|------------------------------------\| \| `pcx:account_updater:results:read` \|View Account Updater results \| \| `pcx:account_updater:schedules:create` \|Create an… |

Operations: e_list.

API path: `/api/v4/api-key-scopes`

#### ApplePayMerchantDetail

| Field | Description |
| --- | --- |
| `domains` | The list of domains registered with ApplePay |
| `merchantUrl` | The Merchant URL |
| `partnerMerchantName` | The display name of the merchant |
| `payconexAccountId` | The Account ID of the account that made the request |

Operations: e_load, e_create.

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

Operations: e_create.

API path: `/api/v4/accounts/{accountId}/applePay/session`

#### DynamicDescriptor

| Field | Description |
| --- | --- |
| `city` | City for the dynamic descriptor |
| `descriptor` | Descriptor content |
| `id` | The Alphanumeric ID of the dynamic descriptor |
| `name` | Name of the dynamic descriptor |
| `state` |  |

Operations: e_list, e_load, e_create, e_update, e_remove.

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

Operations: e_list, e_load, e_create, e_update, e_remove.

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

Operations: e_load, e_create.

API path: `/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/{iframeInstanceId}`

#### N3D


API path: `/api/v4/accounts/{accountId}/3DS/{resourceId}/status`

#### Record

| Field | Description |
| --- | --- |
| `id` |  |

Operations: e_remove.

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

Operations: e_load, e_update, e_remove.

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

Operations: e_create.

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

Operations: e_create.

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

Operations: e_load, e_update.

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

Operations: e_create.

API path: `/api/v4/accounts/{accountId}/payments/init`

#### Webhook

| Field | Description |
| --- | --- |
| `event` |  |
| `id` |  |
| `url` | Where we should sent a notification about updates |

Operations: e_list, e_load, e_create, e_update, e_remove.

API path: `/api/v4/accounts/{accountId}/webhooks`



## Entities


### Account

Create an instance: `let account = Sdk_client.account client Noval`

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `id` | `string` |  |


### AccountUpdaterScheduleWithResult

Create an instance: `let account_updater_schedule_with_result = Sdk_client.account_updater_schedule_with_result client Noval`

#### Operations

| Method | Description |
| --- | --- |
| `e_list reqmatch ctrl` | List entities, optionally matching the given criteria. Resolves to one entity per record. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `createdAt` | `string` | When this record was created |
| `enabled` | `bool` | Whether this record is enabled or not |
| `expiry` | `string` | The card expiration of the record |
| `id` | `string` | The ID of this record |
| `mostRecentUpdate` | `value map` |  |
| `token` | `string` | The token that can be used to fetch the real PAN to be updated |
| `type` | `string` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `updatedAt` | `string` | When this record was updated |

#### Example: List

```ocaml
(* One ENTITY per record. *)
let account_updater_schedule_with_result_list = (Sdk_client.account_updater_schedule_with_result client Noval).e_list (jo [("account_id", (Str "example")); ("schedule_id", (Str "example"))]) Noval
let account_updater_schedule_with_result_records = List.map (fun e -> e.e_data_get ()) account_updater_schedule_with_result_list
```


### AccountUpdaterSubscriptionWithResult

Create an instance: `let account_updater_subscription_with_result = Sdk_client.account_updater_subscription_with_result client Noval`

#### Operations

| Method | Description |
| --- | --- |
| `e_create reqdata ctrl` | Create a new entity with the given data. Resolves to the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `account_updater_pan_updates` | `value list` | Details about the subscription to create |
| `createdAt` | `string` | When this schedule was created |
| `enabled` | `bool` | Whether this schedule is enabled or not |
| `id` | `string` | The ID of the schedule |
| `periodDate` | `string` | The date that should be used to calculate when a schedule should run |
| `periodId` | `string` | How often a specified action should happen. |
| `records` | `value list` |  |
| `responseFormat` | `string` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `string` | The ShieldConex template reference |
| `updatedAt` | `string` | When this record was last updated |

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
| `e_list reqmatch ctrl` | List entities, optionally matching the given criteria. Resolves to one entity per record. |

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

#### Example: List

```ocaml
(* One ENTITY per record. *)
let account_updater_update_list = (Sdk_client.account_updater_update client Noval).e_list (jo [("account_id", (Str "example")); ("update_id", (Str "example"))]) Noval
let account_updater_update_records = List.map (fun e -> e.e_data_get ()) account_updater_update_list
```


### ApiKey

Create an instance: `let api_key = Sdk_client.api_key client Noval`

#### Operations

| Method | Description |
| --- | --- |
| `e_list reqmatch ctrl` | List entities, optionally matching the given criteria. Resolves to one entity per record. |
| `e_load reqmatch ctrl` | Load a single entity by match criteria. Resolves to the entity. |
| `e_create reqdata ctrl` | Create a new entity with the given data. Resolves to the entity. |
| `e_update reqdata ctrl` | Update an existing entity. Resolves to the entity. |
| `e_remove reqmatch ctrl` | Remove the matching entity. Resolves to the entity, marked deleted. |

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
let api_key_list = (Sdk_client.api_key client Noval).e_list (jo [("account_id", (Str "example"))]) Noval
let api_key_records = List.map (fun e -> e.e_data_get ()) api_key_list
```

#### Example: Create

```ocaml
let api_key = (Sdk_client.api_key client Noval).e_create (jo [
    ("account_id", (Str "example_account_id"));  (* string *)
    ("label", (Str "example_label"));  (* string *)
    ("scopes", (empty_list ()));  (* value list *)
]) Noval
let api_key_data = api_key.e_data_get ()
```


### ApiKeyScope

Create an instance: `let api_key_scope = Sdk_client.api_key_scope client Noval`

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
| `scope` | `string` | \| **Scope** \| **Description** \| \|---------------------------------------\|------------------------------------\| \| `pcx:account_updater:results:read` \|View Account Updater results \| \| `pcx:account_updater:schedules:create` \|Create an… |

#### Example: List

```ocaml
(* One ENTITY per record. *)
let api_key_scope_list = (Sdk_client.api_key_scope client Noval).e_list (empty_map ()) Noval
let api_key_scope_records = List.map (fun e -> e.e_data_get ()) api_key_scope_list
```


### ApplePayMerchantDetail

Create an instance: `let apple_pay_merchant_detail = Sdk_client.apple_pay_merchant_detail client Noval`

#### Operations

| Method | Description |
| --- | --- |
| `e_load reqmatch ctrl` | Load a single entity by match criteria. Resolves to the entity. |
| `e_create reqdata ctrl` | Create a new entity with the given data. Resolves to the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `domains` | `value list` | The list of domains registered with ApplePay |
| `merchantUrl` | `string` | The Merchant URL |
| `partnerMerchantName` | `string` | The display name of the merchant |
| `payconexAccountId` | `string` | The Account ID of the account that made the request |

#### Example: Load

```ocaml
(* The op resolves to the ENTITY; the record is inside it. *)
let apple_pay_merchant_detail = (Sdk_client.apple_pay_merchant_detail client Noval).e_load (jo [("account_id", (Num 1.))]) Noval
let apple_pay_merchant_detail_data = apple_pay_merchant_detail.e_data_get ()
```

#### Example: Create

```ocaml
let apple_pay_merchant_detail = (Sdk_client.apple_pay_merchant_detail client Noval).e_create (jo [
    ("account_id", (Num 1.));  (* int *)
    ("domains", (empty_list ()));  (* value list *)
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
| `e_list reqmatch ctrl` | List entities, optionally matching the given criteria. Resolves to one entity per record. |
| `e_load reqmatch ctrl` | Load a single entity by match criteria. Resolves to the entity. |
| `e_create reqdata ctrl` | Create a new entity with the given data. Resolves to the entity. |
| `e_update reqdata ctrl` | Update an existing entity. Resolves to the entity. |
| `e_remove reqmatch ctrl` | Remove the matching entity. Resolves to the entity, marked deleted. |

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
let dynamic_descriptor_list = (Sdk_client.dynamic_descriptor client Noval).e_list (jo [("account_id", (Str "example"))]) Noval
let dynamic_descriptor_records = List.map (fun e -> e.e_data_get ()) dynamic_descriptor_list
```

#### Example: Create

```ocaml
let dynamic_descriptor = (Sdk_client.dynamic_descriptor client Noval).e_create (jo [
    ("account_id", (Str "example_account_id"));  (* string *)
    ("city", (Str "example_city"));  (* string *)
    ("descriptor", (Str "example_descriptor"));  (* string *)
    ("name", (Str "example_name"));  (* string *)
    ("state", (Str "example_state"));  (* string *)
]) Noval
let dynamic_descriptor_data = dynamic_descriptor.e_data_get ()
```


### Iframe

Create an instance: `let iframe = Sdk_client.iframe client Noval`

#### Operations

| Method | Description |
| --- | --- |
| `e_list reqmatch ctrl` | List entities, optionally matching the given criteria. Resolves to one entity per record. |
| `e_load reqmatch ctrl` | Load a single entity by match criteria. Resolves to the entity. |
| `e_create reqdata ctrl` | Create a new entity with the given data. Resolves to the entity. |
| `e_update reqdata ctrl` | Update an existing entity. Resolves to the entity. |
| `e_remove reqmatch ctrl` | Remove the matching entity. Resolves to the entity, marked deleted. |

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
let iframe_list = (Sdk_client.iframe client Noval).e_list (jo [("account_id", (Str "example"))]) Noval
let iframe_records = List.map (fun e -> e.e_data_get ()) iframe_list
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


### IframeInstance

Create an instance: `let iframe_instance = Sdk_client.iframe_instance client Noval`

#### Operations

| Method | Description |
| --- | --- |
| `e_load reqmatch ctrl` | Load a single entity by match criteria. Resolves to the entity. |
| `e_create reqdata ctrl` | Create a new entity with the given data. Resolves to the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `amount` | `string` | The amount that the payment iFrame is for |
| `currency` | `string` |  |
| `customer` | `value map` |  |
| `id` | `string` |  |
| `initializeTransaction` | `bool` | Make a tranaction init in the background |
| `label` | `string` | A word or short phrase that describes the iframe instance. |
| `language` | `string` |  |
| `reference` | `string` | Merchant reference. |
| `timeout` | `float` | timeout in seconds |
| `tokens` | `value list` |  |

#### Example: Load

```ocaml
(* The op resolves to the ENTITY; the record is inside it. *)
let iframe_instance = (Sdk_client.iframe_instance client Noval).e_load (jo [("id", (Str "iframe_instance_id")); ("account_id", (Str "account_id")); ("payment_iframe_id", (Str "payment_iframe_id"))]) Noval
let iframe_instance_data = iframe_instance.e_data_get ()
```

#### Example: Create

```ocaml
let iframe_instance = (Sdk_client.iframe_instance client Noval).e_create (jo [
    ("account_id", (Str "example_account_id"));  (* string *)
    ("payment_iframe_id", (Str "example_payment_iframe_id"));  (* string *)
    ("label", (Str "example_label"));  (* string *)
]) Noval
let iframe_instance_data = iframe_instance.e_data_get ()
```


### N3D

Create an instance: `let n3_d = Sdk_client.n3_d client Noval`


### Record

Create an instance: `let record = Sdk_client.record client Noval`

#### Operations

| Method | Description |
| --- | --- |
| `e_remove reqmatch ctrl` | Remove the matching entity. Resolves to the entity, marked deleted. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `id` | `string` |  |


### Subscription

Create an instance: `let subscription = Sdk_client.subscription client Noval`

#### Operations

| Method | Description |
| --- | --- |
| `e_load reqmatch ctrl` | Load a single entity by match criteria. Resolves to the entity. |
| `e_update reqdata ctrl` | Update an existing entity. Resolves to the entity. |
| `e_remove reqmatch ctrl` | Remove the matching entity. Resolves to the entity, marked deleted. |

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
let subscription = (Sdk_client.subscription client Noval).e_load (jo [("id", (Str "subscription_id")); ("account_id", (Str "account_id"))]) Noval
let subscription_data = subscription.e_data_get ()
```


### ThreeDSecureBrowserAuthenticate

Create an instance: `let three_d_secure_browser_authenticate = Sdk_client.three_d_secure_browser_authenticate client Noval`

#### Operations

| Method | Description |
| --- | --- |
| `e_create reqdata ctrl` | Create a new entity with the given data. Resolves to the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `browser` | `value map` |  |
| `card` | `value map` |  |
| `challenge` | `value map` |  |
| `customer` | `value` |  |
| `purchase` | `value map` |  |
| `serverTransactionID` | `string` | server transaction id |
| `shipping` | `value map` |  |
| `status` | `string` | 3DS Internal status |
| `threeDSecureChallengeIndicator` | `string` |  |
| `threeDSecureId` | `string` | 3DSecure transaction id |
| `trace` | `value map` |  |

#### Example: Create

```ocaml
let three_d_secure_browser_authenticate = (Sdk_client.three_d_secure_browser_authenticate client Noval).e_create (jo [
    ("account_id", (Str "example_account_id"));  (* string *)
    ("resource_id", (Str "example_resource_id"));  (* string *)
]) Noval
let three_d_secure_browser_authenticate_data = three_d_secure_browser_authenticate.e_data_get ()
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
| `acsResultUrl` | `value` | acs result checker url |
| `acsUrl` | `value` | acs url |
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
| `status` | `string` | The status of the transaction \| Status \| Description \| \| ------------- \| --------------------------------------------- \| \| `APPROVED` \| The transaction was approved \| \| `DECLINED` \| The transaction was declined \| \| `FAILED` \| ??? |
| `timestamp` | `string` |  |
| `trace` | `value map` |  |

#### Example: Load

```ocaml
(* The op resolves to the ENTITY; the record is inside it. *)
let transaction_detail = (Sdk_client.transaction_detail client Noval).e_load (jo [("account_id", (Str "account_id")); ("transaction_id", (Str "transaction_id"))]) Noval
let transaction_detail_data = transaction_detail.e_data_get ()
```


### TransactionMeta

Create an instance: `let transaction_meta = Sdk_client.transaction_meta client Noval`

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
let transaction_meta = (Sdk_client.transaction_meta client Noval).e_create (jo [
    ("account_id", (Str "example_account_id"));  (* string *)
]) Noval
let transaction_meta_data = transaction_meta.e_data_get ()
```


### Webhook

Create an instance: `let webhook = Sdk_client.webhook client Noval`

#### Operations

| Method | Description |
| --- | --- |
| `e_list reqmatch ctrl` | List entities, optionally matching the given criteria. Resolves to one entity per record. |
| `e_load reqmatch ctrl` | Load a single entity by match criteria. Resolves to the entity. |
| `e_create reqdata ctrl` | Create a new entity with the given data. Resolves to the entity. |
| `e_update reqdata ctrl` | Update an existing entity. Resolves to the entity. |
| `e_remove reqmatch ctrl` | Remove the matching entity. Resolves to the entity, marked deleted. |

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
let webhook_list = (Sdk_client.webhook client Noval).e_list (jo [("account_id", (Str "example"))]) Noval
let webhook_records = List.map (fun e -> e.e_data_get ()) webhook_list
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

Features are the extension mechanism. A feature is a `feature` record
whose `f_hook` function receives each pipeline stage's name and the context.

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
├── sdk_schema.ml               -- Generated option + entity specs
├── sdk_error.ml                -- Branded error re-exports
├── sdk_entity_*.ml             -- Per-entity implementations (one each)
├── sdk_types.ml                -- Core pipeline types
├── sdk_helpers.ml              -- jo / ja / getp and friends
├── sdk_runtime.ml              -- Utility registry over one module per utility
├── sdk_features.ml             -- Feature implementations
├── utility/                    -- Vendored voxgig struct port
└── test/                       -- Test suites
```

The public surface lives in `Sdk_client` (the constructors and per-entity
accessors); `Sdk_helpers` carries the `jo` / `ja` / `getp` value
helpers. Open the runtime modules directly only when needed.

### Entity state

Entity instances are stateful. After a successful `load`, the entity
stores the returned data and match criteria internally.

```ocaml
let iframe_instance = (Sdk_client.iframe_instance client Noval) in
ignore (iframe_instance.e_load (jo [("account_id", (Str "example")); ("id", (Str "example_id")); ("payment_iframe_id", (Str "example"))]) Noval)
(* iframe_instance.e_data_get () now returns the iframe_instance data from the last e_load *)
(* iframe_instance.e_match_get () returns the last match criteria *)
```

Call `e_make` to create a fresh instance with the same configuration
but no stored state.

### Direct vs entity access

The entity interface handles URL construction, parameter placement,
and response parsing automatically. Use it for the operations each
entity declares.

`Sdk_client.direct` gives full control over the HTTP request. Use it for
non-standard endpoints, bulk operations, or any path not modelled as
an entity. `Sdk_client.prepare` builds the request without sending it — useful
for debugging or custom transport.


## Full Reference

See [REFERENCE.md](REFERENCE.md) for complete API reference
documentation including all method signatures, entity field schemas,
and detailed usage examples.
