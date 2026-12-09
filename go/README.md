# BluefinPayconex Go SDK



The Go SDK for the BluefinPayconex API — an entity-oriented client using standard Go conventions. No generics required; data flows as `map[string]any`.

It exposes the API as capitalised, semantic **Entities** — e.g. `client.Account(nil)` — each with the same small set of operations (`List`, `Load`, `Create`, `Update`, `Remove`) instead of raw URL paths and query strings. You call meaning, not endpoints, which keeps the cognitive load low.

> Other languages, the CLI, and MCP server live alongside this one — see
> the [top-level README](../README.md).


## Install
```bash
go get github.com/voxgig-sdk/bluefin-payconex-sdk/go@latest
```

The Go module proxy resolves the version from the `go/vX.Y.Z` GitHub
release tag — see [Tags](https://github.com/voxgig-sdk/bluefin-payconex-sdk/tags) for the available versions.

To vendor from a local checkout instead, clone this repo alongside your
project and add a `replace` directive pointing at the checked-out
`go/` directory:

```bash
go mod edit -replace github.com/voxgig-sdk/bluefin-payconex-sdk/go=../bluefin-payconex-sdk/go
```


### On Windows

The Makefile's `publish` recipe runs Unix shell commands: on Windows, run
it from Git Bash or WSL. Its other recipes call the toolchain
directly and run from any shell, and each one names the command it runs.

## Set up with a coding agent

To add this SDK to a project with a coding agent, paste this prompt into
the agent in that project:

```text
Add the PayConex 4 SDK for Go to this project.
Install it with `go get github.com/voxgig-sdk/bluefin-payconex-sdk/go@latest`. Its test client is `sdk.Test()`.
Write one test that builds the test client, which answers from an
in-memory mock with no network or credentials, calls one entity
operation and checks the result. Entity operations return the entity,
not plain data. Run the test until it passes.
Then show me how to build the live client with my API key.
```


## Tutorial: your first API call

This tutorial walks through creating a client.

### Quickstart

A complete program that creates a client.

```go
package main

import (
    "os"
    sdk "github.com/voxgig-sdk/bluefin-payconex-sdk/go"
)

func main() {
    client, err := sdk.NewBluefinPayconexSDK(map[string]any{
        "apikey": os.Getenv("BLUEFIN_PAYCONEX_APIKEY"),
        "secret": os.Getenv("BLUEFIN_PAYCONEX_SECRET"),
    })
    if err != nil {
        panic(err)
    }

    _ = client
}
```


## Error handling

Every entity operation returns `(value, error)`. Check `err` before
using the value — there is no exception to catch:

```go
iframeinstance, err := client.IframeInstance(nil).Load(map[string]any{"account_id": "example", "id": "example_id", "payment_iframe_id": "example"}, nil)
if err != nil {
    // handle err
    return
}
_ = iframeinstance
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

`Direct` follows the same `(value, error)` convention:

```go
result, err := client.Direct(map[string]any{
    "path":   "/api/v4/accounts/{accountId}/account-updater/pan/subscribe",
    "method": "POST",
    "params": map[string]any{"accountId": "example_id"},
})
if err != nil {
    // handle err
}
_ = result
```


## How-to guides

### Make a direct HTTP request

For endpoints not covered by entity methods:

```go
result, err := client.Direct(map[string]any{
    "path":   "/api/v4/accounts/{accountId}/account-updater/pan/subscribe",
    "method": "POST",
    "params": map[string]any{"accountId": "example"},
})
if err != nil {
    panic(err)
}

if result["ok"] == true {
    fmt.Println(result["status"]) // 200
    fmt.Println(result["data"])   // response body
}
```

### Prepare a request without sending it

```go
fetchdef, err := client.Prepare(map[string]any{
    "path":   "/api/v4/accounts/{accountId}/account-updater/pan/subscribe",
    "method": "POST",
    "params": map[string]any{"accountId": "example"},
})
if err != nil {
    panic(err)
}

fmt.Println(fetchdef["url"])
fmt.Println(fetchdef["method"])
fmt.Println(fetchdef["headers"])
```

### Use test mode

Create a mock client for unit testing — no server required:

```go
client := sdk.Test()

iframeInstance, err := client.IframeInstance(nil).Load(
    map[string]any{"id": "test01", "account_id": "example", "payment_iframe_id": "example"}, nil,
)
if err != nil {
    panic(err)
}
fmt.Println(iframeInstance.(sdk.Entity).Data()) // the entity's mock record
```

### Use a custom fetch function

Replace the HTTP transport with your own function:

```go
mockFetch := func(url string, init map[string]any) (map[string]any, error) {
    return map[string]any{
        "status":     200,
        "statusText": "OK",
        "headers":    map[string]any{},
        "json": (func() any)(func() any {
            return map[string]any{"id": "mock01"}
        }),
    }, nil
}

client, err := sdk.NewBluefinPayconexSDK(map[string]any{
    "apikey": os.Getenv("BLUEFIN_PAYCONEX_APIKEY"),
    "secret": os.Getenv("BLUEFIN_PAYCONEX_SECRET"),
    "base": "http://localhost:8080",
    "system": map[string]any{
        "fetch": (func(string, map[string]any) (map[string]any, error))(mockFetch),
    },
})
if err != nil {
    panic(err)
}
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
cd go && go test ./test/...
```


## Reference

### NewBluefinPayconexSDK

```go
func NewBluefinPayconexSDK(options map[string]any) (*BluefinPayconexSDK, error)
```

Creates a new SDK client.

| Option | Type | Description |
| --- | --- | --- |
| `"apikey"` | `string` | API key for authentication. |
| `"secret"` | `string` | API secret for authentication. |
| `"base"` | `string` | Base URL of the API server. |
| `"prefix"` | `string` | URL path prefix prepended to all requests. |
| `"suffix"` | `string` | URL path suffix appended to all requests. |
| `"headers"` | `map[string]any` | Headers sent with every request. |
| `"params"` | `map[string]any` | Defaults for the path and query parameters an operation declares, keyed by the model's name or the API's: used where the call and the entity give none, and for the placeholders of a direct request's path. A parameter no operation declares is never sent. |
| `"feature"` | `map[string]any` | Feature activation flags. |
| `"extend"` | `[]any` | Additional feature instances to load. |
| `"system"` | `map[string]any` | System overrides, such as a custom fetch function. |
| `"tls"` | `map[string]any` | Trust for the transport's TLS: `fingerprint`, the server certificate's SHA-256, bare or colon-paired, or `ca`, a PEM trusted as the authority. Verification stays on. |

### TestSDK

```go
func TestSDK(testopts map[string]any, sdkopts map[string]any) *BluefinPayconexSDK
```

Creates a test-mode client with mock transport. Both arguments may be `nil`.

### BluefinPayconexSDK methods

| Method | Signature | Description |
| --- | --- | --- |
| `OptionsMap` | `() map[string]any` | Deep copy of current SDK options. |
| `GetUtility` | `() *Utility` | Copy of the SDK utility object. |
| `Prepare` | `(fetchargs map[string]any) (map[string]any, error)` | Build an HTTP request definition without sending. |
| `Direct` | `(fetchargs map[string]any) (map[string]any, error)` | Build and send an HTTP request. |
| `Account` | `(data map[string]any) BluefinPayconexEntityBase` | Create an Account entity instance. |
| `AccountUpdaterScheduleWithResult` | `(data map[string]any) BluefinPayconexEntityBase` | Create an AccountUpdaterScheduleWithResult entity instance. |
| `AccountUpdaterSubscriptionWithResult` | `(data map[string]any) BluefinPayconexEntityBase` | Create an AccountUpdaterSubscriptionWithResult entity instance. |
| `AccountUpdaterUpdate` | `(data map[string]any) BluefinPayconexEntityBase` | Create an AccountUpdaterUpdate entity instance. |
| `ApiKey` | `(data map[string]any) BluefinPayconexEntityBase` | Create an ApiKey entity instance. |
| `ApiKeyScope` | `(data map[string]any) BluefinPayconexEntityBase` | Create an ApiKeyScope entity instance. |
| `ApplePayMerchantDetail` | `(data map[string]any) BluefinPayconexEntityBase` | Create an ApplePayMerchantDetail entity instance. |
| `ApplePaySession` | `(data map[string]any) BluefinPayconexEntityBase` | Create an ApplePaySession entity instance. |
| `DynamicDescriptor` | `(data map[string]any) BluefinPayconexEntityBase` | Create a DynamicDescriptor entity instance. |
| `Iframe` | `(data map[string]any) BluefinPayconexEntityBase` | Create an Iframe entity instance. |
| `IframeInstance` | `(data map[string]any) BluefinPayconexEntityBase` | Create an IframeInstance entity instance. |
| `N3D` | `(data map[string]any) BluefinPayconexEntityBase` | Create a N3D entity instance. |
| `Record` | `(data map[string]any) BluefinPayconexEntityBase` | Create a Record entity instance. |
| `Subscription` | `(data map[string]any) BluefinPayconexEntityBase` | Create a Subscription entity instance. |
| `ThreeDSecureBrowserAuthenticate` | `(data map[string]any) BluefinPayconexEntityBase` | Create a ThreeDSecureBrowserAuthenticate entity instance. |
| `ThreeDSecureBrowserInit` | `(data map[string]any) BluefinPayconexEntityBase` | Create a ThreeDSecureBrowserInit entity instance. |
| `TransactionDetail` | `(data map[string]any) BluefinPayconexEntityBase` | Create a TransactionDetail entity instance. |
| `TransactionMeta` | `(data map[string]any) BluefinPayconexEntityBase` | Create a TransactionMeta entity instance. |
| `Webhook` | `(data map[string]any) BluefinPayconexEntityBase` | Create a Webhook entity instance. |

### Entity interface (BluefinPayconexEntityBase)

All entities implement the `BluefinPayconexEntityBase` interface.

| Method | Signature | Description |
| --- | --- | --- |
| `Load` | `(reqmatch, ctrl map[string]any) (any, error)` | Load a single entity by match criteria, and return it. |
| `List` | `(reqmatch, ctrl map[string]any) (any, error)` | List entities matching the criteria, one per record. |
| `Create` | `(reqdata, ctrl map[string]any) (any, error)` | Create a new entity, and return it. |
| `Update` | `(reqdata, ctrl map[string]any) (any, error)` | Update an existing entity, and return it. |
| `Remove` | `(reqmatch, ctrl map[string]any) (any, error)` | Remove an entity, and return it marked as deleted. |
| `Data` | `(args ...any) any` | Get or set entity data. |
| `Match` | `(args ...any) any` | Get or set entity match criteria. |
| `Make` | `() Entity` | Create a new instance with the same options. |
| `GetName` | `() string` | Return the entity name. |

### Result shape

Entity operations return `(value, error)`. The `value` is the entity
itself — there is no wrapper:

| Operation | `value` |
| --- | --- |
| `Load` / `Create` / `Update` / `Remove` | the entity, whose `Data()` reads its record (`map[string]any`) |
| `List` | a `[]any` of entities, one per record |

Check `err` first, then use the value directly (or the typed
`...Typed` variants, which return the entity's model struct and a typed
slice):

    accountUpdaterScheduleWithResult, err := client.AccountUpdaterScheduleWithResult(nil).List(map[string]any{"account_id": "example", "schedule_id": "example"}, nil)
    if err != nil { /* handle */ }
    // accountUpdaterScheduleWithResult is a []any of entities, one per record

Only `Direct()` returns a response envelope — a `map[string]any` with
`"ok"`, `"status"`, `"headers"`, `"data"`, and `"text"` keys. `"text"` is the
response body as received, before parsing: empty when the response has no
body, and absent when the body is bytes rather than text or the client is in
test mode.

### Entities

#### Account

| Field | Description |
| --- | --- |
| `"id"` |  |

API path: `/api/v4/accounts/{accountId}/account-updater/pan/subscribe`

#### AccountUpdaterScheduleWithResult

| Field | Description |
| --- | --- |
| `"createdAt"` | When this record was created |
| `"enabled"` | Whether this record is enabled or not |
| `"expiry"` | The card expiration of the record |
| `"id"` | The ID of this record |
| `"mostRecentUpdate"` |  |
| `"token"` | The token that can be used to fetch the real PAN to be updated |
| `"type"` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `"updatedAt"` | When this record was updated |

Operations: List.

API path: `/api/v4/accounts/{account}/account-updater/schedules/{scheduleId}/results`

#### AccountUpdaterSubscriptionWithResult

| Field | Description |
| --- | --- |
| `"account_updater_pan_updates"` | Details about the subscription to create |
| `"createdAt"` | When this schedule was created |
| `"enabled"` | Whether this schedule is enabled or not |
| `"id"` | The ID of the schedule |
| `"periodDate"` | The date that should be used to calculate when a schedule should run |
| `"periodId"` | How often a specified action should happen. |
| `"records"` |  |
| `"responseFormat"` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `"templateRef"` | The ShieldConex template reference |
| `"updatedAt"` | When this record was last updated |

Operations: Create.

API path: `/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/pan`

#### AccountUpdaterUpdate

| Field | Description |
| --- | --- |
| `"accountUpdaterScheduleRecordId"` | The Account Updater Schedule record associated with this update |
| `"format"` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `"id"` | The ID of this specific update |
| `"newExpiry"` | The new expiry that was fetched from the Account Updater |
| `"newToken"` | The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, or a raw PAN, depending on the requested format) |
| `"oldExpiry"` | The old expiry from before the update happened |
| `"oldToken"` | The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, depending on how the schedule was created) |
| `"recurringSchedules"` | The list of PayConex recurring schedules associated with this update |
| `"status"` | The status that was returned for a specific update request from the AccountUpdater Service. |
| `"updateId"` | The ID linking updates together |
| `"updatedAt"` | The time that the record was updated at |

Operations: List.

API path: `/api/v4/accounts/{account}/account-updater/updates/{updateId}`

#### ApiKey

| Field | Description |
| --- | --- |
| `"accounts"` |  |
| `"enabled"` | Indicates if the key is enabled. |
| `"expiresAt"` | Timestamp at which point this API Key will expire. |
| `"expiresIn"` | How long this key should live for. |
| `"id"` | The ID of this APIKey |
| `"label"` | A word or short phrase that describes an API Key. |
| `"methods"` |  |
| `"scopes"` |  |
| `"secret"` | Secret Key. |

Operations: List, Load, Create, Update, Remove.

API path: `/api/v4/accounts/{accountId}/api-keys`

#### ApiKeyScope

| Field | Description |
| --- | --- |
| `"category"` | Scoped category |
| `"description"` | A short description for the scope |
| `"enabled"` | Indicates if the scope is enabled. |
| `"level"` | The scopes level. |
| `"scope"` | \| **Scope** \| **Description** \| \|---------------------------------------\|------------------------------------\| \| `pcx:account_updater:results:read` \|View Account Updater results \| \| `pcx:account_updater:schedules:create` \|Create an… |

Operations: List.

API path: `/api/v4/api-key-scopes`

#### ApplePayMerchantDetail

| Field | Description |
| --- | --- |
| `"domains"` | The list of domains registered with ApplePay |
| `"merchantUrl"` | The Merchant URL |
| `"partnerMerchantName"` | The display name of the merchant |
| `"payconexAccountId"` | The Account ID of the account that made the request |

Operations: Load, Create.

API path: `/api/v4/accounts/{accountId}/applePay/enrollment`

#### ApplePaySession

| Field | Description |
| --- | --- |
| `"displayName"` | The name that will be printed on the button |
| `"display_name"` | The name to be displayed on the payment sheet |
| `"domainName"` | The domain that requested the payment session |
| `"epochTimestamp"` | The timestamp for when the session was requested |
| `"expiresAt"` | When the session expires |
| `"merchantIdentifier"` | The Base64 representation of the merhchant identifier |
| `"merchantSessionIdentifier"` | The identifier for the current session |
| `"nonce"` | A unique nonce |
| `"operationalAnalyticsIdentifier"` | Identifier for Apple Analytics |
| `"referrer"` | The domain that the button will be loaded on |
| `"retries"` | The number of retries |
| `"signature"` | The signature returned by Apple |

Operations: Create.

API path: `/api/v4/accounts/{accountId}/applePay/session`

#### DynamicDescriptor

| Field | Description |
| --- | --- |
| `"city"` | City for the dynamic descriptor |
| `"descriptor"` | Descriptor content |
| `"id"` | The Alphanumeric ID of the dynamic descriptor |
| `"name"` | Name of the dynamic descriptor |
| `"state"` |  |

Operations: List, Load, Create, Update, Remove.

API path: `/api/v4/accounts/{accountId}/dynamic_descriptors`

#### Iframe

| Field | Description |
| --- | --- |
| `"achSettings"` |  |
| `"allowedParentDomains"` | Only load the iframe if the parent page's domain matches one of the values. |
| `"allowedPaymentMethods"` |  |
| `"cardSettings"` |  |
| `"clickToPaySettings"` | Settings for Click to Pay |
| `"currency"` |  |
| `"id"` |  |
| `"label"` | A word or short phrase that describes the iframe instance. |
| `"language"` | The language to render the payment form in |
| `"timeout"` | timeout in seconds |

Operations: List, Load, Create, Update, Remove.

API path: `/api/v4/accounts/{accountId}/payment-iframe`

#### IframeInstance

| Field | Description |
| --- | --- |
| `"amount"` | The amount that the payment iFrame is for |
| `"currency"` |  |
| `"customer"` |  |
| `"id"` |  |
| `"initializeTransaction"` | Make a tranaction init in the background |
| `"label"` | A word or short phrase that describes the iframe instance. |
| `"language"` |  |
| `"reference"` | Merchant reference. |
| `"timeout"` | timeout in seconds |
| `"tokens"` |  |

Operations: Load, Create.

API path: `/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/{iframeInstanceId}`

#### N3D


API path: `/api/v4/accounts/{accountId}/3DS/{resourceId}/status`

#### Record

| Field | Description |
| --- | --- |
| `"id"` |  |

Operations: Remove.

API path: `/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/records/{recordId}`

#### Subscription

| Field | Description |
| --- | --- |
| `"createdAt"` | When this schedule was created |
| `"enabled"` | Whether this schedule is enabled or not |
| `"id"` | The ID of the schedule |
| `"periodDate"` | The date that should be used to calculate when a schedule should run |
| `"periodId"` | How often a specified action should happen. |
| `"records"` |  |
| `"responseFormat"` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `"templateRef"` | The ShieldConex template reference |
| `"updatedAt"` | When this record was last updated |

Operations: Load, Update, Remove.

API path: `/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}`

#### ThreeDSecureBrowserAuthenticate

| Field | Description |
| --- | --- |
| `"browser"` |  |
| `"card"` |  |
| `"challenge"` |  |
| `"customer"` |  |
| `"purchase"` |  |
| `"serverTransactionID"` | server transaction id |
| `"shipping"` |  |
| `"status"` | 3DS Internal status |
| `"threeDSecureChallengeIndicator"` |  |
| `"threeDSecureId"` | 3DSecure transaction id |
| `"trace"` |  |

Operations: Create.

API path: `/api/v4/accounts/{accountId}/3DS/{resourceId}/browser-authenticate`

#### ThreeDSecureBrowserInit

| Field | Description |
| --- | --- |
| `"acsResultUrl"` | acs result checker url |
| `"acsUrl"` | acs url |
| `"cvv"` |  |
| `"expiry"` | The expiration date of the card |
| `"pan"` |  |
| `"paymentDetailsReference"` | This is a reference to your payment details, separate to your Bluefin Payment token reference |
| `"serverTransactionID"` | server transaction id |
| `"status"` | 3DS Internal status |
| `"threeDSecureData"` | Acs method base 64 encoded url and token |
| `"threeDSecureId"` | 3DSecure transaction id |

Operations: Create.

API path: `/api/v4/accounts/{accountId}/3DS/init-card-details`

#### TransactionDetail

| Field | Description |
| --- | --- |
| `"amounts"` |  |
| `"auth"` |  |
| `"card"` | Details about the card used for the transaction |
| `"customer"` |  |
| `"description"` |  |
| `"id"` | Transaction id. |
| `"items"` |  |
| `"level2"` |  |
| `"level3"` |  |
| `"overrides"` |  |
| `"shippingAddress"` |  |
| `"status"` | The status of the transaction \| Status \| Description \| \| ------------- \| --------------------------------------------- \| \| `APPROVED` \| The transaction was approved \| \| `DECLINED` \| The transaction was declined \| \| `FAILED` \| ??? |
| `"timestamp"` |  |
| `"trace"` |  |

Operations: Load, Update.

API path: `/api/v4/accounts/{accountId}/payments/{transactionId}`

#### TransactionMeta

| Field | Description |
| --- | --- |
| `"customer"` |  |
| `"description"` |  |
| `"items"` |  |
| `"level2"` |  |
| `"level3"` |  |
| `"shippingAddress"` |  |
| `"trace"` |  |

Operations: Create.

API path: `/api/v4/accounts/{accountId}/payments/init`

#### Webhook

| Field | Description |
| --- | --- |
| `"event"` |  |
| `"id"` |  |
| `"url"` | Where we should sent a notification about updates |

Operations: List, Load, Create, Update, Remove.

API path: `/api/v4/accounts/{accountId}/webhooks`



## Entities


### Account

Create an instance: `account := client.Account(nil)`

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `id` | `string` |  |


### AccountUpdaterScheduleWithResult

Create an instance: `accountUpdaterScheduleWithResult := client.AccountUpdaterScheduleWithResult(nil)`

#### Operations

| Method | Description |
| --- | --- |
| `List(match, ctrl)` | List entities matching the criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `createdAt` | `string` | When this record was created |
| `enabled` | `bool` | Whether this record is enabled or not |
| `expiry` | `string` | The card expiration of the record |
| `id` | `string` | The ID of this record |
| `mostRecentUpdate` | `map[string]any` |  |
| `token` | `string` | The token that can be used to fetch the real PAN to be updated |
| `type` | `string` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `updatedAt` | `string` | When this record was updated |

#### Example: List

```go
accountUpdaterScheduleWithResultList, err := client.AccountUpdaterScheduleWithResult(nil).List(map[string]any{"account_id": "example", "schedule_id": "example"}, nil)
if err != nil {
    panic(err)
}
// A []any of entities, one per record.
for _, item := range accountUpdaterScheduleWithResultList.([]any) {
    fmt.Println(item.(sdk.Entity).Data())
}
```


### AccountUpdaterSubscriptionWithResult

Create an instance: `accountUpdaterSubscriptionWithResult := client.AccountUpdaterSubscriptionWithResult(nil)`

#### Operations

| Method | Description |
| --- | --- |
| `Create(data, ctrl)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `account_updater_pan_updates` | `[]any` | Details about the subscription to create |
| `createdAt` | `string` | When this schedule was created |
| `enabled` | `bool` | Whether this schedule is enabled or not |
| `id` | `string` | The ID of the schedule |
| `periodDate` | `string` | The date that should be used to calculate when a schedule should run |
| `periodId` | `string` | How often a specified action should happen. |
| `records` | `[]any` |  |
| `responseFormat` | `string` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `string` | The ShieldConex template reference |
| `updatedAt` | `string` | When this record was last updated |

#### Example: Create

```go
result, err := client.AccountUpdaterSubscriptionWithResult(nil).Create(map[string]any{
    "account_id": "example_account_id",
    "subscription_id": "example_subscription_id",
}, nil)
if err != nil {
    panic(err)
}
fmt.Println(result.(sdk.Entity).Data()) // the created entity's record
```


### AccountUpdaterUpdate

Create an instance: `accountUpdaterUpdate := client.AccountUpdaterUpdate(nil)`

#### Operations

| Method | Description |
| --- | --- |
| `List(match, ctrl)` | List entities matching the criteria. |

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
| `recurringSchedules` | `[]any` | The list of PayConex recurring schedules associated with this update |
| `status` | `string` | The status that was returned for a specific update request from the AccountUpdater Service. |
| `updateId` | `string` | The ID linking updates together |
| `updatedAt` | `string` | The time that the record was updated at |

#### Example: List

```go
accountUpdaterUpdateList, err := client.AccountUpdaterUpdate(nil).List(map[string]any{"account_id": "example", "update_id": "example"}, nil)
if err != nil {
    panic(err)
}
// A []any of entities, one per record.
for _, item := range accountUpdaterUpdateList.([]any) {
    fmt.Println(item.(sdk.Entity).Data())
}
```


### ApiKey

Create an instance: `apiKey := client.ApiKey(nil)`

#### Operations

| Method | Description |
| --- | --- |
| `List(match, ctrl)` | List entities matching the criteria. |
| `Load(match, ctrl)` | Load a single entity by match criteria. |
| `Create(data, ctrl)` | Create a new entity with the given data. |
| `Update(data, ctrl)` | Update an existing entity. |
| `Remove(match, ctrl)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `accounts` | `[]any` |  |
| `enabled` | `bool` | Indicates if the key is enabled. |
| `expiresAt` | `string` | Timestamp at which point this API Key will expire. |
| `expiresIn` | `string` | How long this key should live for. |
| `id` | `string` | The ID of this APIKey |
| `label` | `string` | A word or short phrase that describes an API Key. |
| `methods` | `[]any` |  |
| `scopes` | `[]any` |  |
| `secret` | `string` | Secret Key. |

#### Example: Load

```go
apiKey, err := client.ApiKey(nil).Load(map[string]any{"id": "api_key_id", "account_id": "account_id"}, nil)
if err != nil {
    panic(err)
}
fmt.Println(apiKey.(sdk.Entity).Data()) // the loaded entity's record
```

#### Example: List

```go
apiKeyList, err := client.ApiKey(nil).List(map[string]any{"account_id": "example"}, nil)
if err != nil {
    panic(err)
}
// A []any of entities, one per record.
for _, item := range apiKeyList.([]any) {
    fmt.Println(item.(sdk.Entity).Data())
}
```

#### Example: Create

```go
result, err := client.ApiKey(nil).Create(map[string]any{
    "account_id": "example_account_id",
    "label": "example_label",
    "scopes": []any{},
}, nil)
if err != nil {
    panic(err)
}
fmt.Println(result.(sdk.Entity).Data()) // the created entity's record
```


### ApiKeyScope

Create an instance: `apiKeyScope := client.ApiKeyScope(nil)`

#### Operations

| Method | Description |
| --- | --- |
| `List(match, ctrl)` | List entities matching the criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `category` | `string` | Scoped category |
| `description` | `string` | A short description for the scope |
| `enabled` | `bool` | Indicates if the scope is enabled. |
| `level` | `int` | The scopes level. |
| `scope` | `string` | \| **Scope** \| **Description** \| \|---------------------------------------\|------------------------------------\| \| `pcx:account_updater:results:read` \|View Account Updater results \| \| `pcx:account_updater:schedules:create` \|Create an… |

#### Example: List

```go
apiKeyScopeList, err := client.ApiKeyScope(nil).List(nil, nil)
if err != nil {
    panic(err)
}
// A []any of entities, one per record.
for _, item := range apiKeyScopeList.([]any) {
    fmt.Println(item.(sdk.Entity).Data())
}
```


### ApplePayMerchantDetail

Create an instance: `applePayMerchantDetail := client.ApplePayMerchantDetail(nil)`

#### Operations

| Method | Description |
| --- | --- |
| `Load(match, ctrl)` | Load a single entity by match criteria. |
| `Create(data, ctrl)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `domains` | `[]any` | The list of domains registered with ApplePay |
| `merchantUrl` | `string` | The Merchant URL |
| `partnerMerchantName` | `string` | The display name of the merchant |
| `payconexAccountId` | `string` | The Account ID of the account that made the request |

#### Example: Load

```go
applePayMerchantDetail, err := client.ApplePayMerchantDetail(nil).Load(map[string]any{"account_id": 1}, nil)
if err != nil {
    panic(err)
}
fmt.Println(applePayMerchantDetail.(sdk.Entity).Data()) // the loaded entity's record
```

#### Example: Create

```go
result, err := client.ApplePayMerchantDetail(nil).Create(map[string]any{
    "account_id": 1,
    "domains": []any{},
}, nil)
if err != nil {
    panic(err)
}
fmt.Println(result.(sdk.Entity).Data()) // the created entity's record
```


### ApplePaySession

Create an instance: `applePaySession := client.ApplePaySession(nil)`

#### Operations

| Method | Description |
| --- | --- |
| `Create(data, ctrl)` | Create a new entity with the given data. |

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

```go
result, err := client.ApplePaySession(nil).Create(map[string]any{
    "account_id": 1,
    "referrer": "example_referrer",
}, nil)
if err != nil {
    panic(err)
}
fmt.Println(result.(sdk.Entity).Data()) // the created entity's record
```


### DynamicDescriptor

Create an instance: `dynamicDescriptor := client.DynamicDescriptor(nil)`

#### Operations

| Method | Description |
| --- | --- |
| `List(match, ctrl)` | List entities matching the criteria. |
| `Load(match, ctrl)` | Load a single entity by match criteria. |
| `Create(data, ctrl)` | Create a new entity with the given data. |
| `Update(data, ctrl)` | Update an existing entity. |
| `Remove(match, ctrl)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `city` | `string` | City for the dynamic descriptor |
| `descriptor` | `string` | Descriptor content |
| `id` | `string` | The Alphanumeric ID of the dynamic descriptor |
| `name` | `string` | Name of the dynamic descriptor |
| `state` | `string` |  |

#### Example: Load

```go
dynamicDescriptor, err := client.DynamicDescriptor(nil).Load(map[string]any{"id": "dynamic_descriptor_id", "account_id": "account_id"}, nil)
if err != nil {
    panic(err)
}
fmt.Println(dynamicDescriptor.(sdk.Entity).Data()) // the loaded entity's record
```

#### Example: List

```go
dynamicDescriptorList, err := client.DynamicDescriptor(nil).List(map[string]any{"account_id": "example"}, nil)
if err != nil {
    panic(err)
}
// A []any of entities, one per record.
for _, item := range dynamicDescriptorList.([]any) {
    fmt.Println(item.(sdk.Entity).Data())
}
```

#### Example: Create

```go
result, err := client.DynamicDescriptor(nil).Create(map[string]any{
    "account_id": "example_account_id",
    "city": "example_city",
    "descriptor": "example_descriptor",
    "name": "example_name",
    "state": "example_state",
}, nil)
if err != nil {
    panic(err)
}
fmt.Println(result.(sdk.Entity).Data()) // the created entity's record
```


### Iframe

Create an instance: `iframe := client.Iframe(nil)`

#### Operations

| Method | Description |
| --- | --- |
| `List(match, ctrl)` | List entities matching the criteria. |
| `Load(match, ctrl)` | Load a single entity by match criteria. |
| `Create(data, ctrl)` | Create a new entity with the given data. |
| `Update(data, ctrl)` | Update an existing entity. |
| `Remove(match, ctrl)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `achSettings` | `map[string]any` |  |
| `allowedParentDomains` | `[]any` | Only load the iframe if the parent page's domain matches one of the values. |
| `allowedPaymentMethods` | `[]any` |  |
| `cardSettings` | `map[string]any` |  |
| `clickToPaySettings` | `map[string]any` | Settings for Click to Pay |
| `currency` | `string` |  |
| `id` | `string` |  |
| `label` | `string` | A word or short phrase that describes the iframe instance. |
| `language` | `string` | The language to render the payment form in |
| `timeout` | `float64` | timeout in seconds |

#### Example: Load

```go
iframe, err := client.Iframe(nil).Load(map[string]any{"account_id": "account_id", "iframe_id": "iframe_id"}, nil)
if err != nil {
    panic(err)
}
fmt.Println(iframe.(sdk.Entity).Data()) // the loaded entity's record
```

#### Example: List

```go
iframeList, err := client.Iframe(nil).List(map[string]any{"account_id": "example"}, nil)
if err != nil {
    panic(err)
}
// A []any of entities, one per record.
for _, item := range iframeList.([]any) {
    fmt.Println(item.(sdk.Entity).Data())
}
```

#### Example: Create

```go
result, err := client.Iframe(nil).Create(map[string]any{
    "account_id": "example_account_id",
    "allowedParentDomains": []any{},
    "allowedPaymentMethods": []any{},
    "label": "example_label",
}, nil)
if err != nil {
    panic(err)
}
fmt.Println(result.(sdk.Entity).Data()) // the created entity's record
```


### IframeInstance

Create an instance: `iframeInstance := client.IframeInstance(nil)`

#### Operations

| Method | Description |
| --- | --- |
| `Load(match, ctrl)` | Load a single entity by match criteria. |
| `Create(data, ctrl)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `amount` | `string` | The amount that the payment iFrame is for |
| `currency` | `string` |  |
| `customer` | `map[string]any` |  |
| `id` | `string` |  |
| `initializeTransaction` | `bool` | Make a tranaction init in the background |
| `label` | `string` | A word or short phrase that describes the iframe instance. |
| `language` | `string` |  |
| `reference` | `string` | Merchant reference. |
| `timeout` | `float64` | timeout in seconds |
| `tokens` | `[]any` |  |

#### Example: Load

```go
iframeInstance, err := client.IframeInstance(nil).Load(map[string]any{"id": "iframe_instance_id", "account_id": "account_id", "payment_iframe_id": "payment_iframe_id"}, nil)
if err != nil {
    panic(err)
}
fmt.Println(iframeInstance.(sdk.Entity).Data()) // the loaded entity's record
```

#### Example: Create

```go
result, err := client.IframeInstance(nil).Create(map[string]any{
    "account_id": "example_account_id",
    "payment_iframe_id": "example_payment_iframe_id",
    "label": "example_label",
}, nil)
if err != nil {
    panic(err)
}
fmt.Println(result.(sdk.Entity).Data()) // the created entity's record
```


### N3D

Create an instance: `n3D := client.N3D(nil)`


### Record

Create an instance: `record := client.Record(nil)`

#### Operations

| Method | Description |
| --- | --- |
| `Remove(match, ctrl)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `id` | `string` |  |


### Subscription

Create an instance: `subscription := client.Subscription(nil)`

#### Operations

| Method | Description |
| --- | --- |
| `Load(match, ctrl)` | Load a single entity by match criteria. |
| `Update(data, ctrl)` | Update an existing entity. |
| `Remove(match, ctrl)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `createdAt` | `string` | When this schedule was created |
| `enabled` | `bool` | Whether this schedule is enabled or not |
| `id` | `string` | The ID of the schedule |
| `periodDate` | `string` | The date that should be used to calculate when a schedule should run |
| `periodId` | `string` | How often a specified action should happen. |
| `records` | `[]any` |  |
| `responseFormat` | `string` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `string` | The ShieldConex template reference |
| `updatedAt` | `string` | When this record was last updated |

#### Example: Load

```go
subscription, err := client.Subscription(nil).Load(map[string]any{"id": "subscription_id", "account_id": "account_id"}, nil)
if err != nil {
    panic(err)
}
fmt.Println(subscription.(sdk.Entity).Data()) // the loaded entity's record
```


### ThreeDSecureBrowserAuthenticate

Create an instance: `threeDSecureBrowserAuthenticate := client.ThreeDSecureBrowserAuthenticate(nil)`

#### Operations

| Method | Description |
| --- | --- |
| `Create(data, ctrl)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `browser` | `map[string]any` |  |
| `card` | `map[string]any` |  |
| `challenge` | `map[string]any` |  |
| `customer` | `any` |  |
| `purchase` | `map[string]any` |  |
| `serverTransactionID` | `string` | server transaction id |
| `shipping` | `map[string]any` |  |
| `status` | `string` | 3DS Internal status |
| `threeDSecureChallengeIndicator` | `string` |  |
| `threeDSecureId` | `string` | 3DSecure transaction id |
| `trace` | `map[string]any` |  |

#### Example: Create

```go
result, err := client.ThreeDSecureBrowserAuthenticate(nil).Create(map[string]any{
    "account_id": "example_account_id",
    "resource_id": "example_resource_id",
}, nil)
if err != nil {
    panic(err)
}
fmt.Println(result.(sdk.Entity).Data()) // the created entity's record
```


### ThreeDSecureBrowserInit

Create an instance: `threeDSecureBrowserInit := client.ThreeDSecureBrowserInit(nil)`

#### Operations

| Method | Description |
| --- | --- |
| `Create(data, ctrl)` | Create a new entity with the given data. |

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

```go
result, err := client.ThreeDSecureBrowserInit(nil).Create(map[string]any{
    "account_id": "example_account_id",
    "expiry": "example_expiry",
    "pan": "example_pan",
}, nil)
if err != nil {
    panic(err)
}
fmt.Println(result.(sdk.Entity).Data()) // the created entity's record
```


### TransactionDetail

Create an instance: `transactionDetail := client.TransactionDetail(nil)`

#### Operations

| Method | Description |
| --- | --- |
| `Load(match, ctrl)` | Load a single entity by match criteria. |
| `Update(data, ctrl)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `amounts` | `map[string]any` |  |
| `auth` | `map[string]any` |  |
| `card` | `map[string]any` | Details about the card used for the transaction |
| `customer` | `map[string]any` |  |
| `description` | `string` |  |
| `id` | `string` | Transaction id. |
| `items` | `[]any` |  |
| `level2` | `map[string]any` |  |
| `level3` | `map[string]any` |  |
| `overrides` | `map[string]any` |  |
| `shippingAddress` | `map[string]any` |  |
| `status` | `string` | The status of the transaction \| Status \| Description \| \| ------------- \| --------------------------------------------- \| \| `APPROVED` \| The transaction was approved \| \| `DECLINED` \| The transaction was declined \| \| `FAILED` \| ??? |
| `timestamp` | `string` |  |
| `trace` | `map[string]any` |  |

#### Example: Load

```go
transactionDetail, err := client.TransactionDetail(nil).Load(map[string]any{"account_id": "account_id", "transaction_id": "transaction_id"}, nil)
if err != nil {
    panic(err)
}
fmt.Println(transactionDetail.(sdk.Entity).Data()) // the loaded entity's record
```


### TransactionMeta

Create an instance: `transactionMeta := client.TransactionMeta(nil)`

#### Operations

| Method | Description |
| --- | --- |
| `Create(data, ctrl)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `customer` | `map[string]any` |  |
| `description` | `string` |  |
| `items` | `[]any` |  |
| `level2` | `map[string]any` |  |
| `level3` | `map[string]any` |  |
| `shippingAddress` | `map[string]any` |  |
| `trace` | `map[string]any` |  |

#### Example: Create

```go
result, err := client.TransactionMeta(nil).Create(map[string]any{
    "account_id": "example_account_id",
}, nil)
if err != nil {
    panic(err)
}
fmt.Println(result.(sdk.Entity).Data()) // the created entity's record
```


### Webhook

Create an instance: `webhook := client.Webhook(nil)`

#### Operations

| Method | Description |
| --- | --- |
| `List(match, ctrl)` | List entities matching the criteria. |
| `Load(match, ctrl)` | Load a single entity by match criteria. |
| `Create(data, ctrl)` | Create a new entity with the given data. |
| `Update(data, ctrl)` | Update an existing entity. |
| `Remove(match, ctrl)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `event` | `string` |  |
| `id` | `string` |  |
| `url` | `string` | Where we should sent a notification about updates |

#### Example: Load

```go
webhook, err := client.Webhook(nil).Load(map[string]any{"id": "webhook_id", "account_id": "account_id"}, nil)
if err != nil {
    panic(err)
}
fmt.Println(webhook.(sdk.Entity).Data()) // the loaded entity's record
```

#### Example: List

```go
webhookList, err := client.Webhook(nil).List(map[string]any{"account_id": "example"}, nil)
if err != nil {
    panic(err)
}
// A []any of entities, one per record.
for _, item := range webhookList.([]any) {
    fmt.Println(item.(sdk.Entity).Data())
}
```

#### Example: Create

```go
result, err := client.Webhook(nil).Create(map[string]any{
    "account_id": "example_account_id",
    "event": "example_event",
    "url": "example_url",
}, nil)
if err != nil {
    panic(err)
}
fmt.Println(result.(sdk.Entity).Data()) // the created entity's record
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

Features are the extension mechanism. A feature implements the
`Feature` interface and provides hooks — functions keyed by pipeline
stage names.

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

### Data as maps

The Go SDK uses `map[string]any` throughout rather than typed structs.
This mirrors the dynamic nature of the API and keeps the SDK
flexible: code that works with the maps needs no regeneration when the
API schema changes. The typed models in `entity/types.go` follow the
schema only when the SDK is regenerated.

An operation returns the entity, and its `Data()` returns the record. Use
`core.ToMapAny()` to safely cast that record, or data nested in it, to
`map[string]any`: it returns `nil` for anything else, an entity included.

### Package structure

```
github.com/voxgig-sdk/bluefin-payconex-sdk/go/
├── bluefin-payconex.go        # Root package — type aliases and constructors
├── core/               # SDK core — client, types, pipeline
├── entity/             # Entity implementations
├── feature/            # Feature implementations
├── utility/            # Utility functions and struct library
└── test/               # Test suites
```

The root package (`github.com/voxgig-sdk/bluefin-payconex-sdk/go`) re-exports everything needed
for normal use. Import sub-packages only when you need specific types
like `core.ToMapAny`.

### Entity state

Entity instances are stateful. After a successful `Load`, the entity
stores the returned data and match criteria internally.

```go
iframeinstance := client.IframeInstance(nil)
iframeinstance.Load(map[string]any{"account_id": "example", "id": "example_id", "payment_iframe_id": "example"}, nil)

// iframeinstance.Data() now returns the iframeinstance data from the last load
// iframeinstance.Match() returns the last match criteria
```

Call `Make()` to create a fresh instance with the same configuration
but no stored state.

### Direct vs entity access

The entity interface handles URL construction, parameter placement,
and response parsing automatically. Use it for the operations each
entity declares.

`Direct()` gives full control over the HTTP request. Use it for
non-standard endpoints, bulk operations, or any path not modelled as
an entity. `Prepare()` builds the request without sending it — useful
for debugging or custom transport.


## Full Reference

See [REFERENCE.md](REFERENCE.md) for complete API reference
documentation including all method signatures, entity field schemas,
and detailed usage examples.
