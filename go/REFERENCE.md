# BluefinPayconex Go SDK Reference

Complete API reference for the BluefinPayconex Go SDK.


## BluefinPayconexSDK

### Constructor

```go
func NewBluefinPayconexSDK(options map[string]any) (*BluefinPayconexSDK, error)
```

Create a new SDK client instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `options` | `map[string]any` | SDK configuration options. |
| `options["apikey"]` | `string` | API key for authentication. |
| `options["secret"]` | `string` | API secret for authentication. |
| `options["base"]` | `string` | Base URL of the API server. |
| `options["prefix"]` | `string` | URL path prefix prepended to all requests. |
| `options["suffix"]` | `string` | URL path suffix appended to all requests. |
| `options["headers"]` | `map[string]any` | Headers sent with every request. |
| `options["params"]` | `map[string]any` | Defaults for the path and query parameters an operation declares, keyed by the model's name or the API's: used where the call and the entity give none, and for the placeholders of a direct request's path. A parameter no operation declares is never sent. |
| `options["feature"]` | `map[string]any` | Feature activation flags. |
| `options["extend"]` | `[]any` | Additional feature instances to load. |
| `options["system"]` | `map[string]any` | System overrides, such as a custom fetch function. |
| `options["tls"]` | `map[string]any` | Trust for the transport's TLS: `fingerprint`, the server certificate's SHA-256, bare or colon-paired, or `ca`, a PEM trusted as the authority. Verification stays on. |


### Servers

The API declares these servers. Pass a name from the table as the `server`
option to send each request to that server's URL. A `base` option wins over
it, and with neither the client uses the first server.

| Name | URL |
| --- | --- |
| `prod` | `https://api.payconex.net/` |
| `cert` | `https://api-cert.payconex.net` |


### Static Methods

#### `Test() *BluefinPayconexSDK`

No-arg convenience constructor for the common no-options test case.

```go
client := sdk.Test()
```

#### `TestSDK(testopts, sdkopts map[string]any) *BluefinPayconexSDK`

Test client with options. Both arguments may be `nil`.

```go
client := sdk.TestSDK(testopts, sdkopts)
```


### Instance Methods

#### `Account(data map[string]any) BluefinPayconexEntityBase`

Create a new `Account` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `AccountUpdaterScheduleWithResult(data map[string]any) BluefinPayconexEntityBase`

Create a new `AccountUpdaterScheduleWithResult` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `AccountUpdaterSubscriptionWithResult(data map[string]any) BluefinPayconexEntityBase`

Create a new `AccountUpdaterSubscriptionWithResult` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `AccountUpdaterUpdate(data map[string]any) BluefinPayconexEntityBase`

Create a new `AccountUpdaterUpdate` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `ApiKey(data map[string]any) BluefinPayconexEntityBase`

Create a new `ApiKey` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `ApiKeyScope(data map[string]any) BluefinPayconexEntityBase`

Create a new `ApiKeyScope` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `ApplePayMerchantDetail(data map[string]any) BluefinPayconexEntityBase`

Create a new `ApplePayMerchantDetail` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `ApplePaySession(data map[string]any) BluefinPayconexEntityBase`

Create a new `ApplePaySession` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `DynamicDescriptor(data map[string]any) BluefinPayconexEntityBase`

Create a new `DynamicDescriptor` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Iframe(data map[string]any) BluefinPayconexEntityBase`

Create a new `Iframe` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `IframeInstance(data map[string]any) BluefinPayconexEntityBase`

Create a new `IframeInstance` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `N3D(data map[string]any) BluefinPayconexEntityBase`

Create a new `N3D` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Record(data map[string]any) BluefinPayconexEntityBase`

Create a new `Record` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Subscription(data map[string]any) BluefinPayconexEntityBase`

Create a new `Subscription` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `ThreeDSecureBrowserAuthenticate(data map[string]any) BluefinPayconexEntityBase`

Create a new `ThreeDSecureBrowserAuthenticate` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `ThreeDSecureBrowserInit(data map[string]any) BluefinPayconexEntityBase`

Create a new `ThreeDSecureBrowserInit` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `TransactionDetail(data map[string]any) BluefinPayconexEntityBase`

Create a new `TransactionDetail` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `TransactionMeta(data map[string]any) BluefinPayconexEntityBase`

Create a new `TransactionMeta` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Webhook(data map[string]any) BluefinPayconexEntityBase`

Create a new `Webhook` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `OptionsMap() map[string]any`

Return a deep copy of the current SDK options.

#### `GetUtility() *Utility`

Return a copy of the SDK utility object.

#### `Direct(fetchargs map[string]any) (map[string]any, error)`

Make a direct HTTP request to any API endpoint.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `fetchargs["path"]` | `string` | URL path with optional `{param}` placeholders. |
| `fetchargs["method"]` | `string` | HTTP method (default: `"GET"`). |
| `fetchargs["params"]` | `map[string]any` | Path parameter values for `{param}` substitution. |
| `fetchargs["query"]` | `map[string]any` | Query string parameters. |
| `fetchargs["headers"]` | `map[string]any` | Request headers (merged with defaults). |
| `fetchargs["body"]` | `any` | Request body (maps are JSON-serialized). |
| `fetchargs["ctrl"]` | `map[string]any` | Control options (e.g. `map[string]any{"explain": true}`). |

**Returns:** `(map[string]any, error)`

#### `Prepare(fetchargs map[string]any) (map[string]any, error)`

Prepare a fetch definition without sending the request. Accepts the
same parameters as `Direct()`.

**Returns:** `(map[string]any, error)`


---

## AccountEntity

```go
account := client.Account(nil)
fmt.Println(account.GetName()) // "account"
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `string` | No |  |

### Common Methods

#### `Data(args ...any) any`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `Match(args ...any) any`

Get or set the entity match criteria. Works the same as `Data()`.

#### `Make() Entity`

Create a new `AccountEntity` instance with the same client and
options.

#### `Stream(action string, args map[string]any, callopts map[string]any) <-chan StreamItem`

Run an operation through the pipeline and send its result items on the
returned channel, which closes when the stream ends. A `StreamItem` holds
one item in `Item`, or in `Err` the error that ended the stream: the
error the operation itself would return, sent as the last value. Under
`throw: false` in `callopts["ctrl"]`, no error is sent.

#### `GetName() string`

Return the entity name.


---

## AccountUpdaterScheduleWithResultEntity

```go
accountUpdaterScheduleWithResult := client.AccountUpdaterScheduleWithResult(nil)
fmt.Println(accountUpdaterScheduleWithResult.GetName()) // "account_updater_schedule_with_result"
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `createdAt` | `string` | Yes | When this record was created |
| `enabled` | `bool` | Yes | Whether this record is enabled or not |
| `expiry` | `string` | No | The card expiration of the record |
| `id` | `string` | Yes | The ID of this record |
| `mostRecentUpdate` | `map[string]any` | No |  |
| `token` | `string` | Yes | The token that can be used to fetch the real PAN to be updated |
| `type` | `string` | Yes | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `updatedAt` | `string` | Yes | When this record was updated |

### Operations

#### `List(reqmatch, ctrl map[string]any) (any, error)`

List entities matching the given criteria. Returns a `[]any` of entities, one per record; `err` is non-nil on failure.

```go
results, err := client.AccountUpdaterScheduleWithResult(nil).List(map[string]any{"account_id": "example", "schedule_id": "example"}, nil)
if err != nil {
    panic(err)
}
for _, item := range results.([]any) {
    fmt.Println(item.(sdk.Entity).Data())
}
```

### Common Methods

#### `Data(args ...any) any`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `Match(args ...any) any`

Get or set the entity match criteria. Works the same as `Data()`.

#### `Make() Entity`

Create a new `AccountUpdaterScheduleWithResultEntity` instance with the same client and
options.

#### `Stream(action string, args map[string]any, callopts map[string]any) <-chan StreamItem`

Run an operation through the pipeline and send its result items on the
returned channel, which closes when the stream ends. A `StreamItem` holds
one item in `Item`, or in `Err` the error that ended the stream: the
error the operation itself would return, sent as the last value. Under
`throw: false` in `callopts["ctrl"]`, no error is sent.

#### `GetName() string`

Return the entity name.


---

## AccountUpdaterSubscriptionWithResultEntity

```go
accountUpdaterSubscriptionWithResult := client.AccountUpdaterSubscriptionWithResult(nil)
fmt.Println(accountUpdaterSubscriptionWithResult.GetName()) // "account_updater_subscription_with_result"
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `account_updater_pan_updates` | `[]any` | No | Details about the subscription to create |
| `createdAt` | `string` | No | When this schedule was created |
| `enabled` | `bool` | No | Whether this schedule is enabled or not |
| `id` | `string` | No | The ID of the schedule |
| `periodDate` | `string` | No | The date that should be used to calculate when a schedule should run |
| `periodId` | `string` | No | How often a specified action should happen. |
| `records` | `[]any` | No |  |
| `responseFormat` | `string` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `string` | No | The ShieldConex template reference |
| `updatedAt` | `string` | No | When this record was last updated |

### Operations

#### `Create(reqdata, ctrl map[string]any) (any, error)`

Create a new entity with the given data. Returns the created entity; `err` is non-nil on failure.

```go
result, err := client.AccountUpdaterSubscriptionWithResult(nil).Create(map[string]any{
    "account_id": "example_account_id",
    "subscription_id": "example_subscription_id",
}, nil)
if err != nil {
    panic(err)
}
fmt.Println(result.(sdk.Entity).Data())
```

### Common Methods

#### `Data(args ...any) any`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `Match(args ...any) any`

Get or set the entity match criteria. Works the same as `Data()`.

#### `Make() Entity`

Create a new `AccountUpdaterSubscriptionWithResultEntity` instance with the same client and
options.

#### `Stream(action string, args map[string]any, callopts map[string]any) <-chan StreamItem`

Run an operation through the pipeline and send its result items on the
returned channel, which closes when the stream ends. A `StreamItem` holds
one item in `Item`, or in `Err` the error that ended the stream: the
error the operation itself would return, sent as the last value. Under
`throw: false` in `callopts["ctrl"]`, no error is sent.

#### `GetName() string`

Return the entity name.


---

## AccountUpdaterUpdateEntity

```go
accountUpdaterUpdate := client.AccountUpdaterUpdate(nil)
fmt.Println(accountUpdaterUpdate.GetName()) // "account_updater_update"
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
| `recurringSchedules` | `[]any` | No | The list of PayConex recurring schedules associated with this update |
| `status` | `string` | No | The status that was returned for a specific update request from the AccountUpdater Service. |
| `updateId` | `string` | No | The ID linking updates together |
| `updatedAt` | `string` | No | The time that the record was updated at |

### Operations

#### `List(reqmatch, ctrl map[string]any) (any, error)`

List entities matching the given criteria. Returns a `[]any` of entities, one per record; `err` is non-nil on failure.

```go
results, err := client.AccountUpdaterUpdate(nil).List(map[string]any{"account_id": "example", "update_id": "example"}, nil)
if err != nil {
    panic(err)
}
for _, item := range results.([]any) {
    fmt.Println(item.(sdk.Entity).Data())
}
```

### Common Methods

#### `Data(args ...any) any`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `Match(args ...any) any`

Get or set the entity match criteria. Works the same as `Data()`.

#### `Make() Entity`

Create a new `AccountUpdaterUpdateEntity` instance with the same client and
options.

#### `Stream(action string, args map[string]any, callopts map[string]any) <-chan StreamItem`

Run an operation through the pipeline and send its result items on the
returned channel, which closes when the stream ends. A `StreamItem` holds
one item in `Item`, or in `Err` the error that ended the stream: the
error the operation itself would return, sent as the last value. Under
`throw: false` in `callopts["ctrl"]`, no error is sent.

#### `GetName() string`

Return the entity name.


---

## ApiKeyEntity

```go
apiKey := client.ApiKey(nil)
fmt.Println(apiKey.GetName()) // "api_key"
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `accounts` | `[]any` | No |  |
| `enabled` | `bool` | No | Indicates if the key is enabled. |
| `expiresAt` | `string` | No | Timestamp at which point this API Key will expire. |
| `expiresIn` | `string` | No | How long this key should live for. |
| `id` | `string` | No | The ID of this APIKey |
| `label` | `string` | No | A word or short phrase that describes an API Key. |
| `methods` | `[]any` | No |  |
| `scopes` | `[]any` | No |  |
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

#### `List(reqmatch, ctrl map[string]any) (any, error)`

List entities matching the given criteria. Returns a `[]any` of entities, one per record; `err` is non-nil on failure.

```go
results, err := client.ApiKey(nil).List(map[string]any{"account_id": "example"}, nil)
if err != nil {
    panic(err)
}
for _, item := range results.([]any) {
    fmt.Println(item.(sdk.Entity).Data())
}
```

#### `Load(reqmatch, ctrl map[string]any) (any, error)`

Load a single entity matching the given criteria. Returns the entity, whose record `Data()` reads; `err` is non-nil on failure.

```go
result, err := client.ApiKey(nil).Load(map[string]any{"id": "api_key_id", "account_id": "account_id"}, nil)
if err != nil {
    panic(err)
}
fmt.Println(result.(sdk.Entity).Data())
```

#### `Create(reqdata, ctrl map[string]any) (any, error)`

Create a new entity with the given data. Returns the created entity; `err` is non-nil on failure.

```go
result, err := client.ApiKey(nil).Create(map[string]any{
    "account_id": "example_account_id",
    "label": "example_label",
    "scopes": []any{},
}, nil)
if err != nil {
    panic(err)
}
fmt.Println(result.(sdk.Entity).Data())
```

#### `Update(reqdata, ctrl map[string]any) (any, error)`

Update an existing entity. The data must include the entity `id`. Returns the updated entity; `err` is non-nil on failure.

```go
result, err := client.ApiKey(nil).Update(map[string]any{
    "id": "api_key_id",
    "account_id": "account_id",
    // Fields to update
}, nil)
if err != nil {
    panic(err)
}
fmt.Println(result.(sdk.Entity).Data())
```

#### `Remove(reqmatch, ctrl map[string]any) (any, error)`

Remove the entity matching the given criteria. Returns the entity, marked as deleted; `err` is non-nil on failure.

```go
result, err := client.ApiKey(nil).Remove(map[string]any{"id": "api_key_id", "account_id": "account_id"}, nil)
if err != nil {
    panic(err)
}
fmt.Println(result.(sdk.Entity).Data())
```

### Common Methods

#### `Data(args ...any) any`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `Match(args ...any) any`

Get or set the entity match criteria. Works the same as `Data()`.

#### `Make() Entity`

Create a new `ApiKeyEntity` instance with the same client and
options.

#### `Stream(action string, args map[string]any, callopts map[string]any) <-chan StreamItem`

Run an operation through the pipeline and send its result items on the
returned channel, which closes when the stream ends. A `StreamItem` holds
one item in `Item`, or in `Err` the error that ended the stream: the
error the operation itself would return, sent as the last value. Under
`throw: false` in `callopts["ctrl"]`, no error is sent.

#### `GetName() string`

Return the entity name.


---

## ApiKeyScopeEntity

```go
apiKeyScope := client.ApiKeyScope(nil)
fmt.Println(apiKeyScope.GetName()) // "api_key_scope"
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `category` | `string` | No | Scoped category |
| `description` | `string` | No | A short description for the scope |
| `enabled` | `bool` | No | Indicates if the scope is enabled. |
| `level` | `int` | No | The scopes level. |
| `scope` | `string` | No | \| **Scope** \| **Description** \| \|---------------------------------------\|------------------------------------\| \| `pcx:account_updater:results:read` \|View Account Updater results \| \| `pcx:account_updater:schedules:create` \|Create an… |

### Operations

#### `List(reqmatch, ctrl map[string]any) (any, error)`

List entities matching the given criteria. Returns a `[]any` of entities, one per record; `err` is non-nil on failure.

```go
results, err := client.ApiKeyScope(nil).List(nil, nil)
if err != nil {
    panic(err)
}
for _, item := range results.([]any) {
    fmt.Println(item.(sdk.Entity).Data())
}
```

### Common Methods

#### `Data(args ...any) any`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `Match(args ...any) any`

Get or set the entity match criteria. Works the same as `Data()`.

#### `Make() Entity`

Create a new `ApiKeyScopeEntity` instance with the same client and
options.

#### `Stream(action string, args map[string]any, callopts map[string]any) <-chan StreamItem`

Run an operation through the pipeline and send its result items on the
returned channel, which closes when the stream ends. A `StreamItem` holds
one item in `Item`, or in `Err` the error that ended the stream: the
error the operation itself would return, sent as the last value. Under
`throw: false` in `callopts["ctrl"]`, no error is sent.

#### `GetName() string`

Return the entity name.


---

## ApplePayMerchantDetailEntity

```go
applePayMerchantDetail := client.ApplePayMerchantDetail(nil)
fmt.Println(applePayMerchantDetail.GetName()) // "apple_pay_merchant_detail"
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `domains` | `[]any` | Yes | The list of domains registered with ApplePay |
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

#### `Load(reqmatch, ctrl map[string]any) (any, error)`

Load a single entity matching the given criteria. Returns the entity, whose record `Data()` reads; `err` is non-nil on failure.

```go
result, err := client.ApplePayMerchantDetail(nil).Load(map[string]any{"account_id": 1}, nil)
if err != nil {
    panic(err)
}
fmt.Println(result.(sdk.Entity).Data())
```

#### `Create(reqdata, ctrl map[string]any) (any, error)`

Create a new entity with the given data. Returns the created entity; `err` is non-nil on failure.

```go
result, err := client.ApplePayMerchantDetail(nil).Create(map[string]any{
    "account_id": 1,
    "domains": []any{},
}, nil)
if err != nil {
    panic(err)
}
fmt.Println(result.(sdk.Entity).Data())
```

### Common Methods

#### `Data(args ...any) any`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `Match(args ...any) any`

Get or set the entity match criteria. Works the same as `Data()`.

#### `Make() Entity`

Create a new `ApplePayMerchantDetailEntity` instance with the same client and
options.

#### `Stream(action string, args map[string]any, callopts map[string]any) <-chan StreamItem`

Run an operation through the pipeline and send its result items on the
returned channel, which closes when the stream ends. A `StreamItem` holds
one item in `Item`, or in `Err` the error that ended the stream: the
error the operation itself would return, sent as the last value. Under
`throw: false` in `callopts["ctrl"]`, no error is sent.

#### `GetName() string`

Return the entity name.


---

## ApplePaySessionEntity

```go
applePaySession := client.ApplePaySession(nil)
fmt.Println(applePaySession.GetName()) // "apple_pay_session"
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `displayName` | `string` | No | The name that will be printed on the button |
| `display_name` | `string` | No | The name to be displayed on the payment sheet |
| `domainName` | `string` | No | The domain that requested the payment session |
| `epochTimestamp` | `int` | No | The timestamp for when the session was requested |
| `expiresAt` | `int` | No | When the session expires |
| `merchantIdentifier` | `string` | No | The Base64 representation of the merhchant identifier |
| `merchantSessionIdentifier` | `string` | No | The identifier for the current session |
| `nonce` | `int` | No | A unique nonce |
| `operationalAnalyticsIdentifier` | `string` | No | Identifier for Apple Analytics |
| `referrer` | `string` | Yes | The domain that the button will be loaded on |
| `retries` | `int` | No | The number of retries |
| `signature` | `string` | No | The signature returned by Apple |

### Operations

#### `Create(reqdata, ctrl map[string]any) (any, error)`

Create a new entity with the given data. Returns the created entity; `err` is non-nil on failure.

```go
result, err := client.ApplePaySession(nil).Create(map[string]any{
    "account_id": 1,
    "referrer": "example_referrer",
}, nil)
if err != nil {
    panic(err)
}
fmt.Println(result.(sdk.Entity).Data())
```

### Common Methods

#### `Data(args ...any) any`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `Match(args ...any) any`

Get or set the entity match criteria. Works the same as `Data()`.

#### `Make() Entity`

Create a new `ApplePaySessionEntity` instance with the same client and
options.

#### `Stream(action string, args map[string]any, callopts map[string]any) <-chan StreamItem`

Run an operation through the pipeline and send its result items on the
returned channel, which closes when the stream ends. A `StreamItem` holds
one item in `Item`, or in `Err` the error that ended the stream: the
error the operation itself would return, sent as the last value. Under
`throw: false` in `callopts["ctrl"]`, no error is sent.

#### `GetName() string`

Return the entity name.


---

## DynamicDescriptorEntity

```go
dynamicDescriptor := client.DynamicDescriptor(nil)
fmt.Println(dynamicDescriptor.GetName()) // "dynamic_descriptor"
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

#### `List(reqmatch, ctrl map[string]any) (any, error)`

List entities matching the given criteria. Returns a `[]any` of entities, one per record; `err` is non-nil on failure.

```go
results, err := client.DynamicDescriptor(nil).List(map[string]any{"account_id": "example"}, nil)
if err != nil {
    panic(err)
}
for _, item := range results.([]any) {
    fmt.Println(item.(sdk.Entity).Data())
}
```

#### `Load(reqmatch, ctrl map[string]any) (any, error)`

Load a single entity matching the given criteria. Returns the entity, whose record `Data()` reads; `err` is non-nil on failure.

```go
result, err := client.DynamicDescriptor(nil).Load(map[string]any{"id": "dynamic_descriptor_id", "account_id": "account_id"}, nil)
if err != nil {
    panic(err)
}
fmt.Println(result.(sdk.Entity).Data())
```

#### `Create(reqdata, ctrl map[string]any) (any, error)`

Create a new entity with the given data. Returns the created entity; `err` is non-nil on failure.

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
fmt.Println(result.(sdk.Entity).Data())
```

#### `Update(reqdata, ctrl map[string]any) (any, error)`

Update an existing entity. The data must include the entity `id`. Returns the updated entity; `err` is non-nil on failure.

```go
result, err := client.DynamicDescriptor(nil).Update(map[string]any{
    "id": "dynamic_descriptor_id",
    "account_id": "account_id",
    // Fields to update
}, nil)
if err != nil {
    panic(err)
}
fmt.Println(result.(sdk.Entity).Data())
```

#### `Remove(reqmatch, ctrl map[string]any) (any, error)`

Remove the entity matching the given criteria. Returns the entity, marked as deleted; `err` is non-nil on failure.

```go
result, err := client.DynamicDescriptor(nil).Remove(map[string]any{"id": "dynamic_descriptor_id", "account_id": "account_id"}, nil)
if err != nil {
    panic(err)
}
fmt.Println(result.(sdk.Entity).Data())
```

### Common Methods

#### `Data(args ...any) any`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `Match(args ...any) any`

Get or set the entity match criteria. Works the same as `Data()`.

#### `Make() Entity`

Create a new `DynamicDescriptorEntity` instance with the same client and
options.

#### `Stream(action string, args map[string]any, callopts map[string]any) <-chan StreamItem`

Run an operation through the pipeline and send its result items on the
returned channel, which closes when the stream ends. A `StreamItem` holds
one item in `Item`, or in `Err` the error that ended the stream: the
error the operation itself would return, sent as the last value. Under
`throw: false` in `callopts["ctrl"]`, no error is sent.

#### `GetName() string`

Return the entity name.


---

## IframeEntity

```go
iframe := client.Iframe(nil)
fmt.Println(iframe.GetName()) // "iframe"
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `achSettings` | `map[string]any` | No |  |
| `allowedParentDomains` | `[]any` | Yes | Only load the iframe if the parent page's domain matches one of the values. |
| `allowedPaymentMethods` | `[]any` | Yes |  |
| `cardSettings` | `map[string]any` | No |  |
| `clickToPaySettings` | `map[string]any` | No | Settings for Click to Pay |
| `currency` | `string` | No |  |
| `id` | `string` | No |  |
| `label` | `string` | Yes | A word or short phrase that describes the iframe instance. |
| `language` | `string` | No | The language to render the payment form in |
| `timeout` | `float64` | No | timeout in seconds |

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

#### `List(reqmatch, ctrl map[string]any) (any, error)`

List entities matching the given criteria. Returns a `[]any` of entities, one per record; `err` is non-nil on failure.

```go
results, err := client.Iframe(nil).List(map[string]any{"account_id": "example"}, nil)
if err != nil {
    panic(err)
}
for _, item := range results.([]any) {
    fmt.Println(item.(sdk.Entity).Data())
}
```

#### `Load(reqmatch, ctrl map[string]any) (any, error)`

Load a single entity matching the given criteria. Returns the entity, whose record `Data()` reads; `err` is non-nil on failure.

```go
result, err := client.Iframe(nil).Load(map[string]any{"account_id": "account_id", "iframe_id": "iframe_id"}, nil)
if err != nil {
    panic(err)
}
fmt.Println(result.(sdk.Entity).Data())
```

#### `Create(reqdata, ctrl map[string]any) (any, error)`

Create a new entity with the given data. Returns the created entity; `err` is non-nil on failure.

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
fmt.Println(result.(sdk.Entity).Data())
```

#### `Update(reqdata, ctrl map[string]any) (any, error)`

Update an existing entity. Returns the updated entity; `err` is non-nil on failure.

```go
result, err := client.Iframe(nil).Update(map[string]any{
    "account_id": "account_id",
    "iframe_id": "iframe_id",
    // Fields to update
}, nil)
if err != nil {
    panic(err)
}
fmt.Println(result.(sdk.Entity).Data())
```

#### `Remove(reqmatch, ctrl map[string]any) (any, error)`

Remove the entity matching the given criteria. Returns the entity, marked as deleted; `err` is non-nil on failure.

```go
result, err := client.Iframe(nil).Remove(map[string]any{"account_id": "account_id", "iframe_id": "iframe_id"}, nil)
if err != nil {
    panic(err)
}
fmt.Println(result.(sdk.Entity).Data())
```

### Common Methods

#### `Data(args ...any) any`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `Match(args ...any) any`

Get or set the entity match criteria. Works the same as `Data()`.

#### `Make() Entity`

Create a new `IframeEntity` instance with the same client and
options.

#### `Stream(action string, args map[string]any, callopts map[string]any) <-chan StreamItem`

Run an operation through the pipeline and send its result items on the
returned channel, which closes when the stream ends. A `StreamItem` holds
one item in `Item`, or in `Err` the error that ended the stream: the
error the operation itself would return, sent as the last value. Under
`throw: false` in `callopts["ctrl"]`, no error is sent.

#### `GetName() string`

Return the entity name.


---

## IframeInstanceEntity

```go
iframeInstance := client.IframeInstance(nil)
fmt.Println(iframeInstance.GetName()) // "iframe_instance"
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `amount` | `string` | No | The amount that the payment iFrame is for |
| `currency` | `string` | No |  |
| `customer` | `map[string]any` | No |  |
| `id` | `string` | No |  |
| `initializeTransaction` | `bool` | No | Make a tranaction init in the background |
| `label` | `string` | Yes | A word or short phrase that describes the iframe instance. |
| `language` | `string` | No |  |
| `reference` | `string` | No | Merchant reference. |
| `timeout` | `float64` | No | timeout in seconds |
| `tokens` | `[]any` | No |  |

### Operations

#### `Load(reqmatch, ctrl map[string]any) (any, error)`

Load a single entity matching the given criteria. Returns the entity, whose record `Data()` reads; `err` is non-nil on failure.

```go
result, err := client.IframeInstance(nil).Load(map[string]any{"id": "iframe_instance_id", "account_id": "account_id", "payment_iframe_id": "payment_iframe_id"}, nil)
if err != nil {
    panic(err)
}
fmt.Println(result.(sdk.Entity).Data())
```

#### `Create(reqdata, ctrl map[string]any) (any, error)`

Create a new entity with the given data. Returns the created entity; `err` is non-nil on failure.

```go
result, err := client.IframeInstance(nil).Create(map[string]any{
    "account_id": "example_account_id",
    "payment_iframe_id": "example_payment_iframe_id",
    "label": "example_label",
}, nil)
if err != nil {
    panic(err)
}
fmt.Println(result.(sdk.Entity).Data())
```

### Common Methods

#### `Data(args ...any) any`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `Match(args ...any) any`

Get or set the entity match criteria. Works the same as `Data()`.

#### `Make() Entity`

Create a new `IframeInstanceEntity` instance with the same client and
options.

#### `Stream(action string, args map[string]any, callopts map[string]any) <-chan StreamItem`

Run an operation through the pipeline and send its result items on the
returned channel, which closes when the stream ends. A `StreamItem` holds
one item in `Item`, or in `Err` the error that ended the stream: the
error the operation itself would return, sent as the last value. Under
`throw: false` in `callopts["ctrl"]`, no error is sent.

#### `GetName() string`

Return the entity name.


---

## N3DEntity

```go
n3D := client.N3D(nil)
fmt.Println(n3D.GetName()) // "n3_d"
```

### Common Methods

#### `Data(args ...any) any`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `Match(args ...any) any`

Get or set the entity match criteria. Works the same as `Data()`.

#### `Make() Entity`

Create a new `N3DEntity` instance with the same client and
options.

#### `Stream(action string, args map[string]any, callopts map[string]any) <-chan StreamItem`

Run an operation through the pipeline and send its result items on the
returned channel, which closes when the stream ends. A `StreamItem` holds
one item in `Item`, or in `Err` the error that ended the stream: the
error the operation itself would return, sent as the last value. Under
`throw: false` in `callopts["ctrl"]`, no error is sent.

#### `GetName() string`

Return the entity name.


---

## RecordEntity

```go
record := client.Record(nil)
fmt.Println(record.GetName()) // "record"
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `string` | No |  |

### Operations

#### `Remove(reqmatch, ctrl map[string]any) (any, error)`

Remove the entity matching the given criteria. Returns the entity, marked as deleted; `err` is non-nil on failure.

```go
result, err := client.Record(nil).Remove(map[string]any{"id": "record_id", "account_id": "account_id", "subscription_id": "subscription_id"}, nil)
if err != nil {
    panic(err)
}
fmt.Println(result.(sdk.Entity).Data())
```

### Common Methods

#### `Data(args ...any) any`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `Match(args ...any) any`

Get or set the entity match criteria. Works the same as `Data()`.

#### `Make() Entity`

Create a new `RecordEntity` instance with the same client and
options.

#### `Stream(action string, args map[string]any, callopts map[string]any) <-chan StreamItem`

Run an operation through the pipeline and send its result items on the
returned channel, which closes when the stream ends. A `StreamItem` holds
one item in `Item`, or in `Err` the error that ended the stream: the
error the operation itself would return, sent as the last value. Under
`throw: false` in `callopts["ctrl"]`, no error is sent.

#### `GetName() string`

Return the entity name.


---

## SubscriptionEntity

```go
subscription := client.Subscription(nil)
fmt.Println(subscription.GetName()) // "subscription"
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `createdAt` | `string` | No | When this schedule was created |
| `enabled` | `bool` | No | Whether this schedule is enabled or not |
| `id` | `string` | No | The ID of the schedule |
| `periodDate` | `string` | No | The date that should be used to calculate when a schedule should run |
| `periodId` | `string` | No | How often a specified action should happen. |
| `records` | `[]any` | No |  |
| `responseFormat` | `string` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `string` | No | The ShieldConex template reference |
| `updatedAt` | `string` | No | When this record was last updated |

### Operations

#### `Load(reqmatch, ctrl map[string]any) (any, error)`

Load a single entity matching the given criteria. Returns the entity, whose record `Data()` reads; `err` is non-nil on failure.

```go
result, err := client.Subscription(nil).Load(map[string]any{"id": "subscription_id", "account_id": "account_id"}, nil)
if err != nil {
    panic(err)
}
fmt.Println(result.(sdk.Entity).Data())
```

#### `Update(reqdata, ctrl map[string]any) (any, error)`

Update an existing entity. The data must include the entity `id`. Returns the updated entity; `err` is non-nil on failure.

```go
result, err := client.Subscription(nil).Update(map[string]any{
    "id": "subscription_id",
    "account_id": "account_id",
    // Fields to update
}, nil)
if err != nil {
    panic(err)
}
fmt.Println(result.(sdk.Entity).Data())
```

#### `Remove(reqmatch, ctrl map[string]any) (any, error)`

Remove the entity matching the given criteria. Returns the entity, marked as deleted; `err` is non-nil on failure.

```go
result, err := client.Subscription(nil).Remove(map[string]any{"id": "subscription_id", "account_id": "account_id"}, nil)
if err != nil {
    panic(err)
}
fmt.Println(result.(sdk.Entity).Data())
```

### Common Methods

#### `Data(args ...any) any`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `Match(args ...any) any`

Get or set the entity match criteria. Works the same as `Data()`.

#### `Make() Entity`

Create a new `SubscriptionEntity` instance with the same client and
options.

#### `Stream(action string, args map[string]any, callopts map[string]any) <-chan StreamItem`

Run an operation through the pipeline and send its result items on the
returned channel, which closes when the stream ends. A `StreamItem` holds
one item in `Item`, or in `Err` the error that ended the stream: the
error the operation itself would return, sent as the last value. Under
`throw: false` in `callopts["ctrl"]`, no error is sent.

#### `GetName() string`

Return the entity name.


---

## ThreeDSecureBrowserAuthenticateEntity

```go
threeDSecureBrowserAuthenticate := client.ThreeDSecureBrowserAuthenticate(nil)
fmt.Println(threeDSecureBrowserAuthenticate.GetName()) // "three_d_secure_browser_authenticate"
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `browser` | `map[string]any` | No |  |
| `card` | `map[string]any` | No |  |
| `challenge` | `map[string]any` | No |  |
| `customer` | `any` | No |  |
| `purchase` | `map[string]any` | No |  |
| `serverTransactionID` | `string` | No | server transaction id |
| `shipping` | `map[string]any` | No |  |
| `status` | `string` | No | 3DS Internal status |
| `threeDSecureChallengeIndicator` | `string` | No |  |
| `threeDSecureId` | `string` | No | 3DSecure transaction id |
| `trace` | `map[string]any` | No |  |

### Operations

#### `Create(reqdata, ctrl map[string]any) (any, error)`

Create a new entity with the given data. Returns the created entity; `err` is non-nil on failure.

```go
result, err := client.ThreeDSecureBrowserAuthenticate(nil).Create(map[string]any{
    "account_id": "example_account_id",
    "resource_id": "example_resource_id",
}, nil)
if err != nil {
    panic(err)
}
fmt.Println(result.(sdk.Entity).Data())
```

### Common Methods

#### `Data(args ...any) any`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `Match(args ...any) any`

Get or set the entity match criteria. Works the same as `Data()`.

#### `Make() Entity`

Create a new `ThreeDSecureBrowserAuthenticateEntity` instance with the same client and
options.

#### `Stream(action string, args map[string]any, callopts map[string]any) <-chan StreamItem`

Run an operation through the pipeline and send its result items on the
returned channel, which closes when the stream ends. A `StreamItem` holds
one item in `Item`, or in `Err` the error that ended the stream: the
error the operation itself would return, sent as the last value. Under
`throw: false` in `callopts["ctrl"]`, no error is sent.

#### `GetName() string`

Return the entity name.


---

## ThreeDSecureBrowserInitEntity

```go
threeDSecureBrowserInit := client.ThreeDSecureBrowserInit(nil)
fmt.Println(threeDSecureBrowserInit.GetName()) // "three_d_secure_browser_init"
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

#### `Create(reqdata, ctrl map[string]any) (any, error)`

Create a new entity with the given data. Returns the created entity; `err` is non-nil on failure.

```go
result, err := client.ThreeDSecureBrowserInit(nil).Create(map[string]any{
    "account_id": "example_account_id",
    "expiry": "example_expiry",
    "pan": "example_pan",
}, nil)
if err != nil {
    panic(err)
}
fmt.Println(result.(sdk.Entity).Data())
```

### Common Methods

#### `Data(args ...any) any`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `Match(args ...any) any`

Get or set the entity match criteria. Works the same as `Data()`.

#### `Make() Entity`

Create a new `ThreeDSecureBrowserInitEntity` instance with the same client and
options.

#### `Stream(action string, args map[string]any, callopts map[string]any) <-chan StreamItem`

Run an operation through the pipeline and send its result items on the
returned channel, which closes when the stream ends. A `StreamItem` holds
one item in `Item`, or in `Err` the error that ended the stream: the
error the operation itself would return, sent as the last value. Under
`throw: false` in `callopts["ctrl"]`, no error is sent.

#### `GetName() string`

Return the entity name.


---

## TransactionDetailEntity

```go
transactionDetail := client.TransactionDetail(nil)
fmt.Println(transactionDetail.GetName()) // "transaction_detail"
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `amounts` | `map[string]any` | No |  |
| `auth` | `map[string]any` | No |  |
| `card` | `map[string]any` | No | Details about the card used for the transaction |
| `customer` | `map[string]any` | No |  |
| `description` | `string` | No |  |
| `id` | `string` | No | Transaction id. |
| `items` | `[]any` | No |  |
| `level2` | `map[string]any` | No |  |
| `level3` | `map[string]any` | No |  |
| `overrides` | `map[string]any` | No |  |
| `shippingAddress` | `map[string]any` | No |  |
| `status` | `string` | Yes | The status of the transaction \| Status \| Description \| \| ------------- \| --------------------------------------------- \| \| `APPROVED` \| The transaction was approved \| \| `DECLINED` \| The transaction was declined \| \| `FAILED` \| ??? |
| `timestamp` | `string` | No |  |
| `trace` | `map[string]any` | No |  |

### Operations

#### `Load(reqmatch, ctrl map[string]any) (any, error)`

Load a single entity matching the given criteria. Returns the entity, whose record `Data()` reads; `err` is non-nil on failure.

```go
result, err := client.TransactionDetail(nil).Load(map[string]any{"account_id": "account_id", "transaction_id": "transaction_id"}, nil)
if err != nil {
    panic(err)
}
fmt.Println(result.(sdk.Entity).Data())
```

#### `Update(reqdata, ctrl map[string]any) (any, error)`

Update an existing entity. Returns the updated entity; `err` is non-nil on failure.

```go
result, err := client.TransactionDetail(nil).Update(map[string]any{
    "account_id": "account_id",
    "transaction_id": "transaction_id",
    // Fields to update
}, nil)
if err != nil {
    panic(err)
}
fmt.Println(result.(sdk.Entity).Data())
```

### Common Methods

#### `Data(args ...any) any`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `Match(args ...any) any`

Get or set the entity match criteria. Works the same as `Data()`.

#### `Make() Entity`

Create a new `TransactionDetailEntity` instance with the same client and
options.

#### `Stream(action string, args map[string]any, callopts map[string]any) <-chan StreamItem`

Run an operation through the pipeline and send its result items on the
returned channel, which closes when the stream ends. A `StreamItem` holds
one item in `Item`, or in `Err` the error that ended the stream: the
error the operation itself would return, sent as the last value. Under
`throw: false` in `callopts["ctrl"]`, no error is sent.

#### `GetName() string`

Return the entity name.


---

## TransactionMetaEntity

```go
transactionMeta := client.TransactionMeta(nil)
fmt.Println(transactionMeta.GetName()) // "transaction_meta"
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `customer` | `map[string]any` | No |  |
| `description` | `string` | No |  |
| `items` | `[]any` | No |  |
| `level2` | `map[string]any` | No |  |
| `level3` | `map[string]any` | No |  |
| `shippingAddress` | `map[string]any` | No |  |
| `trace` | `map[string]any` | No |  |

### Operations

#### `Create(reqdata, ctrl map[string]any) (any, error)`

Create a new entity with the given data. Returns the created entity; `err` is non-nil on failure.

```go
result, err := client.TransactionMeta(nil).Create(map[string]any{
    "account_id": "example_account_id",
}, nil)
if err != nil {
    panic(err)
}
fmt.Println(result.(sdk.Entity).Data())
```

### Common Methods

#### `Data(args ...any) any`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `Match(args ...any) any`

Get or set the entity match criteria. Works the same as `Data()`.

#### `Make() Entity`

Create a new `TransactionMetaEntity` instance with the same client and
options.

#### `Stream(action string, args map[string]any, callopts map[string]any) <-chan StreamItem`

Run an operation through the pipeline and send its result items on the
returned channel, which closes when the stream ends. A `StreamItem` holds
one item in `Item`, or in `Err` the error that ended the stream: the
error the operation itself would return, sent as the last value. Under
`throw: false` in `callopts["ctrl"]`, no error is sent.

#### `GetName() string`

Return the entity name.


---

## WebhookEntity

```go
webhook := client.Webhook(nil)
fmt.Println(webhook.GetName()) // "webhook"
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `event` | `string` | Yes |  |
| `id` | `string` | No |  |
| `url` | `string` | Yes | Where we should sent a notification about updates |

### Operations

#### `List(reqmatch, ctrl map[string]any) (any, error)`

List entities matching the given criteria. Returns a `[]any` of entities, one per record; `err` is non-nil on failure.

```go
results, err := client.Webhook(nil).List(map[string]any{"account_id": "example"}, nil)
if err != nil {
    panic(err)
}
for _, item := range results.([]any) {
    fmt.Println(item.(sdk.Entity).Data())
}
```

#### `Load(reqmatch, ctrl map[string]any) (any, error)`

Load a single entity matching the given criteria. Returns the entity, whose record `Data()` reads; `err` is non-nil on failure.

```go
result, err := client.Webhook(nil).Load(map[string]any{"id": "webhook_id", "account_id": "account_id"}, nil)
if err != nil {
    panic(err)
}
fmt.Println(result.(sdk.Entity).Data())
```

#### `Create(reqdata, ctrl map[string]any) (any, error)`

Create a new entity with the given data. Returns the created entity; `err` is non-nil on failure.

```go
result, err := client.Webhook(nil).Create(map[string]any{
    "account_id": "example_account_id",
    "event": "example_event",
    "url": "example_url",
}, nil)
if err != nil {
    panic(err)
}
fmt.Println(result.(sdk.Entity).Data())
```

#### `Update(reqdata, ctrl map[string]any) (any, error)`

Update an existing entity. The data must include the entity `id`. Returns the updated entity; `err` is non-nil on failure.

```go
result, err := client.Webhook(nil).Update(map[string]any{
    "id": "webhook_id",
    "account_id": "account_id",
    // Fields to update
}, nil)
if err != nil {
    panic(err)
}
fmt.Println(result.(sdk.Entity).Data())
```

#### `Remove(reqmatch, ctrl map[string]any) (any, error)`

Remove the entity matching the given criteria. Returns the entity, marked as deleted; `err` is non-nil on failure.

```go
result, err := client.Webhook(nil).Remove(map[string]any{"id": "webhook_id", "account_id": "account_id"}, nil)
if err != nil {
    panic(err)
}
fmt.Println(result.(sdk.Entity).Data())
```

### Common Methods

#### `Data(args ...any) any`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `Match(args ...any) any`

Get or set the entity match criteria. Works the same as `Data()`.

#### `Make() Entity`

Create a new `WebhookEntity` instance with the same client and
options.

#### `Stream(action string, args map[string]any, callopts map[string]any) <-chan StreamItem`

Run an operation through the pipeline and send its result items on the
returned channel, which closes when the stream ends. A `StreamItem` holds
one item in `Item`, or in `Err` the error that ended the stream: the
error the operation itself would return, sent as the last value. Under
`throw: false` in `callopts["ctrl"]`, no error is sent.

#### `GetName() string`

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

```go
client, err := sdk.NewBluefinPayconexSDK(map[string]any{
    "feature": map[string]any{
        "audit": map[string]any{"active": true},
        "clienttrack": map[string]any{"active": true},
        "debug": map[string]any{"active": true},
        "hmac": map[string]any{"active": true},
        "idempotency": map[string]any{"active": true},
        "log": map[string]any{"active": true},
        "metrics": map[string]any{"active": true},
        "paging": map[string]any{"active": true},
        "ratelimit": map[string]any{"active": true},
        "retry": map[string]any{"active": true},
        "telemetry": map[string]any{"active": true},
        "test": map[string]any{"active": true},
        "timeout": map[string]any{"active": true},
    },
})
if err != nil {
    panic(err)
}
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

