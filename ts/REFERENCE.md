# BluefinPayconex TypeScript SDK Reference

Complete API reference for the BluefinPayconex TypeScript SDK.


## BluefinPayconexSDK

### Constructor

```ts
new BluefinPayconexSDK(options?: object)
```

Create a new SDK client instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `options` | `object` | SDK configuration options. |
| `options.apikey` | `string` | API key for authentication. |
| `options.secret` | `string` | API secret for authentication. |
| `options.base` | `string` | Base URL of the API server. |
| `options.prefix` | `string` | URL path prefix prepended to all requests. |
| `options.suffix` | `string` | URL path suffix appended to all requests. |
| `options.headers` | `object` | Headers sent with every request. |
| `options.params` | `object` | Defaults for the path and query parameters an operation declares, keyed by the model's name or the API's: used where the call and the entity give none, and for the placeholders of a direct request's path. A parameter no operation declares is never sent. |
| `options.feature` | `object` | Feature activation flags. |
| `options.extend` | `Feature[]` | Additional feature instances to load. |
| `options.system` | `object` | System overrides, such as a custom fetch function. |
| `options.tls` | `object` | Trust for the transport's TLS: `fingerprint`, the server certificate's SHA-256, bare or colon-paired, or `ca`, a PEM trusted as the authority. Verification stays on. |


### Servers

The API declares these servers. Pass a name from the table as the `server`
option to send each request to that server's URL. A `base` option wins over
it, and with neither the client uses the first server.

| Name | URL |
| --- | --- |
| `prod` | `https://api.payconex.net/` |
| `cert` | `https://api-cert.payconex.net` |


### Static Methods

#### `BluefinPayconexSDK.test(testopts?, sdkopts?)`

Create a test client with mock features active.

```ts
const client = BluefinPayconexSDK.test()
```

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `testopts` | `object` | Test feature options. |
| `sdkopts` | `object` | Additional SDK options merged with test defaults. |

**Returns:** `BluefinPayconexSDK` instance in test mode.


### Instance Methods

#### `Account(data?: object)`

Create a new `Account` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `AccountEntity` instance.

#### `AccountUpdaterScheduleWithResult(data?: object)`

Create a new `AccountUpdaterScheduleWithResult` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `AccountUpdaterScheduleWithResultEntity` instance.

#### `AccountUpdaterSubscriptionWithResult(data?: object)`

Create a new `AccountUpdaterSubscriptionWithResult` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `AccountUpdaterSubscriptionWithResultEntity` instance.

#### `AccountUpdaterUpdate(data?: object)`

Create a new `AccountUpdaterUpdate` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `AccountUpdaterUpdateEntity` instance.

#### `ApiKey(data?: object)`

Create a new `ApiKey` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `ApiKeyEntity` instance.

#### `ApiKeyScope(data?: object)`

Create a new `ApiKeyScope` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `ApiKeyScopeEntity` instance.

#### `ApplePayMerchantDetail(data?: object)`

Create a new `ApplePayMerchantDetail` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `ApplePayMerchantDetailEntity` instance.

#### `ApplePaySession(data?: object)`

Create a new `ApplePaySession` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `ApplePaySessionEntity` instance.

#### `DynamicDescriptor(data?: object)`

Create a new `DynamicDescriptor` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `DynamicDescriptorEntity` instance.

#### `Iframe(data?: object)`

Create a new `Iframe` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `IframeEntity` instance.

#### `IframeInstance(data?: object)`

Create a new `IframeInstance` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `IframeInstanceEntity` instance.

#### `N3D(data?: object)`

Create a new `N3D` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `N3DEntity` instance.

#### `Record(data?: object)`

Create a new `Record` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `RecordEntity` instance.

#### `Subscription(data?: object)`

Create a new `Subscription` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `SubscriptionEntity` instance.

#### `ThreeDSecureBrowserAuthenticate(data?: object)`

Create a new `ThreeDSecureBrowserAuthenticate` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `ThreeDSecureBrowserAuthenticateEntity` instance.

#### `ThreeDSecureBrowserInit(data?: object)`

Create a new `ThreeDSecureBrowserInit` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `ThreeDSecureBrowserInitEntity` instance.

#### `TransactionDetail(data?: object)`

Create a new `TransactionDetail` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `TransactionDetailEntity` instance.

#### `TransactionMeta(data?: object)`

Create a new `TransactionMeta` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `TransactionMetaEntity` instance.

#### `Webhook(data?: object)`

Create a new `Webhook` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `WebhookEntity` instance.

#### `options()`

Return a deep copy of the current SDK options.

**Returns:** `object`

#### `utility()`

Return a copy of the SDK utility object.

**Returns:** `object`

#### `direct(fetchargs?: object)`

Make a direct HTTP request to any API endpoint.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `fetchargs.path` | `string` | URL path with optional `{param}` placeholders. |
| `fetchargs.method` | `string` | HTTP method (default: `GET`). |
| `fetchargs.params` | `object` | Path parameter values for `{param}` substitution. |
| `fetchargs.query` | `object` | Query string parameters. |
| `fetchargs.headers` | `object` | Request headers (merged with defaults). |
| `fetchargs.body` | `any` | Request body (objects are JSON-serialized). |
| `fetchargs.ctrl` | `object` | Control options (e.g. `{ explain: true }`). |
| `fetchargs.ctrl.signal` | `AbortSignal` | Aborts the request in flight: `ok` is then `false` and `err.code` is `request_aborted`. |

**Returns:** `Promise<{ ok, status, headers, data, text }>`. On a failure
`ok` is `false` and `err` holds the error.

#### `prepare(fetchargs?: object)`

Prepare a fetch definition without sending the request. Accepts the
same parameters as `direct()`.

**Returns:** `Promise<{ url, method, headers, body } | Error>`

#### `tester(testopts?, sdkopts?)`

Alias for `BluefinPayconexSDK.test()`.

**Returns:** `BluefinPayconexSDK` instance in test mode.

#### Cancelling a call

Every entity operation takes an optional `ctrl` object after its match or
data, and an `AbortSignal` in `ctrl.signal` cancels the request in flight.
The operation then rejects with an error whose `code` is
`request_aborted` and whose `cause` is the signal's reason. A request
whose signal has already aborted is not sent. `stream()` takes the signal
as `callopts.signal`, and ends when it aborts.


---

## AccountEntity

```ts
const account = client.Account()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `string` | No |  |

### Actions

This entity exposes custom API actions in addition to the standard
operations. Select one with `$action` in the call's argument; the
remaining keys are sent as that action's payload.

| Action | Route | Call |
| --- | --- | --- |
| `account_updater_pan_subscribe` | `/api/v4/accounts/{accountId}/account-updater/pan/subscribe` | `client.Account().create({ $action: 'account_updater_pan_subscribe', ... })` |
| `account_updater_payconex_subscribe` | `/api/v4/accounts/{accountId}/account-updater/payconex/subscribe` | `client.Account().create({ $action: 'account_updater_payconex_subscribe', ... })` |
| `account_updater_shieldconex_subscribe` | `/api/v4/accounts/{accountId}/account-updater/shieldconex/subscribe` | `client.Account().create({ $action: 'account_updater_shieldconex_subscribe', ... })` |

An action returns that action's OWN response, which is not necessarily a
Account record — check the API definition for its shape.

```ts
const result = await client.Account().create({
  $action: 'account_updater_pan_subscribe',
  /* ...the action's own arguments */
})
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `AccountEntity` instance with the same client and
options.

#### `client()`

Return the parent `BluefinPayconexSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## AccountUpdaterScheduleWithResultEntity

```ts
const account_updater_schedule_with_result = client.AccountUpdaterScheduleWithResult()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `createdAt` | `string` | Yes | When this record was created |
| `enabled` | `boolean` | Yes | Whether this record is enabled or not |
| `expiry` | `string` | No | The card expiration of the record |
| `id` | `string` | Yes | The ID of this record |
| `mostRecentUpdate` | `Record<string, any>` | No |  |
| `token` | `string` | Yes | The token that can be used to fetch the real PAN to be updated |
| `type` | `string` | Yes | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `updatedAt` | `string` | Yes | When this record was updated |

### Operations

#### `list(match: object, ctrl?: object)`

List entities matching the given criteria. Resolves to an array of entities, one per record.

```ts
const results = await client.AccountUpdaterScheduleWithResult().list({ account_id: "example", schedule_id: "example" })
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `AccountUpdaterScheduleWithResultEntity` instance with the same client and
options.

#### `client()`

Return the parent `BluefinPayconexSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## AccountUpdaterSubscriptionWithResultEntity

```ts
const account_updater_subscription_with_result = client.AccountUpdaterSubscriptionWithResult()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `account_updater_pan_updates` | `any[]` | No | Details about the subscription to create |
| `createdAt` | `string` | No | When this schedule was created |
| `enabled` | `boolean` | No | Whether this schedule is enabled or not |
| `id` | `string` | No | The ID of the schedule |
| `periodDate` | `string` | No | The date that should be used to calculate when a schedule should run |
| `periodId` | `string` | No | How often a specified action should happen. |
| `records` | `any[]` | No |  |
| `responseFormat` | `string` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `string` | No | The ShieldConex template reference |
| `updatedAt` | `string` | No | When this record was last updated |

### Actions

This entity exposes custom API actions in addition to the standard
operations. Select one with `$action` in the call's argument; the
remaining keys are sent as that action's payload.

| Action | Route | Call |
| --- | --- | --- |
| `payconex` | `/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/payconex` | `client.AccountUpdaterSubscriptionWithResult().create({ $action: 'payconex', ... })` |
| `shieldconex` | `/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/shieldconex` | `client.AccountUpdaterSubscriptionWithResult().create({ $action: 'shieldconex', ... })` |

An action returns that action's OWN response, which is not necessarily a
AccountUpdaterSubscriptionWithResult record — check the API definition for its shape.

```ts
const result = await client.AccountUpdaterSubscriptionWithResult().create({
  $action: 'payconex',
  /* ...the action's own arguments */
})
```

### Operations

#### `create(data: object, ctrl?: object)`

Create a new entity with the given data. Resolves to the created entity.

```ts
const result = await client.AccountUpdaterSubscriptionWithResult().create({
  account_id: 'example_account_id',
  subscription_id: 'example_subscription_id',
})
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `AccountUpdaterSubscriptionWithResultEntity` instance with the same client and
options.

#### `client()`

Return the parent `BluefinPayconexSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## AccountUpdaterUpdateEntity

```ts
const account_updater_update = client.AccountUpdaterUpdate()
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
| `recurringSchedules` | `any[]` | No | The list of PayConex recurring schedules associated with this update |
| `status` | `string` | No | The status that was returned for a specific update request from the AccountUpdater Service. |
| `updateId` | `string` | No | The ID linking updates together |
| `updatedAt` | `string` | No | The time that the record was updated at |

### Operations

#### `list(match: object, ctrl?: object)`

List entities matching the given criteria. Resolves to an array of entities, one per record.

```ts
const results = await client.AccountUpdaterUpdate().list({ account_id: "example", update_id: "example" })
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `AccountUpdaterUpdateEntity` instance with the same client and
options.

#### `client()`

Return the parent `BluefinPayconexSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## ApiKeyEntity

```ts
const api_key = client.ApiKey()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `accounts` | `any[]` | No |  |
| `enabled` | `boolean` | No | Indicates if the key is enabled. |
| `expiresAt` | `string` | No | Timestamp at which point this API Key will expire. |
| `expiresIn` | `string` | No | How long this key should live for. |
| `id` | `string` | No | The ID of this APIKey |
| `label` | `string` | No | A word or short phrase that describes an API Key. |
| `methods` | `any[]` | No |  |
| `scopes` | `any[]` | No |  |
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

#### `list(match: object, ctrl?: object)`

List entities matching the given criteria. Resolves to an array of entities, one per record.

```ts
const results = await client.ApiKey().list({ account_id: "example" })
```

#### `load(match: object, ctrl?: object)`

Load a single entity matching the given criteria. Resolves to the entity, whose record `data()` reads.

```ts
const result = await client.ApiKey().load({ id: 'api_key_id', account_id: 'account_id' })
```

#### `create(data: object, ctrl?: object)`

Create a new entity with the given data. Resolves to the created entity.

```ts
const result = await client.ApiKey().create({
  account_id: 'example_account_id',
  label: 'example_label',
  scopes: [],
})
```

#### `update(data: object, ctrl?: object)`

Update an existing entity. The data must include the entity `id`. Resolves to the updated entity.

```ts
const result = await client.ApiKey().update({
  id: 'api_key_id',
  account_id: 'account_id',
  // Fields to update
})
```

#### `remove(match: object, ctrl?: object)`

Remove the entity matching the given criteria. Resolves to the entity, marked as deleted.

```ts
const result = await client.ApiKey().remove({ id: 'api_key_id', account_id: 'account_id' })
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `ApiKeyEntity` instance with the same client and
options.

#### `client()`

Return the parent `BluefinPayconexSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## ApiKeyScopeEntity

```ts
const api_key_scope = client.ApiKeyScope()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `category` | `string` | No | Scoped category |
| `description` | `string` | No | A short description for the scope |
| `enabled` | `boolean` | No | Indicates if the scope is enabled. |
| `level` | `number` | No | The scopes level. |
| `scope` | `string` | No | \| **Scope** \| **Description** \| \|---------------------------------------\|------------------------------------\| \| `pcx:account_updater:results:read` \|View Account Updater results \| \| `pcx:account_updater:schedules:create` \|Create an… |

### Operations

#### `list(match: object, ctrl?: object)`

List entities matching the given criteria. Resolves to an array of entities, one per record.

```ts
const results = await client.ApiKeyScope().list()
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `ApiKeyScopeEntity` instance with the same client and
options.

#### `client()`

Return the parent `BluefinPayconexSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## ApplePayMerchantDetailEntity

```ts
const apple_pay_merchant_detail = client.ApplePayMerchantDetail()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `domains` | `any[]` | Yes | The list of domains registered with ApplePay |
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

#### `load(match: object, ctrl?: object)`

Load a single entity matching the given criteria. Resolves to the entity, whose record `data()` reads.

```ts
const result = await client.ApplePayMerchantDetail().load({ account_id: 1 })
```

#### `create(data: object, ctrl?: object)`

Create a new entity with the given data. Resolves to the created entity.

```ts
const result = await client.ApplePayMerchantDetail().create({
  account_id: 1,
  domains: [],
})
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `ApplePayMerchantDetailEntity` instance with the same client and
options.

#### `client()`

Return the parent `BluefinPayconexSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## ApplePaySessionEntity

```ts
const apple_pay_session = client.ApplePaySession()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `displayName` | `string` | No | The name that will be printed on the button |
| `display_name` | `string` | No | The name to be displayed on the payment sheet |
| `domainName` | `string` | No | The domain that requested the payment session |
| `epochTimestamp` | `number` | No | The timestamp for when the session was requested |
| `expiresAt` | `number` | No | When the session expires |
| `merchantIdentifier` | `string` | No | The Base64 representation of the merhchant identifier |
| `merchantSessionIdentifier` | `string` | No | The identifier for the current session |
| `nonce` | `number` | No | A unique nonce |
| `operationalAnalyticsIdentifier` | `string` | No | Identifier for Apple Analytics |
| `referrer` | `string` | Yes | The domain that the button will be loaded on |
| `retries` | `number` | No | The number of retries |
| `signature` | `string` | No | The signature returned by Apple |

### Operations

#### `create(data: object, ctrl?: object)`

Create a new entity with the given data. Resolves to the created entity.

```ts
const result = await client.ApplePaySession().create({
  account_id: 1,
  referrer: 'example_referrer',
})
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `ApplePaySessionEntity` instance with the same client and
options.

#### `client()`

Return the parent `BluefinPayconexSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## DynamicDescriptorEntity

```ts
const dynamic_descriptor = client.DynamicDescriptor()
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

#### `list(match: object, ctrl?: object)`

List entities matching the given criteria. Resolves to an array of entities, one per record.

```ts
const results = await client.DynamicDescriptor().list({ account_id: "example" })
```

#### `load(match: object, ctrl?: object)`

Load a single entity matching the given criteria. Resolves to the entity, whose record `data()` reads.

```ts
const result = await client.DynamicDescriptor().load({ id: 'dynamic_descriptor_id', account_id: 'account_id' })
```

#### `create(data: object, ctrl?: object)`

Create a new entity with the given data. Resolves to the created entity.

```ts
const result = await client.DynamicDescriptor().create({
  account_id: 'example_account_id',
  city: 'example_city',
  descriptor: 'example_descriptor',
  name: 'example_name',
  state: 'example_state',
})
```

#### `update(data: object, ctrl?: object)`

Update an existing entity. The data must include the entity `id`. Resolves to the updated entity.

```ts
const result = await client.DynamicDescriptor().update({
  id: 'dynamic_descriptor_id',
  account_id: 'account_id',
  // Fields to update
})
```

#### `remove(match: object, ctrl?: object)`

Remove the entity matching the given criteria. Resolves to the entity, marked as deleted.

```ts
const result = await client.DynamicDescriptor().remove({ id: 'dynamic_descriptor_id', account_id: 'account_id' })
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `DynamicDescriptorEntity` instance with the same client and
options.

#### `client()`

Return the parent `BluefinPayconexSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## IframeEntity

```ts
const iframe = client.Iframe()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `achSettings` | `Record<string, any>` | No |  |
| `allowedParentDomains` | `any[]` | Yes | Only load the iframe if the parent page's domain matches one of the values. |
| `allowedPaymentMethods` | `any[]` | Yes |  |
| `cardSettings` | `Record<string, any>` | No |  |
| `clickToPaySettings` | `Record<string, any>` | No | Settings for Click to Pay |
| `currency` | `string` | No |  |
| `id` | `string` | No |  |
| `label` | `string` | Yes | A word or short phrase that describes the iframe instance. |
| `language` | `string` | No | The language to render the payment form in |
| `timeout` | `number` | No | timeout in seconds |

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

#### `list(match: object, ctrl?: object)`

List entities matching the given criteria. Resolves to an array of entities, one per record.

```ts
const results = await client.Iframe().list({ account_id: "example" })
```

#### `load(match: object, ctrl?: object)`

Load a single entity matching the given criteria. Resolves to the entity, whose record `data()` reads.

```ts
const result = await client.Iframe().load({ account_id: 'account_id', iframe_id: 'iframe_id' })
```

#### `create(data: object, ctrl?: object)`

Create a new entity with the given data. Resolves to the created entity.

```ts
const result = await client.Iframe().create({
  account_id: 'example_account_id',
  allowedParentDomains: [],
  allowedPaymentMethods: [],
  label: 'example_label',
})
```

#### `update(data: object, ctrl?: object)`

Update an existing entity. Resolves to the updated entity.

```ts
const result = await client.Iframe().update({
  account_id: 'account_id',
  iframe_id: 'iframe_id',
  // Fields to update
})
```

#### `remove(match: object, ctrl?: object)`

Remove the entity matching the given criteria. Resolves to the entity, marked as deleted.

```ts
const result = await client.Iframe().remove({ account_id: 'account_id', iframe_id: 'iframe_id' })
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `IframeEntity` instance with the same client and
options.

#### `client()`

Return the parent `BluefinPayconexSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## IframeInstanceEntity

```ts
const iframe_instance = client.IframeInstance()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `amount` | `string` | No | The amount that the payment iFrame is for |
| `currency` | `string` | No |  |
| `customer` | `Record<string, any>` | No |  |
| `id` | `string` | No |  |
| `initializeTransaction` | `boolean` | No | Make a tranaction init in the background |
| `label` | `string` | Yes | A word or short phrase that describes the iframe instance. |
| `language` | `string` | No |  |
| `reference` | `string` | No | Merchant reference. |
| `timeout` | `number` | No | timeout in seconds |
| `tokens` | `any[]` | No |  |

### Operations

#### `load(match: object, ctrl?: object)`

Load a single entity matching the given criteria. Resolves to the entity, whose record `data()` reads.

```ts
const result = await client.IframeInstance().load({ id: 'iframe_instance_id', account_id: 'account_id', payment_iframe_id: 'payment_iframe_id' })
```

#### `create(data: object, ctrl?: object)`

Create a new entity with the given data. Resolves to the created entity.

```ts
const result = await client.IframeInstance().create({
  account_id: 'example_account_id',
  payment_iframe_id: 'example_payment_iframe_id',
  label: 'example_label',
})
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `IframeInstanceEntity` instance with the same client and
options.

#### `client()`

Return the parent `BluefinPayconexSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## N3DEntity

```ts
const n3_d = client.N3D()
```

### Actions

This entity exposes custom API actions in addition to the standard
operations. Select one with `$action` in the call's argument; the
remaining keys are sent as that action's payload.

| Action | Route | Call |
| --- | --- | --- |
| `status` | `/api/v4/accounts/{accountId}/3DS/{resourceId}/status` | `client.N3D().load({ $action: 'status', ... })` |

An action returns that action's OWN response, which is not necessarily a
N3D record — check the API definition for its shape.

```ts
const result = await client.N3D().load({
  $action: 'status',
  /* ...the action's own arguments */
})
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `N3DEntity` instance with the same client and
options.

#### `client()`

Return the parent `BluefinPayconexSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## RecordEntity

```ts
const record = client.Record()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `string` | No |  |

### Operations

#### `remove(match: object, ctrl?: object)`

Remove the entity matching the given criteria. Resolves to the entity, marked as deleted.

```ts
const result = await client.Record().remove({ id: 'record_id', account_id: 'account_id', subscription_id: 'subscription_id' })
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `RecordEntity` instance with the same client and
options.

#### `client()`

Return the parent `BluefinPayconexSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## SubscriptionEntity

```ts
const subscription = client.Subscription()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `createdAt` | `string` | No | When this schedule was created |
| `enabled` | `boolean` | No | Whether this schedule is enabled or not |
| `id` | `string` | No | The ID of the schedule |
| `periodDate` | `string` | No | The date that should be used to calculate when a schedule should run |
| `periodId` | `string` | No | How often a specified action should happen. |
| `records` | `any[]` | No |  |
| `responseFormat` | `string` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `string` | No | The ShieldConex template reference |
| `updatedAt` | `string` | No | When this record was last updated |

### Operations

#### `load(match: object, ctrl?: object)`

Load a single entity matching the given criteria. Resolves to the entity, whose record `data()` reads.

```ts
const result = await client.Subscription().load({ id: 'subscription_id', account_id: 'account_id' })
```

#### `update(data: object, ctrl?: object)`

Update an existing entity. The data must include the entity `id`. Resolves to the updated entity.

```ts
const result = await client.Subscription().update({
  id: 'subscription_id',
  account_id: 'account_id',
  // Fields to update
})
```

#### `remove(match: object, ctrl?: object)`

Remove the entity matching the given criteria. Resolves to the entity, marked as deleted.

```ts
const result = await client.Subscription().remove({ id: 'subscription_id', account_id: 'account_id' })
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `SubscriptionEntity` instance with the same client and
options.

#### `client()`

Return the parent `BluefinPayconexSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## ThreeDSecureBrowserAuthenticateEntity

```ts
const three_d_secure_browser_authenticate = client.ThreeDSecureBrowserAuthenticate()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `browser` | `Record<string, any>` | No |  |
| `card` | `Record<string, any>` | No |  |
| `challenge` | `Record<string, any>` | No |  |
| `customer` | `Record<string, any> \| null` | No |  |
| `purchase` | `Record<string, any>` | No |  |
| `serverTransactionID` | `string` | No | server transaction id |
| `shipping` | `Record<string, any>` | No |  |
| `status` | `string` | No | 3DS Internal status |
| `threeDSecureChallengeIndicator` | `string` | No |  |
| `threeDSecureId` | `string` | No | 3DSecure transaction id |
| `trace` | `Record<string, any>` | No |  |

### Operations

#### `create(data: object, ctrl?: object)`

Create a new entity with the given data. Resolves to the created entity.

```ts
const result = await client.ThreeDSecureBrowserAuthenticate().create({
  account_id: 'example_account_id',
  resource_id: 'example_resource_id',
})
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `ThreeDSecureBrowserAuthenticateEntity` instance with the same client and
options.

#### `client()`

Return the parent `BluefinPayconexSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## ThreeDSecureBrowserInitEntity

```ts
const three_d_secure_browser_init = client.ThreeDSecureBrowserInit()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `acsResultUrl` | `string \| null` | No | acs result checker url |
| `acsUrl` | `string \| null` | No | acs url |
| `cvv` | `string` | No |  |
| `expiry` | `string` | Yes | The expiration date of the card |
| `pan` | `string` | Yes |  |
| `paymentDetailsReference` | `string` | No | This is a reference to your payment details, separate to your Bluefin Payment token reference |
| `serverTransactionID` | `string` | No | server transaction id |
| `status` | `string` | No | 3DS Internal status |
| `threeDSecureData` | `string` | No | Acs method base 64 encoded url and token |
| `threeDSecureId` | `string` | No | 3DSecure transaction id |

### Operations

#### `create(data: object, ctrl?: object)`

Create a new entity with the given data. Resolves to the created entity.

```ts
const result = await client.ThreeDSecureBrowserInit().create({
  account_id: 'example_account_id',
  expiry: 'example_expiry',
  pan: 'example_pan',
})
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `ThreeDSecureBrowserInitEntity` instance with the same client and
options.

#### `client()`

Return the parent `BluefinPayconexSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## TransactionDetailEntity

```ts
const transaction_detail = client.TransactionDetail()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `amounts` | `Record<string, any>` | No |  |
| `auth` | `Record<string, any>` | No |  |
| `card` | `Record<string, any>` | No | Details about the card used for the transaction |
| `customer` | `Record<string, any>` | No |  |
| `description` | `string` | No |  |
| `id` | `string` | No | Transaction id. |
| `items` | `any[]` | No |  |
| `level2` | `Record<string, any>` | No |  |
| `level3` | `Record<string, any>` | No |  |
| `overrides` | `Record<string, any>` | No |  |
| `shippingAddress` | `Record<string, any>` | No |  |
| `status` | `string` | Yes | The status of the transaction \| Status \| Description \| \| ------------- \| --------------------------------------------- \| \| `APPROVED` \| The transaction was approved \| \| `DECLINED` \| The transaction was declined \| \| `FAILED` \| ??? |
| `timestamp` | `string` | No |  |
| `trace` | `Record<string, any>` | No |  |

### Operations

#### `load(match: object, ctrl?: object)`

Load a single entity matching the given criteria. Resolves to the entity, whose record `data()` reads.

```ts
const result = await client.TransactionDetail().load({ account_id: 'account_id', transaction_id: 'transaction_id' })
```

#### `update(data: object, ctrl?: object)`

Update an existing entity. Resolves to the updated entity.

```ts
const result = await client.TransactionDetail().update({
  account_id: 'account_id',
  transaction_id: 'transaction_id',
  // Fields to update
})
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `TransactionDetailEntity` instance with the same client and
options.

#### `client()`

Return the parent `BluefinPayconexSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## TransactionMetaEntity

```ts
const transaction_meta = client.TransactionMeta()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `customer` | `Record<string, any>` | No |  |
| `description` | `string` | No |  |
| `items` | `any[]` | No |  |
| `level2` | `Record<string, any>` | No |  |
| `level3` | `Record<string, any>` | No |  |
| `shippingAddress` | `Record<string, any>` | No |  |
| `trace` | `Record<string, any>` | No |  |

### Operations

#### `create(data: object, ctrl?: object)`

Create a new entity with the given data. Resolves to the created entity.

```ts
const result = await client.TransactionMeta().create({
  account_id: 'example_account_id',
})
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `TransactionMetaEntity` instance with the same client and
options.

#### `client()`

Return the parent `BluefinPayconexSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## WebhookEntity

```ts
const webhook = client.Webhook()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `event` | `string` | Yes |  |
| `id` | `string` | No |  |
| `url` | `string` | Yes | Where we should sent a notification about updates |

### Operations

#### `list(match: object, ctrl?: object)`

List entities matching the given criteria. Resolves to an array of entities, one per record.

```ts
const results = await client.Webhook().list({ account_id: "example" })
```

#### `load(match: object, ctrl?: object)`

Load a single entity matching the given criteria. Resolves to the entity, whose record `data()` reads.

```ts
const result = await client.Webhook().load({ id: 'webhook_id', account_id: 'account_id' })
```

#### `create(data: object, ctrl?: object)`

Create a new entity with the given data. Resolves to the created entity.

```ts
const result = await client.Webhook().create({
  account_id: 'example_account_id',
  event: 'example_event',
  url: 'example_url',
})
```

#### `update(data: object, ctrl?: object)`

Update an existing entity. The data must include the entity `id`. Resolves to the updated entity.

```ts
const result = await client.Webhook().update({
  id: 'webhook_id',
  account_id: 'account_id',
  // Fields to update
})
```

#### `remove(match: object, ctrl?: object)`

Remove the entity matching the given criteria. Resolves to the entity, marked as deleted.

```ts
const result = await client.Webhook().remove({ id: 'webhook_id', account_id: 'account_id' })
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `WebhookEntity` instance with the same client and
options.

#### `client()`

Return the parent `BluefinPayconexSDK` instance.

#### `entopts()`

Return a copy of the entity options.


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

```ts
const client = new BluefinPayconexSDK({
  feature: {
    audit: { active: true },
    clienttrack: { active: true },
    debug: { active: true },
    hmac: { active: true },
    idempotency: { active: true },
    log: { active: true },
    metrics: { active: true },
    paging: { active: true },
    ratelimit: { active: true },
    retry: { active: true },
    telemetry: { active: true },
    test: { active: true },
    timeout: { active: true },
  }
})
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

