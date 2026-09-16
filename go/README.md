# BluefinPayconex Golang SDK



The Golang SDK for the BluefinPayconex API — an entity-oriented client using standard Go conventions. No generics required; data flows as `map[string]any`.

It exposes the API as capitalised, semantic **Entities** — e.g. `client.AccountUpdater(nil)` — each with the same small set of operations (`List`, `Load`, `Create`, `Update`, `Remove`) instead of raw URL paths and query strings. You call meaning, not endpoints, which keeps the cognitive load low.

> Also generated from this model: `c`, `clojure`, `cpp`, `csharp`, `dart`, `elixir`, `go-cli`, `go-mcp`, `haskell`, `java`, `js`, `kotlin`, `lean`, `lua`, `ocaml`, `perl`, `php`, `py`, `rb`, `rust`, `scala`, `swift`, `ts`, `zig` — see
> the [top-level README](../README.md).


## Install
```bash
go get github.com/voxgig-sdk/bluefin-payconex-sdk/go@latest
```

The Go module proxy resolves the version from the `go/vX.Y.Z` GitHub
release tag — see [Releases](https://github.com/voxgig-sdk/bluefin-payconex-sdk/releases) for the available versions.

To vendor from a local checkout instead, clone this repo alongside your
project and add a `replace` directive pointing at the checked-out
`go/` directory:

```bash
go mod edit -replace github.com/voxgig-sdk/bluefin-payconex-sdk/go=../bluefin-payconex-sdk/go
```


## Tutorial: your first API call

This tutorial walks through creating a client, listing entities, and
loading a specific record.

### Quickstart

A complete program: create a client, then call the entity operations.
Each operation returns `(value, error)` — the value is the data itself
(there is no `{ok, data}` wrapper), so check `err` and use the value
directly.

```go
package main

import (
    "fmt"
    "os"
    sdk "github.com/voxgig-sdk/bluefin-payconex-sdk/go"
)

func main() {
    client := sdk.NewBluefinPayconexSDK(map[string]any{
        "apikey": os.Getenv("BLUEFIN_PAYCONEX_APIKEY"),
    })

    // Remove a accountUpdater.
    removed, err := client.AccountUpdater(nil).Remove(map[string]any{"account_id": "example_account_id", "subscription_id": "example_subscription_id"}, nil)
    if err != nil {
        panic(err)
    }
    fmt.Println(removed)
}
```


## Error handling

Every entity operation returns `(value, error)`. Check `err` before
using the value — there is no exception to catch:

```go
threedsecurestatus, err := client.ThreeDSecureStatus(nil).Load(map[string]any{"3_d_id": "example", "account_id": "example"}, nil)
if err != nil {
    // handle err
    return
}
_ = threedsecurestatus
```

`Direct` follows the same `(value, error)` convention:

```go
result, err := client.Direct(map[string]any{
    "path":   "/api/resource/{id}",
    "method": "GET",
    "params": map[string]any{"id": "example_id"},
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
    "path":   "/api/resource/{id}",
    "method": "GET",
    "params": map[string]any{"id": "example"},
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
    "path":   "/api/resource/{id}",
    "method": "DELETE",
    "params": map[string]any{"id": "example"},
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

threeDSecureStatus, err := client.ThreeDSecureStatus(nil).Load(
    map[string]any{"3_d_id": "example", "account_id": "example"}, nil,
)
if err != nil {
    panic(err)
}
fmt.Println(threeDSecureStatus) // the returned mock data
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

client := sdk.NewBluefinPayconexSDK(map[string]any{
    "base": "http://localhost:8080",
    "system": map[string]any{
        "fetch": (func(string, map[string]any) (map[string]any, error))(mockFetch),
    },
})
```

### Run live tests

Create a `.env.local` file at the project root:

```
BLUEFIN_PAYCONEX_TEST_LIVE=TRUE
BLUEFIN_PAYCONEX_APIKEY=<your-key>
```

Then run:

```bash
cd go && go test ./test/...
```


## Reference

### NewBluefinPayconexSDK

```go
func NewBluefinPayconexSDK(options map[string]any) *BluefinPayconexSDK
```

Creates a new SDK client.

| Option | Type | Description |
| --- | --- | --- |
| `"apikey"` | `string` | API key for authentication. |
| `"base"` | `string` | Base URL of the API server. |
| `"prefix"` | `string` | URL path prefix prepended to all requests. |
| `"suffix"` | `string` | URL path suffix appended to all requests. |
| `"feature"` | `map[string]any` | Feature activation flags. |
| `"extend"` | `[]any` | Additional Feature instances to load. |
| `"system"` | `map[string]any` | System overrides (e.g. custom `"fetch"` function). |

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
| `AccountUpdater` | `(data map[string]any) BluefinPayconexEntity` | Create an AccountUpdater entity instance. |
| `AccountUpdaterSchedule` | `(data map[string]any) BluefinPayconexEntity` | Create an AccountUpdaterSchedule entity instance. |
| `AccountUpdaterScheduleWithResult` | `(data map[string]any) BluefinPayconexEntity` | Create an AccountUpdaterScheduleWithResult entity instance. |
| `AccountUpdaterSubscriptionWithResult` | `(data map[string]any) BluefinPayconexEntity` | Create an AccountUpdaterSubscriptionWithResult entity instance. |
| `AccountUpdaterUpdate` | `(data map[string]any) BluefinPayconexEntity` | Create an AccountUpdaterUpdate entity instance. |
| `ApiKey` | `(data map[string]any) BluefinPayconexEntity` | Create an ApiKey entity instance. |
| `ApplePayMerchantDetail` | `(data map[string]any) BluefinPayconexEntity` | Create an ApplePayMerchantDetail entity instance. |
| `ApplePaySession` | `(data map[string]any) BluefinPayconexEntity` | Create an ApplePaySession entity instance. |
| `DynamicDescriptor` | `(data map[string]any) BluefinPayconexEntity` | Create a DynamicDescriptor entity instance. |
| `IFrameCreateInstance` | `(data map[string]any) BluefinPayconexEntity` | Create an IFrameCreateInstance entity instance. |
| `IFrameInstance` | `(data map[string]any) BluefinPayconexEntity` | Create an IFrameInstance entity instance. |
| `Iframe` | `(data map[string]any) BluefinPayconexEntity` | Create an Iframe entity instance. |
| `Init` | `(data map[string]any) BluefinPayconexEntity` | Create an Init entity instance. |
| `ListApiKeyScopesEntry` | `(data map[string]any) BluefinPayconexEntity` | Create a ListApiKeyScopesEntry entity instance. |
| `PaymentIframe` | `(data map[string]any) BluefinPayconexEntity` | Create a PaymentIframe entity instance. |
| `ThreeDSecureAuth` | `(data map[string]any) BluefinPayconexEntity` | Create a ThreeDSecureAuth entity instance. |
| `ThreeDSecureBrowserInit` | `(data map[string]any) BluefinPayconexEntity` | Create a ThreeDSecureBrowserInit entity instance. |
| `ThreeDSecureStatus` | `(data map[string]any) BluefinPayconexEntity` | Create a ThreeDSecureStatus entity instance. |
| `TransactionDetail` | `(data map[string]any) BluefinPayconexEntity` | Create a TransactionDetail entity instance. |
| `Webhook` | `(data map[string]any) BluefinPayconexEntity` | Create a Webhook entity instance. |

### Entity interface (BluefinPayconexEntity)

All entities implement the `BluefinPayconexEntity` interface.

| Method | Signature | Description |
| --- | --- | --- |
| `Load` | `(reqmatch, ctrl map[string]any) (any, error)` | Load a single entity by match criteria. |
| `List` | `(reqmatch, ctrl map[string]any) (any, error)` | List entities matching the criteria. |
| `Create` | `(reqdata, ctrl map[string]any) (any, error)` | Create a new entity. |
| `Update` | `(reqdata, ctrl map[string]any) (any, error)` | Update an existing entity. |
| `Remove` | `(reqmatch, ctrl map[string]any) (any, error)` | Remove an entity. |
| `Data` | `(args ...any) any` | Get or set entity data. |
| `Match` | `(args ...any) any` | Get or set entity match criteria. |
| `Make` | `() Entity` | Create a new instance with the same options. |
| `GetName` | `() string` | Return the entity name. |

### Result shape

Entity operations return `(value, error)`. The `value` is the
operation's data **directly** — there is no wrapper:

| Operation | `value` |
| --- | --- |
| `Load` / `Create` / `Update` / `Remove` | the entity record (`map[string]any`) |
| `List` | a `[]any` of entity records |

Check `err` first, then use the value directly (or the typed
`...Typed` variants, which return the entity's model struct and a typed
slice):

    accountUpdater, err := client.AccountUpdater(nil).Remove(nil, nil)
    if err != nil { /* handle */ }
    // accountUpdater is the returned record

Only `Direct()` returns a response envelope — a `map[string]any` with
`"ok"`, `"status"`, `"headers"`, and `"data"` keys.

### Entities

#### AccountUpdater

| Field | Description |
| --- | --- |

Operations: Remove.

API path: `/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/records/{recordId}`

#### AccountUpdaterSchedule

| Field | Description |
| --- | --- |
| `"enabled"` | Whether the schedule is enabled or disabled |
| `"periodDate"` | The date that should be used for calculating when a token should be sent to card_sync |
| `"periodId"` | How often a specified action should happen. |
| `"responseFormat"` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `"tokens"` |  |

Operations: Create.

API path: `/api/v4/accounts/{accountId}/account-updater/payconex/subscribe`

#### AccountUpdaterScheduleWithResult

| Field | Description |
| --- | --- |
| `"cards"` |  |
| `"createdAt"` | When this record was created |
| `"enabled"` | Whether the schedule is enabled or disabled |
| `"expiry"` | The card expiration of the record |
| `"id"` | The ID of this record |
| `"mostRecentUpdate"` |  |
| `"periodDate"` | The date that should be used for calculating when a token should be sent to card_sync |
| `"periodId"` | How often a specified action should happen. |
| `"responseFormat"` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `"token"` | The token that can be used to fetch the real PAN to be updated |
| `"tokens"` |  |
| `"type"` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `"updatedAt"` | When this record was updated |

Operations: Create, List.

API path: `/api/v4/accounts/{accountId}/account-updater/pan/subscribe`

#### AccountUpdaterSubscriptionWithResult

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

Operations: Create, Load, Update.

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

Operations: Load.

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

Operations: Create, List, Load, Remove, Update.

API path: `/api/v4/accounts/{accountId}/api-keys`

#### ApplePayMerchantDetail

| Field | Description |
| --- | --- |
| `"domains"` | The list of domains registered with ApplePay |
| `"merchantUrl"` | The Merchant URL |
| `"partnerMerchantName"` | The display name of the merchant |
| `"payconexAccountId"` | The Account ID of the account that made the request |

Operations: Create, List.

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

Operations: Create, List, Load, Remove, Update.

API path: `/api/v4/accounts/{accountId}/dynamic_descriptors`

#### IFrameCreateInstance

| Field | Description |
| --- | --- |
| `"amount"` | The amount that the payment iFrame is for |
| `"currency"` |  |
| `"customer"` |  |
| `"initializeTransaction"` | Make a tranaction init in the background |
| `"label"` | A word or short phrase that describes the iframe instance. |
| `"language"` |  |
| `"reference"` | Merchant reference. |
| `"timeout"` | timeout in seconds |
| `"tokens"` |  |

Operations: Create.

API path: `/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/init`

#### IFrameInstance

| Field | Description |
| --- | --- |
| `"id"` |  |

Operations: Load.

API path: `/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/{iframeInstanceId}`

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

Operations: Create, List, Load, Update.

API path: `/api/v4/accounts/{accountId}/payment-iframe`

#### Init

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

#### ListApiKeyScopesEntry

| Field | Description |
| --- | --- |
| `"category"` | Scoped category |
| `"description"` | A short description for the scope |
| `"enabled"` | Indicates if the scope is enabled. |
| `"level"` | The scopes level. |
| `"scope"` | | **Scope** | **Description** | |---------------------------------------|------------------------------------| | `pcx:account_updater:results:read` |View Account Updater results | | `pcx:account_updater:schedules:create` |Create an Account… |

Operations: List.

API path: `/api/v4/api-key-scopes`

#### PaymentIframe

| Field | Description |
| --- | --- |
| `"id"` |  |

Operations: Remove.

API path: `/api/v4/accounts/{accountId}/payment-iframe/{iframeId}`

#### ThreeDSecureAuth

| Field | Description |
| --- | --- |
| `"browser"` |  |
| `"card"` |  |
| `"customer"` |  |
| `"form"` |  |
| `"purchase"` |  |
| `"responseCode"` | Response code |
| `"responseMessage"` | Response Message |
| `"shipping"` |  |
| `"threeDSecureChallengeIndicator"` |  |
| `"trace"` |  |
| `"transactionID"` | 3D Secure Id |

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

#### ThreeDSecureStatus

| Field | Description |
| --- | --- |
| `"error"` |  |
| `"info"` |  |
| `"serverTransactionID"` | server transaction id |
| `"status"` | 3DS Internal status |
| `"threeDSecure"` |  |
| `"threeDSecureId"` | 3DSecure transaction id |

Operations: Load.

API path: `/api/v4/accounts/{accountId}/3DS/{resourceId}/status`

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
| `"status"` | The status of the transaction | Status | Description | | ------------- | --------------------------------------------- | | `APPROVED` | The transaction was approved | | `DECLINED` | The transaction was declined | | `FAILED` | ??? |
| `"timestamp"` |  |
| `"trace"` |  |

Operations: Load, Update.

API path: `/api/v4/accounts/{accountId}/payments/{transactionId}`

#### Webhook

| Field | Description |
| --- | --- |
| `"event"` |  |
| `"id"` |  |
| `"url"` | Where we should sent a notification about updates |

Operations: Create, List, Load, Remove, Update.

API path: `/api/v4/accounts/{accountId}/webhooks`



## Entities


### AccountUpdater

Create an instance: `accountUpdater := client.AccountUpdater(nil)`

#### Operations

| Method | Description |
| --- | --- |
| `Remove(match, ctrl)` | Remove the matching entity. |


### AccountUpdaterSchedule

Create an instance: `accountUpdaterSchedule := client.AccountUpdaterSchedule(nil)`

#### Operations

| Method | Description |
| --- | --- |
| `Create(data, ctrl)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `enabled` | `bool` | Whether the schedule is enabled or disabled |
| `periodDate` | `string` | The date that should be used for calculating when a token should be sent to card_sync |
| `periodId` | `string` | How often a specified action should happen. |
| `responseFormat` | `string` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `tokens` | `[]any` |  |

#### Example: Create

```go
result, err := client.AccountUpdaterSchedule(nil).Create(map[string]any{
    "account_id": "example_account_id",
    "periodId": "example_periodId",
    "tokens": []any{},
}, nil)
if err != nil {
    panic(err)
}
fmt.Println(result)
```


### AccountUpdaterScheduleWithResult

Create an instance: `accountUpdaterScheduleWithResult := client.AccountUpdaterScheduleWithResult(nil)`

#### Operations

| Method | Description |
| --- | --- |
| `List(match, ctrl)` | List entities matching the criteria. |
| `Create(data, ctrl)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `cards` | `[]any` |  |
| `createdAt` | `string` | When this record was created |
| `enabled` | `bool` | Whether the schedule is enabled or disabled |
| `expiry` | `string` | The card expiration of the record |
| `id` | `string` | The ID of this record |
| `mostRecentUpdate` | `map[string]any` |  |
| `periodDate` | `string` | The date that should be used for calculating when a token should be sent to card_sync |
| `periodId` | `string` | How often a specified action should happen. |
| `responseFormat` | `string` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `token` | `string` | The token that can be used to fetch the real PAN to be updated |
| `tokens` | `[]any` |  |
| `type` | `string` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `updatedAt` | `string` | When this record was updated |

#### Example: List

```go
accountUpdaterScheduleWithResults, err := client.AccountUpdaterScheduleWithResult(nil).List(nil, nil)
if err != nil {
    panic(err)
}
fmt.Println(accountUpdaterScheduleWithResults) // the array of records
```

#### Example: Create

```go
result, err := client.AccountUpdaterScheduleWithResult(nil).Create(map[string]any{
    "account_id": "example_account_id",
    "cards": []any{},
    "createdAt": "example_createdAt",
    "id": "example_id",
    "periodId": "example_periodId",
    "token": "example_token",
    "tokens": []any{},
    "type": "example_type",
    "updatedAt": "example_updatedAt",
}, nil)
if err != nil {
    panic(err)
}
fmt.Println(result)
```


### AccountUpdaterSubscriptionWithResult

Create an instance: `accountUpdaterSubscriptionWithResult := client.AccountUpdaterSubscriptionWithResult(nil)`

#### Operations

| Method | Description |
| --- | --- |
| `Load(match, ctrl)` | Load a single entity by match criteria. |
| `Create(data, ctrl)` | Create a new entity with the given data. |
| `Update(data, ctrl)` | Update an existing entity. |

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
accountUpdaterSubscriptionWithResult, err := client.AccountUpdaterSubscriptionWithResult(nil).Load(map[string]any{"account_id": "account_id", "subscription_id": "subscription_id"}, nil)
if err != nil {
    panic(err)
}
fmt.Println(accountUpdaterSubscriptionWithResult) // the loaded record
```

#### Example: Create

```go
result, err := client.AccountUpdaterSubscriptionWithResult(nil).Create(map[string]any{
    "account_id": "example_account_id",
    "subscription_id": "example_subscription_id",
}, nil)
if err != nil {
    panic(err)
}
fmt.Println(result)
```


### AccountUpdaterUpdate

Create an instance: `accountUpdaterUpdate := client.AccountUpdaterUpdate(nil)`

#### Operations

| Method | Description |
| --- | --- |
| `Load(match, ctrl)` | Load a single entity by match criteria. |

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

#### Example: Load

```go
accountUpdaterUpdate, err := client.AccountUpdaterUpdate(nil).Load(map[string]any{"id": "account_updater_update_id", "account_id": "account_id"}, nil)
if err != nil {
    panic(err)
}
fmt.Println(accountUpdaterUpdate) // the loaded record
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
fmt.Println(apiKey) // the loaded record
```

#### Example: List

```go
apiKeys, err := client.ApiKey(nil).List(nil, nil)
if err != nil {
    panic(err)
}
fmt.Println(apiKeys) // the array of records
```

#### Example: Create

```go
result, err := client.ApiKey(nil).Create(map[string]any{
    "account_id": "example_account_id",
}, nil)
if err != nil {
    panic(err)
}
fmt.Println(result)
```


### ApplePayMerchantDetail

Create an instance: `applePayMerchantDetail := client.ApplePayMerchantDetail(nil)`

#### Operations

| Method | Description |
| --- | --- |
| `List(match, ctrl)` | List entities matching the criteria. |
| `Create(data, ctrl)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `domains` | `[]any` | The list of domains registered with ApplePay |
| `merchantUrl` | `string` | The Merchant URL |
| `partnerMerchantName` | `string` | The display name of the merchant |
| `payconexAccountId` | `string` | The Account ID of the account that made the request |

#### Example: List

```go
applePayMerchantDetails, err := client.ApplePayMerchantDetail(nil).List(nil, nil)
if err != nil {
    panic(err)
}
fmt.Println(applePayMerchantDetails) // the array of records
```

#### Example: Create

```go
result, err := client.ApplePayMerchantDetail(nil).Create(map[string]any{
    "account_id": 1,
    "domains": []any{},
    "merchantUrl": "example_merchantUrl",
    "payconexAccountId": "example_payconexAccountId",
}, nil)
if err != nil {
    panic(err)
}
fmt.Println(result)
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
fmt.Println(result)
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
fmt.Println(dynamicDescriptor) // the loaded record
```

#### Example: List

```go
dynamicDescriptors, err := client.DynamicDescriptor(nil).List(nil, nil)
if err != nil {
    panic(err)
}
fmt.Println(dynamicDescriptors) // the array of records
```

#### Example: Create

```go
result, err := client.DynamicDescriptor(nil).Create(map[string]any{
    "account_id": "example_account_id",
}, nil)
if err != nil {
    panic(err)
}
fmt.Println(result)
```


### IFrameCreateInstance

Create an instance: `iFrameCreateInstance := client.IFrameCreateInstance(nil)`

#### Operations

| Method | Description |
| --- | --- |
| `Create(data, ctrl)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `amount` | `string` | The amount that the payment iFrame is for |
| `currency` | `string` |  |
| `customer` | `map[string]any` |  |
| `initializeTransaction` | `bool` | Make a tranaction init in the background |
| `label` | `string` | A word or short phrase that describes the iframe instance. |
| `language` | `string` |  |
| `reference` | `string` | Merchant reference. |
| `timeout` | `float64` | timeout in seconds |
| `tokens` | `[]any` |  |

#### Example: Create

```go
result, err := client.IFrameCreateInstance(nil).Create(map[string]any{
    "account_id": "example_account_id",
    "payment_iframe_id": "example_payment_iframe_id",
    "label": "example_label",
}, nil)
if err != nil {
    panic(err)
}
fmt.Println(result)
```


### IFrameInstance

Create an instance: `iFrameInstance := client.IFrameInstance(nil)`

#### Operations

| Method | Description |
| --- | --- |
| `Load(match, ctrl)` | Load a single entity by match criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `id` | `string` |  |

#### Example: Load

```go
iFrameInstance, err := client.IFrameInstance(nil).Load(map[string]any{"id": "i_frame_instance_id", "account_id": "account_id", "payment_iframe_id": "payment_iframe_id"}, nil)
if err != nil {
    panic(err)
}
fmt.Println(iFrameInstance) // the loaded record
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
fmt.Println(iframe) // the loaded record
```

#### Example: List

```go
iframes, err := client.Iframe(nil).List(nil, nil)
if err != nil {
    panic(err)
}
fmt.Println(iframes) // the array of records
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
fmt.Println(result)
```


### Init

Create an instance: `init := client.Init(nil)`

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
result, err := client.Init(nil).Create(map[string]any{
    "account_id": "example_account_id",
    "shippingAddress": map[string]any{},
}, nil)
if err != nil {
    panic(err)
}
fmt.Println(result)
```


### ListApiKeyScopesEntry

Create an instance: `listApiKeyScopesEntry := client.ListApiKeyScopesEntry(nil)`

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
| `scope` | `string` | | **Scope** | **Description** | |---------------------------------------|------------------------------------| | `pcx:account_updater:results:read` |View Account Updater results | | `pcx:account_updater:schedules:create` |Create an Account… |

#### Example: List

```go
listApiKeyScopesEntrys, err := client.ListApiKeyScopesEntry(nil).List(nil, nil)
if err != nil {
    panic(err)
}
fmt.Println(listApiKeyScopesEntrys) // the array of records
```


### PaymentIframe

Create an instance: `paymentIframe := client.PaymentIframe(nil)`

#### Operations

| Method | Description |
| --- | --- |
| `Remove(match, ctrl)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `id` | `string` |  |


### ThreeDSecureAuth

Create an instance: `threeDSecureAuth := client.ThreeDSecureAuth(nil)`

#### Operations

| Method | Description |
| --- | --- |
| `Create(data, ctrl)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `browser` | `map[string]any` |  |
| `card` | `map[string]any` |  |
| `customer` | `map[string]any` |  |
| `form` | `any` |  |
| `purchase` | `map[string]any` |  |
| `responseCode` | `string` | Response code |
| `responseMessage` | `string` | Response Message |
| `shipping` | `map[string]any` |  |
| `threeDSecureChallengeIndicator` | `string` |  |
| `trace` | `map[string]any` |  |
| `transactionID` | `string` | 3D Secure Id |

#### Example: Create

```go
result, err := client.ThreeDSecureAuth(nil).Create(map[string]any{
    "3_d_id": "example_3_d_id",
    "account_id": "example_account_id",
    "browser": map[string]any{},
    "card": map[string]any{},
    "purchase": map[string]any{},
    "shipping": map[string]any{},
}, nil)
if err != nil {
    panic(err)
}
fmt.Println(result)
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

```go
result, err := client.ThreeDSecureBrowserInit(nil).Create(map[string]any{
    "account_id": "example_account_id",
    "expiry": "example_expiry",
    "pan": "example_pan",
}, nil)
if err != nil {
    panic(err)
}
fmt.Println(result)
```


### ThreeDSecureStatus

Create an instance: `threeDSecureStatus := client.ThreeDSecureStatus(nil)`

#### Operations

| Method | Description |
| --- | --- |
| `Load(match, ctrl)` | Load a single entity by match criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `error` | `map[string]any` |  |
| `info` | `map[string]any` |  |
| `serverTransactionID` | `string` | server transaction id |
| `status` | `string` | 3DS Internal status |
| `threeDSecure` | `map[string]any` |  |
| `threeDSecureId` | `string` | 3DSecure transaction id |

#### Example: Load

```go
threeDSecureStatus, err := client.ThreeDSecureStatus(nil).Load(map[string]any{"3_d_id": "3_d_id", "account_id": "account_id"}, nil)
if err != nil {
    panic(err)
}
fmt.Println(threeDSecureStatus) // the loaded record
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
| `status` | `string` | The status of the transaction | Status | Description | | ------------- | --------------------------------------------- | | `APPROVED` | The transaction was approved | | `DECLINED` | The transaction was declined | | `FAILED` | ??? |
| `timestamp` | `string` |  |
| `trace` | `map[string]any` |  |

#### Example: Load

```go
transactionDetail, err := client.TransactionDetail(nil).Load(map[string]any{"account_id": "account_id", "transaction_id": "transaction_id"}, nil)
if err != nil {
    panic(err)
}
fmt.Println(transactionDetail) // the loaded record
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
fmt.Println(webhook) // the loaded record
```

#### Example: List

```go
webhooks, err := client.Webhook(nil).List(nil, nil)
if err != nil {
    panic(err)
}
fmt.Println(webhooks) // the array of records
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
fmt.Println(result)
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

Features are the extension mechanism. A feature implements the
`Feature` interface and provides hooks — functions keyed by pipeline
stage names.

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

### Data as maps

The Go SDK uses `map[string]any` throughout rather than typed structs.
This mirrors the dynamic nature of the API and keeps the SDK
flexible — no code generation is needed when the API schema changes.

Use `core.ToMapAny()` to safely cast results and nested data.

### Package structure

```
github.com/voxgig-sdk/bluefin-payconex-sdk/go/
├── bluefin-payconex.go        # Root package — type aliases and constructors
├── core/               # SDK core — client, types, pipeline
├── entity/             # Entity implementations
├── feature/            # Built-in features (Base, Test, Log)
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
threedsecurestatus := client.ThreeDSecureStatus(nil)
threedsecurestatus.Load(map[string]any{"3_d_id": "example", "account_id": "example"}, nil)

// threedsecurestatus.Data() now returns the threedsecurestatus data from the last load
// threedsecurestatus.Match() returns the last match criteria
```

Call `Make()` to create a fresh instance with the same configuration
but no stored state.

### Direct vs entity access

The entity interface handles URL construction, parameter placement,
and response parsing automatically. Use it for standard CRUD operations.

`Direct()` gives full control over the HTTP request. Use it for
non-standard endpoints, bulk operations, or any path not modelled as
an entity. `Prepare()` builds the request without sending it — useful
for debugging or custom transport.


## Full Reference

See [REFERENCE.md](REFERENCE.md) for complete API reference
documentation including all method signatures, entity field schemas,
and detailed usage examples.
