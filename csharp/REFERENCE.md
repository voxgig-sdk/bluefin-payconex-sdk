# BluefinPayconex C# SDK Reference

Complete API reference for the BluefinPayconex C# SDK.


## BluefinPayconexSDK

### Constructor

```csharp
using BluefinPayconexSdk;
using Voxgig.Struct;

var client = new BluefinPayconexSDK(options);
```

Create a new SDK client instance. `options` is a
`Dictionary<string, object?>`.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `options` | `Dictionary` | SDK configuration options. |
| `options["apikey"]` | `string` | API key for authentication. |
| `options["secret"]` | `string` | API secret for authentication. |
| `options["base"]` | `string` | Base URL of the API server. |
| `options["prefix"]` | `string` | URL path prefix prepended to all requests. |
| `options["suffix"]` | `string` | URL path suffix appended to all requests. |
| `options["headers"]` | `Dictionary` | Headers sent with every request. |
| `options["params"]` | `Dictionary` | Defaults for the path and query parameters an operation declares, keyed by the model's name or the API's: used where the call and the entity give none, and for the placeholders of a direct request's path. A parameter no operation declares is never sent. |
| `options["feature"]` | `Dictionary` | Feature activation flags. |
| `options["extend"]` | `List` | Additional feature instances to load. |
| `options["system"]` | `Dictionary` | System overrides, such as a custom fetch function. |
| `options["tls"]` | `Dictionary` | Trust for the transport's TLS: `fingerprint`, the server certificate's SHA-256, bare or colon-paired, or `ca`, a PEM trusted as the authority. Verification stays on. |


### Servers

The API declares these servers. Pass a name from the table as the `server`
option to send each request to that server's URL. A `base` option wins over
it, and with neither the client uses the first server.

| Name | URL |
| --- | --- |
| `prod` | `https://api.payconex.net/` |
| `cert` | `https://api-cert.payconex.net` |


### Static Methods

#### `BluefinPayconexSDK.TestSDK(testopts = null, sdkopts = null)`

Create a test client with mock features active. Both arguments may be `null`.

```csharp
var client = BluefinPayconexSDK.TestSDK(null, null);
```


### Instance Methods

#### `Account(entopts = null)`

Create a new `Account` entity instance (returns
`BluefinPayconexEntityBase`). Pass `null` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `AccountUpdaterScheduleWithResult(entopts = null)`

Create a new `AccountUpdaterScheduleWithResult` entity instance (returns
`BluefinPayconexEntityBase`). Pass `null` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `AccountUpdaterSubscriptionWithResult(entopts = null)`

Create a new `AccountUpdaterSubscriptionWithResult` entity instance (returns
`BluefinPayconexEntityBase`). Pass `null` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `AccountUpdaterUpdate(entopts = null)`

Create a new `AccountUpdaterUpdate` entity instance (returns
`BluefinPayconexEntityBase`). Pass `null` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `ApiKey(entopts = null)`

Create a new `ApiKey` entity instance (returns
`BluefinPayconexEntityBase`). Pass `null` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `ApiKeyScope(entopts = null)`

Create a new `ApiKeyScope` entity instance (returns
`BluefinPayconexEntityBase`). Pass `null` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `ApplePayMerchantDetail(entopts = null)`

Create a new `ApplePayMerchantDetail` entity instance (returns
`BluefinPayconexEntityBase`). Pass `null` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `ApplePaySession(entopts = null)`

Create a new `ApplePaySession` entity instance (returns
`BluefinPayconexEntityBase`). Pass `null` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `DynamicDescriptor(entopts = null)`

Create a new `DynamicDescriptor` entity instance (returns
`BluefinPayconexEntityBase`). Pass `null` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Iframe(entopts = null)`

Create a new `Iframe` entity instance (returns
`BluefinPayconexEntityBase`). Pass `null` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `IframeInstance(entopts = null)`

Create a new `IframeInstance` entity instance (returns
`BluefinPayconexEntityBase`). Pass `null` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `N3D(entopts = null)`

Create a new `N3D` entity instance (returns
`BluefinPayconexEntityBase`). Pass `null` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Record(entopts = null)`

Create a new `Record` entity instance (returns
`BluefinPayconexEntityBase`). Pass `null` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Subscription(entopts = null)`

Create a new `Subscription` entity instance (returns
`BluefinPayconexEntityBase`). Pass `null` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `ThreeDSecureBrowserAuthenticate(entopts = null)`

Create a new `ThreeDSecureBrowserAuthenticate` entity instance (returns
`BluefinPayconexEntityBase`). Pass `null` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `ThreeDSecureBrowserInit(entopts = null)`

Create a new `ThreeDSecureBrowserInit` entity instance (returns
`BluefinPayconexEntityBase`). Pass `null` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `TransactionDetail(entopts = null)`

Create a new `TransactionDetail` entity instance (returns
`BluefinPayconexEntityBase`). Pass `null` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `TransactionMeta(entopts = null)`

Create a new `TransactionMeta` entity instance (returns
`BluefinPayconexEntityBase`). Pass `null` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Webhook(entopts = null)`

Create a new `Webhook` entity instance (returns
`BluefinPayconexEntityBase`). Pass `null` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `OptionsMap() -> Dictionary`

Return a deep copy of the current SDK options.

#### `GetUtility() -> Utility`

Return a copy of the SDK utility object.

#### `Direct(fetchargs = null) -> Dictionary`

Make a direct HTTP request to any API endpoint. Returns a result
`Dictionary<string, object?>` with `ok`, `status`, `headers`, `data`, and `text`
(or `err` on failure). This escape hatch never raises — branch on
`result["ok"]`.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `fetchargs["path"]` | `string` | URL path with optional `{param}` placeholders. |
| `fetchargs["method"]` | `string` | HTTP method (default: `"GET"`). |
| `fetchargs["params"]` | `Dictionary` | Path parameter values. |
| `fetchargs["query"]` | `Dictionary` | Query string parameters. |
| `fetchargs["headers"]` | `Dictionary` | Request headers (merged with defaults). |
| `fetchargs["body"]` | `object?` | Request body (dictionaries are JSON-serialized). |

**Returns:** `Dictionary<string, object?>`

#### `Prepare(fetchargs = null) -> Dictionary`

Prepare a fetch definition without sending. Returns the `fetchdef` and raises on error.


---

## Account

```csharp
var account = client.Account();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `string` | No |  |

### Common Methods

#### `Data(newdata = null) -> object?`

Get or set the entity data.

#### `Match(newmatch = null) -> object?`

Get or set the entity match criteria.

#### `Make() -> IEntity`

Create a new `Account` entity instance with the same options.

#### `GetName() -> string`

Return the entity name.


---

## AccountUpdaterScheduleWithResult

```csharp
var accountUpdaterScheduleWithResult = client.AccountUpdaterScheduleWithResult();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `createdAt` | `string` | Yes | When this record was created |
| `enabled` | `bool` | Yes | Whether this record is enabled or not |
| `expiry` | `string` | No | The card expiration of the record |
| `id` | `string` | Yes | The ID of this record |
| `mostRecentUpdate` | `Dictionary<string, object?>` | No |  |
| `token` | `string` | Yes | The token that can be used to fetch the real PAN to be updated |
| `type` | `string` | Yes | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `updatedAt` | `string` | Yes | When this record was updated |

### Operations

#### `List(reqmatch, ctrl = null) -> object?`

List entities matching the given criteria. The match must include `account_id`, `schedule_id`. Returns a list of entities, one per record, and raises on error.

```csharp
var results = (List<object?>)client.AccountUpdaterScheduleWithResult().List(new Dictionary<string, object?> { ["account_id"] = "example", ["schedule_id"] = "example" })!;
foreach (var item in results)
{
    Console.WriteLine(StructUtils.Jsonify(((IEntity)item!).Data()));
}
```

### Common Methods

#### `Data(newdata = null) -> object?`

Get or set the entity data.

#### `Match(newmatch = null) -> object?`

Get or set the entity match criteria.

#### `Make() -> IEntity`

Create a new `AccountUpdaterScheduleWithResult` entity instance with the same options.

#### `GetName() -> string`

Return the entity name.


---

## AccountUpdaterSubscriptionWithResult

```csharp
var accountUpdaterSubscriptionWithResult = client.AccountUpdaterSubscriptionWithResult();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `account_updater_pan_updates` | `List<object?>` | No | Details about the subscription to create |
| `createdAt` | `string` | No | When this schedule was created |
| `enabled` | `bool` | No | Whether this schedule is enabled or not |
| `id` | `string` | No | The ID of the schedule |
| `periodDate` | `string` | No | The date that should be used to calculate when a schedule should run |
| `periodId` | `string` | No | How often a specified action should happen. |
| `records` | `List<object?>` | No |  |
| `responseFormat` | `string` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `string` | No | The ShieldConex template reference |
| `updatedAt` | `string` | No | When this record was last updated |

### Operations

#### `Create(reqdata, ctrl = null) -> object?`

Create a new entity with the given data. Returns the created entity and raises on error.

```csharp
var result = client.AccountUpdaterSubscriptionWithResult().Create(new Dictionary<string, object?>
{
    ["account_id"] = "example_account_id",  // string
    ["subscription_id"] = "example_subscription_id",  // string
});
```

### Common Methods

#### `Data(newdata = null) -> object?`

Get or set the entity data.

#### `Match(newmatch = null) -> object?`

Get or set the entity match criteria.

#### `Make() -> IEntity`

Create a new `AccountUpdaterSubscriptionWithResult` entity instance with the same options.

#### `GetName() -> string`

Return the entity name.


---

## AccountUpdaterUpdate

```csharp
var accountUpdaterUpdate = client.AccountUpdaterUpdate();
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
| `recurringSchedules` | `List<object?>` | No | The list of PayConex recurring schedules associated with this update |
| `status` | `string` | No | The status that was returned for a specific update request from the AccountUpdater Service. |
| `updateId` | `string` | No | The ID linking updates together |
| `updatedAt` | `string` | No | The time that the record was updated at |

### Operations

#### `List(reqmatch, ctrl = null) -> object?`

List entities matching the given criteria. The match must include `account_id`, `update_id`. Returns a list of entities, one per record, and raises on error.

```csharp
var results = (List<object?>)client.AccountUpdaterUpdate().List(new Dictionary<string, object?> { ["account_id"] = "example", ["update_id"] = "example" })!;
foreach (var item in results)
{
    Console.WriteLine(StructUtils.Jsonify(((IEntity)item!).Data()));
}
```

### Common Methods

#### `Data(newdata = null) -> object?`

Get or set the entity data.

#### `Match(newmatch = null) -> object?`

Get or set the entity match criteria.

#### `Make() -> IEntity`

Create a new `AccountUpdaterUpdate` entity instance with the same options.

#### `GetName() -> string`

Return the entity name.


---

## ApiKey

```csharp
var apiKey = client.ApiKey();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `accounts` | `List<object?>` | No |  |
| `enabled` | `bool` | No | Indicates if the key is enabled. |
| `expiresAt` | `string` | No | Timestamp at which point this API Key will expire. |
| `expiresIn` | `string` | No | How long this key should live for. |
| `id` | `string` | No | The ID of this APIKey |
| `label` | `string` | No | A word or short phrase that describes an API Key. |
| `methods` | `List<object?>` | No |  |
| `scopes` | `List<object?>` | No |  |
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

#### `List(reqmatch, ctrl = null) -> object?`

List entities matching the given criteria. The match must include `account_id`. Returns a list of entities, one per record, and raises on error.

```csharp
var results = (List<object?>)client.ApiKey().List(new Dictionary<string, object?> { ["account_id"] = "example" })!;
foreach (var item in results)
{
    Console.WriteLine(StructUtils.Jsonify(((IEntity)item!).Data()));
}
```

#### `Load(reqmatch, ctrl = null) -> object?`

Load a single entity matching the given criteria. Returns the entity, whose record `Data()` reads, and raises on error.

```csharp
var result = client.ApiKey().Load(new Dictionary<string, object?> { ["id"] = "api_key_id", ["account_id"] = "account_id" });
```

#### `Create(reqdata, ctrl = null) -> object?`

Create a new entity with the given data. Returns the created entity and raises on error.

```csharp
var result = client.ApiKey().Create(new Dictionary<string, object?>
{
    ["account_id"] = "example_account_id",  // string
    ["label"] = "example_label",  // string
    ["scopes"] = new List<object?>(),  // List<object?>
});
```

#### `Update(reqdata, ctrl = null) -> object?`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and raises on error.

```csharp
var result = client.ApiKey().Update(new Dictionary<string, object?>
{
    ["id"] = "api_key_id",
    ["account_id"] = "account_id",
    // Fields to update
});
```

#### `Remove(reqmatch, ctrl = null) -> object?`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```csharp
var result = client.ApiKey().Remove(new Dictionary<string, object?> { ["id"] = "api_key_id", ["account_id"] = "account_id" });
```

### Common Methods

#### `Data(newdata = null) -> object?`

Get or set the entity data.

#### `Match(newmatch = null) -> object?`

Get or set the entity match criteria.

#### `Make() -> IEntity`

Create a new `ApiKey` entity instance with the same options.

#### `GetName() -> string`

Return the entity name.


---

## ApiKeyScope

```csharp
var apiKeyScope = client.ApiKeyScope();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `category` | `string` | No | Scoped category |
| `description` | `string` | No | A short description for the scope |
| `enabled` | `bool` | No | Indicates if the scope is enabled. |
| `level` | `long` | No | The scopes level. |
| `scope` | `string` | No | \| **Scope** \| **Description** \| \|---------------------------------------\|------------------------------------\| \| `pcx:account_updater:results:read` \|View Account Updater results \| \| `pcx:account_updater:schedules:create` \|Create an… |

### Operations

#### `List(reqmatch, ctrl = null) -> object?`

List entities matching the given criteria. The match is optional — call `List(null)` to list all records. Returns a list of entities, one per record, and raises on error.

```csharp
var results = (List<object?>)client.ApiKeyScope().List(null)!;
foreach (var item in results)
{
    Console.WriteLine(StructUtils.Jsonify(((IEntity)item!).Data()));
}
```

### Common Methods

#### `Data(newdata = null) -> object?`

Get or set the entity data.

#### `Match(newmatch = null) -> object?`

Get or set the entity match criteria.

#### `Make() -> IEntity`

Create a new `ApiKeyScope` entity instance with the same options.

#### `GetName() -> string`

Return the entity name.


---

## ApplePayMerchantDetail

```csharp
var applePayMerchantDetail = client.ApplePayMerchantDetail();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `domains` | `List<object?>` | Yes | The list of domains registered with ApplePay |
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

#### `Load(reqmatch, ctrl = null) -> object?`

Load a single entity matching the given criteria. Returns the entity, whose record `Data()` reads, and raises on error.

```csharp
var result = client.ApplePayMerchantDetail().Load(new Dictionary<string, object?> { ["account_id"] = 1L });
```

#### `Create(reqdata, ctrl = null) -> object?`

Create a new entity with the given data. Returns the created entity and raises on error.

```csharp
var result = client.ApplePayMerchantDetail().Create(new Dictionary<string, object?>
{
    ["account_id"] = 1L,  // long
    ["domains"] = new List<object?>(),  // List<object?>
});
```

### Common Methods

#### `Data(newdata = null) -> object?`

Get or set the entity data.

#### `Match(newmatch = null) -> object?`

Get or set the entity match criteria.

#### `Make() -> IEntity`

Create a new `ApplePayMerchantDetail` entity instance with the same options.

#### `GetName() -> string`

Return the entity name.


---

## ApplePaySession

```csharp
var applePaySession = client.ApplePaySession();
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

#### `Create(reqdata, ctrl = null) -> object?`

Create a new entity with the given data. Returns the created entity and raises on error.

```csharp
var result = client.ApplePaySession().Create(new Dictionary<string, object?>
{
    ["account_id"] = 1L,  // long
    ["referrer"] = "example_referrer",  // string
});
```

### Common Methods

#### `Data(newdata = null) -> object?`

Get or set the entity data.

#### `Match(newmatch = null) -> object?`

Get or set the entity match criteria.

#### `Make() -> IEntity`

Create a new `ApplePaySession` entity instance with the same options.

#### `GetName() -> string`

Return the entity name.


---

## DynamicDescriptor

```csharp
var dynamicDescriptor = client.DynamicDescriptor();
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

#### `List(reqmatch, ctrl = null) -> object?`

List entities matching the given criteria. The match must include `account_id`. Returns a list of entities, one per record, and raises on error.

```csharp
var results = (List<object?>)client.DynamicDescriptor().List(new Dictionary<string, object?> { ["account_id"] = "example" })!;
foreach (var item in results)
{
    Console.WriteLine(StructUtils.Jsonify(((IEntity)item!).Data()));
}
```

#### `Load(reqmatch, ctrl = null) -> object?`

Load a single entity matching the given criteria. Returns the entity, whose record `Data()` reads, and raises on error.

```csharp
var result = client.DynamicDescriptor().Load(new Dictionary<string, object?> { ["id"] = "dynamic_descriptor_id", ["account_id"] = "account_id" });
```

#### `Create(reqdata, ctrl = null) -> object?`

Create a new entity with the given data. Returns the created entity and raises on error.

```csharp
var result = client.DynamicDescriptor().Create(new Dictionary<string, object?>
{
    ["account_id"] = "example_account_id",  // string
    ["city"] = "example_city",  // string
    ["descriptor"] = "example_descriptor",  // string
    ["name"] = "example_name",  // string
    ["state"] = "example_state",  // string
});
```

#### `Update(reqdata, ctrl = null) -> object?`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and raises on error.

```csharp
var result = client.DynamicDescriptor().Update(new Dictionary<string, object?>
{
    ["id"] = "dynamic_descriptor_id",
    ["account_id"] = "account_id",
    // Fields to update
});
```

#### `Remove(reqmatch, ctrl = null) -> object?`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```csharp
var result = client.DynamicDescriptor().Remove(new Dictionary<string, object?> { ["id"] = "dynamic_descriptor_id", ["account_id"] = "account_id" });
```

### Common Methods

#### `Data(newdata = null) -> object?`

Get or set the entity data.

#### `Match(newmatch = null) -> object?`

Get or set the entity match criteria.

#### `Make() -> IEntity`

Create a new `DynamicDescriptor` entity instance with the same options.

#### `GetName() -> string`

Return the entity name.


---

## Iframe

```csharp
var iframe = client.Iframe();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `achSettings` | `Dictionary<string, object?>` | No |  |
| `allowedParentDomains` | `List<object?>` | Yes | Only load the iframe if the parent page's domain matches one of the values. |
| `allowedPaymentMethods` | `List<object?>` | Yes |  |
| `cardSettings` | `Dictionary<string, object?>` | No |  |
| `clickToPaySettings` | `Dictionary<string, object?>` | No | Settings for Click to Pay |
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

#### `List(reqmatch, ctrl = null) -> object?`

List entities matching the given criteria. The match must include `account_id`. Returns a list of entities, one per record, and raises on error.

```csharp
var results = (List<object?>)client.Iframe().List(new Dictionary<string, object?> { ["account_id"] = "example" })!;
foreach (var item in results)
{
    Console.WriteLine(StructUtils.Jsonify(((IEntity)item!).Data()));
}
```

#### `Load(reqmatch, ctrl = null) -> object?`

Load a single entity matching the given criteria. Returns the entity, whose record `Data()` reads, and raises on error.

```csharp
var result = client.Iframe().Load(new Dictionary<string, object?> { ["account_id"] = "account_id", ["iframe_id"] = "iframe_id" });
```

#### `Create(reqdata, ctrl = null) -> object?`

Create a new entity with the given data. Returns the created entity and raises on error.

```csharp
var result = client.Iframe().Create(new Dictionary<string, object?>
{
    ["account_id"] = "example_account_id",  // string
    ["allowedParentDomains"] = new List<object?>(),  // List<object?>
    ["allowedPaymentMethods"] = new List<object?>(),  // List<object?>
    ["label"] = "example_label",  // string
});
```

#### `Update(reqdata, ctrl = null) -> object?`

Update an existing entity. Returns the updated entity and raises on error.

```csharp
var result = client.Iframe().Update(new Dictionary<string, object?>
{
    ["account_id"] = "account_id",
    ["iframe_id"] = "iframe_id",
    // Fields to update
});
```

#### `Remove(reqmatch, ctrl = null) -> object?`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```csharp
var result = client.Iframe().Remove(new Dictionary<string, object?> { ["account_id"] = "account_id", ["iframe_id"] = "iframe_id" });
```

### Common Methods

#### `Data(newdata = null) -> object?`

Get or set the entity data.

#### `Match(newmatch = null) -> object?`

Get or set the entity match criteria.

#### `Make() -> IEntity`

Create a new `Iframe` entity instance with the same options.

#### `GetName() -> string`

Return the entity name.


---

## IframeInstance

```csharp
var iframeInstance = client.IframeInstance();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `amount` | `string` | No | The amount that the payment iFrame is for |
| `currency` | `string` | No |  |
| `customer` | `Dictionary<string, object?>` | No |  |
| `id` | `string` | No |  |
| `initializeTransaction` | `bool` | No | Make a tranaction init in the background |
| `label` | `string` | Yes | A word or short phrase that describes the iframe instance. |
| `language` | `string` | No |  |
| `reference` | `string` | No | Merchant reference. |
| `timeout` | `double` | No | timeout in seconds |
| `tokens` | `List<object?>` | No |  |

### Operations

#### `Load(reqmatch, ctrl = null) -> object?`

Load a single entity matching the given criteria. Returns the entity, whose record `Data()` reads, and raises on error.

```csharp
var result = client.IframeInstance().Load(new Dictionary<string, object?> { ["id"] = "iframe_instance_id", ["account_id"] = "account_id", ["payment_iframe_id"] = "payment_iframe_id" });
```

#### `Create(reqdata, ctrl = null) -> object?`

Create a new entity with the given data. Returns the created entity and raises on error.

```csharp
var result = client.IframeInstance().Create(new Dictionary<string, object?>
{
    ["account_id"] = "example_account_id",  // string
    ["payment_iframe_id"] = "example_payment_iframe_id",  // string
    ["label"] = "example_label",  // string
});
```

### Common Methods

#### `Data(newdata = null) -> object?`

Get or set the entity data.

#### `Match(newmatch = null) -> object?`

Get or set the entity match criteria.

#### `Make() -> IEntity`

Create a new `IframeInstance` entity instance with the same options.

#### `GetName() -> string`

Return the entity name.


---

## N3D

```csharp
var n3D = client.N3D();
```

### Common Methods

#### `Data(newdata = null) -> object?`

Get or set the entity data.

#### `Match(newmatch = null) -> object?`

Get or set the entity match criteria.

#### `Make() -> IEntity`

Create a new `N3D` entity instance with the same options.

#### `GetName() -> string`

Return the entity name.


---

## Record

```csharp
var record = client.Record();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `string` | No |  |

### Operations

#### `Remove(reqmatch, ctrl = null) -> object?`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```csharp
var result = client.Record().Remove(new Dictionary<string, object?> { ["id"] = "record_id", ["account_id"] = "account_id", ["subscription_id"] = "subscription_id" });
```

### Common Methods

#### `Data(newdata = null) -> object?`

Get or set the entity data.

#### `Match(newmatch = null) -> object?`

Get or set the entity match criteria.

#### `Make() -> IEntity`

Create a new `Record` entity instance with the same options.

#### `GetName() -> string`

Return the entity name.


---

## Subscription

```csharp
var subscription = client.Subscription();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `createdAt` | `string` | No | When this schedule was created |
| `enabled` | `bool` | No | Whether this schedule is enabled or not |
| `id` | `string` | No | The ID of the schedule |
| `periodDate` | `string` | No | The date that should be used to calculate when a schedule should run |
| `periodId` | `string` | No | How often a specified action should happen. |
| `records` | `List<object?>` | No |  |
| `responseFormat` | `string` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `string` | No | The ShieldConex template reference |
| `updatedAt` | `string` | No | When this record was last updated |

### Operations

#### `Load(reqmatch, ctrl = null) -> object?`

Load a single entity matching the given criteria. Returns the entity, whose record `Data()` reads, and raises on error.

```csharp
var result = client.Subscription().Load(new Dictionary<string, object?> { ["id"] = "subscription_id", ["account_id"] = "account_id" });
```

#### `Update(reqdata, ctrl = null) -> object?`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and raises on error.

```csharp
var result = client.Subscription().Update(new Dictionary<string, object?>
{
    ["id"] = "subscription_id",
    ["account_id"] = "account_id",
    // Fields to update
});
```

#### `Remove(reqmatch, ctrl = null) -> object?`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```csharp
var result = client.Subscription().Remove(new Dictionary<string, object?> { ["id"] = "subscription_id", ["account_id"] = "account_id" });
```

### Common Methods

#### `Data(newdata = null) -> object?`

Get or set the entity data.

#### `Match(newmatch = null) -> object?`

Get or set the entity match criteria.

#### `Make() -> IEntity`

Create a new `Subscription` entity instance with the same options.

#### `GetName() -> string`

Return the entity name.


---

## ThreeDSecureBrowserAuthenticate

```csharp
var threeDSecureBrowserAuthenticate = client.ThreeDSecureBrowserAuthenticate();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `browser` | `Dictionary<string, object?>` | No |  |
| `card` | `Dictionary<string, object?>` | No |  |
| `challenge` | `Dictionary<string, object?>` | No |  |
| `customer` | `object?` | No |  |
| `purchase` | `Dictionary<string, object?>` | No |  |
| `serverTransactionID` | `string` | No | server transaction id |
| `shipping` | `Dictionary<string, object?>` | No |  |
| `status` | `string` | No | 3DS Internal status |
| `threeDSecureChallengeIndicator` | `string` | No |  |
| `threeDSecureId` | `string` | No | 3DSecure transaction id |
| `trace` | `Dictionary<string, object?>` | No |  |

### Operations

#### `Create(reqdata, ctrl = null) -> object?`

Create a new entity with the given data. Returns the created entity and raises on error.

```csharp
var result = client.ThreeDSecureBrowserAuthenticate().Create(new Dictionary<string, object?>
{
    ["account_id"] = "example_account_id",  // string
    ["resource_id"] = "example_resource_id",  // string
});
```

### Common Methods

#### `Data(newdata = null) -> object?`

Get or set the entity data.

#### `Match(newmatch = null) -> object?`

Get or set the entity match criteria.

#### `Make() -> IEntity`

Create a new `ThreeDSecureBrowserAuthenticate` entity instance with the same options.

#### `GetName() -> string`

Return the entity name.


---

## ThreeDSecureBrowserInit

```csharp
var threeDSecureBrowserInit = client.ThreeDSecureBrowserInit();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `acsResultUrl` | `object?` | No | acs result checker url |
| `acsUrl` | `object?` | No | acs url |
| `cvv` | `string` | No |  |
| `expiry` | `string` | Yes | The expiration date of the card |
| `pan` | `string` | Yes |  |
| `paymentDetailsReference` | `string` | No | This is a reference to your payment details, separate to your Bluefin Payment token reference |
| `serverTransactionID` | `string` | No | server transaction id |
| `status` | `string` | No | 3DS Internal status |
| `threeDSecureData` | `string` | No | Acs method base 64 encoded url and token |
| `threeDSecureId` | `string` | No | 3DSecure transaction id |

### Operations

#### `Create(reqdata, ctrl = null) -> object?`

Create a new entity with the given data. Returns the created entity and raises on error.

```csharp
var result = client.ThreeDSecureBrowserInit().Create(new Dictionary<string, object?>
{
    ["account_id"] = "example_account_id",  // string
    ["expiry"] = "example_expiry",  // string
    ["pan"] = "example_pan",  // string
});
```

### Common Methods

#### `Data(newdata = null) -> object?`

Get or set the entity data.

#### `Match(newmatch = null) -> object?`

Get or set the entity match criteria.

#### `Make() -> IEntity`

Create a new `ThreeDSecureBrowserInit` entity instance with the same options.

#### `GetName() -> string`

Return the entity name.


---

## TransactionDetail

```csharp
var transactionDetail = client.TransactionDetail();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `amounts` | `Dictionary<string, object?>` | No |  |
| `auth` | `Dictionary<string, object?>` | No |  |
| `card` | `Dictionary<string, object?>` | No | Details about the card used for the transaction |
| `customer` | `Dictionary<string, object?>` | No |  |
| `description` | `string` | No |  |
| `id` | `string` | No | Transaction id. |
| `items` | `List<object?>` | No |  |
| `level2` | `Dictionary<string, object?>` | No |  |
| `level3` | `Dictionary<string, object?>` | No |  |
| `overrides` | `Dictionary<string, object?>` | No |  |
| `shippingAddress` | `Dictionary<string, object?>` | No |  |
| `status` | `string` | Yes | The status of the transaction \| Status \| Description \| \| ------------- \| --------------------------------------------- \| \| `APPROVED` \| The transaction was approved \| \| `DECLINED` \| The transaction was declined \| \| `FAILED` \| ??? |
| `timestamp` | `string` | No |  |
| `trace` | `Dictionary<string, object?>` | No |  |

### Operations

#### `Load(reqmatch, ctrl = null) -> object?`

Load a single entity matching the given criteria. Returns the entity, whose record `Data()` reads, and raises on error.

```csharp
var result = client.TransactionDetail().Load(new Dictionary<string, object?> { ["account_id"] = "account_id", ["transaction_id"] = "transaction_id" });
```

#### `Update(reqdata, ctrl = null) -> object?`

Update an existing entity. Returns the updated entity and raises on error.

```csharp
var result = client.TransactionDetail().Update(new Dictionary<string, object?>
{
    ["account_id"] = "account_id",
    ["transaction_id"] = "transaction_id",
    // Fields to update
});
```

### Common Methods

#### `Data(newdata = null) -> object?`

Get or set the entity data.

#### `Match(newmatch = null) -> object?`

Get or set the entity match criteria.

#### `Make() -> IEntity`

Create a new `TransactionDetail` entity instance with the same options.

#### `GetName() -> string`

Return the entity name.


---

## TransactionMeta

```csharp
var transactionMeta = client.TransactionMeta();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `customer` | `Dictionary<string, object?>` | No |  |
| `description` | `string` | No |  |
| `items` | `List<object?>` | No |  |
| `level2` | `Dictionary<string, object?>` | No |  |
| `level3` | `Dictionary<string, object?>` | No |  |
| `shippingAddress` | `Dictionary<string, object?>` | No |  |
| `trace` | `Dictionary<string, object?>` | No |  |

### Operations

#### `Create(reqdata, ctrl = null) -> object?`

Create a new entity with the given data. Returns the created entity and raises on error.

```csharp
var result = client.TransactionMeta().Create(new Dictionary<string, object?>
{
    ["account_id"] = "example_account_id",  // string
});
```

### Common Methods

#### `Data(newdata = null) -> object?`

Get or set the entity data.

#### `Match(newmatch = null) -> object?`

Get or set the entity match criteria.

#### `Make() -> IEntity`

Create a new `TransactionMeta` entity instance with the same options.

#### `GetName() -> string`

Return the entity name.


---

## Webhook

```csharp
var webhook = client.Webhook();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `event` | `string` | Yes |  |
| `id` | `string` | No |  |
| `url` | `string` | Yes | Where we should sent a notification about updates |

### Operations

#### `List(reqmatch, ctrl = null) -> object?`

List entities matching the given criteria. The match must include `account_id`. Returns a list of entities, one per record, and raises on error.

```csharp
var results = (List<object?>)client.Webhook().List(new Dictionary<string, object?> { ["account_id"] = "example" })!;
foreach (var item in results)
{
    Console.WriteLine(StructUtils.Jsonify(((IEntity)item!).Data()));
}
```

#### `Load(reqmatch, ctrl = null) -> object?`

Load a single entity matching the given criteria. Returns the entity, whose record `Data()` reads, and raises on error.

```csharp
var result = client.Webhook().Load(new Dictionary<string, object?> { ["id"] = "webhook_id", ["account_id"] = "account_id" });
```

#### `Create(reqdata, ctrl = null) -> object?`

Create a new entity with the given data. Returns the created entity and raises on error.

```csharp
var result = client.Webhook().Create(new Dictionary<string, object?>
{
    ["account_id"] = "example_account_id",  // string
    ["event"] = "example_event",  // string
    ["url"] = "example_url",  // string
});
```

#### `Update(reqdata, ctrl = null) -> object?`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and raises on error.

```csharp
var result = client.Webhook().Update(new Dictionary<string, object?>
{
    ["id"] = "webhook_id",
    ["account_id"] = "account_id",
    // Fields to update
});
```

#### `Remove(reqmatch, ctrl = null) -> object?`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```csharp
var result = client.Webhook().Remove(new Dictionary<string, object?> { ["id"] = "webhook_id", ["account_id"] = "account_id" });
```

### Common Methods

#### `Data(newdata = null) -> object?`

Get or set the entity data.

#### `Match(newmatch = null) -> object?`

Get or set the entity match criteria.

#### `Make() -> IEntity`

Create a new `Webhook` entity instance with the same options.

#### `GetName() -> string`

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

```csharp
var client = new BluefinPayconexSDK(new Dictionary<string, object?>
{
    ["feature"] = new Dictionary<string, object?>
    {
        ["audit"] = new Dictionary<string, object?> { ["active"] = true },
        ["clienttrack"] = new Dictionary<string, object?> { ["active"] = true },
        ["debug"] = new Dictionary<string, object?> { ["active"] = true },
        ["hmac"] = new Dictionary<string, object?> { ["active"] = true },
        ["idempotency"] = new Dictionary<string, object?> { ["active"] = true },
        ["log"] = new Dictionary<string, object?> { ["active"] = true },
        ["metrics"] = new Dictionary<string, object?> { ["active"] = true },
        ["paging"] = new Dictionary<string, object?> { ["active"] = true },
        ["ratelimit"] = new Dictionary<string, object?> { ["active"] = true },
        ["retry"] = new Dictionary<string, object?> { ["active"] = true },
        ["telemetry"] = new Dictionary<string, object?> { ["active"] = true },
        ["test"] = new Dictionary<string, object?> { ["active"] = true },
        ["timeout"] = new Dictionary<string, object?> { ["active"] = true },
    },
});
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

