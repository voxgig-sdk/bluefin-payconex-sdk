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
| `options['base']` | `String` | Base URL for API requests. |
| `options['prefix']` | `String` | URL prefix appended after base. |
| `options['suffix']` | `String` | URL suffix appended after path. |
| `options['headers']` | `Map` | Custom headers for all requests. |
| `options['feature']` | `Map` | Feature configuration. |
| `options['system']` | `Map` | System overrides (e.g. custom fetch). |


### Static Methods

#### `BluefinPayconexSDK.test([testopts, sdkopts])`

Create a test client with mock features active. Both arguments may be `null`.

```dart
final client = BluefinPayconexSDK.test();
```


### Instance Methods

#### `AccountUpdater([entopts])`

Create a new `AccountUpdaterEntity` instance. Pass no argument for no initial data.

#### `AccountUpdaterSchedule([entopts])`

Create a new `AccountUpdaterScheduleEntity` instance. Pass no argument for no initial data.

#### `AccountUpdaterScheduleWithResult([entopts])`

Create a new `AccountUpdaterScheduleWithResultEntity` instance. Pass no argument for no initial data.

#### `AccountUpdaterSubscriptionWithResult([entopts])`

Create a new `AccountUpdaterSubscriptionWithResultEntity` instance. Pass no argument for no initial data.

#### `AccountUpdaterUpdate([entopts])`

Create a new `AccountUpdaterUpdateEntity` instance. Pass no argument for no initial data.

#### `ApiKey([entopts])`

Create a new `ApiKeyEntity` instance. Pass no argument for no initial data.

#### `ApplePayMerchantDetail([entopts])`

Create a new `ApplePayMerchantDetailEntity` instance. Pass no argument for no initial data.

#### `ApplePaySession([entopts])`

Create a new `ApplePaySessionEntity` instance. Pass no argument for no initial data.

#### `DynamicDescriptor([entopts])`

Create a new `DynamicDescriptorEntity` instance. Pass no argument for no initial data.

#### `IFrameCreateInstance([entopts])`

Create a new `IFrameCreateInstanceEntity` instance. Pass no argument for no initial data.

#### `IFrameInstance([entopts])`

Create a new `IFrameInstanceEntity` instance. Pass no argument for no initial data.

#### `Iframe([entopts])`

Create a new `IframeEntity` instance. Pass no argument for no initial data.

#### `Init([entopts])`

Create a new `InitEntity` instance. Pass no argument for no initial data.

#### `ListApiKeyScopesEntry([entopts])`

Create a new `ListApiKeyScopesEntryEntity` instance. Pass no argument for no initial data.

#### `PaymentIframe([entopts])`

Create a new `PaymentIframeEntity` instance. Pass no argument for no initial data.

#### `ThreeDSecureAuth([entopts])`

Create a new `ThreeDSecureAuthEntity` instance. Pass no argument for no initial data.

#### `ThreeDSecureBrowserInit([entopts])`

Create a new `ThreeDSecureBrowserInitEntity` instance. Pass no argument for no initial data.

#### `ThreeDSecureStatus([entopts])`

Create a new `ThreeDSecureStatusEntity` instance. Pass no argument for no initial data.

#### `TransactionDetail([entopts])`

Create a new `TransactionDetailEntity` instance. Pass no argument for no initial data.

#### `Webhook([entopts])`

Create a new `WebhookEntity` instance. Pass no argument for no initial data.

#### `options() -> Map`

Return a deep copy of the current SDK options.

#### `utility() -> Utility`

Return the SDK utility object.

#### `direct([fetchargs]) -> Future<Map>`

Make a direct HTTP request to any API endpoint. Returns a result `Map` with `ok`, `status`, `headers`, and `data` (or `err` on failure). This escape hatch never throws — branch on `result['ok']`.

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

## AccountUpdaterEntity

```dart
final account_updater = client.AccountUpdater();
```

### Operations

#### `remove(reqmatch, [ctrl]) -> Future<dynamic>`

Remove the entity matching the given criteria. Returns the entity, marked as deleted (`deleted()`); it keeps the data it held. Throws on error.

```dart
final result = await client.AccountUpdater().remove({'account_id': 'account_id', 'subscription_id': 'subscription_id'});
```

### Common Methods

#### `data([d]) -> Map`

Get the entity data, or set it when passed an argument.

#### `match([m]) -> Map`

Get the entity match criteria, or set it when passed an argument.

#### `make() -> Entity`

Create a new `AccountUpdaterEntity` instance with the same options.

#### `entopts() -> Map`

Return the entity options.


---

## AccountUpdaterScheduleEntity

```dart
final account_updater_schedule = client.AccountUpdaterSchedule();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `enabled` | `bool` | No | Whether the schedule is enabled or disabled |
| `periodDate` | `String` | No | The date that should be used for calculating when a token should be sent to card_sync |
| `periodId` | `String` | Yes | How often a specified action should happen. |
| `responseFormat` | `String` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `tokens` | `List<dynamic>` | Yes |  |

### Operations

#### `create(reqdata, [ctrl]) -> Future<dynamic>`

Create a new entity with the given data. Returns the created entity and throws on error.

```dart
final result = await client.AccountUpdaterSchedule().create({
  'account_id': 'example_account_id',  // String
  'periodId': 'example_periodId',  // String
  'tokens': <dynamic>[],  // List<dynamic>
});
```

### Common Methods

#### `data([d]) -> Map`

Get the entity data, or set it when passed an argument.

#### `match([m]) -> Map`

Get the entity match criteria, or set it when passed an argument.

#### `make() -> Entity`

Create a new `AccountUpdaterScheduleEntity` instance with the same options.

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
| `cards` | `List<dynamic>` | Yes |  |
| `createdAt` | `String` | Yes | When this record was created |
| `enabled` | `bool` | No | Whether the schedule is enabled or disabled |
| `expiry` | `String` | No | The card expiration of the record |
| `id` | `String` | Yes | The ID of this record |
| `mostRecentUpdate` | `Map<String, dynamic>` | No |  |
| `periodDate` | `String` | No | The date that should be used for calculating when a token should be sent to card_sync |
| `periodId` | `String` | Yes | How often a specified action should happen. |
| `responseFormat` | `String` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `token` | `String` | Yes | The token that can be used to fetch the real PAN to be updated |
| `tokens` | `List<dynamic>` | Yes |  |
| `type` | `String` | Yes | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `updatedAt` | `String` | Yes | When this record was updated |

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

#### `create(reqdata, [ctrl]) -> Future<dynamic>`

Create a new entity with the given data. Returns the created entity and throws on error.

```dart
final result = await client.AccountUpdaterScheduleWithResult().create({
  'account_id': 'example_account_id',  // String
  'cards': <dynamic>[],  // List<dynamic>
  'createdAt': 'example_createdAt',  // String
  'id': 'example_id',  // String
  'periodId': 'example_periodId',  // String
  'token': 'example_token',  // String
  'tokens': <dynamic>[],  // List<dynamic>
  'type': 'example_type',  // String
  'updatedAt': 'example_updatedAt',  // String
});
```

#### `list([reqmatch, ctrl]) -> Future<List>`

List entities matching the given criteria. The match is optional — call `list()` with no argument to list all records. Returns a list of entities, one per record, and throws on error.

```dart
final results = await client.AccountUpdaterScheduleWithResult().list({ account_id: "example", schedule_id: "example" });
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
| `account_updater_shieldconex_updates` | `List<dynamic>` | No | Details about the records to add to the existing subscription |
| `account_updater_token_updates` | `List<dynamic>` | No | Details about the subscription to create |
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

#### `load(reqmatch, [ctrl]) -> Future<dynamic>`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, and throws on error.

```dart
final result = await client.AccountUpdaterSubscriptionWithResult().load({'account_id': 'account_id', 'subscription_id': 'subscription_id'});
```

#### `update(reqdata, [ctrl]) -> Future<dynamic>`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and throws on error.

```dart
final result = await client.AccountUpdaterSubscriptionWithResult().update({
  'account_id': 'account_id',
  'subscription_id': 'subscription_id',
  // Fields to update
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

#### `load(reqmatch, [ctrl]) -> Future<dynamic>`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, and throws on error.

```dart
final result = await client.AccountUpdaterUpdate().load({'id': 'account_updater_update_id', 'account_id': 'account_id'});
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

#### `create(reqdata, [ctrl]) -> Future<dynamic>`

Create a new entity with the given data. Returns the created entity and throws on error.

```dart
final result = await client.ApiKey().create({
  'account_id': 'example_account_id',  // String
});
```

#### `list([reqmatch, ctrl]) -> Future<List>`

List entities matching the given criteria. The match is optional — call `list()` with no argument to list all records. Returns a list of entities, one per record, and throws on error.

```dart
final results = await client.ApiKey().list({ account_id: "example" });
for (final api_key in results) {
  print(api_key.data());
}
```

#### `load(reqmatch, [ctrl]) -> Future<dynamic>`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, and throws on error.

```dart
final result = await client.ApiKey().load({'id': 'api_key_id', 'account_id': 'account_id'});
```

#### `remove(reqmatch, [ctrl]) -> Future<dynamic>`

Remove the entity matching the given criteria. Returns the entity, marked as deleted (`deleted()`); it keeps the data it held. Throws on error.

```dart
final result = await client.ApiKey().remove({'id': 'api_key_id', 'account_id': 'account_id'});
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

| Field | list | create |
| --- | --- | --- |
| `domains` | - | - |
| `merchantUrl` | - | Yes |
| `partnerMerchantName` | - | - |
| `payconexAccountId` | - | - |

### Operations

#### `create(reqdata, [ctrl]) -> Future<dynamic>`

Create a new entity with the given data. Returns the created entity and throws on error.

```dart
final result = await client.ApplePayMerchantDetail().create({
  'account_id': 1,  // int
  'domains': <dynamic>[],  // List<dynamic>
  'merchantUrl': 'example_merchantUrl',  // String
  'payconexAccountId': 'example_payconexAccountId',  // String
});
```

#### `list([reqmatch, ctrl]) -> Future<List>`

List entities matching the given criteria. The match is optional — call `list()` with no argument to list all records. Returns a list of entities, one per record, and throws on error.

```dart
final results = await client.ApplePayMerchantDetail().list({ account_id: 1 });
for (final apple_pay_merchant_detail in results) {
  print(apple_pay_merchant_detail.data());
}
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

#### `create(reqdata, [ctrl]) -> Future<dynamic>`

Create a new entity with the given data. Returns the created entity and throws on error.

```dart
final result = await client.DynamicDescriptor().create({
  'account_id': 'example_account_id',  // String
});
```

#### `list([reqmatch, ctrl]) -> Future<List>`

List entities matching the given criteria. The match is optional — call `list()` with no argument to list all records. Returns a list of entities, one per record, and throws on error.

```dart
final results = await client.DynamicDescriptor().list({ account_id: "example" });
for (final dynamic_descriptor in results) {
  print(dynamic_descriptor.data());
}
```

#### `load(reqmatch, [ctrl]) -> Future<dynamic>`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, and throws on error.

```dart
final result = await client.DynamicDescriptor().load({'id': 'dynamic_descriptor_id', 'account_id': 'account_id'});
```

#### `remove(reqmatch, [ctrl]) -> Future<dynamic>`

Remove the entity matching the given criteria. Returns the entity, marked as deleted (`deleted()`); it keeps the data it held. Throws on error.

```dart
final result = await client.DynamicDescriptor().remove({'id': 'dynamic_descriptor_id', 'account_id': 'account_id'});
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

## IFrameCreateInstanceEntity

```dart
final i_frame_create_instance = client.IFrameCreateInstance();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `amount` | `String` | No | The amount that the payment iFrame is for |
| `currency` | `String` | No |  |
| `customer` | `Map<String, dynamic>` | No |  |
| `initializeTransaction` | `bool` | No | Make a tranaction init in the background |
| `label` | `String` | Yes | A word or short phrase that describes the iframe instance. |
| `language` | `String` | No |  |
| `reference` | `String` | No | Merchant reference. |
| `timeout` | `num` | No | timeout in seconds |
| `tokens` | `List<dynamic>` | No |  |

### Operations

#### `create(reqdata, [ctrl]) -> Future<dynamic>`

Create a new entity with the given data. Returns the created entity and throws on error.

```dart
final result = await client.IFrameCreateInstance().create({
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

Create a new `IFrameCreateInstanceEntity` instance with the same options.

#### `entopts() -> Map`

Return the entity options.


---

## IFrameInstanceEntity

```dart
final i_frame_instance = client.IFrameInstance();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `String` | No |  |

### Operations

#### `load(reqmatch, [ctrl]) -> Future<dynamic>`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, and throws on error.

```dart
final result = await client.IFrameInstance().load({'id': 'i_frame_instance_id', 'account_id': 'account_id', 'payment_iframe_id': 'payment_iframe_id'});
```

### Common Methods

#### `data([d]) -> Map`

Get the entity data, or set it when passed an argument.

#### `match([m]) -> Map`

Get the entity match criteria, or set it when passed an argument.

#### `make() -> Entity`

Create a new `IFrameInstanceEntity` instance with the same options.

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

#### `list([reqmatch, ctrl]) -> Future<List>`

List entities matching the given criteria. The match is optional — call `list()` with no argument to list all records. Returns a list of entities, one per record, and throws on error.

```dart
final results = await client.Iframe().list({ account_id: "example" });
for (final iframe in results) {
  print(iframe.data());
}
```

#### `load(reqmatch, [ctrl]) -> Future<dynamic>`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, and throws on error.

```dart
final result = await client.Iframe().load({'account_id': 'account_id', 'iframe_id': 'iframe_id'});
```

#### `update(reqdata, [ctrl]) -> Future<dynamic>`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and throws on error.

```dart
final result = await client.Iframe().update({
  'account_id': 'account_id',
  'iframe_id': 'iframe_id',
  // Fields to update
});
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

## InitEntity

```dart
final init = client.Init();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `customer` | `Map<String, dynamic>` | No |  |
| `description` | `String` | No |  |
| `items` | `List<dynamic>` | No |  |
| `level2` | `Map<String, dynamic>` | No |  |
| `level3` | `Map<String, dynamic>` | No |  |
| `shippingAddress` | `Map<String, dynamic>` | Yes |  |
| `trace` | `Map<String, dynamic>` | No |  |

### Operations

#### `create(reqdata, [ctrl]) -> Future<dynamic>`

Create a new entity with the given data. Returns the created entity and throws on error.

```dart
final result = await client.Init().create({
  'account_id': 'example_account_id',  // String
  'shippingAddress': <String, dynamic>{},  // Map<String, dynamic>
});
```

### Common Methods

#### `data([d]) -> Map`

Get the entity data, or set it when passed an argument.

#### `match([m]) -> Map`

Get the entity match criteria, or set it when passed an argument.

#### `make() -> Entity`

Create a new `InitEntity` instance with the same options.

#### `entopts() -> Map`

Return the entity options.


---

## ListApiKeyScopesEntryEntity

```dart
final list_api_key_scopes_entry = client.ListApiKeyScopesEntry();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `category` | `String` | No | Scoped category |
| `description` | `String` | No | A short description for the scope |
| `enabled` | `bool` | No | Indicates if the scope is enabled. |
| `level` | `int` | No | The scopes level. |
| `scope` | `String` | No | | **Scope** | **Description** | |---------------------------------------|------------------------------------| | `pcx:account_updater:results:read` |View Account Updater results | | `pcx:account_updater:schedules:create` |Create an Account… |

### Operations

#### `list([reqmatch, ctrl]) -> Future<List>`

List entities matching the given criteria. The match is optional — call `list()` with no argument to list all records. Returns a list of entities, one per record, and throws on error.

```dart
final results = await client.ListApiKeyScopesEntry().list();
for (final list_api_key_scopes_entry in results) {
  print(list_api_key_scopes_entry.data());
}
```

### Common Methods

#### `data([d]) -> Map`

Get the entity data, or set it when passed an argument.

#### `match([m]) -> Map`

Get the entity match criteria, or set it when passed an argument.

#### `make() -> Entity`

Create a new `ListApiKeyScopesEntryEntity` instance with the same options.

#### `entopts() -> Map`

Return the entity options.


---

## PaymentIframeEntity

```dart
final payment_iframe = client.PaymentIframe();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `String` | No |  |

### Operations

#### `remove(reqmatch, [ctrl]) -> Future<dynamic>`

Remove the entity matching the given criteria. Returns the entity, marked as deleted (`deleted()`); it keeps the data it held. Throws on error.

```dart
final result = await client.PaymentIframe().remove({'id': 'payment_iframe_id', 'account_id': 'account_id'});
```

### Common Methods

#### `data([d]) -> Map`

Get the entity data, or set it when passed an argument.

#### `match([m]) -> Map`

Get the entity match criteria, or set it when passed an argument.

#### `make() -> Entity`

Create a new `PaymentIframeEntity` instance with the same options.

#### `entopts() -> Map`

Return the entity options.


---

## ThreeDSecureAuthEntity

```dart
final three_d_secure_auth = client.ThreeDSecureAuth();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `browser` | `Map<String, dynamic>` | Yes |  |
| `card` | `Map<String, dynamic>` | Yes |  |
| `challenge` | `Map<String, dynamic>` | No |  |
| `customer` | `Map<String, dynamic>` | No |  |
| `purchase` | `Map<String, dynamic>` | Yes |  |
| `serverTransactionID` | `String` | No | server transaction id |
| `shipping` | `Map<String, dynamic>` | Yes |  |
| `status` | `String` | No | 3DS Internal status |
| `threeDSecureChallengeIndicator` | `String` | No |  |
| `threeDSecureId` | `String` | No | 3DSecure transaction id |
| `trace` | `Map<String, dynamic>` | No |  |

### Operations

#### `create(reqdata, [ctrl]) -> Future<dynamic>`

Create a new entity with the given data. Returns the created entity and throws on error.

```dart
final result = await client.ThreeDSecureAuth().create({
  'account_id': 'example_account_id',  // String
  'resource_id': 'example_resource_id',  // String
  'browser': <String, dynamic>{},  // Map<String, dynamic>
  'card': <String, dynamic>{},  // Map<String, dynamic>
  'purchase': <String, dynamic>{},  // Map<String, dynamic>
  'shipping': <String, dynamic>{},  // Map<String, dynamic>
});
```

### Common Methods

#### `data([d]) -> Map`

Get the entity data, or set it when passed an argument.

#### `match([m]) -> Map`

Get the entity match criteria, or set it when passed an argument.

#### `make() -> Entity`

Create a new `ThreeDSecureAuthEntity` instance with the same options.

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
| `acsResultUrl` | `String` | No | acs result checker url |
| `acsUrl` | `String` | No | acs url |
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

## ThreeDSecureStatusEntity

```dart
final three_d_secure_status = client.ThreeDSecureStatus();
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `error` | `Map<String, dynamic>` | No |  |
| `info` | `Map<String, dynamic>` | No |  |
| `serverTransactionID` | `String` | No | server transaction id |
| `status` | `String` | No | 3DS Internal status |
| `threeDSecure` | `Map<String, dynamic>` | No |  |
| `threeDSecureId` | `String` | No | 3DSecure transaction id |

### Operations

#### `load(reqmatch, [ctrl]) -> Future<dynamic>`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, and throws on error.

```dart
final result = await client.ThreeDSecureStatus().load({'account_id': 'account_id', 'resource_id': 'resource_id'});
```

### Common Methods

#### `data([d]) -> Map`

Get the entity data, or set it when passed an argument.

#### `match([m]) -> Map`

Get the entity match criteria, or set it when passed an argument.

#### `make() -> Entity`

Create a new `ThreeDSecureStatusEntity` instance with the same options.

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
| `amounts` | `Map<String, dynamic>` | Yes |  |
| `auth` | `Map<String, dynamic>` | Yes |  |
| `card` | `Map<String, dynamic>` | No | Details about the card used for the transaction |
| `customer` | `Map<String, dynamic>` | No |  |
| `description` | `String` | No |  |
| `id` | `String` | No | Transaction id. |
| `items` | `List<dynamic>` | No |  |
| `level2` | `Map<String, dynamic>` | No |  |
| `level3` | `Map<String, dynamic>` | No |  |
| `overrides` | `Map<String, dynamic>` | No |  |
| `shippingAddress` | `Map<String, dynamic>` | Yes |  |
| `status` | `String` | Yes | The status of the transaction | Status | Description | | ------------- | --------------------------------------------- | | `APPROVED` | The transaction was approved | | `DECLINED` | The transaction was declined | | `FAILED` | ??? |
| `timestamp` | `String` | No |  |
| `trace` | `Map<String, dynamic>` | No |  |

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

#### `load(reqmatch, [ctrl]) -> Future<dynamic>`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, and throws on error.

```dart
final result = await client.TransactionDetail().load({'account_id': 'account_id', 'transaction_id': 'transaction_id'});
```

#### `update(reqdata, [ctrl]) -> Future<dynamic>`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and throws on error.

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

#### `create(reqdata, [ctrl]) -> Future<dynamic>`

Create a new entity with the given data. Returns the created entity and throws on error.

```dart
final result = await client.Webhook().create({
  'account_id': 'example_account_id',  // String
  'event': 'example_event',  // String
  'url': 'example_url',  // String
});
```

#### `list([reqmatch, ctrl]) -> Future<List>`

List entities matching the given criteria. The match is optional — call `list()` with no argument to list all records. Returns a list of entities, one per record, and throws on error.

```dart
final results = await client.Webhook().list({ account_id: "example" });
for (final webhook in results) {
  print(webhook.data());
}
```

#### `load(reqmatch, [ctrl]) -> Future<dynamic>`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, and throws on error.

```dart
final result = await client.Webhook().load({'id': 'webhook_id', 'account_id': 'account_id'});
```

#### `remove(reqmatch, [ctrl]) -> Future<dynamic>`

Remove the entity matching the given criteria. Returns the entity, marked as deleted (`deleted()`); it keeps the data it held. Throws on error.

```dart
final result = await client.Webhook().remove({'id': 'webhook_id', 'account_id': 'account_id'});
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

