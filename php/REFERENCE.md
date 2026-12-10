# BluefinPayconex PHP SDK Reference

Complete API reference for the BluefinPayconex PHP SDK.


## BluefinPayconexSDK

### Constructor

```php
require_once __DIR__ . '/bluefinpayconex_sdk.php';

$client = new BluefinPayconexSDK($options);
```

Create a new SDK client instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `$options` | `array` | SDK configuration options. |
| `$options["apikey"]` | `string` | API key for authentication. |
| `$options["secret"]` | `string` | API secret for authentication. |
| `$options["base"]` | `string` | Base URL of the API server. |
| `$options["prefix"]` | `string` | URL path prefix prepended to all requests. |
| `$options["suffix"]` | `string` | URL path suffix appended to all requests. |
| `$options["headers"]` | `array` | Headers sent with every request. |
| `$options["params"]` | `array` | Defaults for the path and query parameters an operation declares, keyed by the model's name or the API's: used where the call and the entity give none, and for the placeholders of a direct request's path. A parameter no operation declares is never sent. |
| `$options["feature"]` | `array` | Feature activation flags. |
| `$options["extend"]` | `array` | Additional feature instances to load. |
| `$options["system"]` | `array` | System overrides, such as a custom fetch function. |
| `$options["tls"]` | `array` | Trust for the transport's TLS: `fingerprint`, the server certificate's SHA-256, bare or colon-paired, or `ca`, a PEM trusted as the authority. Verification stays on. |


### Servers

The API declares these servers. Pass a name from the table as the `server`
option to send each request to that server's URL. A `base` option wins over
it, and with neither the client uses the first server.

| Name | URL |
| --- | --- |
| `prod` | `https://api.payconex.net/` |
| `cert` | `https://api-cert.payconex.net` |


### Static Methods

#### `BluefinPayconexSDK::test($testopts = null, $sdkopts = null)`

Create a test client with mock features active. Both arguments may be `null`.

```php
$client = BluefinPayconexSDK::test();
```


### Instance Methods

#### `Account($data = null)`

Create a new `AccountEntity` instance. Pass `null` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `AccountUpdaterScheduleWithResult($data = null)`

Create a new `AccountUpdaterScheduleWithResultEntity` instance. Pass `null` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `AccountUpdaterSubscriptionWithResult($data = null)`

Create a new `AccountUpdaterSubscriptionWithResultEntity` instance. Pass `null` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `AccountUpdaterUpdate($data = null)`

Create a new `AccountUpdaterUpdateEntity` instance. Pass `null` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `ApiKey($data = null)`

Create a new `ApiKeyEntity` instance. Pass `null` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `ApiKeyScope($data = null)`

Create a new `ApiKeyScopeEntity` instance. Pass `null` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `ApplePayMerchantDetail($data = null)`

Create a new `ApplePayMerchantDetailEntity` instance. Pass `null` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `ApplePaySession($data = null)`

Create a new `ApplePaySessionEntity` instance. Pass `null` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `DynamicDescriptor($data = null)`

Create a new `DynamicDescriptorEntity` instance. Pass `null` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Iframe($data = null)`

Create a new `IframeEntity` instance. Pass `null` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `IframeInstance($data = null)`

Create a new `IframeInstanceEntity` instance. Pass `null` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `N3D($data = null)`

Create a new `N3DEntity` instance. Pass `null` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Record($data = null)`

Create a new `RecordEntity` instance. Pass `null` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Subscription($data = null)`

Create a new `SubscriptionEntity` instance. Pass `null` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `ThreeDSecureBrowserAuthenticate($data = null)`

Create a new `ThreeDSecureBrowserAuthenticateEntity` instance. Pass `null` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `ThreeDSecureBrowserInit($data = null)`

Create a new `ThreeDSecureBrowserInitEntity` instance. Pass `null` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `TransactionDetail($data = null)`

Create a new `TransactionDetailEntity` instance. Pass `null` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `TransactionMeta($data = null)`

Create a new `TransactionMetaEntity` instance. Pass `null` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Webhook($data = null)`

Create a new `WebhookEntity` instance. Pass `null` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `options_map(): array`

Return a deep copy of the current SDK options.

#### `get_utility(): BluefinPayconexUtility`

Return a copy of the SDK utility object.

#### `direct(array $fetchargs = []): array`

Make a direct HTTP request to any API endpoint. This is the raw-HTTP escape
hatch: it does **not** throw. It returns a result array
`["ok" => bool, "status" => int, "headers" => array, "data" => mixed, "text" => string]`, or
`["ok" => false, "err" => \Exception]` on failure. Branch on `$result["ok"]`.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `$fetchargs["path"]` | `string` | URL path with optional `{param}` placeholders. |
| `$fetchargs["method"]` | `string` | HTTP method (default: `"GET"`). |
| `$fetchargs["params"]` | `array` | Path parameter values for `{param}` substitution. |
| `$fetchargs["query"]` | `array` | Query string parameters. |
| `$fetchargs["headers"]` | `array` | Request headers (merged with defaults). |
| `$fetchargs["body"]` | `mixed` | Request body (arrays are JSON-serialized). |
| `$fetchargs["ctrl"]` | `array` | Control options. |

**Returns:** `array` — the result dict (see above); never throws.

#### `prepare(array $fetchargs = []): mixed`

Prepare a fetch definition without sending the request. Returns the
`$fetchdef` array. Throws on error.


---

## AccountEntity

```php
$account = $client->Account();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `string` | No |  |

### Common Methods

#### `data_get(): array`

Get the entity data. Returns a copy of the current data.

#### `data_set($data): void`

Set the entity data.

#### `match_get(): array`

Get the entity match criteria.

#### `match_set($match): void`

Set the entity match criteria.

#### `make(): AccountEntity`

Create a new `AccountEntity` instance with the same client and
options.

#### `get_name(): string`

Return the entity name.


---

## AccountUpdaterScheduleWithResultEntity

```php
$account_updater_schedule_with_result = $client->AccountUpdaterScheduleWithResult();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `createdAt` | `string` | Yes | When this record was created |
| `enabled` | `bool` | Yes | Whether this record is enabled or not |
| `expiry` | `string` | No | The card expiration of the record |
| `id` | `string` | Yes | The ID of this record |
| `mostRecentUpdate` | `array` | No |  |
| `token` | `string` | Yes | The token that can be used to fetch the real PAN to be updated |
| `type` | `string` | Yes | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `updatedAt` | `string` | Yes | When this record was updated |

### Operations

#### `list(?array $reqmatch = null, ?array $ctrl = null): mixed`

List entities matching the given criteria. The match must include `account_id`, `schedule_id`. Returns an array of entities, one per record, and throws on error.

```php
$results = $client->AccountUpdaterScheduleWithResult()->list(["account_id" => "example", "schedule_id" => "example"]);
```

### Common Methods

#### `data_get(): array`

Get the entity data. Returns a copy of the current data.

#### `data_set($data): void`

Set the entity data.

#### `match_get(): array`

Get the entity match criteria.

#### `match_set($match): void`

Set the entity match criteria.

#### `make(): AccountUpdaterScheduleWithResultEntity`

Create a new `AccountUpdaterScheduleWithResultEntity` instance with the same client and
options.

#### `get_name(): string`

Return the entity name.


---

## AccountUpdaterSubscriptionWithResultEntity

```php
$account_updater_subscription_with_result = $client->AccountUpdaterSubscriptionWithResult();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `account_updater_pan_updates` | `array` | No | Details about the subscription to create |
| `createdAt` | `string` | No | When this schedule was created |
| `enabled` | `bool` | No | Whether this schedule is enabled or not |
| `id` | `string` | No | The ID of the schedule |
| `periodDate` | `string` | No | The date that should be used to calculate when a schedule should run |
| `periodId` | `string` | No | How often a specified action should happen. |
| `records` | `array` | No |  |
| `responseFormat` | `string` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `string` | No | The ShieldConex template reference |
| `updatedAt` | `string` | No | When this record was last updated |

### Operations

#### `create(array $reqdata, ?array $ctrl = null): mixed`

Create a new entity with the given data. Returns the created entity and throws on error.

```php
$result = $client->AccountUpdaterSubscriptionWithResult()->create([
  "account_id" => "example_account_id", // string
  "subscription_id" => "example_subscription_id", // string
]);
```

### Common Methods

#### `data_get(): array`

Get the entity data. Returns a copy of the current data.

#### `data_set($data): void`

Set the entity data.

#### `match_get(): array`

Get the entity match criteria.

#### `match_set($match): void`

Set the entity match criteria.

#### `make(): AccountUpdaterSubscriptionWithResultEntity`

Create a new `AccountUpdaterSubscriptionWithResultEntity` instance with the same client and
options.

#### `get_name(): string`

Return the entity name.


---

## AccountUpdaterUpdateEntity

```php
$account_updater_update = $client->AccountUpdaterUpdate();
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
| `recurringSchedules` | `array` | No | The list of PayConex recurring schedules associated with this update |
| `status` | `string` | No | The status that was returned for a specific update request from the AccountUpdater Service. |
| `updateId` | `string` | No | The ID linking updates together |
| `updatedAt` | `string` | No | The time that the record was updated at |

### Operations

#### `list(?array $reqmatch = null, ?array $ctrl = null): mixed`

List entities matching the given criteria. The match must include `account_id`, `update_id`. Returns an array of entities, one per record, and throws on error.

```php
$results = $client->AccountUpdaterUpdate()->list(["account_id" => "example", "update_id" => "example"]);
```

### Common Methods

#### `data_get(): array`

Get the entity data. Returns a copy of the current data.

#### `data_set($data): void`

Set the entity data.

#### `match_get(): array`

Get the entity match criteria.

#### `match_set($match): void`

Set the entity match criteria.

#### `make(): AccountUpdaterUpdateEntity`

Create a new `AccountUpdaterUpdateEntity` instance with the same client and
options.

#### `get_name(): string`

Return the entity name.


---

## ApiKeyEntity

```php
$api_key = $client->ApiKey();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `accounts` | `array` | No |  |
| `enabled` | `bool` | No | Indicates if the key is enabled. |
| `expiresAt` | `string` | No | Timestamp at which point this API Key will expire. |
| `expiresIn` | `string` | No | How long this key should live for. |
| `id` | `string` | No | The ID of this APIKey |
| `label` | `string` | No | A word or short phrase that describes an API Key. |
| `methods` | `array` | No |  |
| `scopes` | `array` | No |  |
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

#### `list(?array $reqmatch = null, ?array $ctrl = null): mixed`

List entities matching the given criteria. The match must include `account_id`. Returns an array of entities, one per record, and throws on error.

```php
$results = $client->ApiKey()->list(["account_id" => "example"]);
```

#### `load(array $reqmatch, ?array $ctrl = null): mixed`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get()` reads, and throws on error.

```php
$result = $client->ApiKey()->load(["id" => "api_key_id", "account_id" => "account_id"]);
```

#### `create(array $reqdata, ?array $ctrl = null): mixed`

Create a new entity with the given data. Returns the created entity and throws on error.

```php
$result = $client->ApiKey()->create([
  "account_id" => "example_account_id", // string
  "label" => "example_label", // string
  "scopes" => [], // array
]);
```

#### `update(array $reqdata, ?array $ctrl = null): mixed`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and throws on error.

```php
$result = $client->ApiKey()->update([
  "id" => "api_key_id",
  "account_id" => "account_id",
  // Fields to update
]);
```

#### `remove(array $reqmatch, ?array $ctrl = null): mixed`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and throws on error.

```php
$result = $client->ApiKey()->remove(["id" => "api_key_id", "account_id" => "account_id"]);
```

### Common Methods

#### `data_get(): array`

Get the entity data. Returns a copy of the current data.

#### `data_set($data): void`

Set the entity data.

#### `match_get(): array`

Get the entity match criteria.

#### `match_set($match): void`

Set the entity match criteria.

#### `make(): ApiKeyEntity`

Create a new `ApiKeyEntity` instance with the same client and
options.

#### `get_name(): string`

Return the entity name.


---

## ApiKeyScopeEntity

```php
$api_key_scope = $client->ApiKeyScope();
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

#### `list(?array $reqmatch = null, ?array $ctrl = null): mixed`

List entities matching the given criteria (call with no argument to list all). Returns an array of entities, one per record, and throws on error.

```php
$results = $client->ApiKeyScope()->list();
```

### Common Methods

#### `data_get(): array`

Get the entity data. Returns a copy of the current data.

#### `data_set($data): void`

Set the entity data.

#### `match_get(): array`

Get the entity match criteria.

#### `match_set($match): void`

Set the entity match criteria.

#### `make(): ApiKeyScopeEntity`

Create a new `ApiKeyScopeEntity` instance with the same client and
options.

#### `get_name(): string`

Return the entity name.


---

## ApplePayMerchantDetailEntity

```php
$apple_pay_merchant_detail = $client->ApplePayMerchantDetail();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `domains` | `array` | Yes | The list of domains registered with ApplePay |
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

#### `load(array $reqmatch, ?array $ctrl = null): mixed`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get()` reads, and throws on error.

```php
$result = $client->ApplePayMerchantDetail()->load(["account_id" => 1]);
```

#### `create(array $reqdata, ?array $ctrl = null): mixed`

Create a new entity with the given data. Returns the created entity and throws on error.

```php
$result = $client->ApplePayMerchantDetail()->create([
  "account_id" => 1, // int
  "domains" => [], // array
]);
```

### Common Methods

#### `data_get(): array`

Get the entity data. Returns a copy of the current data.

#### `data_set($data): void`

Set the entity data.

#### `match_get(): array`

Get the entity match criteria.

#### `match_set($match): void`

Set the entity match criteria.

#### `make(): ApplePayMerchantDetailEntity`

Create a new `ApplePayMerchantDetailEntity` instance with the same client and
options.

#### `get_name(): string`

Return the entity name.


---

## ApplePaySessionEntity

```php
$apple_pay_session = $client->ApplePaySession();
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

#### `create(array $reqdata, ?array $ctrl = null): mixed`

Create a new entity with the given data. Returns the created entity and throws on error.

```php
$result = $client->ApplePaySession()->create([
  "account_id" => 1, // int
  "referrer" => "example_referrer", // string
]);
```

### Common Methods

#### `data_get(): array`

Get the entity data. Returns a copy of the current data.

#### `data_set($data): void`

Set the entity data.

#### `match_get(): array`

Get the entity match criteria.

#### `match_set($match): void`

Set the entity match criteria.

#### `make(): ApplePaySessionEntity`

Create a new `ApplePaySessionEntity` instance with the same client and
options.

#### `get_name(): string`

Return the entity name.


---

## DynamicDescriptorEntity

```php
$dynamic_descriptor = $client->DynamicDescriptor();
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

#### `list(?array $reqmatch = null, ?array $ctrl = null): mixed`

List entities matching the given criteria. The match must include `account_id`. Returns an array of entities, one per record, and throws on error.

```php
$results = $client->DynamicDescriptor()->list(["account_id" => "example"]);
```

#### `load(array $reqmatch, ?array $ctrl = null): mixed`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get()` reads, and throws on error.

```php
$result = $client->DynamicDescriptor()->load(["id" => "dynamic_descriptor_id", "account_id" => "account_id"]);
```

#### `create(array $reqdata, ?array $ctrl = null): mixed`

Create a new entity with the given data. Returns the created entity and throws on error.

```php
$result = $client->DynamicDescriptor()->create([
  "account_id" => "example_account_id", // string
  "city" => "example_city", // string
  "descriptor" => "example_descriptor", // string
  "name" => "example_name", // string
  "state" => "example_state", // string
]);
```

#### `update(array $reqdata, ?array $ctrl = null): mixed`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and throws on error.

```php
$result = $client->DynamicDescriptor()->update([
  "id" => "dynamic_descriptor_id",
  "account_id" => "account_id",
  // Fields to update
]);
```

#### `remove(array $reqmatch, ?array $ctrl = null): mixed`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and throws on error.

```php
$result = $client->DynamicDescriptor()->remove(["id" => "dynamic_descriptor_id", "account_id" => "account_id"]);
```

### Common Methods

#### `data_get(): array`

Get the entity data. Returns a copy of the current data.

#### `data_set($data): void`

Set the entity data.

#### `match_get(): array`

Get the entity match criteria.

#### `match_set($match): void`

Set the entity match criteria.

#### `make(): DynamicDescriptorEntity`

Create a new `DynamicDescriptorEntity` instance with the same client and
options.

#### `get_name(): string`

Return the entity name.


---

## IframeEntity

```php
$iframe = $client->Iframe();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `achSettings` | `array` | No |  |
| `allowedParentDomains` | `array` | Yes | Only load the iframe if the parent page's domain matches one of the values. |
| `allowedPaymentMethods` | `array` | Yes |  |
| `cardSettings` | `array` | No |  |
| `clickToPaySettings` | `array` | No | Settings for Click to Pay |
| `currency` | `string` | No |  |
| `id` | `string` | No |  |
| `label` | `string` | Yes | A word or short phrase that describes the iframe instance. |
| `language` | `string` | No | The language to render the payment form in |
| `timeout` | `float` | No | timeout in seconds |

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

#### `list(?array $reqmatch = null, ?array $ctrl = null): mixed`

List entities matching the given criteria. The match must include `account_id`. Returns an array of entities, one per record, and throws on error.

```php
$results = $client->Iframe()->list(["account_id" => "example"]);
```

#### `load(array $reqmatch, ?array $ctrl = null): mixed`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get()` reads, and throws on error.

```php
$result = $client->Iframe()->load(["account_id" => "account_id", "iframe_id" => "iframe_id"]);
```

#### `create(array $reqdata, ?array $ctrl = null): mixed`

Create a new entity with the given data. Returns the created entity and throws on error.

```php
$result = $client->Iframe()->create([
  "account_id" => "example_account_id", // string
  "allowedParentDomains" => [], // array
  "allowedPaymentMethods" => [], // array
  "label" => "example_label", // string
]);
```

#### `update(array $reqdata, ?array $ctrl = null): mixed`

Update an existing entity. Returns the updated entity and throws on error.

```php
$result = $client->Iframe()->update([
  "account_id" => "account_id",
  "iframe_id" => "iframe_id",
  // Fields to update
]);
```

#### `remove(array $reqmatch, ?array $ctrl = null): mixed`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and throws on error.

```php
$result = $client->Iframe()->remove(["account_id" => "account_id", "iframe_id" => "iframe_id"]);
```

### Common Methods

#### `data_get(): array`

Get the entity data. Returns a copy of the current data.

#### `data_set($data): void`

Set the entity data.

#### `match_get(): array`

Get the entity match criteria.

#### `match_set($match): void`

Set the entity match criteria.

#### `make(): IframeEntity`

Create a new `IframeEntity` instance with the same client and
options.

#### `get_name(): string`

Return the entity name.


---

## IframeInstanceEntity

```php
$iframe_instance = $client->IframeInstance();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `amount` | `string` | No | The amount that the payment iFrame is for |
| `currency` | `string` | No |  |
| `customer` | `array` | No |  |
| `id` | `string` | No |  |
| `initializeTransaction` | `bool` | No | Make a tranaction init in the background |
| `label` | `string` | Yes | A word or short phrase that describes the iframe instance. |
| `language` | `string` | No |  |
| `reference` | `string` | No | Merchant reference. |
| `timeout` | `float` | No | timeout in seconds |
| `tokens` | `array` | No |  |

### Operations

#### `load(array $reqmatch, ?array $ctrl = null): mixed`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get()` reads, and throws on error.

```php
$result = $client->IframeInstance()->load(["id" => "iframe_instance_id", "account_id" => "account_id", "payment_iframe_id" => "payment_iframe_id"]);
```

#### `create(array $reqdata, ?array $ctrl = null): mixed`

Create a new entity with the given data. Returns the created entity and throws on error.

```php
$result = $client->IframeInstance()->create([
  "account_id" => "example_account_id", // string
  "payment_iframe_id" => "example_payment_iframe_id", // string
  "label" => "example_label", // string
]);
```

### Common Methods

#### `data_get(): array`

Get the entity data. Returns a copy of the current data.

#### `data_set($data): void`

Set the entity data.

#### `match_get(): array`

Get the entity match criteria.

#### `match_set($match): void`

Set the entity match criteria.

#### `make(): IframeInstanceEntity`

Create a new `IframeInstanceEntity` instance with the same client and
options.

#### `get_name(): string`

Return the entity name.


---

## N3DEntity

```php
$n3_d = $client->N3D();
```

### Common Methods

#### `data_get(): array`

Get the entity data. Returns a copy of the current data.

#### `data_set($data): void`

Set the entity data.

#### `match_get(): array`

Get the entity match criteria.

#### `match_set($match): void`

Set the entity match criteria.

#### `make(): N3DEntity`

Create a new `N3DEntity` instance with the same client and
options.

#### `get_name(): string`

Return the entity name.


---

## RecordEntity

```php
$record = $client->Record();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `string` | No |  |

### Operations

#### `remove(array $reqmatch, ?array $ctrl = null): mixed`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and throws on error.

```php
$result = $client->Record()->remove(["id" => "record_id", "account_id" => "account_id", "subscription_id" => "subscription_id"]);
```

### Common Methods

#### `data_get(): array`

Get the entity data. Returns a copy of the current data.

#### `data_set($data): void`

Set the entity data.

#### `match_get(): array`

Get the entity match criteria.

#### `match_set($match): void`

Set the entity match criteria.

#### `make(): RecordEntity`

Create a new `RecordEntity` instance with the same client and
options.

#### `get_name(): string`

Return the entity name.


---

## SubscriptionEntity

```php
$subscription = $client->Subscription();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `createdAt` | `string` | No | When this schedule was created |
| `enabled` | `bool` | No | Whether this schedule is enabled or not |
| `id` | `string` | No | The ID of the schedule |
| `periodDate` | `string` | No | The date that should be used to calculate when a schedule should run |
| `periodId` | `string` | No | How often a specified action should happen. |
| `records` | `array` | No |  |
| `responseFormat` | `string` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `string` | No | The ShieldConex template reference |
| `updatedAt` | `string` | No | When this record was last updated |

### Operations

#### `load(array $reqmatch, ?array $ctrl = null): mixed`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get()` reads, and throws on error.

```php
$result = $client->Subscription()->load(["id" => "subscription_id", "account_id" => "account_id"]);
```

#### `update(array $reqdata, ?array $ctrl = null): mixed`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and throws on error.

```php
$result = $client->Subscription()->update([
  "id" => "subscription_id",
  "account_id" => "account_id",
  // Fields to update
]);
```

#### `remove(array $reqmatch, ?array $ctrl = null): mixed`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and throws on error.

```php
$result = $client->Subscription()->remove(["id" => "subscription_id", "account_id" => "account_id"]);
```

### Common Methods

#### `data_get(): array`

Get the entity data. Returns a copy of the current data.

#### `data_set($data): void`

Set the entity data.

#### `match_get(): array`

Get the entity match criteria.

#### `match_set($match): void`

Set the entity match criteria.

#### `make(): SubscriptionEntity`

Create a new `SubscriptionEntity` instance with the same client and
options.

#### `get_name(): string`

Return the entity name.


---

## ThreeDSecureBrowserAuthenticateEntity

```php
$three_d_secure_browser_authenticate = $client->ThreeDSecureBrowserAuthenticate();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `browser` | `array` | No |  |
| `card` | `array` | No |  |
| `challenge` | `array` | No |  |
| `customer` | `mixed` | No |  |
| `purchase` | `array` | No |  |
| `serverTransactionID` | `string` | No | server transaction id |
| `shipping` | `array` | No |  |
| `status` | `string` | No | 3DS Internal status |
| `threeDSecureChallengeIndicator` | `string` | No |  |
| `threeDSecureId` | `string` | No | 3DSecure transaction id |
| `trace` | `array` | No |  |

### Operations

#### `create(array $reqdata, ?array $ctrl = null): mixed`

Create a new entity with the given data. Returns the created entity and throws on error.

```php
$result = $client->ThreeDSecureBrowserAuthenticate()->create([
  "account_id" => "example_account_id", // string
  "resource_id" => "example_resource_id", // string
]);
```

### Common Methods

#### `data_get(): array`

Get the entity data. Returns a copy of the current data.

#### `data_set($data): void`

Set the entity data.

#### `match_get(): array`

Get the entity match criteria.

#### `match_set($match): void`

Set the entity match criteria.

#### `make(): ThreeDSecureBrowserAuthenticateEntity`

Create a new `ThreeDSecureBrowserAuthenticateEntity` instance with the same client and
options.

#### `get_name(): string`

Return the entity name.


---

## ThreeDSecureBrowserInitEntity

```php
$three_d_secure_browser_init = $client->ThreeDSecureBrowserInit();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `acsResultUrl` | `mixed` | No | acs result checker url |
| `acsUrl` | `mixed` | No | acs url |
| `cvv` | `string` | No |  |
| `expiry` | `string` | Yes | The expiration date of the card |
| `pan` | `string` | Yes |  |
| `paymentDetailsReference` | `string` | No | This is a reference to your payment details, separate to your Bluefin Payment token reference |
| `serverTransactionID` | `string` | No | server transaction id |
| `status` | `string` | No | 3DS Internal status |
| `threeDSecureData` | `string` | No | Acs method base 64 encoded url and token |
| `threeDSecureId` | `string` | No | 3DSecure transaction id |

### Operations

#### `create(array $reqdata, ?array $ctrl = null): mixed`

Create a new entity with the given data. Returns the created entity and throws on error.

```php
$result = $client->ThreeDSecureBrowserInit()->create([
  "account_id" => "example_account_id", // string
  "expiry" => "example_expiry", // string
  "pan" => "example_pan", // string
]);
```

### Common Methods

#### `data_get(): array`

Get the entity data. Returns a copy of the current data.

#### `data_set($data): void`

Set the entity data.

#### `match_get(): array`

Get the entity match criteria.

#### `match_set($match): void`

Set the entity match criteria.

#### `make(): ThreeDSecureBrowserInitEntity`

Create a new `ThreeDSecureBrowserInitEntity` instance with the same client and
options.

#### `get_name(): string`

Return the entity name.


---

## TransactionDetailEntity

```php
$transaction_detail = $client->TransactionDetail();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `amounts` | `array` | No |  |
| `auth` | `array` | No |  |
| `card` | `array` | No | Details about the card used for the transaction |
| `customer` | `array` | No |  |
| `description` | `string` | No |  |
| `id` | `string` | No | Transaction id. |
| `items` | `array` | No |  |
| `level2` | `array` | No |  |
| `level3` | `array` | No |  |
| `overrides` | `array` | No |  |
| `shippingAddress` | `array` | No |  |
| `status` | `string` | Yes | The status of the transaction \| Status \| Description \| \| ------------- \| --------------------------------------------- \| \| `APPROVED` \| The transaction was approved \| \| `DECLINED` \| The transaction was declined \| \| `FAILED` \| ??? |
| `timestamp` | `string` | No |  |
| `trace` | `array` | No |  |

### Operations

#### `load(array $reqmatch, ?array $ctrl = null): mixed`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get()` reads, and throws on error.

```php
$result = $client->TransactionDetail()->load(["account_id" => "account_id", "transaction_id" => "transaction_id"]);
```

#### `update(array $reqdata, ?array $ctrl = null): mixed`

Update an existing entity. Returns the updated entity and throws on error.

```php
$result = $client->TransactionDetail()->update([
  "account_id" => "account_id",
  "transaction_id" => "transaction_id",
  // Fields to update
]);
```

### Common Methods

#### `data_get(): array`

Get the entity data. Returns a copy of the current data.

#### `data_set($data): void`

Set the entity data.

#### `match_get(): array`

Get the entity match criteria.

#### `match_set($match): void`

Set the entity match criteria.

#### `make(): TransactionDetailEntity`

Create a new `TransactionDetailEntity` instance with the same client and
options.

#### `get_name(): string`

Return the entity name.


---

## TransactionMetaEntity

```php
$transaction_meta = $client->TransactionMeta();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `customer` | `array` | No |  |
| `description` | `string` | No |  |
| `items` | `array` | No |  |
| `level2` | `array` | No |  |
| `level3` | `array` | No |  |
| `shippingAddress` | `array` | No |  |
| `trace` | `array` | No |  |

### Operations

#### `create(array $reqdata, ?array $ctrl = null): mixed`

Create a new entity with the given data. Returns the created entity and throws on error.

```php
$result = $client->TransactionMeta()->create([
  "account_id" => "example_account_id", // string
]);
```

### Common Methods

#### `data_get(): array`

Get the entity data. Returns a copy of the current data.

#### `data_set($data): void`

Set the entity data.

#### `match_get(): array`

Get the entity match criteria.

#### `match_set($match): void`

Set the entity match criteria.

#### `make(): TransactionMetaEntity`

Create a new `TransactionMetaEntity` instance with the same client and
options.

#### `get_name(): string`

Return the entity name.


---

## WebhookEntity

```php
$webhook = $client->Webhook();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `event` | `string` | Yes |  |
| `id` | `string` | No |  |
| `url` | `string` | Yes | Where we should sent a notification about updates |

### Operations

#### `list(?array $reqmatch = null, ?array $ctrl = null): mixed`

List entities matching the given criteria. The match must include `account_id`. Returns an array of entities, one per record, and throws on error.

```php
$results = $client->Webhook()->list(["account_id" => "example"]);
```

#### `load(array $reqmatch, ?array $ctrl = null): mixed`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get()` reads, and throws on error.

```php
$result = $client->Webhook()->load(["id" => "webhook_id", "account_id" => "account_id"]);
```

#### `create(array $reqdata, ?array $ctrl = null): mixed`

Create a new entity with the given data. Returns the created entity and throws on error.

```php
$result = $client->Webhook()->create([
  "account_id" => "example_account_id", // string
  "event" => "example_event", // string
  "url" => "example_url", // string
]);
```

#### `update(array $reqdata, ?array $ctrl = null): mixed`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and throws on error.

```php
$result = $client->Webhook()->update([
  "id" => "webhook_id",
  "account_id" => "account_id",
  // Fields to update
]);
```

#### `remove(array $reqmatch, ?array $ctrl = null): mixed`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and throws on error.

```php
$result = $client->Webhook()->remove(["id" => "webhook_id", "account_id" => "account_id"]);
```

### Common Methods

#### `data_get(): array`

Get the entity data. Returns a copy of the current data.

#### `data_set($data): void`

Set the entity data.

#### `match_get(): array`

Get the entity match criteria.

#### `match_set($match): void`

Set the entity match criteria.

#### `make(): WebhookEntity`

Create a new `WebhookEntity` instance with the same client and
options.

#### `get_name(): string`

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

```php
$client = new BluefinPayconexSDK([
  "feature" => [
    "audit" => ["active" => true],
    "clienttrack" => ["active" => true],
    "debug" => ["active" => true],
    "hmac" => ["active" => true],
    "idempotency" => ["active" => true],
    "log" => ["active" => true],
    "metrics" => ["active" => true],
    "paging" => ["active" => true],
    "ratelimit" => ["active" => true],
    "retry" => ["active" => true],
    "telemetry" => ["active" => true],
    "test" => ["active" => true],
    "timeout" => ["active" => true],
  ],
]);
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

