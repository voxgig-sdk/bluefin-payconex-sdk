# BluefinPayconex TypeScript SDK



The TypeScript SDK for the BluefinPayconex API — a type-safe, entity-oriented client with full async/await support.

The API is exposed as capitalised, semantic **Entities** — e.g.
`client.Account()` — each with a small set of operations (`list`, `load`, `create`, `update`, `remove`)
instead of raw URL paths and query parameters. This keeps the surface
predictable and low-friction for both humans and AI agents.

> Other languages, the CLI, and MCP server live alongside this one — see
> the [top-level README](../README.md).


## Install
This package is not yet published to npm. Install it from the GitHub
release tag (`vX.Y.Z`, see [Tags](https://github.com/voxgig-sdk/bluefin-payconex-sdk/tags)), or from a clone, which carries
the compiled `dist/`:

```bash
git clone https://github.com/voxgig-sdk/bluefin-payconex-sdk
npm install ./bluefin-payconex-sdk/ts
```


### On Windows

The Makefile's `publish` recipe runs Unix shell commands: on Windows, run
it from Git Bash or WSL. Its other recipes call the toolchain
directly and run from any shell, and each one names the command it runs.

## Set up with a coding agent

To add this SDK to a project with a coding agent, paste this prompt into
the agent in that project:

```text
Add the PayConex 4 SDK for TypeScript to this project.
Install it from the release tag at https://github.com/voxgig-sdk/bluefin-payconex-sdk/tags. Its test client is `BluefinPayconexSDK.test()`.
Write one test that builds the test client, which answers from an
in-memory mock with no network or credentials, calls one entity
operation and checks the result. Entity operations return the entity,
not plain data. Run the test until it passes.
Then show me how to build the live client with my API key.
```


## Tutorial: your first API call

This tutorial walks through creating a client.

### 1. Create a client

```ts
import { BluefinPayconexSDK } from '@voxgig-sdk/bluefin-payconex-sdk'

const client = new BluefinPayconexSDK({
  apikey: process.env.BLUEFIN_PAYCONEX_APIKEY,
  secret: process.env.BLUEFIN_PAYCONEX_SECRET,
})
```

### 2. Load an apikey

ApiKey is nested under account, so provide the `account_id`.
`load()` returns the entity and throws on failure; `.data()` reads its record:

```ts
try {
  const apikey = await client.ApiKey().load({
    account_id: 'example_account_id',
    id: 'example_id',
  })
  console.log(apikey.data())
} catch (err) {
  console.error('load failed:', err)
}
```


## Error handling

Entity operations reject on failure, so wrap them in `try` / `catch`:

```ts
try {
  const iframeinstance = await client.IframeInstance().load({ account_id: "example", id: "example_id", payment_iframe_id: "example" })
  console.log(iframeinstance.data())
} catch (err) {
  console.error('load failed:', err)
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

The low-level `direct()` method does **not** throw — it returns the
result envelope. Branch on `ok`; on failure `status` holds the HTTP status
(for error responses) and `err` holds the error:

```ts
const result = await client.direct({
  path: '/api/v4/accounts/{accountId}/account-updater/pan/subscribe',
  method: 'POST',
  params: { accountId: 'example_id' },
})

if (!result.ok) {
  console.error('request failed:', result.status, result.err)
}
```


## How-to guides

### Make a direct HTTP request

For endpoints not covered by entity methods:

```ts
const result = await client.direct({
  path: '/api/v4/accounts/{accountId}/account-updater/pan/subscribe',
  method: 'POST',
  params: { accountId: 'example' },
})

if (result.ok) {
  console.log(result.status)  // 200
  console.log(result.data)    // response body
}
```

### Prepare a request without sending it

```ts
const fetchdef = await client.prepare({
  path: '/api/v4/accounts/{accountId}/account-updater/pan/subscribe',
  method: 'POST',
  params: { accountId: 'example' },
})

// Inspect before sending
console.log(fetchdef.url)
console.log(fetchdef.method)
console.log(fetchdef.headers)
```

### Use test mode

Create a mock client for unit testing — no server required:

```ts
const client = BluefinPayconexSDK.test()

const iframeinstance = await client.IframeInstance().load({ id: 'test01', account_id: 'example_account_id', payment_iframe_id: 'example_payment_iframe_id' })
// iframeinstance is the IframeInstance entity; .data() reads its mock record
console.log(iframeinstance.data())
```

You can also use the instance method:

```ts
const client = new BluefinPayconexSDK({ apikey: '...', secret: '...' })
const testClient = client.tester()
```

### Retain entity state across calls

Entity instances remember their last match and data:

```ts
const entity = client.IframeInstance()

// First call runs the operation and stores its result
await entity.load({ id: 'example', account_id: 'example_account_id', payment_iframe_id: 'example_payment_iframe_id' })

// Subsequent calls reuse the stored state
const data = entity.data()
console.log(data.id)
```

### Add custom middleware

Pass features via the `extend` option. A feature is an object with a
`name`, an `init` method, and a method named after each pipeline stage it
hooks. It is installed, and its hooks fire, only while it is active:
`feature.<name>.active` decides, and where the options do not set it, the
object's own `active` flag does:

```ts
const logger = {
  name: 'logger',
  init() {},
  PreRequest(ctx: any) {
    console.log('Requesting:', ctx.spec.method, ctx.spec.path)
  },
  PreResponse(ctx: any) {
    console.log('Status:', ctx.out.request?.status)
  },
}

const client = new BluefinPayconexSDK({
  apikey: '...',
  secret: '...',
  feature: { logger: { active: true } },
  extend: [logger],
})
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
cd ts && npm test
```

Live entity tests continue independent operations after errors and attempt
supported cleanup. Their final result reports failures and missing prerequisites
after the remaining work completes. The model and test inputs determine which
API operations the generated scenarios cover.


## Reference

### BluefinPayconexSDK

#### Constructor

```ts
new BluefinPayconexSDK(options?: {
  apikey?: string
  secret?: string
  base?: string
  prefix?: string
  suffix?: string
  feature?: Record<string, { active: boolean }>
  extend?: Feature[]
})
```

| Option | Type | Description |
| --- | --- | --- |
| `apikey` | `string` | API key for authentication. |
| `secret` | `string` | API secret for authentication. |
| `base` | `string` | Base URL of the API server. |
| `prefix` | `string` | URL path prefix prepended to all requests. |
| `suffix` | `string` | URL path suffix appended to all requests. |
| `headers` | `object` | Headers sent with every request. |
| `params` | `object` | Defaults for the path and query parameters an operation declares, keyed by the model's name or the API's: used where the call and the entity give none, and for the placeholders of a direct request's path. A parameter no operation declares is never sent. |
| `feature` | `object` | Feature activation flags. |
| `extend` | `Feature[]` | Additional feature instances to load. |
| `system` | `object` | System overrides, such as a custom fetch function. |
| `tls` | `object` | Trust for the transport's TLS: `fingerprint`, the server certificate's SHA-256, bare or colon-paired, or `ca`, a PEM trusted as the authority. Verification stays on. |

#### Methods

| Method | Returns | Description |
| --- | --- | --- |
| `options()` | `object` | Deep copy of current SDK options. |
| `utility()` | `Utility` | Deep copy of the SDK utility object. |
| `prepare(fetchargs?)` | `Promise<FetchDef>` | Build an HTTP request definition without sending it. |
| `direct(fetchargs?)` | `Promise<DirectResult>` | Build and send an HTTP request. |
| `Account(data?)` | `AccountEntity` | Create an Account entity instance. |
| `AccountUpdaterScheduleWithResult(data?)` | `AccountUpdaterScheduleWithResultEntity` | Create an AccountUpdaterScheduleWithResult entity instance. |
| `AccountUpdaterSubscriptionWithResult(data?)` | `AccountUpdaterSubscriptionWithResultEntity` | Create an AccountUpdaterSubscriptionWithResult entity instance. |
| `AccountUpdaterUpdate(data?)` | `AccountUpdaterUpdateEntity` | Create an AccountUpdaterUpdate entity instance. |
| `ApiKey(data?)` | `ApiKeyEntity` | Create an ApiKey entity instance. |
| `ApiKeyScope(data?)` | `ApiKeyScopeEntity` | Create an ApiKeyScope entity instance. |
| `ApplePayMerchantDetail(data?)` | `ApplePayMerchantDetailEntity` | Create an ApplePayMerchantDetail entity instance. |
| `ApplePaySession(data?)` | `ApplePaySessionEntity` | Create an ApplePaySession entity instance. |
| `DynamicDescriptor(data?)` | `DynamicDescriptorEntity` | Create a DynamicDescriptor entity instance. |
| `Iframe(data?)` | `IframeEntity` | Create an Iframe entity instance. |
| `IframeInstance(data?)` | `IframeInstanceEntity` | Create an IframeInstance entity instance. |
| `N3D(data?)` | `N3DEntity` | Create a N3D entity instance. |
| `Record(data?)` | `RecordEntity` | Create a Record entity instance. |
| `Subscription(data?)` | `SubscriptionEntity` | Create a Subscription entity instance. |
| `ThreeDSecureBrowserAuthenticate(data?)` | `ThreeDSecureBrowserAuthenticateEntity` | Create a ThreeDSecureBrowserAuthenticate entity instance. |
| `ThreeDSecureBrowserInit(data?)` | `ThreeDSecureBrowserInitEntity` | Create a ThreeDSecureBrowserInit entity instance. |
| `TransactionDetail(data?)` | `TransactionDetailEntity` | Create a TransactionDetail entity instance. |
| `TransactionMeta(data?)` | `TransactionMetaEntity` | Create a TransactionMeta entity instance. |
| `Webhook(data?)` | `WebhookEntity` | Create a Webhook entity instance. |
| `tester(testopts?, sdkopts?)` | `BluefinPayconexSDK` | Create a test-mode client instance. |

#### Static methods

| Method | Returns | Description |
| --- | --- | --- |
| `BluefinPayconexSDK.test(testopts?, sdkopts?)` | `BluefinPayconexSDK` | Create a test-mode client. |

### Entity interface

Each entity has only the operations its model declares; see its section below.

#### Methods

| Method | Signature | Description |
| --- | --- | --- |
| `load` | `load(reqmatch?, ctrl?): Promise<Entity>` | Load a single entity by match criteria, and return it. |
| `list` | `list(reqmatch?, ctrl?): Promise<Entity[]>` | List entities matching the criteria, one per record. |
| `create` | `create(reqdata?, ctrl?): Promise<Entity>` | Create a new entity, and return it. |
| `update` | `update(reqdata?, ctrl?): Promise<Entity>` | Update an existing entity, and return it. |
| `remove` | `remove(reqmatch?, ctrl?): Promise<Entity>` | Remove an entity, and return it marked as deleted. |
| `data` | `data(data?: Partial<Entity>): Entity` | Get or set entity data. |
| `match` | `match(match?: Partial<Entity>): Partial<Entity>` | Get or set entity match criteria. |
| `make` | `make(): Entity` | Create a new instance with the same options. |
| `client` | `client(): BluefinPayconexSDK` | Return the parent SDK client. |
| `entopts` | `entopts(): object` | Return a copy of the entity options. |

#### Return values

Entity operations resolve to the entity itself — there is no result
envelope, and an entity's `data()` reads its record:

- `load`, `create` and `update` resolve to a single entity object.
- `list` resolves to an **array** of entity objects (iterate it directly;
  there is no `.data` and no `.ok`).
- `remove` resolves to the entity, marked as deleted.

On a failed request these methods **throw**, so wrap calls in
`try`/`catch` to handle errors. Only `direct()` returns the result
envelope described below.

### DirectResult shape

The `direct()` method returns:

```ts
{
  ok: boolean
  status: number
  headers: object
  data: any
  text?: string
}
```

`text` is the response body as it arrived, before parsing: empty when the
response has no body, and absent when the body is bytes rather than text or
the client is in test mode.
On error, `ok` is `false` and an `err` property contains the error.

### FetchDef shape

The `prepare()` method returns:

```ts
{
  url: string
  method: string
  headers: Record<string, string>
  body?: any
}
```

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

Create an instance: `const account = client.Account()`

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `id` | `string` |  |


### AccountUpdaterScheduleWithResult

Create an instance: `const account_updater_schedule_with_result = client.AccountUpdaterScheduleWithResult()`

#### Operations

| Method | Description |
| --- | --- |
| `list(match)` | List entities matching the criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `createdAt` | `string` | When this record was created |
| `enabled` | `boolean` | Whether this record is enabled or not |
| `expiry` | `string` | The card expiration of the record |
| `id` | `string` | The ID of this record |
| `mostRecentUpdate` | `Record<string, any>` |  |
| `token` | `string` | The token that can be used to fetch the real PAN to be updated |
| `type` | `string` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `updatedAt` | `string` | When this record was updated |

#### Example: List

```ts
const account_updater_schedule_with_resultList = await client.AccountUpdaterScheduleWithResult().list({ account_id: "example", schedule_id: "example" })
```


### AccountUpdaterSubscriptionWithResult

Create an instance: `const account_updater_subscription_with_result = client.AccountUpdaterSubscriptionWithResult()`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `account_updater_pan_updates` | `any[]` | Details about the subscription to create |
| `createdAt` | `string` | When this schedule was created |
| `enabled` | `boolean` | Whether this schedule is enabled or not |
| `id` | `string` | The ID of the schedule |
| `periodDate` | `string` | The date that should be used to calculate when a schedule should run |
| `periodId` | `string` | How often a specified action should happen. |
| `records` | `any[]` |  |
| `responseFormat` | `string` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `string` | The ShieldConex template reference |
| `updatedAt` | `string` | When this record was last updated |

#### Example: Create

```ts
const account_updater_subscription_with_result = await client.AccountUpdaterSubscriptionWithResult().create({
  account_id: 'example_account_id',
  subscription_id: 'example_subscription_id',
})
```


### AccountUpdaterUpdate

Create an instance: `const account_updater_update = client.AccountUpdaterUpdate()`

#### Operations

| Method | Description |
| --- | --- |
| `list(match)` | List entities matching the criteria. |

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
| `recurringSchedules` | `any[]` | The list of PayConex recurring schedules associated with this update |
| `status` | `string` | The status that was returned for a specific update request from the AccountUpdater Service. |
| `updateId` | `string` | The ID linking updates together |
| `updatedAt` | `string` | The time that the record was updated at |

#### Example: List

```ts
const account_updater_updateList = await client.AccountUpdaterUpdate().list({ account_id: "example", update_id: "example" })
```


### ApiKey

Create an instance: `const api_key = client.ApiKey()`

#### Operations

| Method | Description |
| --- | --- |
| `list(match)` | List entities matching the criteria. |
| `load(match)` | Load a single entity by match criteria. |
| `create(data)` | Create a new entity with the given data. |
| `update(data)` | Update an existing entity. |
| `remove(match)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `accounts` | `any[]` |  |
| `enabled` | `boolean` | Indicates if the key is enabled. |
| `expiresAt` | `string` | Timestamp at which point this API Key will expire. |
| `expiresIn` | `string` | How long this key should live for. |
| `id` | `string` | The ID of this APIKey |
| `label` | `string` | A word or short phrase that describes an API Key. |
| `methods` | `any[]` |  |
| `scopes` | `any[]` |  |
| `secret` | `string` | Secret Key. |

#### Example: Load

```ts
const api_key = await client.ApiKey().load({ id: 'api_key_id', account_id: 'account_id' })
```

#### Example: List

```ts
const api_keyList = await client.ApiKey().list({ account_id: "example" })
```

#### Example: Create

```ts
const api_key = await client.ApiKey().create({
  account_id: 'example_account_id',
  label: 'example_label',
  scopes: [],
})
```


### ApiKeyScope

Create an instance: `const api_key_scope = client.ApiKeyScope()`

#### Operations

| Method | Description |
| --- | --- |
| `list(match)` | List entities matching the criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `category` | `string` | Scoped category |
| `description` | `string` | A short description for the scope |
| `enabled` | `boolean` | Indicates if the scope is enabled. |
| `level` | `number` | The scopes level. |
| `scope` | `string` | \| **Scope** \| **Description** \| \|---------------------------------------\|------------------------------------\| \| `pcx:account_updater:results:read` \|View Account Updater results \| \| `pcx:account_updater:schedules:create` \|Create an… |

#### Example: List

```ts
const api_key_scopeList = await client.ApiKeyScope().list()
```


### ApplePayMerchantDetail

Create an instance: `const apple_pay_merchant_detail = client.ApplePayMerchantDetail()`

#### Operations

| Method | Description |
| --- | --- |
| `load(match)` | Load a single entity by match criteria. |
| `create(data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `domains` | `any[]` | The list of domains registered with ApplePay |
| `merchantUrl` | `string` | The Merchant URL |
| `partnerMerchantName` | `string` | The display name of the merchant |
| `payconexAccountId` | `string` | The Account ID of the account that made the request |

#### Example: Load

```ts
const apple_pay_merchant_detail = await client.ApplePayMerchantDetail().load({ account_id: 1 })
```

#### Example: Create

```ts
const apple_pay_merchant_detail = await client.ApplePayMerchantDetail().create({
  account_id: 1,
  domains: [],
})
```


### ApplePaySession

Create an instance: `const apple_pay_session = client.ApplePaySession()`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `displayName` | `string` | The name that will be printed on the button |
| `display_name` | `string` | The name to be displayed on the payment sheet |
| `domainName` | `string` | The domain that requested the payment session |
| `epochTimestamp` | `number` | The timestamp for when the session was requested |
| `expiresAt` | `number` | When the session expires |
| `merchantIdentifier` | `string` | The Base64 representation of the merhchant identifier |
| `merchantSessionIdentifier` | `string` | The identifier for the current session |
| `nonce` | `number` | A unique nonce |
| `operationalAnalyticsIdentifier` | `string` | Identifier for Apple Analytics |
| `referrer` | `string` | The domain that the button will be loaded on |
| `retries` | `number` | The number of retries |
| `signature` | `string` | The signature returned by Apple |

#### Example: Create

```ts
const apple_pay_session = await client.ApplePaySession().create({
  account_id: 1,
  referrer: 'example_referrer',
})
```


### DynamicDescriptor

Create an instance: `const dynamic_descriptor = client.DynamicDescriptor()`

#### Operations

| Method | Description |
| --- | --- |
| `list(match)` | List entities matching the criteria. |
| `load(match)` | Load a single entity by match criteria. |
| `create(data)` | Create a new entity with the given data. |
| `update(data)` | Update an existing entity. |
| `remove(match)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `city` | `string` | City for the dynamic descriptor |
| `descriptor` | `string` | Descriptor content |
| `id` | `string` | The Alphanumeric ID of the dynamic descriptor |
| `name` | `string` | Name of the dynamic descriptor |
| `state` | `string` |  |

#### Example: Load

```ts
const dynamic_descriptor = await client.DynamicDescriptor().load({ id: 'dynamic_descriptor_id', account_id: 'account_id' })
```

#### Example: List

```ts
const dynamic_descriptorList = await client.DynamicDescriptor().list({ account_id: "example" })
```

#### Example: Create

```ts
const dynamic_descriptor = await client.DynamicDescriptor().create({
  account_id: 'example_account_id',
  city: 'example_city',
  descriptor: 'example_descriptor',
  name: 'example_name',
  state: 'example_state',
})
```


### Iframe

Create an instance: `const iframe = client.Iframe()`

#### Operations

| Method | Description |
| --- | --- |
| `list(match)` | List entities matching the criteria. |
| `load(match)` | Load a single entity by match criteria. |
| `create(data)` | Create a new entity with the given data. |
| `update(data)` | Update an existing entity. |
| `remove(match)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `achSettings` | `Record<string, any>` |  |
| `allowedParentDomains` | `any[]` | Only load the iframe if the parent page's domain matches one of the values. |
| `allowedPaymentMethods` | `any[]` |  |
| `cardSettings` | `Record<string, any>` |  |
| `clickToPaySettings` | `Record<string, any>` | Settings for Click to Pay |
| `currency` | `string` |  |
| `id` | `string` |  |
| `label` | `string` | A word or short phrase that describes the iframe instance. |
| `language` | `string` | The language to render the payment form in |
| `timeout` | `number` | timeout in seconds |

#### Example: Load

```ts
const iframe = await client.Iframe().load({ account_id: 'account_id', iframe_id: 'iframe_id' })
```

#### Example: List

```ts
const iframeList = await client.Iframe().list({ account_id: "example" })
```

#### Example: Create

```ts
const iframe = await client.Iframe().create({
  account_id: 'example_account_id',
  allowedParentDomains: [],
  allowedPaymentMethods: [],
  label: 'example_label',
})
```


### IframeInstance

Create an instance: `const iframe_instance = client.IframeInstance()`

#### Operations

| Method | Description |
| --- | --- |
| `load(match)` | Load a single entity by match criteria. |
| `create(data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `amount` | `string` | The amount that the payment iFrame is for |
| `currency` | `string` |  |
| `customer` | `Record<string, any>` |  |
| `id` | `string` |  |
| `initializeTransaction` | `boolean` | Make a tranaction init in the background |
| `label` | `string` | A word or short phrase that describes the iframe instance. |
| `language` | `string` |  |
| `reference` | `string` | Merchant reference. |
| `timeout` | `number` | timeout in seconds |
| `tokens` | `any[]` |  |

#### Example: Load

```ts
const iframe_instance = await client.IframeInstance().load({ id: 'iframe_instance_id', account_id: 'account_id', payment_iframe_id: 'payment_iframe_id' })
```

#### Example: Create

```ts
const iframe_instance = await client.IframeInstance().create({
  account_id: 'example_account_id',
  payment_iframe_id: 'example_payment_iframe_id',
  label: 'example_label',
})
```


### N3D

Create an instance: `const n3_d = client.N3D()`


### Record

Create an instance: `const record = client.Record()`

#### Operations

| Method | Description |
| --- | --- |
| `remove(match)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `id` | `string` |  |


### Subscription

Create an instance: `const subscription = client.Subscription()`

#### Operations

| Method | Description |
| --- | --- |
| `load(match)` | Load a single entity by match criteria. |
| `update(data)` | Update an existing entity. |
| `remove(match)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `createdAt` | `string` | When this schedule was created |
| `enabled` | `boolean` | Whether this schedule is enabled or not |
| `id` | `string` | The ID of the schedule |
| `periodDate` | `string` | The date that should be used to calculate when a schedule should run |
| `periodId` | `string` | How often a specified action should happen. |
| `records` | `any[]` |  |
| `responseFormat` | `string` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `string` | The ShieldConex template reference |
| `updatedAt` | `string` | When this record was last updated |

#### Example: Load

```ts
const subscription = await client.Subscription().load({ id: 'subscription_id', account_id: 'account_id' })
```


### ThreeDSecureBrowserAuthenticate

Create an instance: `const three_d_secure_browser_authenticate = client.ThreeDSecureBrowserAuthenticate()`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `browser` | `Record<string, any>` |  |
| `card` | `Record<string, any>` |  |
| `challenge` | `Record<string, any>` |  |
| `customer` | `Record<string, any> \| null` |  |
| `purchase` | `Record<string, any>` |  |
| `serverTransactionID` | `string` | server transaction id |
| `shipping` | `Record<string, any>` |  |
| `status` | `string` | 3DS Internal status |
| `threeDSecureChallengeIndicator` | `string` |  |
| `threeDSecureId` | `string` | 3DSecure transaction id |
| `trace` | `Record<string, any>` |  |

#### Example: Create

```ts
const three_d_secure_browser_authenticate = await client.ThreeDSecureBrowserAuthenticate().create({
  account_id: 'example_account_id',
  resource_id: 'example_resource_id',
})
```


### ThreeDSecureBrowserInit

Create an instance: `const three_d_secure_browser_init = client.ThreeDSecureBrowserInit()`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `acsResultUrl` | `string \| null` | acs result checker url |
| `acsUrl` | `string \| null` | acs url |
| `cvv` | `string` |  |
| `expiry` | `string` | The expiration date of the card |
| `pan` | `string` |  |
| `paymentDetailsReference` | `string` | This is a reference to your payment details, separate to your Bluefin Payment token reference |
| `serverTransactionID` | `string` | server transaction id |
| `status` | `string` | 3DS Internal status |
| `threeDSecureData` | `string` | Acs method base 64 encoded url and token |
| `threeDSecureId` | `string` | 3DSecure transaction id |

#### Example: Create

```ts
const three_d_secure_browser_init = await client.ThreeDSecureBrowserInit().create({
  account_id: 'example_account_id',
  expiry: 'example_expiry',
  pan: 'example_pan',
})
```


### TransactionDetail

Create an instance: `const transaction_detail = client.TransactionDetail()`

#### Operations

| Method | Description |
| --- | --- |
| `load(match)` | Load a single entity by match criteria. |
| `update(data)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `amounts` | `Record<string, any>` |  |
| `auth` | `Record<string, any>` |  |
| `card` | `Record<string, any>` | Details about the card used for the transaction |
| `customer` | `Record<string, any>` |  |
| `description` | `string` |  |
| `id` | `string` | Transaction id. |
| `items` | `any[]` |  |
| `level2` | `Record<string, any>` |  |
| `level3` | `Record<string, any>` |  |
| `overrides` | `Record<string, any>` |  |
| `shippingAddress` | `Record<string, any>` |  |
| `status` | `string` | The status of the transaction \| Status \| Description \| \| ------------- \| --------------------------------------------- \| \| `APPROVED` \| The transaction was approved \| \| `DECLINED` \| The transaction was declined \| \| `FAILED` \| ??? |
| `timestamp` | `string` |  |
| `trace` | `Record<string, any>` |  |

#### Example: Load

```ts
const transaction_detail = await client.TransactionDetail().load({ account_id: 'account_id', transaction_id: 'transaction_id' })
```


### TransactionMeta

Create an instance: `const transaction_meta = client.TransactionMeta()`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `customer` | `Record<string, any>` |  |
| `description` | `string` |  |
| `items` | `any[]` |  |
| `level2` | `Record<string, any>` |  |
| `level3` | `Record<string, any>` |  |
| `shippingAddress` | `Record<string, any>` |  |
| `trace` | `Record<string, any>` |  |

#### Example: Create

```ts
const transaction_meta = await client.TransactionMeta().create({
  account_id: 'example_account_id',
})
```


### Webhook

Create an instance: `const webhook = client.Webhook()`

#### Operations

| Method | Description |
| --- | --- |
| `list(match)` | List entities matching the criteria. |
| `load(match)` | Load a single entity by match criteria. |
| `create(data)` | Create a new entity with the given data. |
| `update(data)` | Update an existing entity. |
| `remove(match)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `event` | `string` |  |
| `id` | `string` |  |
| `url` | `string` | Where we should sent a notification about updates |

#### Example: Load

```ts
const webhook = await client.Webhook().load({ id: 'webhook_id', account_id: 'account_id' })
```

#### Example: List

```ts
const webhookList = await client.Webhook().list({ account_id: "example" })
```

#### Example: Create

```ts
const webhook = await client.Webhook().create({
  account_id: 'example_account_id',
  event: 'example_event',
  url: 'example_url',
})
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

Features are the extension mechanism. A feature is an object with a
`name`, an `init` method, and a method named after each pipeline stage
it hooks; each method receives the context. A feature passed in `extend`
is installed, and its hooks fire, only while it is active:
`feature.<name>.active` decides, and where the options do not set it, the
feature's own `active` flag does.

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

### Module structure

```
bluefin-payconex/
├── src/
│   ├── BluefinPayconexSDK.ts        # Main SDK class
│   ├── entity/             # Entity implementations
│   ├── feature/            # Feature implementations
│   └── utility/            # Utility functions
├── test/                   # Test suites
└── dist/                   # Compiled output
```

Import the SDK from the package root:

```ts
import { BluefinPayconexSDK } from '@voxgig-sdk/bluefin-payconex-sdk'
```

### Entity state

Entity instances are stateful. After a successful `load`, the entity
stores the returned data and match criteria internally. Subsequent
calls on the same instance can rely on this state.

```ts
const iframeinstance = client.IframeInstance()
await iframeinstance.load({ account_id: "example", id: "example_id", payment_iframe_id: "example" })

// iframeinstance.data() now returns the iframeinstance data from the last `load`
// iframeinstance.match() returns { id: "example_id" }
```

Call `make()` to create a fresh instance with the same configuration
but no stored state.

### Direct vs entity access

The entity interface handles URL construction, parameter placement,
and response parsing automatically. Use it for the operations each
entity declares.

The `direct` method gives full control over the HTTP request. Use it
for non-standard endpoints, bulk operations, or any path not modelled
as an entity. The `prepare` method is useful for debugging — it
shows exactly what `direct` would send.


## Full Reference

See [REFERENCE.md](REFERENCE.md) for complete API reference
documentation including all method signatures, entity field schemas,
and detailed usage examples.
