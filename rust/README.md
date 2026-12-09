# BluefinPayconex Rust SDK



The Rust SDK for the BluefinPayconex API — an entity-oriented client following idiomatic Rust conventions.

The SDK exposes the API as semantic **Entities** — for example `client.account(Value::Noval)` — each
carrying a small, uniform set of operations (`list`, `load`, `create`, `update`, `remove`) instead of raw URL
paths and query strings. You work with named resources and verbs, which
keeps the cognitive load low.

> Other languages, the CLI, and MCP server live alongside this one — see
> the [top-level README](../README.md).


## Install
This package is not yet published to crates.io. Depend on it from the GitHub
release tag (`rust/vX.Y.Z`, see [Tags](https://github.com/voxgig-sdk/bluefin-payconex-sdk/tags)) or
from a source checkout by adding it to your `Cargo.toml`:

```toml
[dependencies]
# From a source checkout:
voxgig-bluefin-payconex-sdk = { path = "../bluefin-payconex-sdk/rust" }

# Or from the git release tag:
# voxgig-bluefin-payconex-sdk = { git = "https://github.com/voxgig-sdk/bluefin-payconex-sdk", tag = "rust/vX.Y.Z" }
```


### On Windows

The Makefile's `publish` recipe runs Unix shell commands: on Windows, run
it from Git Bash or WSL. Its other recipes call the toolchain
directly and run from any shell, and each one names the command it runs.

## Set up with a coding agent

To add this SDK to a project with a coding agent, paste this prompt into
the agent in that project:

```text
Add the PayConex 4 SDK for Rust to this project.
Install it from the release tag at https://github.com/voxgig-sdk/bluefin-payconex-sdk/tags. Its test client is `test_sdk(Value::Noval, Value::Noval)`.
Write one test that builds the test client, which answers from an
in-memory mock with no network or credentials, calls one entity
operation and checks the result. Entity operations return the entity,
not plain data. Run the test until it passes.
Then show me how to build the live client with my API key.
```


## Tutorial: your first API call

This tutorial walks through creating a client.

### 1. Create a client

```rust
use bluefin_payconex_sdk::{getp, jo, BluefinPayconexEntityBase, BluefinPayconexSDK, Entity, Value};

let client = BluefinPayconexSDK::new(jo(vec![
    ("apikey", Value::str(std::env::var("BLUEFIN_PAYCONEX_APIKEY").unwrap_or_default())),
    ("secret", Value::str(std::env::var("BLUEFIN_PAYCONEX_SECRET").unwrap_or_default())),
])).expect("valid client options");
```

### 2. Load an apikey

ApiKey is nested under account, so provide the `account_id`.
`load()` returns the entity, and `Err` on failure; `data(None)` reads its
record.

```rust
match client.api_key(Value::Noval).load(jo(vec![("account_id", Value::str("example_account_id")), ("id", Value::str("example_id"))]), Value::Noval) {
    Ok(api_key) => println!("{:?}", api_key.data(None)),
    Err(err) => eprintln!("load failed: {}", err),
}
```


## Error handling

Entity operations return a `Result`, so match on `Ok` and `Err`:

```rust
match client.iframe_instance(Value::Noval).load(jo(vec![("account_id", Value::str("example")), ("id", Value::str("example_id")), ("payment_iframe_id", Value::str("example"))]), Value::Noval) {
    Ok(iframe_instance) => println!("{:?}", iframe_instance.data(None)),
    Err(err) => eprintln!("load failed: {}", err),
}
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

`direct()` does **not** return `Err` for an error response — it
returns `Ok` with the result map. Branch on `ok`; on failure `status` holds the HTTP
status (for error responses) and `err` holds a transport error:

```rust
match client.direct(jo(vec![
    ("path", Value::str("/api/v4/accounts/{accountId}/account-updater/pan/subscribe")),
    ("method", Value::str("POST")),
    ("params", jo(vec![("accountId", Value::str("example_id"))])),
])) {
    Ok(result) => {
        if getp(&result, "ok") != Value::Bool(true) {
            eprintln!("request failed: {:?} {:?}", getp(&result, "status"), getp(&result, "err"));
        }
    }
    Err(err) => eprintln!("request failed: {}", err),
}
```


## How-to guides

### Make a direct HTTP request

For endpoints not covered by entity methods:

```rust
let result = client.direct(jo(vec![
    ("path", Value::str("/api/v4/accounts/{accountId}/account-updater/pan/subscribe")),
    ("method", Value::str("POST")),
    ("params", jo(vec![("accountId", Value::str("example"))])),
])).unwrap();

if getp(&result, "ok") == Value::Bool(true) {
    println!("{:?}", getp(&result, "status"));  // 200
    println!("{:?}", getp(&result, "data"));    // response body
} else {
    // A non-2xx response carries status + data (the error body); a
    // transport-level failure carries err instead. Only one is present.
    println!("{:?} {:?}", getp(&result, "status"), getp(&result, "err"));
}
```

### Prepare a request without sending it

```rust
// prepare() returns the fetch definition on Ok and Err on failure.
let fetchdef = client.prepare(jo(vec![
    ("path", Value::str("/api/v4/accounts/{accountId}/account-updater/pan/subscribe")),
    ("method", Value::str("POST")),
    ("params", jo(vec![("accountId", Value::str("example"))])),
])).unwrap();

println!("{:?}", getp(&fetchdef, "url"));
println!("{:?}", getp(&fetchdef, "method"));
println!("{:?}", getp(&fetchdef, "headers"));
```

### Use test mode

Create a mock client for unit testing — no server required:

```rust
use bluefin_payconex_sdk::{jo, test_sdk, BluefinPayconexEntityBase, Entity, Value};

let client = test_sdk(Value::Noval, Value::Noval);

// Entity ops return the entity on Ok and Err on failure.
let iframe_instance = client.iframe_instance(Value::Noval).load(jo(vec![("id", Value::str("test01")), ("account_id", Value::str("example")), ("payment_iframe_id", Value::str("example"))]), Value::Noval).unwrap();
// iframe_instance.data(None) is the mock response record
```

### Point at a different server

Override the base URL to reach a local or staging server:

```rust
let client = BluefinPayconexSDK::new(jo(vec![
    ("apikey", Value::str(std::env::var("BLUEFIN_PAYCONEX_APIKEY").unwrap_or_default())),
    ("secret", Value::str(std::env::var("BLUEFIN_PAYCONEX_SECRET").unwrap_or_default())),
    ("base", Value::str("http://localhost:8080")),
]))
.expect("valid client options");
```

### Run live tests

Create a `.env.local` file at the project root:

```
BLUEFIN_PAYCONEX_TEST_LIVE=TRUE
BLUEFIN_PAYCONEX_APIKEY=<your-key>
BLUEFIN_PAYCONEX_SECRET=<your-secret>
```

Each entity's tests also read `BLUEFIN_PAYCONEX_TEST_<ENTITY>_ENTID`, with the
entity's name in capitals: a JSON object of the ids of existing records, for
the tests that do not create their own.

Then run:

```bash
cd rust && cargo test
```


## Reference

### BluefinPayconexSDK

```rust
use bluefin_payconex_sdk::{BluefinPayconexSDK, Value};

let client = BluefinPayconexSDK::new(options).expect("valid client options");
```

Creates a new SDK client. `options` is a `Value` map (`Value::Noval` for
none) carrying any of the following keys:

| Option | Value type | Description |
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

### test_sdk

```rust
use bluefin_payconex_sdk::{test_sdk, Value};

let client = test_sdk(testopts, sdkopts);
```

Creates a test-mode client with mock transport. Both arguments may be
`Value::Noval`.

### BluefinPayconexSDK methods

| Method | Signature | Description |
| --- | --- | --- |
| `options_map` | `() -> Value` | Deep copy of the current SDK options. |
| `get_utility` | `() -> Rc<Utility>` | Copy of the SDK utility object. |
| `prepare` | `(fetchargs: Value) -> Result<Value, BluefinPayconexError>` | Build an HTTP request definition without sending. |
| `direct` | `(fetchargs: Value) -> Result<Value, BluefinPayconexError>` | Build and send an HTTP request. `Ok` is a result map (branch on `ok`). |
| `account` | `(entopts: Value) -> Rc<AccountEntity>` | Create an Account entity instance. |
| `account_updater_schedule_with_result` | `(entopts: Value) -> Rc<AccountUpdaterScheduleWithResultEntity>` | Create an AccountUpdaterScheduleWithResult entity instance. |
| `account_updater_subscription_with_result` | `(entopts: Value) -> Rc<AccountUpdaterSubscriptionWithResultEntity>` | Create an AccountUpdaterSubscriptionWithResult entity instance. |
| `account_updater_update` | `(entopts: Value) -> Rc<AccountUpdaterUpdateEntity>` | Create an AccountUpdaterUpdate entity instance. |
| `api_key` | `(entopts: Value) -> Rc<ApiKeyEntity>` | Create an ApiKey entity instance. |
| `api_key_scope` | `(entopts: Value) -> Rc<ApiKeyScopeEntity>` | Create an ApiKeyScope entity instance. |
| `apple_pay_merchant_detail` | `(entopts: Value) -> Rc<ApplePayMerchantDetailEntity>` | Create an ApplePayMerchantDetail entity instance. |
| `apple_pay_session` | `(entopts: Value) -> Rc<ApplePaySessionEntity>` | Create an ApplePaySession entity instance. |
| `dynamic_descriptor` | `(entopts: Value) -> Rc<DynamicDescriptorEntity>` | Create a DynamicDescriptor entity instance. |
| `iframe` | `(entopts: Value) -> Rc<IframeEntity>` | Create an Iframe entity instance. |
| `iframe_instance` | `(entopts: Value) -> Rc<IframeInstanceEntity>` | Create an IframeInstance entity instance. |
| `n3_d` | `(entopts: Value) -> Rc<N3DEntity>` | Create a N3D entity instance. |
| `record` | `(entopts: Value) -> Rc<RecordEntity>` | Create a Record entity instance. |
| `subscription` | `(entopts: Value) -> Rc<SubscriptionEntity>` | Create a Subscription entity instance. |
| `three_d_secure_browser_authenticate` | `(entopts: Value) -> Rc<ThreeDSecureBrowserAuthenticateEntity>` | Create a ThreeDSecureBrowserAuthenticate entity instance. |
| `three_d_secure_browser_init` | `(entopts: Value) -> Rc<ThreeDSecureBrowserInitEntity>` | Create a ThreeDSecureBrowserInit entity instance. |
| `transaction_detail` | `(entopts: Value) -> Rc<TransactionDetailEntity>` | Create a TransactionDetail entity instance. |
| `transaction_meta` | `(entopts: Value) -> Rc<TransactionMetaEntity>` | Create a TransactionMeta entity instance. |
| `webhook` | `(entopts: Value) -> Rc<WebhookEntity>` | Create a Webhook entity instance. |

### Entity interface

Each entity has only the operations its model declares; see its section below.

| Method | Signature | Description |
| --- | --- | --- |
| `load` | `(reqmatch: Value, ctrl: Value) -> Result<Rc<Self>, BluefinPayconexError>` | Load a single entity by match criteria. |
| `list` | `(reqmatch: Value, ctrl: Value) -> Result<Vec<Rc<Self>>, BluefinPayconexError>` | List entities matching the criteria, one per record. |
| `create` | `(reqdata: Value, ctrl: Value) -> Result<Rc<Self>, BluefinPayconexError>` | Create a new entity. |
| `update` | `(reqdata: Value, ctrl: Value) -> Result<Rc<Self>, BluefinPayconexError>` | Update an existing entity. |
| `remove` | `(reqmatch: Value, ctrl: Value) -> Result<Rc<Self>, BluefinPayconexError>` | Remove an entity, which is returned marked as deleted. |
| `data` | `(args: Option<&Value>) -> Value` | Get entity data (pass `Some(&map)` to set). |
| `matchv` | `(args: Option<&Value>) -> Value` | Get entity match criteria (pass `Some(&map)` to set). |
| `make` | `() -> Rc<dyn Entity>` | Create a new instance with the same options. |
| `get_name` | `() -> String` | Return the entity name. |

### Result shape

Entity operations return the entity on `Ok`, and `list` a `Vec` of
entities, one per record; `data(None)` reads an entity's record. `Err` is
the branded error. The operations are methods of the
`BluefinPayconexEntityBase` trait and `data` of the `Entity` trait, so
import both.

The `direct()` escape hatch resolves to `Ok` even on a non-2xx response —
it returns a result `Value::Map` you branch on via `getp(&result, "ok")`:

| Key | Type | Description |
| --- | --- | --- |
| `ok` | `bool` | `true` if the HTTP status is 2xx. |
| `status` | `number` | HTTP status code. |
| `headers` | `map` | Response headers. |
| `data` | `any` | Parsed JSON response body. |
| `text` | `string` | Response body as received, before parsing. |

`text` is empty when the response has no body, and absent when the body is
bytes rather than text or the client is in test mode.
On error, `ok` is `false` and `err` carries the error value.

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

Create an instance: `let account = client.account(Value::Noval);`

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `id` | `String` |  |


### AccountUpdaterScheduleWithResult

Create an instance: `let account_updater_schedule_with_result = client.account_updater_schedule_with_result(Value::Noval);`

#### Operations

| Method | Description |
| --- | --- |
| `list(reqmatch, ctrl)` | List entities, optionally matching the given criteria. `Ok` is a `Vec` of entities, one per record. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `createdAt` | `String` | When this record was created |
| `enabled` | `bool` | Whether this record is enabled or not |
| `expiry` | `String` | The card expiration of the record |
| `id` | `String` | The ID of this record |
| `mostRecentUpdate` | `std::collections::HashMap<String, Value>` |  |
| `token` | `String` | The token that can be used to fetch the real PAN to be updated |
| `type` | `String` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `updatedAt` | `String` | When this record was updated |

#### Example: List

```rust
let account_updater_schedule_with_result_list = client.account_updater_schedule_with_result(Value::Noval).list(jo(vec![("account_id", Value::str("example")), ("schedule_id", Value::str("example"))]), Value::Noval).unwrap();
for account_updater_schedule_with_result in &account_updater_schedule_with_result_list {
    println!("{:?}", account_updater_schedule_with_result.data(None));
}
```


### AccountUpdaterSubscriptionWithResult

Create an instance: `let account_updater_subscription_with_result = client.account_updater_subscription_with_result(Value::Noval);`

#### Operations

| Method | Description |
| --- | --- |
| `create(reqdata, ctrl)` | Create a new entity with the given data. `Ok` is the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `account_updater_pan_updates` | `Vec<Value>` | Details about the subscription to create |
| `createdAt` | `String` | When this schedule was created |
| `enabled` | `bool` | Whether this schedule is enabled or not |
| `id` | `String` | The ID of the schedule |
| `periodDate` | `String` | The date that should be used to calculate when a schedule should run |
| `periodId` | `String` | How often a specified action should happen. |
| `records` | `Vec<Value>` |  |
| `responseFormat` | `String` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `String` | The ShieldConex template reference |
| `updatedAt` | `String` | When this record was last updated |

#### Example: Create

```rust
let account_updater_subscription_with_result = client.account_updater_subscription_with_result(Value::Noval).create(jo(vec![
    ("account_id", Value::str("example_account_id")),  // String
    ("subscription_id", Value::str("example_subscription_id")),  // String
]), Value::Noval).unwrap();
```


### AccountUpdaterUpdate

Create an instance: `let account_updater_update = client.account_updater_update(Value::Noval);`

#### Operations

| Method | Description |
| --- | --- |
| `list(reqmatch, ctrl)` | List entities, optionally matching the given criteria. `Ok` is a `Vec` of entities, one per record. |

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
| `recurringSchedules` | `Vec<Value>` | The list of PayConex recurring schedules associated with this update |
| `status` | `String` | The status that was returned for a specific update request from the AccountUpdater Service. |
| `updateId` | `String` | The ID linking updates together |
| `updatedAt` | `String` | The time that the record was updated at |

#### Example: List

```rust
let account_updater_update_list = client.account_updater_update(Value::Noval).list(jo(vec![("account_id", Value::str("example")), ("update_id", Value::str("example"))]), Value::Noval).unwrap();
for account_updater_update in &account_updater_update_list {
    println!("{:?}", account_updater_update.data(None));
}
```


### ApiKey

Create an instance: `let api_key = client.api_key(Value::Noval);`

#### Operations

| Method | Description |
| --- | --- |
| `list(reqmatch, ctrl)` | List entities, optionally matching the given criteria. `Ok` is a `Vec` of entities, one per record. |
| `load(reqmatch, ctrl)` | Load a single entity by match criteria. `Ok` is the entity. |
| `create(reqdata, ctrl)` | Create a new entity with the given data. `Ok` is the entity. |
| `update(reqdata, ctrl)` | Update an existing entity. `Ok` is the entity. |
| `remove(reqmatch, ctrl)` | Remove the matching entity. `Ok` is the entity, marked as deleted. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `accounts` | `Vec<Value>` |  |
| `enabled` | `bool` | Indicates if the key is enabled. |
| `expiresAt` | `String` | Timestamp at which point this API Key will expire. |
| `expiresIn` | `String` | How long this key should live for. |
| `id` | `String` | The ID of this APIKey |
| `label` | `String` | A word or short phrase that describes an API Key. |
| `methods` | `Vec<Value>` |  |
| `scopes` | `Vec<Value>` |  |
| `secret` | `String` | Secret Key. |

#### Example: Load

```rust
let api_key = client.api_key(Value::Noval).load(jo(vec![("id", Value::str("api_key_id")), ("account_id", Value::str("account_id"))]), Value::Noval).unwrap();
println!("{:?}", api_key.data(None));
```

#### Example: List

```rust
let api_key_list = client.api_key(Value::Noval).list(jo(vec![("account_id", Value::str("example"))]), Value::Noval).unwrap();
for api_key in &api_key_list {
    println!("{:?}", api_key.data(None));
}
```

#### Example: Create

```rust
let api_key = client.api_key(Value::Noval).create(jo(vec![
    ("account_id", Value::str("example_account_id")),  // String
    ("label", Value::str("example_label")),  // String
    ("scopes", Value::empty_list()),  // Vec<Value>
]), Value::Noval).unwrap();
```


### ApiKeyScope

Create an instance: `let api_key_scope = client.api_key_scope(Value::Noval);`

#### Operations

| Method | Description |
| --- | --- |
| `list(reqmatch, ctrl)` | List entities, optionally matching the given criteria. `Ok` is a `Vec` of entities, one per record. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `category` | `String` | Scoped category |
| `description` | `String` | A short description for the scope |
| `enabled` | `bool` | Indicates if the scope is enabled. |
| `level` | `i64` | The scopes level. |
| `scope` | `String` | \| **Scope** \| **Description** \| \|---------------------------------------\|------------------------------------\| \| `pcx:account_updater:results:read` \|View Account Updater results \| \| `pcx:account_updater:schedules:create` \|Create an… |

#### Example: List

```rust
let api_key_scope_list = client.api_key_scope(Value::Noval).list(Value::Noval, Value::Noval).unwrap();
for api_key_scope in &api_key_scope_list {
    println!("{:?}", api_key_scope.data(None));
}
```


### ApplePayMerchantDetail

Create an instance: `let apple_pay_merchant_detail = client.apple_pay_merchant_detail(Value::Noval);`

#### Operations

| Method | Description |
| --- | --- |
| `load(reqmatch, ctrl)` | Load a single entity by match criteria. `Ok` is the entity. |
| `create(reqdata, ctrl)` | Create a new entity with the given data. `Ok` is the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `domains` | `Vec<Value>` | The list of domains registered with ApplePay |
| `merchantUrl` | `String` | The Merchant URL |
| `partnerMerchantName` | `String` | The display name of the merchant |
| `payconexAccountId` | `String` | The Account ID of the account that made the request |

#### Example: Load

```rust
let apple_pay_merchant_detail = client.apple_pay_merchant_detail(Value::Noval).load(jo(vec![("account_id", Value::Num(1.0))]), Value::Noval).unwrap();
println!("{:?}", apple_pay_merchant_detail.data(None));
```

#### Example: Create

```rust
let apple_pay_merchant_detail = client.apple_pay_merchant_detail(Value::Noval).create(jo(vec![
    ("account_id", Value::Num(1.0)),  // i64
    ("domains", Value::empty_list()),  // Vec<Value>
]), Value::Noval).unwrap();
```


### ApplePaySession

Create an instance: `let apple_pay_session = client.apple_pay_session(Value::Noval);`

#### Operations

| Method | Description |
| --- | --- |
| `create(reqdata, ctrl)` | Create a new entity with the given data. `Ok` is the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `displayName` | `String` | The name that will be printed on the button |
| `display_name` | `String` | The name to be displayed on the payment sheet |
| `domainName` | `String` | The domain that requested the payment session |
| `epochTimestamp` | `i64` | The timestamp for when the session was requested |
| `expiresAt` | `i64` | When the session expires |
| `merchantIdentifier` | `String` | The Base64 representation of the merhchant identifier |
| `merchantSessionIdentifier` | `String` | The identifier for the current session |
| `nonce` | `i64` | A unique nonce |
| `operationalAnalyticsIdentifier` | `String` | Identifier for Apple Analytics |
| `referrer` | `String` | The domain that the button will be loaded on |
| `retries` | `i64` | The number of retries |
| `signature` | `String` | The signature returned by Apple |

#### Example: Create

```rust
let apple_pay_session = client.apple_pay_session(Value::Noval).create(jo(vec![
    ("account_id", Value::Num(1.0)),  // i64
    ("referrer", Value::str("example_referrer")),  // String
]), Value::Noval).unwrap();
```


### DynamicDescriptor

Create an instance: `let dynamic_descriptor = client.dynamic_descriptor(Value::Noval);`

#### Operations

| Method | Description |
| --- | --- |
| `list(reqmatch, ctrl)` | List entities, optionally matching the given criteria. `Ok` is a `Vec` of entities, one per record. |
| `load(reqmatch, ctrl)` | Load a single entity by match criteria. `Ok` is the entity. |
| `create(reqdata, ctrl)` | Create a new entity with the given data. `Ok` is the entity. |
| `update(reqdata, ctrl)` | Update an existing entity. `Ok` is the entity. |
| `remove(reqmatch, ctrl)` | Remove the matching entity. `Ok` is the entity, marked as deleted. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `city` | `String` | City for the dynamic descriptor |
| `descriptor` | `String` | Descriptor content |
| `id` | `String` | The Alphanumeric ID of the dynamic descriptor |
| `name` | `String` | Name of the dynamic descriptor |
| `state` | `String` |  |

#### Example: Load

```rust
let dynamic_descriptor = client.dynamic_descriptor(Value::Noval).load(jo(vec![("id", Value::str("dynamic_descriptor_id")), ("account_id", Value::str("account_id"))]), Value::Noval).unwrap();
println!("{:?}", dynamic_descriptor.data(None));
```

#### Example: List

```rust
let dynamic_descriptor_list = client.dynamic_descriptor(Value::Noval).list(jo(vec![("account_id", Value::str("example"))]), Value::Noval).unwrap();
for dynamic_descriptor in &dynamic_descriptor_list {
    println!("{:?}", dynamic_descriptor.data(None));
}
```

#### Example: Create

```rust
let dynamic_descriptor = client.dynamic_descriptor(Value::Noval).create(jo(vec![
    ("account_id", Value::str("example_account_id")),  // String
    ("city", Value::str("example_city")),  // String
    ("descriptor", Value::str("example_descriptor")),  // String
    ("name", Value::str("example_name")),  // String
    ("state", Value::str("example_state")),  // String
]), Value::Noval).unwrap();
```


### Iframe

Create an instance: `let iframe = client.iframe(Value::Noval);`

#### Operations

| Method | Description |
| --- | --- |
| `list(reqmatch, ctrl)` | List entities, optionally matching the given criteria. `Ok` is a `Vec` of entities, one per record. |
| `load(reqmatch, ctrl)` | Load a single entity by match criteria. `Ok` is the entity. |
| `create(reqdata, ctrl)` | Create a new entity with the given data. `Ok` is the entity. |
| `update(reqdata, ctrl)` | Update an existing entity. `Ok` is the entity. |
| `remove(reqmatch, ctrl)` | Remove the matching entity. `Ok` is the entity, marked as deleted. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `achSettings` | `std::collections::HashMap<String, Value>` |  |
| `allowedParentDomains` | `Vec<Value>` | Only load the iframe if the parent page's domain matches one of the values. |
| `allowedPaymentMethods` | `Vec<Value>` |  |
| `cardSettings` | `std::collections::HashMap<String, Value>` |  |
| `clickToPaySettings` | `std::collections::HashMap<String, Value>` | Settings for Click to Pay |
| `currency` | `String` |  |
| `id` | `String` |  |
| `label` | `String` | A word or short phrase that describes the iframe instance. |
| `language` | `String` | The language to render the payment form in |
| `timeout` | `f64` | timeout in seconds |

#### Example: Load

```rust
let iframe = client.iframe(Value::Noval).load(jo(vec![("account_id", Value::str("account_id")), ("iframe_id", Value::str("iframe_id"))]), Value::Noval).unwrap();
println!("{:?}", iframe.data(None));
```

#### Example: List

```rust
let iframe_list = client.iframe(Value::Noval).list(jo(vec![("account_id", Value::str("example"))]), Value::Noval).unwrap();
for iframe in &iframe_list {
    println!("{:?}", iframe.data(None));
}
```

#### Example: Create

```rust
let iframe = client.iframe(Value::Noval).create(jo(vec![
    ("account_id", Value::str("example_account_id")),  // String
    ("allowedParentDomains", Value::empty_list()),  // Vec<Value>
    ("allowedPaymentMethods", Value::empty_list()),  // Vec<Value>
    ("label", Value::str("example_label")),  // String
]), Value::Noval).unwrap();
```


### IframeInstance

Create an instance: `let iframe_instance = client.iframe_instance(Value::Noval);`

#### Operations

| Method | Description |
| --- | --- |
| `load(reqmatch, ctrl)` | Load a single entity by match criteria. `Ok` is the entity. |
| `create(reqdata, ctrl)` | Create a new entity with the given data. `Ok` is the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `amount` | `String` | The amount that the payment iFrame is for |
| `currency` | `String` |  |
| `customer` | `std::collections::HashMap<String, Value>` |  |
| `id` | `String` |  |
| `initializeTransaction` | `bool` | Make a tranaction init in the background |
| `label` | `String` | A word or short phrase that describes the iframe instance. |
| `language` | `String` |  |
| `reference` | `String` | Merchant reference. |
| `timeout` | `f64` | timeout in seconds |
| `tokens` | `Vec<Value>` |  |

#### Example: Load

```rust
let iframe_instance = client.iframe_instance(Value::Noval).load(jo(vec![("id", Value::str("iframe_instance_id")), ("account_id", Value::str("account_id")), ("payment_iframe_id", Value::str("payment_iframe_id"))]), Value::Noval).unwrap();
println!("{:?}", iframe_instance.data(None));
```

#### Example: Create

```rust
let iframe_instance = client.iframe_instance(Value::Noval).create(jo(vec![
    ("account_id", Value::str("example_account_id")),  // String
    ("payment_iframe_id", Value::str("example_payment_iframe_id")),  // String
    ("label", Value::str("example_label")),  // String
]), Value::Noval).unwrap();
```


### N3D

Create an instance: `let n3_d = client.n3_d(Value::Noval);`


### Record

Create an instance: `let record = client.record(Value::Noval);`

#### Operations

| Method | Description |
| --- | --- |
| `remove(reqmatch, ctrl)` | Remove the matching entity. `Ok` is the entity, marked as deleted. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `id` | `String` |  |


### Subscription

Create an instance: `let subscription = client.subscription(Value::Noval);`

#### Operations

| Method | Description |
| --- | --- |
| `load(reqmatch, ctrl)` | Load a single entity by match criteria. `Ok` is the entity. |
| `update(reqdata, ctrl)` | Update an existing entity. `Ok` is the entity. |
| `remove(reqmatch, ctrl)` | Remove the matching entity. `Ok` is the entity, marked as deleted. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `createdAt` | `String` | When this schedule was created |
| `enabled` | `bool` | Whether this schedule is enabled or not |
| `id` | `String` | The ID of the schedule |
| `periodDate` | `String` | The date that should be used to calculate when a schedule should run |
| `periodId` | `String` | How often a specified action should happen. |
| `records` | `Vec<Value>` |  |
| `responseFormat` | `String` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `String` | The ShieldConex template reference |
| `updatedAt` | `String` | When this record was last updated |

#### Example: Load

```rust
let subscription = client.subscription(Value::Noval).load(jo(vec![("id", Value::str("subscription_id")), ("account_id", Value::str("account_id"))]), Value::Noval).unwrap();
println!("{:?}", subscription.data(None));
```


### ThreeDSecureBrowserAuthenticate

Create an instance: `let three_d_secure_browser_authenticate = client.three_d_secure_browser_authenticate(Value::Noval);`

#### Operations

| Method | Description |
| --- | --- |
| `create(reqdata, ctrl)` | Create a new entity with the given data. `Ok` is the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `browser` | `std::collections::HashMap<String, Value>` |  |
| `card` | `std::collections::HashMap<String, Value>` |  |
| `challenge` | `std::collections::HashMap<String, Value>` |  |
| `customer` | `Value` |  |
| `purchase` | `std::collections::HashMap<String, Value>` |  |
| `serverTransactionID` | `String` | server transaction id |
| `shipping` | `std::collections::HashMap<String, Value>` |  |
| `status` | `String` | 3DS Internal status |
| `threeDSecureChallengeIndicator` | `String` |  |
| `threeDSecureId` | `String` | 3DSecure transaction id |
| `trace` | `std::collections::HashMap<String, Value>` |  |

#### Example: Create

```rust
let three_d_secure_browser_authenticate = client.three_d_secure_browser_authenticate(Value::Noval).create(jo(vec![
    ("account_id", Value::str("example_account_id")),  // String
    ("resource_id", Value::str("example_resource_id")),  // String
]), Value::Noval).unwrap();
```


### ThreeDSecureBrowserInit

Create an instance: `let three_d_secure_browser_init = client.three_d_secure_browser_init(Value::Noval);`

#### Operations

| Method | Description |
| --- | --- |
| `create(reqdata, ctrl)` | Create a new entity with the given data. `Ok` is the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `acsResultUrl` | `Value` | acs result checker url |
| `acsUrl` | `Value` | acs url |
| `cvv` | `String` |  |
| `expiry` | `String` | The expiration date of the card |
| `pan` | `String` |  |
| `paymentDetailsReference` | `String` | This is a reference to your payment details, separate to your Bluefin Payment token reference |
| `serverTransactionID` | `String` | server transaction id |
| `status` | `String` | 3DS Internal status |
| `threeDSecureData` | `String` | Acs method base 64 encoded url and token |
| `threeDSecureId` | `String` | 3DSecure transaction id |

#### Example: Create

```rust
let three_d_secure_browser_init = client.three_d_secure_browser_init(Value::Noval).create(jo(vec![
    ("account_id", Value::str("example_account_id")),  // String
    ("expiry", Value::str("example_expiry")),  // String
    ("pan", Value::str("example_pan")),  // String
]), Value::Noval).unwrap();
```


### TransactionDetail

Create an instance: `let transaction_detail = client.transaction_detail(Value::Noval);`

#### Operations

| Method | Description |
| --- | --- |
| `load(reqmatch, ctrl)` | Load a single entity by match criteria. `Ok` is the entity. |
| `update(reqdata, ctrl)` | Update an existing entity. `Ok` is the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `amounts` | `std::collections::HashMap<String, Value>` |  |
| `auth` | `std::collections::HashMap<String, Value>` |  |
| `card` | `std::collections::HashMap<String, Value>` | Details about the card used for the transaction |
| `customer` | `std::collections::HashMap<String, Value>` |  |
| `description` | `String` |  |
| `id` | `String` | Transaction id. |
| `items` | `Vec<Value>` |  |
| `level2` | `std::collections::HashMap<String, Value>` |  |
| `level3` | `std::collections::HashMap<String, Value>` |  |
| `overrides` | `std::collections::HashMap<String, Value>` |  |
| `shippingAddress` | `std::collections::HashMap<String, Value>` |  |
| `status` | `String` | The status of the transaction \| Status \| Description \| \| ------------- \| --------------------------------------------- \| \| `APPROVED` \| The transaction was approved \| \| `DECLINED` \| The transaction was declined \| \| `FAILED` \| ??? |
| `timestamp` | `String` |  |
| `trace` | `std::collections::HashMap<String, Value>` |  |

#### Example: Load

```rust
let transaction_detail = client.transaction_detail(Value::Noval).load(jo(vec![("account_id", Value::str("account_id")), ("transaction_id", Value::str("transaction_id"))]), Value::Noval).unwrap();
println!("{:?}", transaction_detail.data(None));
```


### TransactionMeta

Create an instance: `let transaction_meta = client.transaction_meta(Value::Noval);`

#### Operations

| Method | Description |
| --- | --- |
| `create(reqdata, ctrl)` | Create a new entity with the given data. `Ok` is the entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `customer` | `std::collections::HashMap<String, Value>` |  |
| `description` | `String` |  |
| `items` | `Vec<Value>` |  |
| `level2` | `std::collections::HashMap<String, Value>` |  |
| `level3` | `std::collections::HashMap<String, Value>` |  |
| `shippingAddress` | `std::collections::HashMap<String, Value>` |  |
| `trace` | `std::collections::HashMap<String, Value>` |  |

#### Example: Create

```rust
let transaction_meta = client.transaction_meta(Value::Noval).create(jo(vec![
    ("account_id", Value::str("example_account_id")),  // String
]), Value::Noval).unwrap();
```


### Webhook

Create an instance: `let webhook = client.webhook(Value::Noval);`

#### Operations

| Method | Description |
| --- | --- |
| `list(reqmatch, ctrl)` | List entities, optionally matching the given criteria. `Ok` is a `Vec` of entities, one per record. |
| `load(reqmatch, ctrl)` | Load a single entity by match criteria. `Ok` is the entity. |
| `create(reqdata, ctrl)` | Create a new entity with the given data. `Ok` is the entity. |
| `update(reqdata, ctrl)` | Update an existing entity. `Ok` is the entity. |
| `remove(reqmatch, ctrl)` | Remove the matching entity. `Ok` is the entity, marked as deleted. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `event` | `String` |  |
| `id` | `String` |  |
| `url` | `String` | Where we should sent a notification about updates |

#### Example: Load

```rust
let webhook = client.webhook(Value::Noval).load(jo(vec![("id", Value::str("webhook_id")), ("account_id", Value::str("account_id"))]), Value::Noval).unwrap();
println!("{:?}", webhook.data(None));
```

#### Example: List

```rust
let webhook_list = client.webhook(Value::Noval).list(jo(vec![("account_id", Value::str("example"))]), Value::Noval).unwrap();
for webhook in &webhook_list {
    println!("{:?}", webhook.data(None));
}
```

#### Example: Create

```rust
let webhook = client.webhook(Value::Noval).create(jo(vec![
    ("account_id", Value::str("example_account_id")),  // String
    ("event", Value::str("example_event")),  // String
    ("url", Value::str("example_url")),  // String
]), Value::Noval).unwrap();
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

Features are the extension mechanism. A feature implements the `Feature`
trait, which has a method per pipeline stage (e.g. `pre_point`,
`pre_spec`). Each method receives the context.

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

### Data as `Value`

The Rust SDK uses a single dynamic `Value` type throughout rather than a
typed struct per entity. `Value` is the vendored voxgig struct port (a
JSON-shaped enum: `Str`, `Num`, `Bool`, `List`, `Map`, `Null`,
`Noval`). This mirrors the dynamic nature of the API and keeps the SDK
flexible: code that works with `Value` needs no regeneration when the
API schema changes. The typed models in `entity/types.rs` follow the
schema only when the SDK is regenerated.

Build request maps with the `jo` / `ja` helpers and read fields back with
`getp`; use `to_map` to safely coerce a value to a map.

### Crate structure

```
rust/
├── lib.rs                       -- Crate root (module decls + re-exports)
├── core/                        -- Pipeline types, config, client (sdk.rs)
├── entity/                      -- Per-entity clients (one module each)
├── feature/                     -- Feature implementations
└── utility/                     -- Utilities + the vendored voxgig struct port
```

The public API is re-exported from the crate root, so `use bluefin_payconex_sdk::{...}`
reaches the SDK client, `Value`, and the `jo` / `ja` / `getp` helpers
directly. Import entity or utility modules only when needed.

### Entity state

Entity instances are stateful. After a successful `load`, the entity
stores the returned data and match criteria internally.

```rust
let iframe_instance = client.iframe_instance(Value::Noval);
let _ = iframe_instance.load(jo(vec![("account_id", Value::str("example")), ("id", Value::str("example_id")), ("payment_iframe_id", Value::str("example"))]), Value::Noval);

// iframe_instance.data(None) now returns the iframe_instance data from the last load
// iframe_instance.matchv(None) returns the last match criteria
```

Call `make()` to create a fresh instance with the same configuration
but no stored state.

### Direct vs entity access

The entity interface handles URL construction, parameter placement,
and response parsing automatically. Use it for the operations each
entity declares.

`direct()` gives full control over the HTTP request. Use it for
non-standard endpoints, bulk operations, or any path not modelled as
an entity. `prepare()` builds the request without sending it — useful
for debugging or custom transport.


## Full Reference

See [REFERENCE.md](REFERENCE.md) for complete API reference
documentation including all method signatures, entity field schemas,
and detailed usage examples.
