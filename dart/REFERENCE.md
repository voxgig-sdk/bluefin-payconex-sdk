# BluefinPayconex Dart SDK Reference

Complete API reference for the BluefinPayconex Dart SDK.

## BluefinPayconexSDK

### Constructor

```dart
import 'package:bluefin_payconex_sdk/BluefinPayconexSDK.dart';

final client = BluefinPayconexSDK(options);
```

Create a new SDK client instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `options` | `Map` | SDK configuration options. |
| `options['apikey']` | `String` | API key for authentication. |
| `options['secret']` | `String` | API secret for authentication. |
| `options['base']` | `String` | Base URL of the API server. |
| `options['prefix']` | `String` | URL path prefix prepended to all requests. |
| `options['suffix']` | `String` | URL path suffix appended to all requests. |
| `options['headers']` | `Map` | Headers sent with every request. |
| `options['params']` | `Map` | Defaults for the path and query parameters an operation declares, keyed by the model's name or the API's: used where the call and the entity give none, and for the placeholders of a direct request's path. A parameter no operation declares is never sent. |
| `options['feature']` | `Map` | Feature activation flags. |
| `options['extend']` | `List` | Additional feature instances to load. |
| `options['system']` | `Map` | System overrides, such as a custom fetch function. |
| `options['tls']` | `Map` | Trust for the transport's TLS: `fingerprint`, the server certificate's SHA-256, bare or colon-paired, or `ca`, a PEM trusted as the authority. Verification stays on. |


### Static Methods

#### `BluefinPayconexSDK.test([testopts, sdkopts])`

Create a test client with mock features active. Both arguments may be `null`.

```dart
final client = BluefinPayconexSDK.test();
```


### Instance Methods

#### `Account([entopts])`

Create a new `AccountEntity` instance. Pass no argument for no initial data.

#### `AccountUpdaterScheduleWithResult([entopts])`

Create a new `AccountUpdaterScheduleWithResultEntity` instance. Pass no argument for no initial data.

#### `AccountUpdaterSubscriptionWithResult([entopts])`

Create a new `AccountUpdaterSubscriptionWithResultEntity` instance. Pass no argument for no initial data.

#### `AccountUpdaterUpdate([entopts])`

Create a new `AccountUpdaterUpdateEntity` instance. Pass no argument for no initial data.

#### `ApiKey([entopts])`

Create a new `ApiKeyEntity` instance. Pass no argument for no initial data.

#### `ApiKeyScope([entopts])`

Create a new `ApiKeyScopeEntity` instance. Pass no argument for no initial data.

#### `ApplePayMerchantDetail([entopts])`

Create a new `ApplePayMerchantDetailEntity` instance. Pass no argument for no initial data.

#### `ApplePaySession([entopts])`

Create a new `ApplePaySessionEntity` instance. Pass no argument for no initial data.

#### `DynamicDescriptor([entopts])`

Create a new `DynamicDescriptorEntity` instance. Pass no argument for no initial data.

#### `Iframe([entopts])`

Create a new `IframeEntity` instance. Pass no argument for no initial data.

#### `IframeInstance([entopts])`

Create a new `IframeInstanceEntity` instance. Pass no argument for no initial data.

#### `N3D([entopts])`

Create a new `N3DEntity` instance. Pass no argument for no initial data.

#### `Record([entopts])`

Create a new `RecordEntity` instance. Pass no argument for no initial data.

#### `Subscription([entopts])`

Create a new `SubscriptionEntity` instance. Pass no argument for no initial data.

#### `ThreeDSecureBrowserAuthenticate([entopts])`

Create a new `ThreeDSecureBrowserAuthenticateEntity` instance. Pass no argument for no initial data.

#### `ThreeDSecureBrowserInit([entopts])`

Create a new `ThreeDSecureBrowserInitEntity` instance. Pass no argument for no initial data.

#### `TransactionDetail([entopts])`

Create a new `TransactionDetailEntity` instance. Pass no argument for no initial data.

#### `TransactionMeta([entopts])`

Create a new `TransactionMetaEntity` instance. Pass no argument for no initial data.

#### `Webhook([entopts])`

Create a new `WebhookEntity` instance. Pass no argument for no initial data.

#### `options() -> Map`

Return a deep copy of the current SDK options.

#### `utility() -> Utility`

Return the SDK utility object.

#### `direct([fetchargs]) -> Future<Map>`

Make a direct HTTP request to any API endpoint. Returns a result `Map` with `ok`, `status`, `headers`, `data`, and `text` (or `err` on failure). This escape hatch never throws — branch on `result['ok']`.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `fetchargs['path']` | `String` | URL path with optional `{param}` placeholders. |
| `fetchargs['method']` | `String` | HTTP method (default: `'GET'`). |
| `fetchargs['params']` | `Map` | Path parameter values. |
| `fetchargs['query']` | `Map` | Query string parameters. |
| `fetchargs['headers']` | `Map` | Request headers (merged with defaults). |
| `fetchargs['body']` | `dynamic` | Request body (maps are JSON-serialized). |

**Returns:** `Future<Map>`

#### `prepare([fetchargs]) -> Future`

Prepare a fetch definition without sending. Returns the `fetchdef` (or an error value on failure).


---

## AccountEntity

```dart
final account = client.Account();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `String` | No |  |

### Common Methods

#### `data([d]) -> Map`

Get the entity data, or set it when passed an argument.

#### `match([m]) -> Map`

Get the entity match criteria, or set it when passed an argument.

#### `make() -> Entity`

Create a new `AccountEntity` instance with the same options.

#### `entopts() -> Map`

Return the entity options.


---

## AccountUpdaterScheduleWithResultEntity

```dart
final account_updater_schedule_with_result = client.AccountUpdaterScheduleWithResult();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `createdAt` | `String` | Yes | When this record was created |
| `enabled` | `bool` | Yes | Whether this record is enabled or not |
| `expiry` | `String` | No | The card expiration of the record |
| `id` | `String` | Yes | The ID of this record |
| `mostRecentUpdate` | `Map<String, dynamic>` | No |  |
| `token` | `String` | Yes | The token that can be used to fetch the real PAN to be updated |
| `type` | `String` | Yes | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `updatedAt` | `String` | Yes | When this record was updated |

### Operations

#### `list([reqmatch, ctrl]) -> Future<List>`

List entities matching the given criteria. The match must include `account_id`, `schedule_id`. Returns a list of entities, one per record, and throws on error.

```dart
final results = await client.AccountUpdaterScheduleWithResult().list({'account_id': 'example', 'schedule_id': 'example'});
for (final account_updater_schedule_with_result in results) {
  print(account_updater_schedule_with_result.data());
}
```

### Common Methods

#### `data([d]) -> Map`

Get the entity data, or set it when passed an argument.

#### `match([m]) -> Map`

Get the entity match criteria, or set it when passed an argument.

#### `make() -> Entity`

Create a new `AccountUpdaterScheduleWithResultEntity` instance with the same options.

#### `entopts() -> Map`

Return the entity options.


---

## AccountUpdaterSubscriptionWithResultEntity

```dart
final account_updater_subscription_with_result = client.AccountUpdaterSubscriptionWithResult();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `account_updater_pan_updates` | `List<dynamic>` | No | Details about the subscription to create |
| `createdAt` | `String` | No | When this schedule was created |
| `enabled` | `bool` | No | Whether this schedule is enabled or not |
| `id` | `String` | No | The ID of the schedule |
| `periodDate` | `String` | No | The date that should be used to calculate when a schedule should run |
| `periodId` | `String` | No | How often a specified action should happen. |
| `records` | `List<dynamic>` | No |  |
| `responseFormat` | `String` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `String` | No | The ShieldConex template reference |
| `updatedAt` | `String` | No | When this record was last updated |

### Operations

#### `create(reqdata, [ctrl]) -> Future<dynamic>`

Create a new entity with the given data. Returns the created entity and throws on error.

```dart
final result = await client.AccountUpdaterSubscriptionWithResult().create({
  'account_id': 'example_account_id',  // String
  'subscription_id': 'example_subscription_id',  // String
});
```

### Common Methods

#### `data([d]) -> Map`

Get the entity data, or set it when passed an argument.

#### `match([m]) -> Map`

Get the entity match criteria, or set it when passed an argument.

#### `make() -> Entity`

Create a new `AccountUpdaterSubscriptionWithResultEntity` instance with the same options.

#### `entopts() -> Map`

Return the entity options.


---

## AccountUpdaterUpdateEntity

```dart
final account_updater_update = client.AccountUpdaterUpdate();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `accountUpdaterScheduleRecordId` | `String` | No | The Account Updater Schedule record associated with this update |
| `format` | `String` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `id` | `String` | No | The ID of this specific update |
| `newExpiry` | `String` | No | The new expiry that was fetched from the Account Updater |
| `newToken` | `String` | No | The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, or a raw PAN, depending on the requested format) |
| `oldExpiry` | `String` | No | The old expiry from before the update happened |
| `oldToken` | `String` | No | The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, depending on how the schedule was created) |
| `recurringSchedules` | `List<dynamic>` | No | The list of PayConex recurring schedules associated with this update |
| `status` | `String` | No | The status that was returned for a specific update request from the AccountUpdater Service. |
| `updateId` | `String` | No | The ID linking updates together |
| `updatedAt` | `String` | No | The time that the record was updated at |

### Operations

#### `list([reqmatch, ctrl]) -> Future<List>`

List entities matching the given criteria. The match must include `account_id`, `update_id`. Returns a list of entities, one per record, and throws on error.

```dart
final results = await client.AccountUpdaterUpdate().list({'account_id': 'example', 'update_id': 'example'});
for (final account_updater_update in results) {
  print(account_updater_update.data());
}
```

### Common Methods

#### `data([d]) -> Map`

Get the entity data, or set it when passed an argument.

#### `match([m]) -> Map`

Get the entity match criteria, or set it when passed an argument.

#### `make() -> Entity`

Create a new `AccountUpdaterUpdateEntity` instance with the same options.

#### `entopts() -> Map`

Return the entity options.


---

## ApiKeyEntity

```dart
final api_key = client.ApiKey();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `accounts` | `List<dynamic>` | No |  |
| `enabled` | `bool` | No | Indicates if the key is enabled. |
| `expiresAt` | `String` | No | Timestamp at which point this API Key will expire. |
| `expiresIn` | `String` | No | How long this key should live for. |
| `id` | `String` | No | The ID of this APIKey |
| `label` | `String` | No | A word or short phrase that describes an API Key. |
| `methods` | `List<dynamic>` | No |  |
| `scopes` | `List<dynamic>` | No |  |
| `secret` | `String` | No | Secret Key. |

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

#### `list([reqmatch, ctrl]) -> Future<List>`

List entities matching the given criteria. The match must include `account_id`. Returns a list of entities, one per record, and throws on error.

```dart
final results = await client.ApiKey().list({'account_id': 'example'});
for (final api_key in results) {
  print(api_key.data());
}
```

#### `load(reqmatch, [ctrl]) -> Future<dynamic>`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, and throws on error.

```dart
final result = await client.ApiKey().load({'id': 'api_key_id', 'account_id': 'account_id'});
```

#### `create(reqdata, [ctrl]) -> Future<dynamic>`

Create a new entity with the given data. Returns the created entity and throws on error.

```dart
final result = await client.ApiKey().create({
  'account_id': 'example_account_id',  // String
  'label': 'example_label',  // String
  'scopes': <dynamic>[],  // List<dynamic>
});
```

#### `update(reqdata, [ctrl]) -> Future<dynamic>`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and throws on error.

```dart
final result = await client.ApiKey().update({
  'id': 'api_key_id',
  'account_id': 'account_id',
  // Fields to update
});
```

#### `remove(reqmatch, [ctrl]) -> Future<dynamic>`

Remove the entity matching the given criteria. Returns the entity, marked as deleted (`deleted()`); it keeps the data it held. Throws on error.

```dart
final result = await client.ApiKey().remove({'id': 'api_key_id', 'account_id': 'account_id'});
```

### Common Methods

#### `data([d]) -> Map`

Get the entity data, or set it when passed an argument.

#### `match([m]) -> Map`

Get the entity match criteria, or set it when passed an argument.

#### `make() -> Entity`

Create a new `ApiKeyEntity` instance with the same options.

#### `entopts() -> Map`

Return the entity options.


---

## ApiKeyScopeEntity

```dart
final api_key_scope = client.ApiKeyScope();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `category` | `String` | No | Scoped category |
| `description` | `String` | No | A short description for the scope |
| `enabled` | `bool` | No | Indicates if the scope is enabled. |
| `level` | `int` | No | The scopes level. |
| `scope` | `String` | No | \| **Scope** \| **Description** \| \|---------------------------------------\|------------------------------------\| \| `pcx:account_updater:results:read` \|View Account Updater results \| \| `pcx:account_updater:schedules:create` \|Create an… |

### Operations

#### `list([reqmatch, ctrl]) -> Future<List>`

List entities matching the given criteria. The match is optional — call `list()` with no argument to list all records. Returns a list of entities, one per record, and throws on error.

```dart
final results = await client.ApiKeyScope().list();
for (final api_key_scope in results) {
  print(api_key_scope.data());
}
```

### Common Methods

#### `data([d]) -> Map`

Get the entity data, or set it when passed an argument.

#### `match([m]) -> Map`

Get the entity match criteria, or set it when passed an argument.

#### `make() -> Entity`

Create a new `ApiKeyScopeEntity` instance with the same options.

#### `entopts() -> Map`

Return the entity options.


---

## ApplePayMerchantDetailEntity

```dart
final apple_pay_merchant_detail = client.ApplePayMerchantDetail();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `domains` | `List<dynamic>` | Yes | The list of domains registered with ApplePay |
| `merchantUrl` | `String` | Yes | The Merchant URL |
| `partnerMerchantName` | `String` | No | The display name of the merchant |
| `payconexAccountId` | `String` | Yes | The Account ID of the account that made the request |

### Field Usage by Operation

| Field | load | create |
| --- | --- | --- |
| `domains` | - | - |
| `merchantUrl` | - | Yes |
| `partnerMerchantName` | - | - |
| `payconexAccountId` | - | - |

### Operations

#### `load(reqmatch, [ctrl]) -> Future<dynamic>`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, and throws on error.

```dart
final result = await client.ApplePayMerchantDetail().load({'account_id': 1});
```

#### `create(reqdata, [ctrl]) -> Future<dynamic>`

Create a new entity with the given data. Returns the created entity and throws on error.

```dart
final result = await client.ApplePayMerchantDetail().create({
  'account_id': 1,  // int
  'domains': <dynamic>[],  // List<dynamic>
});
```

### Common Methods

#### `data([d]) -> Map`

Get the entity data, or set it when passed an argument.

#### `match([m]) -> Map`

Get the entity match criteria, or set it when passed an argument.

#### `make() -> Entity`

Create a new `ApplePayMerchantDetailEntity` instance with the same options.

#### `entopts() -> Map`

Return the entity options.


---

## ApplePaySessionEntity

```dart
final apple_pay_session = client.ApplePaySession();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `displayName` | `String` | No | The name that will be printed on the button |
| `display_name` | `String` | No | The name to be displayed on the payment sheet |
| `domainName` | `String` | No | The domain that requested the payment session |
| `epochTimestamp` | `int` | No | The timestamp for when the session was requested |
| `expiresAt` | `int` | No | When the session expires |
| `merchantIdentifier` | `String` | No | The Base64 representation of the merhchant identifier |
| `merchantSessionIdentifier` | `String` | No | The identifier for the current session |
| `nonce` | `int` | No | A unique nonce |
| `operationalAnalyticsIdentifier` | `String` | No | Identifier for Apple Analytics |
| `referrer` | `String` | Yes | The domain that the button will be loaded on |
| `retries` | `int` | No | The number of retries |
| `signature` | `String` | No | The signature returned by Apple |

### Operations

#### `create(reqdata, [ctrl]) -> Future<dynamic>`

Create a new entity with the given data. Returns the created entity and throws on error.

```dart
final result = await client.ApplePaySession().create({
  'account_id': 1,  // int
  'referrer': 'example_referrer',  // String
});
```

### Common Methods

#### `data([d]) -> Map`

Get the entity data, or set it when passed an argument.

#### `match([m]) -> Map`

Get the entity match criteria, or set it when passed an argument.

#### `make() -> Entity`

Create a new `ApplePaySessionEntity` instance with the same options.

#### `entopts() -> Map`

Return the entity options.


---

## DynamicDescriptorEntity

```dart
final dynamic_descriptor = client.DynamicDescriptor();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `city` | `String` | No | City for the dynamic descriptor |
| `descriptor` | `String` | No | Descriptor content |
| `id` | `String` | No | The Alphanumeric ID of the dynamic descriptor |
| `name` | `String` | No | Name of the dynamic descriptor |
| `state` | `String` | No |  |

### Field Usage by Operation

| Field | load | list | create | update | remove |
| --- | --- | --- | --- | --- | --- |
| `city` | - | - | Yes | - | - |
| `descriptor` | - | - | Yes | - | - |
| `id` | - | - | - | - | - |
| `name` | - | - | Yes | - | - |
| `state` | - | - | Yes | - | - |

### Operations

#### `list([reqmatch, ctrl]) -> Future<List>`

List entities matching the given criteria. The match must include `account_id`. Returns a list of entities, one per record, and throws on error.

```dart
final results = await client.DynamicDescriptor().list({'account_id': 'example'});
for (final dynamic_descriptor in results) {
  print(dynamic_descriptor.data());
}
```

#### `load(reqmatch, [ctrl]) -> Future<dynamic>`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, and throws on error.

```dart
final result = await client.DynamicDescriptor().load({'id': 'dynamic_descriptor_id', 'account_id': 'account_id'});
```

#### `create(reqdata, [ctrl]) -> Future<dynamic>`

Create a new entity with the given data. Returns the created entity and throws on error.

```dart
final result = await client.DynamicDescriptor().create({
  'account_id': 'example_account_id',  // String
  'city': 'example_city',  // String
  'descriptor': 'example_descriptor',  // String
  'name': 'example_name',  // String
  'state': 'example_state',  // String
});
```

#### `update(reqdata, [ctrl]) -> Future<dynamic>`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and throws on error.

```dart
final result = await client.DynamicDescriptor().update({
  'id': 'dynamic_descriptor_id',
  'account_id': 'account_id',
  // Fields to update
});
```

#### `remove(reqmatch, [ctrl]) -> Future<dynamic>`

Remove the entity matching the given criteria. Returns the entity, marked as deleted (`deleted()`); it keeps the data it held. Throws on error.

```dart
final result = await client.DynamicDescriptor().remove({'id': 'dynamic_descriptor_id', 'account_id': 'account_id'});
```

### Common Methods

#### `data([d]) -> Map`

Get the entity data, or set it when passed an argument.

#### `match([m]) -> Map`

Get the entity match criteria, or set it when passed an argument.

#### `make() -> Entity`

Create a new `DynamicDescriptorEntity` instance with the same options.

#### `entopts() -> Map`

Return the entity options.


---

## IframeEntity

```dart
final iframe = client.Iframe();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `achSettings` | `Map<String, dynamic>` | No |  |
| `allowedParentDomains` | `List<dynamic>` | Yes | Only load the iframe if the parent page's domain matches one of the values. |
| `allowedPaymentMethods` | `List<dynamic>` | Yes |  |
| `cardSettings` | `Map<String, dynamic>` | No |  |
| `clickToPaySettings` | `Map<String, dynamic>` | No | Settings for Click to Pay |
| `currency` | `String` | No |  |
| `id` | `String` | No |  |
| `label` | `String` | Yes | A word or short phrase that describes the iframe instance. |
| `language` | `String` | No | The language to render the payment form in |
| `timeout` | `num` | No | timeout in seconds |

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

#### `list([reqmatch, ctrl]) -> Future<List>`

List entities matching the given criteria. The match must include `account_id`. Returns a list of entities, one per record, and throws on error.

```dart
final results = await client.Iframe().list({'account_id': 'example'});
for (final iframe in results) {
  print(iframe.data());
}
```

#### `load(reqmatch, [ctrl]) -> Future<dynamic>`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, and throws on error.

```dart
final result = await client.Iframe().load({'account_id': 'account_id', 'iframe_id': 'iframe_id'});
```

#### `create(reqdata, [ctrl]) -> Future<dynamic>`

Create a new entity with the given data. Returns the created entity and throws on error.

```dart
final result = await client.Iframe().create({
  'account_id': 'example_account_id',  // String
  'allowedParentDomains': <dynamic>[],  // List<dynamic>
  'allowedPaymentMethods': <dynamic>[],  // List<dynamic>
  'label': 'example_label',  // String
});
```

#### `update(reqdata, [ctrl]) -> Future<dynamic>`

Update an existing entity. Returns the updated entity and throws on error.

```dart
final result = await client.Iframe().update({
  'account_id': 'account_id',
  'iframe_id': 'iframe_id',
  // Fields to update
});
```

#### `remove(reqmatch, [ctrl]) -> Future<dynamic>`

Remove the entity matching the given criteria. Returns the entity, marked as deleted (`deleted()`); it keeps the data it held. Throws on error.

```dart
final result = await client.Iframe().remove({'account_id': 'account_id', 'iframe_id': 'iframe_id'});
```

### Common Methods

#### `data([d]) -> Map`

Get the entity data, or set it when passed an argument.

#### `match([m]) -> Map`

Get the entity match criteria, or set it when passed an argument.

#### `make() -> Entity`

Create a new `IframeEntity` instance with the same options.

#### `entopts() -> Map`

Return the entity options.


---

## IframeInstanceEntity

```dart
final iframe_instance = client.IframeInstance();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `amount` | `String` | No | The amount that the payment iFrame is for |
| `currency` | `String` | No |  |
| `customer` | `Map<String, dynamic>` | No |  |
| `id` | `String` | No |  |
| `initializeTransaction` | `bool` | No | Make a tranaction init in the background |
| `label` | `String` | Yes | A word or short phrase that describes the iframe instance. |
| `language` | `String` | No |  |
| `reference` | `String` | No | Merchant reference. |
| `timeout` | `num` | No | timeout in seconds |
| `tokens` | `List<dynamic>` | No |  |

### Operations

#### `load(reqmatch, [ctrl]) -> Future<dynamic>`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, and throws on error.

```dart
final result = await client.IframeInstance().load({'id': 'iframe_instance_id', 'account_id': 'account_id', 'payment_iframe_id': 'payment_iframe_id'});
```

#### `create(reqdata, [ctrl]) -> Future<dynamic>`

Create a new entity with the given data. Returns the created entity and throws on error.

```dart
final result = await client.IframeInstance().create({
  'account_id': 'example_account_id',  // String
  'payment_iframe_id': 'example_payment_iframe_id',  // String
  'label': 'example_label',  // String
});
```

### Common Methods

#### `data([d]) -> Map`

Get the entity data, or set it when passed an argument.

#### `match([m]) -> Map`

Get the entity match criteria, or set it when passed an argument.

#### `make() -> Entity`

Create a new `IframeInstanceEntity` instance with the same options.

#### `entopts() -> Map`

Return the entity options.


---

## N3DEntity

```dart
final n3_d = client.N3D();
```

### Common Methods

#### `data([d]) -> Map`

Get the entity data, or set it when passed an argument.

#### `match([m]) -> Map`

Get the entity match criteria, or set it when passed an argument.

#### `make() -> Entity`

Create a new `N3DEntity` instance with the same options.

#### `entopts() -> Map`

Return the entity options.


---

## RecordEntity

```dart
final record = client.Record();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `String` | No |  |

### Operations

#### `remove(reqmatch, [ctrl]) -> Future<dynamic>`

Remove the entity matching the given criteria. Returns the entity, marked as deleted (`deleted()`); it keeps the data it held. Throws on error.

```dart
final result = await client.Record().remove({'id': 'record_id', 'account_id': 'account_id', 'subscription_id': 'subscription_id'});
```

### Common Methods

#### `data([d]) -> Map`

Get the entity data, or set it when passed an argument.

#### `match([m]) -> Map`

Get the entity match criteria, or set it when passed an argument.

#### `make() -> Entity`

Create a new `RecordEntity` instance with the same options.

#### `entopts() -> Map`

Return the entity options.


---

## SubscriptionEntity

```dart
final subscription = client.Subscription();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `createdAt` | `String` | No | When this schedule was created |
| `enabled` | `bool` | No | Whether this schedule is enabled or not |
| `id` | `String` | No | The ID of the schedule |
| `periodDate` | `String` | No | The date that should be used to calculate when a schedule should run |
| `periodId` | `String` | No | How often a specified action should happen. |
| `records` | `List<dynamic>` | No |  |
| `responseFormat` | `String` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `String` | No | The ShieldConex template reference |
| `updatedAt` | `String` | No | When this record was last updated |

### Operations

#### `load(reqmatch, [ctrl]) -> Future<dynamic>`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, and throws on error.

```dart
final result = await client.Subscription().load({'id': 'subscription_id', 'account_id': 'account_id'});
```

#### `update(reqdata, [ctrl]) -> Future<dynamic>`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and throws on error.

```dart
final result = await client.Subscription().update({
  'id': 'subscription_id',
  'account_id': 'account_id',
  // Fields to update
});
```

#### `remove(reqmatch, [ctrl]) -> Future<dynamic>`

Remove the entity matching the given criteria. Returns the entity, marked as deleted (`deleted()`); it keeps the data it held. Throws on error.

```dart
final result = await client.Subscription().remove({'id': 'subscription_id', 'account_id': 'account_id'});
```

### Common Methods

#### `data([d]) -> Map`

Get the entity data, or set it when passed an argument.

#### `match([m]) -> Map`

Get the entity match criteria, or set it when passed an argument.

#### `make() -> Entity`

Create a new `SubscriptionEntity` instance with the same options.

#### `entopts() -> Map`

Return the entity options.


---

## ThreeDSecureBrowserAuthenticateEntity

```dart
final three_d_secure_browser_authenticate = client.ThreeDSecureBrowserAuthenticate();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `browser` | `Map<String, dynamic>` | No |  |
| `card` | `Map<String, dynamic>` | No |  |
| `challenge` | `Map<String, dynamic>` | No |  |
| `customer` | `dynamic` | No |  |
| `purchase` | `Map<String, dynamic>` | No |  |
| `serverTransactionID` | `String` | No | server transaction id |
| `shipping` | `Map<String, dynamic>` | No |  |
| `status` | `String` | No | 3DS Internal status |
| `threeDSecureChallengeIndicator` | `String` | No |  |
| `threeDSecureId` | `String` | No | 3DSecure transaction id |
| `trace` | `Map<String, dynamic>` | No |  |

### Operations

#### `create(reqdata, [ctrl]) -> Future<dynamic>`

Create a new entity with the given data. Returns the created entity and throws on error.

```dart
final result = await client.ThreeDSecureBrowserAuthenticate().create({
  'account_id': 'example_account_id',  // String
  'resource_id': 'example_resource_id',  // String
});
```

### Common Methods

#### `data([d]) -> Map`

Get the entity data, or set it when passed an argument.

#### `match([m]) -> Map`

Get the entity match criteria, or set it when passed an argument.

#### `make() -> Entity`

Create a new `ThreeDSecureBrowserAuthenticateEntity` instance with the same options.

#### `entopts() -> Map`

Return the entity options.


---

## ThreeDSecureBrowserInitEntity

```dart
final three_d_secure_browser_init = client.ThreeDSecureBrowserInit();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `acsResultUrl` | `dynamic` | No | acs result checker url |
| `acsUrl` | `dynamic` | No | acs url |
| `cvv` | `String` | No |  |
| `expiry` | `String` | Yes | The expiration date of the card |
| `pan` | `String` | Yes |  |
| `paymentDetailsReference` | `String` | No | This is a reference to your payment details, separate to your Bluefin Payment token reference |
| `serverTransactionID` | `String` | No | server transaction id |
| `status` | `String` | No | 3DS Internal status |
| `threeDSecureData` | `String` | No | Acs method base 64 encoded url and token |
| `threeDSecureId` | `String` | No | 3DSecure transaction id |

### Operations

#### `create(reqdata, [ctrl]) -> Future<dynamic>`

Create a new entity with the given data. Returns the created entity and throws on error.

```dart
final result = await client.ThreeDSecureBrowserInit().create({
  'account_id': 'example_account_id',  // String
  'expiry': 'example_expiry',  // String
  'pan': 'example_pan',  // String
});
```

### Common Methods

#### `data([d]) -> Map`

Get the entity data, or set it when passed an argument.

#### `match([m]) -> Map`

Get the entity match criteria, or set it when passed an argument.

#### `make() -> Entity`

Create a new `ThreeDSecureBrowserInitEntity` instance with the same options.

#### `entopts() -> Map`

Return the entity options.


---

## TransactionDetailEntity

```dart
final transaction_detail = client.TransactionDetail();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `amounts` | `Map<String, dynamic>` | No |  |
| `auth` | `Map<String, dynamic>` | No |  |
| `card` | `Map<String, dynamic>` | No | Details about the card used for the transaction |
| `customer` | `Map<String, dynamic>` | No |  |
| `description` | `String` | No |  |
| `id` | `String` | No | Transaction id. |
| `items` | `List<dynamic>` | No |  |
| `level2` | `Map<String, dynamic>` | No |  |
| `level3` | `Map<String, dynamic>` | No |  |
| `overrides` | `Map<String, dynamic>` | No |  |
| `shippingAddress` | `Map<String, dynamic>` | No |  |
| `status` | `String` | Yes | The status of the transaction \| Status \| Description \| \| ------------- \| --------------------------------------------- \| \| `APPROVED` \| The transaction was approved \| \| `DECLINED` \| The transaction was declined \| \| `FAILED` \| ??? |
| `timestamp` | `String` | No |  |
| `trace` | `Map<String, dynamic>` | No |  |

### Operations

#### `load(reqmatch, [ctrl]) -> Future<dynamic>`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, and throws on error.

```dart
final result = await client.TransactionDetail().load({'account_id': 'account_id', 'transaction_id': 'transaction_id'});
```

#### `update(reqdata, [ctrl]) -> Future<dynamic>`

Update an existing entity. Returns the updated entity and throws on error.

```dart
final result = await client.TransactionDetail().update({
  'account_id': 'account_id',
  'transaction_id': 'transaction_id',
  // Fields to update
});
```

### Common Methods

#### `data([d]) -> Map`

Get the entity data, or set it when passed an argument.

#### `match([m]) -> Map`

Get the entity match criteria, or set it when passed an argument.

#### `make() -> Entity`

Create a new `TransactionDetailEntity` instance with the same options.

#### `entopts() -> Map`

Return the entity options.


---

## TransactionMetaEntity

```dart
final transaction_meta = client.TransactionMeta();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `customer` | `Map<String, dynamic>` | No |  |
| `description` | `String` | No |  |
| `items` | `List<dynamic>` | No |  |
| `level2` | `Map<String, dynamic>` | No |  |
| `level3` | `Map<String, dynamic>` | No |  |
| `shippingAddress` | `Map<String, dynamic>` | No |  |
| `trace` | `Map<String, dynamic>` | No |  |

### Operations

#### `create(reqdata, [ctrl]) -> Future<dynamic>`

Create a new entity with the given data. Returns the created entity and throws on error.

```dart
final result = await client.TransactionMeta().create({
  'account_id': 'example_account_id',  // String
});
```

### Common Methods

#### `data([d]) -> Map`

Get the entity data, or set it when passed an argument.

#### `match([m]) -> Map`

Get the entity match criteria, or set it when passed an argument.

#### `make() -> Entity`

Create a new `TransactionMetaEntity` instance with the same options.

#### `entopts() -> Map`

Return the entity options.


---

## WebhookEntity

```dart
final webhook = client.Webhook();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `event` | `String` | Yes |  |
| `id` | `String` | No |  |
| `url` | `String` | Yes | Where we should sent a notification about updates |

### Operations

#### `list([reqmatch, ctrl]) -> Future<List>`

List entities matching the given criteria. The match must include `account_id`. Returns a list of entities, one per record, and throws on error.

```dart
final results = await client.Webhook().list({'account_id': 'example'});
for (final webhook in results) {
  print(webhook.data());
}
```

#### `load(reqmatch, [ctrl]) -> Future<dynamic>`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, and throws on error.

```dart
final result = await client.Webhook().load({'id': 'webhook_id', 'account_id': 'account_id'});
```

#### `create(reqdata, [ctrl]) -> Future<dynamic>`

Create a new entity with the given data. Returns the created entity and throws on error.

```dart
final result = await client.Webhook().create({
  'account_id': 'example_account_id',  // String
  'event': 'example_event',  // String
  'url': 'example_url',  // String
});
```

#### `update(reqdata, [ctrl]) -> Future<dynamic>`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and throws on error.

```dart
final result = await client.Webhook().update({
  'id': 'webhook_id',
  'account_id': 'account_id',
  // Fields to update
});
```

#### `remove(reqmatch, [ctrl]) -> Future<dynamic>`

Remove the entity matching the given criteria. Returns the entity, marked as deleted (`deleted()`); it keeps the data it held. Throws on error.

```dart
final result = await client.Webhook().remove({'id': 'webhook_id', 'account_id': 'account_id'});
```

### Common Methods

#### `data([d]) -> Map`

Get the entity data, or set it when passed an argument.

#### `match([m]) -> Map`

Get the entity match criteria, or set it when passed an argument.

#### `make() -> Entity`

Create a new `WebhookEntity` instance with the same options.

#### `entopts() -> Map`

Return the entity options.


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

```dart
final client = BluefinPayconexSDK({
  'feature': {
    'audit': {'active': true},
    'clienttrack': {'active': true},
    'debug': {'active': true},
    'idempotency': {'active': true},
    'log': {'active': true},
    'metrics': {'active': true},
    'paging': {'active': true},
    'ratelimit': {'active': true},
    'retry': {'active': true},
    'telemetry': {'active': true},
    'test': {'active': true},
    'timeout': {'active': true},
  },
});
```


### Configuring features

Each feature is inactive until switched on, and an SDK with no feature
configured does no feature work at all.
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

