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
| `options.base` | `string` | Base URL for API requests. |
| `options.prefix` | `string` | URL prefix appended after base. |
| `options.suffix` | `string` | URL suffix appended after path. |
| `options.headers` | `object` | Custom headers for all requests. |
| `options.feature` | `object` | Feature configuration. |
| `options.system` | `object` | System overrides (e.g. custom fetch). |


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

#### `AccountUpdater(data?: object)`

Create a new `AccountUpdater` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Initial entity data. |

**Returns:** `AccountUpdaterEntity` instance.

#### `AccountUpdaterSchedule(data?: object)`

Create a new `AccountUpdaterSchedule` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Initial entity data. |

**Returns:** `AccountUpdaterScheduleEntity` instance.

#### `AccountUpdaterScheduleWithResult(data?: object)`

Create a new `AccountUpdaterScheduleWithResult` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Initial entity data. |

**Returns:** `AccountUpdaterScheduleWithResultEntity` instance.

#### `AccountUpdaterSubscriptionWithResult(data?: object)`

Create a new `AccountUpdaterSubscriptionWithResult` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Initial entity data. |

**Returns:** `AccountUpdaterSubscriptionWithResultEntity` instance.

#### `AccountUpdaterUpdate(data?: object)`

Create a new `AccountUpdaterUpdate` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Initial entity data. |

**Returns:** `AccountUpdaterUpdateEntity` instance.

#### `ApiKey(data?: object)`

Create a new `ApiKey` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Initial entity data. |

**Returns:** `ApiKeyEntity` instance.

#### `ApplePayMerchantDetail(data?: object)`

Create a new `ApplePayMerchantDetail` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Initial entity data. |

**Returns:** `ApplePayMerchantDetailEntity` instance.

#### `ApplePaySession(data?: object)`

Create a new `ApplePaySession` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Initial entity data. |

**Returns:** `ApplePaySessionEntity` instance.

#### `DynamicDescriptor(data?: object)`

Create a new `DynamicDescriptor` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Initial entity data. |

**Returns:** `DynamicDescriptorEntity` instance.

#### `IFrameCreateInstance(data?: object)`

Create a new `IFrameCreateInstance` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Initial entity data. |

**Returns:** `IFrameCreateInstanceEntity` instance.

#### `IFrameInstance(data?: object)`

Create a new `IFrameInstance` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Initial entity data. |

**Returns:** `IFrameInstanceEntity` instance.

#### `Iframe(data?: object)`

Create a new `Iframe` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Initial entity data. |

**Returns:** `IframeEntity` instance.

#### `Init(data?: object)`

Create a new `Init` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Initial entity data. |

**Returns:** `InitEntity` instance.

#### `ListApiKeyScopesEntry(data?: object)`

Create a new `ListApiKeyScopesEntry` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Initial entity data. |

**Returns:** `ListApiKeyScopesEntryEntity` instance.

#### `PaymentIframe(data?: object)`

Create a new `PaymentIframe` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Initial entity data. |

**Returns:** `PaymentIframeEntity` instance.

#### `ThreeDSecureAuth(data?: object)`

Create a new `ThreeDSecureAuth` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Initial entity data. |

**Returns:** `ThreeDSecureAuthEntity` instance.

#### `ThreeDSecureBrowserInit(data?: object)`

Create a new `ThreeDSecureBrowserInit` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Initial entity data. |

**Returns:** `ThreeDSecureBrowserInitEntity` instance.

#### `ThreeDSecureStatus(data?: object)`

Create a new `ThreeDSecureStatus` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Initial entity data. |

**Returns:** `ThreeDSecureStatusEntity` instance.

#### `TransactionDetail(data?: object)`

Create a new `TransactionDetail` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Initial entity data. |

**Returns:** `TransactionDetailEntity` instance.

#### `Webhook(data?: object)`

Create a new `Webhook` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Initial entity data. |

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

**Returns:** `Promise<{ ok, status, headers, data }>`. On a failure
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

## AccountUpdaterEntity

```ts
const account_updater = client.AccountUpdater()
```

### Operations

#### `remove(match: object, ctrl?: object)`

Remove the entity matching the given criteria. Resolves to the entity, marked as deleted.

```ts
const result = await client.AccountUpdater().remove({ account_id: 'account_id', subscription_id: 'subscription_id' })
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `AccountUpdaterEntity` instance with the same client and
options.

#### `client()`

Return the parent `BluefinPayconexSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## AccountUpdaterScheduleEntity

```ts
const account_updater_schedule = client.AccountUpdaterSchedule()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `enabled` | `boolean` | No | Whether the schedule is enabled or disabled |
| `periodDate` | `string` | No | The date that should be used for calculating when a token should be sent to card_sync |
| `periodId` | `string` | Yes | How often a specified action should happen. |
| `responseFormat` | `string` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `tokens` | `any[]` | Yes |  |

### Operations

#### `create(data: object, ctrl?: object)`

Create a new entity with the given data. Resolves to the created entity.

```ts
const result = await client.AccountUpdaterSchedule().create({
  account_id: 'example_account_id',
  periodId: 'example_periodId',
  tokens: [],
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

Create a new `AccountUpdaterScheduleEntity` instance with the same client and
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
| `cards` | `any[]` | Yes |  |
| `createdAt` | `string` | Yes | When this record was created |
| `enabled` | `boolean` | No | Whether the schedule is enabled or disabled |
| `expiry` | `string` | No | The card expiration of the record |
| `id` | `string` | Yes | The ID of this record |
| `mostRecentUpdate` | `Record<string, any>` | No |  |
| `periodDate` | `string` | No | The date that should be used for calculating when a token should be sent to card_sync |
| `periodId` | `string` | Yes | How often a specified action should happen. |
| `responseFormat` | `string` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `token` | `string` | Yes | The token that can be used to fetch the real PAN to be updated |
| `tokens` | `any[]` | Yes |  |
| `type` | `string` | Yes | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `updatedAt` | `string` | Yes | When this record was updated |

### Field Usage by Operation

| Field | list | create |
| --- | --- | --- |
| `cards` | - | - |
| `createdAt` | - | - |
| `enabled` | Yes | - |
| `expiry` | - | - |
| `id` | - | - |
| `mostRecentUpdate` | - | - |
| `periodDate` | - | - |
| `periodId` | - | - |
| `responseFormat` | - | - |
| `token` | - | - |
| `tokens` | - | - |
| `type` | - | - |
| `updatedAt` | - | - |

### Operations

#### `create(data: object, ctrl?: object)`

Create a new entity with the given data. Resolves to the created entity.

```ts
const result = await client.AccountUpdaterScheduleWithResult().create({
  account_id: 'example_account_id',
  cards: [],
  createdAt: 'example_createdAt',
  id: 'example_id',
  periodId: 'example_periodId',
  token: 'example_token',
  tokens: [],
  type: 'example_type',
  updatedAt: 'example_updatedAt',
})
```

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
| `account_updater_shieldconex_updates` | `any[]` | No | Details about the records to add to the existing subscription |
| `account_updater_token_updates` | `any[]` | No | Details about the subscription to create |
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

#### `create(data: object, ctrl?: object)`

Create a new entity with the given data. Resolves to the created entity.

```ts
const result = await client.AccountUpdaterSubscriptionWithResult().create({
  account_id: 'example_account_id',
  subscription_id: 'example_subscription_id',
})
```

#### `load(match: object, ctrl?: object)`

Load a single entity matching the given criteria. Resolves to the entity, whose record `data()` reads.

```ts
const result = await client.AccountUpdaterSubscriptionWithResult().load({ account_id: 'account_id', subscription_id: 'subscription_id' })
```

#### `update(data: object, ctrl?: object)`

Update an existing entity. The data must include the entity `id`. Resolves to the updated entity.

```ts
const result = await client.AccountUpdaterSubscriptionWithResult().update({
  account_id: 'account_id',
  subscription_id: 'subscription_id',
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

#### `load(match: object, ctrl?: object)`

Load a single entity matching the given criteria. Resolves to the entity, whose record `data()` reads.

```ts
const result = await client.AccountUpdaterUpdate().load({ id: 'account_updater_update_id', account_id: 'account_id' })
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

#### `create(data: object, ctrl?: object)`

Create a new entity with the given data. Resolves to the created entity.

```ts
const result = await client.ApiKey().create({
  account_id: 'example_account_id',
})
```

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

#### `remove(match: object, ctrl?: object)`

Remove the entity matching the given criteria. Resolves to the entity, marked as deleted.

```ts
const result = await client.ApiKey().remove({ id: 'api_key_id', account_id: 'account_id' })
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

| Field | list | create |
| --- | --- | --- |
| `domains` | - | - |
| `merchantUrl` | - | Yes |
| `partnerMerchantName` | - | - |
| `payconexAccountId` | - | - |

### Operations

#### `create(data: object, ctrl?: object)`

Create a new entity with the given data. Resolves to the created entity.

```ts
const result = await client.ApplePayMerchantDetail().create({
  account_id: 1,
  domains: [],
  merchantUrl: 'example_merchantUrl',
  payconexAccountId: 'example_payconexAccountId',
})
```

#### `list(match: object, ctrl?: object)`

List entities matching the given criteria. Resolves to an array of entities, one per record.

```ts
const results = await client.ApplePayMerchantDetail().list({ account_id: 1 })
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

#### `create(data: object, ctrl?: object)`

Create a new entity with the given data. Resolves to the created entity.

```ts
const result = await client.DynamicDescriptor().create({
  account_id: 'example_account_id',
})
```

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

#### `remove(match: object, ctrl?: object)`

Remove the entity matching the given criteria. Resolves to the entity, marked as deleted.

```ts
const result = await client.DynamicDescriptor().remove({ id: 'dynamic_descriptor_id', account_id: 'account_id' })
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

## IFrameCreateInstanceEntity

```ts
const i_frame_create_instance = client.IFrameCreateInstance()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `amount` | `string` | No | The amount that the payment iFrame is for |
| `currency` | `string` | No |  |
| `customer` | `Record<string, any>` | No |  |
| `initializeTransaction` | `boolean` | No | Make a tranaction init in the background |
| `label` | `string` | Yes | A word or short phrase that describes the iframe instance. |
| `language` | `string` | No |  |
| `reference` | `string` | No | Merchant reference. |
| `timeout` | `number` | No | timeout in seconds |
| `tokens` | `any[]` | No |  |

### Operations

#### `create(data: object, ctrl?: object)`

Create a new entity with the given data. Resolves to the created entity.

```ts
const result = await client.IFrameCreateInstance().create({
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

Create a new `IFrameCreateInstanceEntity` instance with the same client and
options.

#### `client()`

Return the parent `BluefinPayconexSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## IFrameInstanceEntity

```ts
const i_frame_instance = client.IFrameInstance()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `string` | No |  |

### Operations

#### `load(match: object, ctrl?: object)`

Load a single entity matching the given criteria. Resolves to the entity, whose record `data()` reads.

```ts
const result = await client.IFrameInstance().load({ id: 'i_frame_instance_id', account_id: 'account_id', payment_iframe_id: 'payment_iframe_id' })
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `IFrameInstanceEntity` instance with the same client and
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

| Field | load | list | create | update |
| --- | --- | --- | --- | --- |
| `achSettings` | - | - | - | - |
| `allowedParentDomains` | - | Yes | - | Yes |
| `allowedPaymentMethods` | - | Yes | - | Yes |
| `cardSettings` | - | - | - | - |
| `clickToPaySettings` | - | - | - | - |
| `currency` | - | - | - | - |
| `id` | - | - | - | - |
| `label` | - | Yes | - | Yes |
| `language` | - | - | - | - |
| `timeout` | - | - | - | - |

### Operations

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

#### `update(data: object, ctrl?: object)`

Update an existing entity. The data must include the entity `id`. Resolves to the updated entity.

```ts
const result = await client.Iframe().update({
  account_id: 'account_id',
  iframe_id: 'iframe_id',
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

Create a new `IframeEntity` instance with the same client and
options.

#### `client()`

Return the parent `BluefinPayconexSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## InitEntity

```ts
const init = client.Init()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `customer` | `Record<string, any>` | No |  |
| `description` | `string` | No |  |
| `items` | `any[]` | No |  |
| `level2` | `Record<string, any>` | No |  |
| `level3` | `Record<string, any>` | No |  |
| `shippingAddress` | `Record<string, any>` | Yes |  |
| `trace` | `Record<string, any>` | No |  |

### Operations

#### `create(data: object, ctrl?: object)`

Create a new entity with the given data. Resolves to the created entity.

```ts
const result = await client.Init().create({
  account_id: 'example_account_id',
  shippingAddress: {},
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

Create a new `InitEntity` instance with the same client and
options.

#### `client()`

Return the parent `BluefinPayconexSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## ListApiKeyScopesEntryEntity

```ts
const list_api_key_scopes_entry = client.ListApiKeyScopesEntry()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `category` | `string` | No | Scoped category |
| `description` | `string` | No | A short description for the scope |
| `enabled` | `boolean` | No | Indicates if the scope is enabled. |
| `level` | `number` | No | The scopes level. |
| `scope` | `string` | No | | **Scope** | **Description** | |---------------------------------------|------------------------------------| | `pcx:account_updater:results:read` |View Account Updater results | | `pcx:account_updater:schedules:create` |Create an Account… |

### Operations

#### `list(match: object, ctrl?: object)`

List entities matching the given criteria. Resolves to an array of entities, one per record.

```ts
const results = await client.ListApiKeyScopesEntry().list()
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `ListApiKeyScopesEntryEntity` instance with the same client and
options.

#### `client()`

Return the parent `BluefinPayconexSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## PaymentIframeEntity

```ts
const payment_iframe = client.PaymentIframe()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `string` | No |  |

### Operations

#### `remove(match: object, ctrl?: object)`

Remove the entity matching the given criteria. Resolves to the entity, marked as deleted.

```ts
const result = await client.PaymentIframe().remove({ id: 'payment_iframe_id', account_id: 'account_id' })
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `PaymentIframeEntity` instance with the same client and
options.

#### `client()`

Return the parent `BluefinPayconexSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## ThreeDSecureAuthEntity

```ts
const three_d_secure_auth = client.ThreeDSecureAuth()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `browser` | `Record<string, any>` | Yes |  |
| `card` | `Record<string, any>` | Yes |  |
| `challenge` | `Record<string, any>` | No |  |
| `customer` | `Record<string, any>` | No |  |
| `purchase` | `Record<string, any>` | Yes |  |
| `serverTransactionID` | `string` | No | server transaction id |
| `shipping` | `Record<string, any>` | Yes |  |
| `status` | `string` | No | 3DS Internal status |
| `threeDSecureChallengeIndicator` | `string` | No |  |
| `threeDSecureId` | `string` | No | 3DSecure transaction id |
| `trace` | `Record<string, any>` | No |  |

### Operations

#### `create(data: object, ctrl?: object)`

Create a new entity with the given data. Resolves to the created entity.

```ts
const result = await client.ThreeDSecureAuth().create({
  account_id: 'example_account_id',
  resource_id: 'example_resource_id',
  browser: {},
  card: {},
  purchase: {},
  shipping: {},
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

Create a new `ThreeDSecureAuthEntity` instance with the same client and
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
| `acsResultUrl` | `string` | No | acs result checker url |
| `acsUrl` | `string` | No | acs url |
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

## ThreeDSecureStatusEntity

```ts
const three_d_secure_status = client.ThreeDSecureStatus()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `error` | `Record<string, any>` | No |  |
| `info` | `Record<string, any>` | No |  |
| `serverTransactionID` | `string` | No | server transaction id |
| `status` | `string` | No | 3DS Internal status |
| `threeDSecure` | `Record<string, any>` | No |  |
| `threeDSecureId` | `string` | No | 3DSecure transaction id |

### Operations

#### `load(match: object, ctrl?: object)`

Load a single entity matching the given criteria. Resolves to the entity, whose record `data()` reads.

```ts
const result = await client.ThreeDSecureStatus().load({ account_id: 'account_id', resource_id: 'resource_id' })
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `ThreeDSecureStatusEntity` instance with the same client and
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
| `amounts` | `Record<string, any>` | Yes |  |
| `auth` | `Record<string, any>` | Yes |  |
| `card` | `Record<string, any>` | No | Details about the card used for the transaction |
| `customer` | `Record<string, any>` | No |  |
| `description` | `string` | No |  |
| `id` | `string` | No | Transaction id. |
| `items` | `any[]` | No |  |
| `level2` | `Record<string, any>` | No |  |
| `level3` | `Record<string, any>` | No |  |
| `overrides` | `Record<string, any>` | No |  |
| `shippingAddress` | `Record<string, any>` | Yes |  |
| `status` | `string` | Yes | The status of the transaction | Status | Description | | ------------- | --------------------------------------------- | | `APPROVED` | The transaction was approved | | `DECLINED` | The transaction was declined | | `FAILED` | ??? |
| `timestamp` | `string` | No |  |
| `trace` | `Record<string, any>` | No |  |

### Field Usage by Operation

| Field | load | update |
| --- | --- | --- |
| `amounts` | - | - |
| `auth` | - | - |
| `card` | - | - |
| `customer` | - | - |
| `description` | - | - |
| `id` | - | - |
| `items` | - | - |
| `level2` | - | - |
| `level3` | - | - |
| `overrides` | - | - |
| `shippingAddress` | - | Yes |
| `status` | - | - |
| `timestamp` | - | - |
| `trace` | - | - |

### Operations

#### `load(match: object, ctrl?: object)`

Load a single entity matching the given criteria. Resolves to the entity, whose record `data()` reads.

```ts
const result = await client.TransactionDetail().load({ account_id: 'account_id', transaction_id: 'transaction_id' })
```

#### `update(data: object, ctrl?: object)`

Update an existing entity. The data must include the entity `id`. Resolves to the updated entity.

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

#### `create(data: object, ctrl?: object)`

Create a new entity with the given data. Resolves to the created entity.

```ts
const result = await client.Webhook().create({
  account_id: 'example_account_id',
  event: 'example_event',
  url: 'example_url',
})
```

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

#### `remove(match: object, ctrl?: object)`

Remove the entity matching the given criteria. Resolves to the entity, marked as deleted.

```ts
const result = await client.Webhook().remove({ id: 'webhook_id', account_id: 'account_id' })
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

## Features

| Feature | Version | Description |
| --- | --- | --- |
| `audit` | 0.0.1 | Audit trail |
| `clienttrack` | 0.0.1 | Client tracking |
| `debug` | 0.0.1 | Debug capture |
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

Each feature is inactive until switched on, and an SDK with no feature
configured does no feature work at all. Every option below keeps its default
unless you name it.

The array form of \`feature\` is significant: several features wrap the
transport, and the order you list them in is the order they nest.

#### Ordering

`ratelimit`, `retry`, `timeout` wrap the transport. Each
wraps whatever is already installed, so **activation order is nesting order**:
a feature activated later sits OUTSIDE one activated earlier, and sees the call
first.

That decides behaviour, not just sequence: a feature that short-circuits the
call, such as a cache serving a hit, stops every feature nested inside it from
ever seeing that call.

`audit`, `clienttrack`, `debug`, `idempotency`, `log`, `metrics`, `paging`, `telemetry`, `test` attach to pipeline hooks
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
| `active` | `true` |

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
| `burst` | `5` |
| `rate` | `5` |

| Option | Type |
|---|---|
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
| `entity` | map |
| `net` | map |

These take no default: the feature behaves one way when you supply them and
another when you do not.

**Usage**

Set `feature.test.active` to true in the client options, and override any option above in the same entry. Every option keeps
its default unless you name it.

**Considerations**

- Attaches to pipeline hooks, not the transport, so activation order does
  not change what it observes.
- Installs the BASE transport that the wrapping features wrap, so it must be
  activated before them.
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

