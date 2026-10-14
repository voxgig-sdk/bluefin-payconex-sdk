# BluefinPayconex Perl SDK Reference

Complete API reference for the BluefinPayconex Perl SDK.


## BluefinPayconexSDK

### Constructor

```perl
use lib 'lib';
use BluefinPayconexSDK;

my $client = BluefinPayconexSDK->new($options);
```

Create a new SDK client instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `$options` | `hashref` | SDK configuration options. |
| `$options->{apikey}` | `string` | API key for authentication. |
| `$options->{base}` | `string` | Base URL for API requests. |
| `$options->{prefix}` | `string` | URL prefix appended after base. |
| `$options->{suffix}` | `string` | URL suffix appended after path. |
| `$options->{headers}` | `hashref` | Custom headers for all requests. |
| `$options->{feature}` | `hashref` | Feature configuration. |
| `$options->{system}` | `hashref` | System overrides (e.g. custom fetch). |


### Static Methods

#### `BluefinPayconexSDK->test($testopts, $sdkopts)`

Create a test client with mock features active. Both arguments may be `undef`.

```perl
my $client = BluefinPayconexSDK->test();
```


### Instance Methods

#### `AccountUpdater($data)`

Create a new `AccountUpdater` entity instance. Pass `undef` for no initial data.

#### `AccountUpdaterSchedule($data)`

Create a new `AccountUpdaterSchedule` entity instance. Pass `undef` for no initial data.

#### `AccountUpdaterScheduleWithResult($data)`

Create a new `AccountUpdaterScheduleWithResult` entity instance. Pass `undef` for no initial data.

#### `AccountUpdaterSubscriptionWithResult($data)`

Create a new `AccountUpdaterSubscriptionWithResult` entity instance. Pass `undef` for no initial data.

#### `AccountUpdaterUpdate($data)`

Create a new `AccountUpdaterUpdate` entity instance. Pass `undef` for no initial data.

#### `ApiKey($data)`

Create a new `ApiKey` entity instance. Pass `undef` for no initial data.

#### `ApplePayMerchantDetail($data)`

Create a new `ApplePayMerchantDetail` entity instance. Pass `undef` for no initial data.

#### `ApplePaySession($data)`

Create a new `ApplePaySession` entity instance. Pass `undef` for no initial data.

#### `DynamicDescriptor($data)`

Create a new `DynamicDescriptor` entity instance. Pass `undef` for no initial data.

#### `IFrameCreateInstance($data)`

Create a new `IFrameCreateInstance` entity instance. Pass `undef` for no initial data.

#### `IFrameInstance($data)`

Create a new `IFrameInstance` entity instance. Pass `undef` for no initial data.

#### `Iframe($data)`

Create a new `Iframe` entity instance. Pass `undef` for no initial data.

#### `Init($data)`

Create a new `Init` entity instance. Pass `undef` for no initial data.

#### `ListApiKeyScopesEntry($data)`

Create a new `ListApiKeyScopesEntry` entity instance. Pass `undef` for no initial data.

#### `PaymentIframe($data)`

Create a new `PaymentIframe` entity instance. Pass `undef` for no initial data.

#### `ThreeDSecureAuth($data)`

Create a new `ThreeDSecureAuth` entity instance. Pass `undef` for no initial data.

#### `ThreeDSecureBrowserInit($data)`

Create a new `ThreeDSecureBrowserInit` entity instance. Pass `undef` for no initial data.

#### `ThreeDSecureStatus($data)`

Create a new `ThreeDSecureStatus` entity instance. Pass `undef` for no initial data.

#### `TransactionDetail($data)`

Create a new `TransactionDetail` entity instance. Pass `undef` for no initial data.

#### `Webhook($data)`

Create a new `Webhook` entity instance. Pass `undef` for no initial data.

#### `options_map() -> hashref`

Return a deep copy of the current SDK options.

#### `get_utility() -> utility`

Return a copy of the SDK utility object.

#### `direct($fetchargs) -> hashref`

Make a direct HTTP request to any API endpoint. Returns a result `hashref` with `ok`, `status`, `headers`, and `data` (or `err` on failure). This escape hatch never dies — branch on `$result->{ok}`.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `$fetchargs->{path}` | `string` | URL path with optional `{param}` placeholders. |
| `$fetchargs->{method}` | `string` | HTTP method (default: `'GET'`). |
| `$fetchargs->{params}` | `hashref` | Path parameter values. |
| `$fetchargs->{query}` | `hashref` | Query string parameters. |
| `$fetchargs->{headers}` | `hashref` | Request headers (merged with defaults). |
| `$fetchargs->{body}` | `any` | Request body (hashrefs are JSON-serialized). |

**Returns:** `hashref`

#### `prepare($fetchargs) -> hashref`

Prepare a fetch definition without sending. Returns the `fetchdef` and dies on error.


---

## AccountUpdater entity

```perl
my $account_updater = $client->AccountUpdater;
```

### Operations

#### `remove($reqmatch, $ctrl) -> AccountUpdaterEntity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and dies on error.

```perl
my $result = $client->AccountUpdater->remove({ 'account_id' => 'account_id', 'subscription_id' => 'subscription_id' });
```

### Common Methods

#### `data_get() -> hashref`

Get the entity data.

#### `data_set($data)`

Set the entity data.

#### `match_get() -> hashref`

Get the entity match criteria.

#### `match_set($match)`

Set the entity match criteria.

#### `make() -> entity`

Create a new `AccountUpdater` entity instance with the same options.

#### `get_name() -> string`

Return the entity name.


---

## AccountUpdaterSchedule entity

```perl
my $account_updater_schedule = $client->AccountUpdaterSchedule;
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `enabled` | `boolean` | No | Whether the schedule is enabled or disabled |
| `periodDate` | `string` | No | The date that should be used for calculating when a token should be sent to card_sync |
| `periodId` | `string` | Yes | How often a specified action should happen. |
| `responseFormat` | `string` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `tokens` | `arrayref` | Yes |  |

### Operations

#### `create($reqdata, $ctrl) -> AccountUpdaterScheduleEntity`

Create a new entity with the given data. Returns the created entity and dies on error.

```perl
my $result = $client->AccountUpdaterSchedule->create({
    'account_id' => 'example_account_id',  # string
    'periodId' => 'example_periodId',  # string
    'tokens' => [],  # arrayref
});
```

### Common Methods

#### `data_get() -> hashref`

Get the entity data.

#### `data_set($data)`

Set the entity data.

#### `match_get() -> hashref`

Get the entity match criteria.

#### `match_set($match)`

Set the entity match criteria.

#### `make() -> entity`

Create a new `AccountUpdaterSchedule` entity instance with the same options.

#### `get_name() -> string`

Return the entity name.


---

## AccountUpdaterScheduleWithResult entity

```perl
my $account_updater_schedule_with_result = $client->AccountUpdaterScheduleWithResult;
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `cards` | `arrayref` | Yes |  |
| `createdAt` | `string` | Yes | When this record was created |
| `enabled` | `boolean` | No | Whether the schedule is enabled or disabled |
| `expiry` | `string` | No | The card expiration of the record |
| `id` | `string` | Yes | The ID of this record |
| `mostRecentUpdate` | `hashref` | No |  |
| `periodDate` | `string` | No | The date that should be used for calculating when a token should be sent to card_sync |
| `periodId` | `string` | Yes | How often a specified action should happen. |
| `responseFormat` | `string` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `token` | `string` | Yes | The token that can be used to fetch the real PAN to be updated |
| `tokens` | `arrayref` | Yes |  |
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

#### `create($reqdata, $ctrl) -> AccountUpdaterScheduleWithResultEntity`

Create a new entity with the given data. Returns the created entity and dies on error.

```perl
my $result = $client->AccountUpdaterScheduleWithResult->create({
    'account_id' => 'example_account_id',  # string
    'cards' => [],  # arrayref
    'createdAt' => 'example_createdAt',  # string
    'id' => 'example_id',  # string
    'periodId' => 'example_periodId',  # string
    'token' => 'example_token',  # string
    'tokens' => [],  # arrayref
    'type' => 'example_type',  # string
    'updatedAt' => 'example_updatedAt',  # string
});
```

#### `list($reqmatch, $ctrl) -> arrayref`

List entities matching the given criteria. The match is optional — call `list` with no argument to list all records. Returns an arrayref of entities, one per record (`data_get` reads each record), and dies on error.

```perl
my $results = $client->AccountUpdaterScheduleWithResult->list({ 'account_id' => 'example', 'schedule_id' => 'example' });
for my $account_updater_schedule_with_result (@$results) {
    print $account_updater_schedule_with_result->data_get->{id}, "\n";
}
```

### Common Methods

#### `data_get() -> hashref`

Get the entity data.

#### `data_set($data)`

Set the entity data.

#### `match_get() -> hashref`

Get the entity match criteria.

#### `match_set($match)`

Set the entity match criteria.

#### `make() -> entity`

Create a new `AccountUpdaterScheduleWithResult` entity instance with the same options.

#### `get_name() -> string`

Return the entity name.


---

## AccountUpdaterSubscriptionWithResult entity

```perl
my $account_updater_subscription_with_result = $client->AccountUpdaterSubscriptionWithResult;
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `account_updater_pan_updates` | `arrayref` | No | Details about the subscription to create |
| `account_updater_shieldconex_updates` | `arrayref` | No | Details about the records to add to the existing subscription |
| `account_updater_token_updates` | `arrayref` | No | Details about the subscription to create |
| `createdAt` | `string` | No | When this schedule was created |
| `enabled` | `boolean` | No | Whether this schedule is enabled or not |
| `id` | `string` | No | The ID of the schedule |
| `periodDate` | `string` | No | The date that should be used to calculate when a schedule should run |
| `periodId` | `string` | No | How often a specified action should happen. |
| `records` | `arrayref` | No |  |
| `responseFormat` | `string` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `string` | No | The ShieldConex template reference |
| `updatedAt` | `string` | No | When this record was last updated |

### Operations

#### `create($reqdata, $ctrl) -> AccountUpdaterSubscriptionWithResultEntity`

Create a new entity with the given data. Returns the created entity and dies on error.

```perl
my $result = $client->AccountUpdaterSubscriptionWithResult->create({
    'account_id' => 'example_account_id',  # string
    'subscription_id' => 'example_subscription_id',  # string
});
```

#### `load($reqmatch, $ctrl) -> AccountUpdaterSubscriptionWithResultEntity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get` reads, and dies on error.

```perl
my $result = $client->AccountUpdaterSubscriptionWithResult->load({ 'account_id' => 'account_id', 'subscription_id' => 'subscription_id' });
```

#### `update($reqdata, $ctrl) -> AccountUpdaterSubscriptionWithResultEntity`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and dies on error.

```perl
my $result = $client->AccountUpdaterSubscriptionWithResult->update({
    'account_id' => 'account_id',
    'subscription_id' => 'subscription_id',
    # Fields to update
});
```

### Common Methods

#### `data_get() -> hashref`

Get the entity data.

#### `data_set($data)`

Set the entity data.

#### `match_get() -> hashref`

Get the entity match criteria.

#### `match_set($match)`

Set the entity match criteria.

#### `make() -> entity`

Create a new `AccountUpdaterSubscriptionWithResult` entity instance with the same options.

#### `get_name() -> string`

Return the entity name.


---

## AccountUpdaterUpdate entity

```perl
my $account_updater_update = $client->AccountUpdaterUpdate;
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
| `recurringSchedules` | `arrayref` | No | The list of PayConex recurring schedules associated with this update |
| `status` | `string` | No | The status that was returned for a specific update request from the AccountUpdater Service. |
| `updateId` | `string` | No | The ID linking updates together |
| `updatedAt` | `string` | No | The time that the record was updated at |

### Operations

#### `load($reqmatch, $ctrl) -> AccountUpdaterUpdateEntity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get` reads, and dies on error.

```perl
my $result = $client->AccountUpdaterUpdate->load({ 'id' => 'account_updater_update_id', 'account_id' => 'account_id' });
```

### Common Methods

#### `data_get() -> hashref`

Get the entity data.

#### `data_set($data)`

Set the entity data.

#### `match_get() -> hashref`

Get the entity match criteria.

#### `match_set($match)`

Set the entity match criteria.

#### `make() -> entity`

Create a new `AccountUpdaterUpdate` entity instance with the same options.

#### `get_name() -> string`

Return the entity name.


---

## ApiKey entity

```perl
my $api_key = $client->ApiKey;
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `accounts` | `arrayref` | No |  |
| `enabled` | `boolean` | No | Indicates if the key is enabled. |
| `expiresAt` | `string` | No | Timestamp at which point this API Key will expire. |
| `expiresIn` | `string` | No | How long this key should live for. |
| `id` | `string` | No | The ID of this APIKey |
| `label` | `string` | No | A word or short phrase that describes an API Key. |
| `methods` | `arrayref` | No |  |
| `scopes` | `arrayref` | No |  |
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

#### `create($reqdata, $ctrl) -> ApiKeyEntity`

Create a new entity with the given data. Returns the created entity and dies on error.

```perl
my $result = $client->ApiKey->create({
    'account_id' => 'example_account_id',  # string
});
```

#### `list($reqmatch, $ctrl) -> arrayref`

List entities matching the given criteria. The match is optional — call `list` with no argument to list all records. Returns an arrayref of entities, one per record (`data_get` reads each record), and dies on error.

```perl
my $results = $client->ApiKey->list({ 'account_id' => 'example' });
for my $api_key (@$results) {
    print $api_key->data_get->{id}, "\n";
}
```

#### `load($reqmatch, $ctrl) -> ApiKeyEntity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get` reads, and dies on error.

```perl
my $result = $client->ApiKey->load({ 'id' => 'api_key_id', 'account_id' => 'account_id' });
```

#### `remove($reqmatch, $ctrl) -> ApiKeyEntity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and dies on error.

```perl
my $result = $client->ApiKey->remove({ 'id' => 'api_key_id', 'account_id' => 'account_id' });
```

#### `update($reqdata, $ctrl) -> ApiKeyEntity`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and dies on error.

```perl
my $result = $client->ApiKey->update({
    'id' => 'api_key_id',
    'account_id' => 'account_id',
    # Fields to update
});
```

### Common Methods

#### `data_get() -> hashref`

Get the entity data.

#### `data_set($data)`

Set the entity data.

#### `match_get() -> hashref`

Get the entity match criteria.

#### `match_set($match)`

Set the entity match criteria.

#### `make() -> entity`

Create a new `ApiKey` entity instance with the same options.

#### `get_name() -> string`

Return the entity name.


---

## ApplePayMerchantDetail entity

```perl
my $apple_pay_merchant_detail = $client->ApplePayMerchantDetail;
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `domains` | `arrayref` | Yes | The list of domains registered with ApplePay |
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

#### `create($reqdata, $ctrl) -> ApplePayMerchantDetailEntity`

Create a new entity with the given data. Returns the created entity and dies on error.

```perl
my $result = $client->ApplePayMerchantDetail->create({
    'account_id' => 1,  # integer
    'domains' => [],  # arrayref
    'merchantUrl' => 'example_merchantUrl',  # string
    'payconexAccountId' => 'example_payconexAccountId',  # string
});
```

#### `list($reqmatch, $ctrl) -> arrayref`

List entities matching the given criteria. The match is optional — call `list` with no argument to list all records. Returns an arrayref of entities, one per record (`data_get` reads each record), and dies on error.

```perl
my $results = $client->ApplePayMerchantDetail->list({ 'account_id' => 1 });
for my $apple_pay_merchant_detail (@$results) {
    print $apple_pay_merchant_detail->data_get->{id}, "\n";
}
```

### Common Methods

#### `data_get() -> hashref`

Get the entity data.

#### `data_set($data)`

Set the entity data.

#### `match_get() -> hashref`

Get the entity match criteria.

#### `match_set($match)`

Set the entity match criteria.

#### `make() -> entity`

Create a new `ApplePayMerchantDetail` entity instance with the same options.

#### `get_name() -> string`

Return the entity name.


---

## ApplePaySession entity

```perl
my $apple_pay_session = $client->ApplePaySession;
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `displayName` | `string` | No | The name that will be printed on the button |
| `display_name` | `string` | No | The name to be displayed on the payment sheet |
| `domainName` | `string` | No | The domain that requested the payment session |
| `epochTimestamp` | `integer` | No | The timestamp for when the session was requested |
| `expiresAt` | `integer` | No | When the session expires |
| `merchantIdentifier` | `string` | No | The Base64 representation of the merhchant identifier |
| `merchantSessionIdentifier` | `string` | No | The identifier for the current session |
| `nonce` | `integer` | No | A unique nonce |
| `operationalAnalyticsIdentifier` | `string` | No | Identifier for Apple Analytics |
| `referrer` | `string` | Yes | The domain that the button will be loaded on |
| `retries` | `integer` | No | The number of retries |
| `signature` | `string` | No | The signature returned by Apple |

### Operations

#### `create($reqdata, $ctrl) -> ApplePaySessionEntity`

Create a new entity with the given data. Returns the created entity and dies on error.

```perl
my $result = $client->ApplePaySession->create({
    'account_id' => 1,  # integer
    'referrer' => 'example_referrer',  # string
});
```

### Common Methods

#### `data_get() -> hashref`

Get the entity data.

#### `data_set($data)`

Set the entity data.

#### `match_get() -> hashref`

Get the entity match criteria.

#### `match_set($match)`

Set the entity match criteria.

#### `make() -> entity`

Create a new `ApplePaySession` entity instance with the same options.

#### `get_name() -> string`

Return the entity name.


---

## DynamicDescriptor entity

```perl
my $dynamic_descriptor = $client->DynamicDescriptor;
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

#### `create($reqdata, $ctrl) -> DynamicDescriptorEntity`

Create a new entity with the given data. Returns the created entity and dies on error.

```perl
my $result = $client->DynamicDescriptor->create({
    'account_id' => 'example_account_id',  # string
});
```

#### `list($reqmatch, $ctrl) -> arrayref`

List entities matching the given criteria. The match is optional — call `list` with no argument to list all records. Returns an arrayref of entities, one per record (`data_get` reads each record), and dies on error.

```perl
my $results = $client->DynamicDescriptor->list({ 'account_id' => 'example' });
for my $dynamic_descriptor (@$results) {
    print $dynamic_descriptor->data_get->{id}, "\n";
}
```

#### `load($reqmatch, $ctrl) -> DynamicDescriptorEntity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get` reads, and dies on error.

```perl
my $result = $client->DynamicDescriptor->load({ 'id' => 'dynamic_descriptor_id', 'account_id' => 'account_id' });
```

#### `remove($reqmatch, $ctrl) -> DynamicDescriptorEntity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and dies on error.

```perl
my $result = $client->DynamicDescriptor->remove({ 'id' => 'dynamic_descriptor_id', 'account_id' => 'account_id' });
```

#### `update($reqdata, $ctrl) -> DynamicDescriptorEntity`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and dies on error.

```perl
my $result = $client->DynamicDescriptor->update({
    'id' => 'dynamic_descriptor_id',
    'account_id' => 'account_id',
    # Fields to update
});
```

### Common Methods

#### `data_get() -> hashref`

Get the entity data.

#### `data_set($data)`

Set the entity data.

#### `match_get() -> hashref`

Get the entity match criteria.

#### `match_set($match)`

Set the entity match criteria.

#### `make() -> entity`

Create a new `DynamicDescriptor` entity instance with the same options.

#### `get_name() -> string`

Return the entity name.


---

## IFrameCreateInstance entity

```perl
my $i_frame_create_instance = $client->IFrameCreateInstance;
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `amount` | `string` | No | The amount that the payment iFrame is for |
| `currency` | `string` | No |  |
| `customer` | `hashref` | No |  |
| `initializeTransaction` | `boolean` | No | Make a tranaction init in the background |
| `label` | `string` | Yes | A word or short phrase that describes the iframe instance. |
| `language` | `string` | No |  |
| `reference` | `string` | No | Merchant reference. |
| `timeout` | `number` | No | timeout in seconds |
| `tokens` | `arrayref` | No |  |

### Operations

#### `create($reqdata, $ctrl) -> IFrameCreateInstanceEntity`

Create a new entity with the given data. Returns the created entity and dies on error.

```perl
my $result = $client->IFrameCreateInstance->create({
    'account_id' => 'example_account_id',  # string
    'payment_iframe_id' => 'example_payment_iframe_id',  # string
    'label' => 'example_label',  # string
});
```

### Common Methods

#### `data_get() -> hashref`

Get the entity data.

#### `data_set($data)`

Set the entity data.

#### `match_get() -> hashref`

Get the entity match criteria.

#### `match_set($match)`

Set the entity match criteria.

#### `make() -> entity`

Create a new `IFrameCreateInstance` entity instance with the same options.

#### `get_name() -> string`

Return the entity name.


---

## IFrameInstance entity

```perl
my $i_frame_instance = $client->IFrameInstance;
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `string` | No |  |

### Operations

#### `load($reqmatch, $ctrl) -> IFrameInstanceEntity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get` reads, and dies on error.

```perl
my $result = $client->IFrameInstance->load({ 'id' => 'i_frame_instance_id', 'account_id' => 'account_id', 'payment_iframe_id' => 'payment_iframe_id' });
```

### Common Methods

#### `data_get() -> hashref`

Get the entity data.

#### `data_set($data)`

Set the entity data.

#### `match_get() -> hashref`

Get the entity match criteria.

#### `match_set($match)`

Set the entity match criteria.

#### `make() -> entity`

Create a new `IFrameInstance` entity instance with the same options.

#### `get_name() -> string`

Return the entity name.


---

## Iframe entity

```perl
my $iframe = $client->Iframe;
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `achSettings` | `hashref` | No |  |
| `allowedParentDomains` | `arrayref` | Yes | Only load the iframe if the parent page's domain matches one of the values. |
| `allowedPaymentMethods` | `arrayref` | Yes |  |
| `cardSettings` | `hashref` | No |  |
| `clickToPaySettings` | `hashref` | No | Settings for Click to Pay |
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

#### `create($reqdata, $ctrl) -> IframeEntity`

Create a new entity with the given data. Returns the created entity and dies on error.

```perl
my $result = $client->Iframe->create({
    'account_id' => 'example_account_id',  # string
    'allowedParentDomains' => [],  # arrayref
    'allowedPaymentMethods' => [],  # arrayref
    'label' => 'example_label',  # string
});
```

#### `list($reqmatch, $ctrl) -> arrayref`

List entities matching the given criteria. The match is optional — call `list` with no argument to list all records. Returns an arrayref of entities, one per record (`data_get` reads each record), and dies on error.

```perl
my $results = $client->Iframe->list({ 'account_id' => 'example' });
for my $iframe (@$results) {
    print $iframe->data_get->{id}, "\n";
}
```

#### `load($reqmatch, $ctrl) -> IframeEntity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get` reads, and dies on error.

```perl
my $result = $client->Iframe->load({ 'account_id' => 'account_id', 'iframe_id' => 'iframe_id' });
```

#### `update($reqdata, $ctrl) -> IframeEntity`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and dies on error.

```perl
my $result = $client->Iframe->update({
    'account_id' => 'account_id',
    'iframe_id' => 'iframe_id',
    # Fields to update
});
```

### Common Methods

#### `data_get() -> hashref`

Get the entity data.

#### `data_set($data)`

Set the entity data.

#### `match_get() -> hashref`

Get the entity match criteria.

#### `match_set($match)`

Set the entity match criteria.

#### `make() -> entity`

Create a new `Iframe` entity instance with the same options.

#### `get_name() -> string`

Return the entity name.


---

## Init entity

```perl
my $init = $client->Init;
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `customer` | `hashref` | No |  |
| `description` | `string` | No |  |
| `items` | `arrayref` | No |  |
| `level2` | `hashref` | No |  |
| `level3` | `hashref` | No |  |
| `shippingAddress` | `hashref` | Yes |  |
| `trace` | `hashref` | No |  |

### Operations

#### `create($reqdata, $ctrl) -> InitEntity`

Create a new entity with the given data. Returns the created entity and dies on error.

```perl
my $result = $client->Init->create({
    'account_id' => 'example_account_id',  # string
    'shippingAddress' => {},  # hashref
});
```

### Common Methods

#### `data_get() -> hashref`

Get the entity data.

#### `data_set($data)`

Set the entity data.

#### `match_get() -> hashref`

Get the entity match criteria.

#### `match_set($match)`

Set the entity match criteria.

#### `make() -> entity`

Create a new `Init` entity instance with the same options.

#### `get_name() -> string`

Return the entity name.


---

## ListApiKeyScopesEntry entity

```perl
my $list_api_key_scopes_entry = $client->ListApiKeyScopesEntry;
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `category` | `string` | No | Scoped category |
| `description` | `string` | No | A short description for the scope |
| `enabled` | `boolean` | No | Indicates if the scope is enabled. |
| `level` | `integer` | No | The scopes level. |
| `scope` | `string` | No | | **Scope** | **Description** | |---------------------------------------|------------------------------------| | `pcx:account_updater:results:read` |View Account Updater results | | `pcx:account_updater:schedules:create` |Create an Account… |

### Operations

#### `list($reqmatch, $ctrl) -> arrayref`

List entities matching the given criteria. The match is optional — call `list` with no argument to list all records. Returns an arrayref of entities, one per record (`data_get` reads each record), and dies on error.

```perl
my $results = $client->ListApiKeyScopesEntry->list;
for my $list_api_key_scopes_entry (@$results) {
    print $list_api_key_scopes_entry->data_get->{id}, "\n";
}
```

### Common Methods

#### `data_get() -> hashref`

Get the entity data.

#### `data_set($data)`

Set the entity data.

#### `match_get() -> hashref`

Get the entity match criteria.

#### `match_set($match)`

Set the entity match criteria.

#### `make() -> entity`

Create a new `ListApiKeyScopesEntry` entity instance with the same options.

#### `get_name() -> string`

Return the entity name.


---

## PaymentIframe entity

```perl
my $payment_iframe = $client->PaymentIframe;
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `string` | No |  |

### Operations

#### `remove($reqmatch, $ctrl) -> PaymentIframeEntity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and dies on error.

```perl
my $result = $client->PaymentIframe->remove({ 'id' => 'payment_iframe_id', 'account_id' => 'account_id' });
```

### Common Methods

#### `data_get() -> hashref`

Get the entity data.

#### `data_set($data)`

Set the entity data.

#### `match_get() -> hashref`

Get the entity match criteria.

#### `match_set($match)`

Set the entity match criteria.

#### `make() -> entity`

Create a new `PaymentIframe` entity instance with the same options.

#### `get_name() -> string`

Return the entity name.


---

## ThreeDSecureAuth entity

```perl
my $three_d_secure_auth = $client->ThreeDSecureAuth;
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `browser` | `hashref` | Yes |  |
| `card` | `hashref` | Yes |  |
| `challenge` | `hashref` | No |  |
| `customer` | `hashref` | No |  |
| `purchase` | `hashref` | Yes |  |
| `serverTransactionID` | `string` | No | server transaction id |
| `shipping` | `hashref` | Yes |  |
| `status` | `string` | No | 3DS Internal status |
| `threeDSecureChallengeIndicator` | `string` | No |  |
| `threeDSecureId` | `string` | No | 3DSecure transaction id |
| `trace` | `hashref` | No |  |

### Operations

#### `create($reqdata, $ctrl) -> ThreeDSecureAuthEntity`

Create a new entity with the given data. Returns the created entity and dies on error.

```perl
my $result = $client->ThreeDSecureAuth->create({
    'account_id' => 'example_account_id',  # string
    'resource_id' => 'example_resource_id',  # string
    'browser' => {},  # hashref
    'card' => {},  # hashref
    'purchase' => {},  # hashref
    'shipping' => {},  # hashref
});
```

### Common Methods

#### `data_get() -> hashref`

Get the entity data.

#### `data_set($data)`

Set the entity data.

#### `match_get() -> hashref`

Get the entity match criteria.

#### `match_set($match)`

Set the entity match criteria.

#### `make() -> entity`

Create a new `ThreeDSecureAuth` entity instance with the same options.

#### `get_name() -> string`

Return the entity name.


---

## ThreeDSecureBrowserInit entity

```perl
my $three_d_secure_browser_init = $client->ThreeDSecureBrowserInit;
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

#### `create($reqdata, $ctrl) -> ThreeDSecureBrowserInitEntity`

Create a new entity with the given data. Returns the created entity and dies on error.

```perl
my $result = $client->ThreeDSecureBrowserInit->create({
    'account_id' => 'example_account_id',  # string
    'expiry' => 'example_expiry',  # string
    'pan' => 'example_pan',  # string
});
```

### Common Methods

#### `data_get() -> hashref`

Get the entity data.

#### `data_set($data)`

Set the entity data.

#### `match_get() -> hashref`

Get the entity match criteria.

#### `match_set($match)`

Set the entity match criteria.

#### `make() -> entity`

Create a new `ThreeDSecureBrowserInit` entity instance with the same options.

#### `get_name() -> string`

Return the entity name.


---

## ThreeDSecureStatus entity

```perl
my $three_d_secure_status = $client->ThreeDSecureStatus;
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `error` | `hashref` | No |  |
| `info` | `hashref` | No |  |
| `serverTransactionID` | `string` | No | server transaction id |
| `status` | `string` | No | 3DS Internal status |
| `threeDSecure` | `hashref` | No |  |
| `threeDSecureId` | `string` | No | 3DSecure transaction id |

### Operations

#### `load($reqmatch, $ctrl) -> ThreeDSecureStatusEntity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get` reads, and dies on error.

```perl
my $result = $client->ThreeDSecureStatus->load({ 'account_id' => 'account_id', 'resource_id' => 'resource_id' });
```

### Common Methods

#### `data_get() -> hashref`

Get the entity data.

#### `data_set($data)`

Set the entity data.

#### `match_get() -> hashref`

Get the entity match criteria.

#### `match_set($match)`

Set the entity match criteria.

#### `make() -> entity`

Create a new `ThreeDSecureStatus` entity instance with the same options.

#### `get_name() -> string`

Return the entity name.


---

## TransactionDetail entity

```perl
my $transaction_detail = $client->TransactionDetail;
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `amounts` | `hashref` | Yes |  |
| `auth` | `hashref` | Yes |  |
| `card` | `hashref` | No | Details about the card used for the transaction |
| `customer` | `hashref` | No |  |
| `description` | `string` | No |  |
| `id` | `string` | No | Transaction id. |
| `items` | `arrayref` | No |  |
| `level2` | `hashref` | No |  |
| `level3` | `hashref` | No |  |
| `overrides` | `hashref` | No |  |
| `shippingAddress` | `hashref` | Yes |  |
| `status` | `string` | Yes | The status of the transaction | Status | Description | | ------------- | --------------------------------------------- | | `APPROVED` | The transaction was approved | | `DECLINED` | The transaction was declined | | `FAILED` | ??? |
| `timestamp` | `string` | No |  |
| `trace` | `hashref` | No |  |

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

#### `load($reqmatch, $ctrl) -> TransactionDetailEntity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get` reads, and dies on error.

```perl
my $result = $client->TransactionDetail->load({ 'account_id' => 'account_id', 'transaction_id' => 'transaction_id' });
```

#### `update($reqdata, $ctrl) -> TransactionDetailEntity`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and dies on error.

```perl
my $result = $client->TransactionDetail->update({
    'account_id' => 'account_id',
    'transaction_id' => 'transaction_id',
    # Fields to update
});
```

### Common Methods

#### `data_get() -> hashref`

Get the entity data.

#### `data_set($data)`

Set the entity data.

#### `match_get() -> hashref`

Get the entity match criteria.

#### `match_set($match)`

Set the entity match criteria.

#### `make() -> entity`

Create a new `TransactionDetail` entity instance with the same options.

#### `get_name() -> string`

Return the entity name.


---

## Webhook entity

```perl
my $webhook = $client->Webhook;
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `event` | `string` | Yes |  |
| `id` | `string` | No |  |
| `url` | `string` | Yes | Where we should sent a notification about updates |

### Operations

#### `create($reqdata, $ctrl) -> WebhookEntity`

Create a new entity with the given data. Returns the created entity and dies on error.

```perl
my $result = $client->Webhook->create({
    'account_id' => 'example_account_id',  # string
    'event' => 'example_event',  # string
    'url' => 'example_url',  # string
});
```

#### `list($reqmatch, $ctrl) -> arrayref`

List entities matching the given criteria. The match is optional — call `list` with no argument to list all records. Returns an arrayref of entities, one per record (`data_get` reads each record), and dies on error.

```perl
my $results = $client->Webhook->list({ 'account_id' => 'example' });
for my $webhook (@$results) {
    print $webhook->data_get->{id}, "\n";
}
```

#### `load($reqmatch, $ctrl) -> WebhookEntity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get` reads, and dies on error.

```perl
my $result = $client->Webhook->load({ 'id' => 'webhook_id', 'account_id' => 'account_id' });
```

#### `remove($reqmatch, $ctrl) -> WebhookEntity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and dies on error.

```perl
my $result = $client->Webhook->remove({ 'id' => 'webhook_id', 'account_id' => 'account_id' });
```

#### `update($reqdata, $ctrl) -> WebhookEntity`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and dies on error.

```perl
my $result = $client->Webhook->update({
    'id' => 'webhook_id',
    'account_id' => 'account_id',
    # Fields to update
});
```

### Common Methods

#### `data_get() -> hashref`

Get the entity data.

#### `data_set($data)`

Set the entity data.

#### `match_get() -> hashref`

Get the entity match criteria.

#### `match_set($match)`

Set the entity match criteria.

#### `make() -> entity`

Create a new `Webhook` entity instance with the same options.

#### `get_name() -> string`

Return the entity name.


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

```perl
my $client = BluefinPayconexSDK->new({
    'feature' => {
        'audit' => { 'active' => 1 },
        'clienttrack' => { 'active' => 1 },
        'debug' => { 'active' => 1 },
        'idempotency' => { 'active' => 1 },
        'log' => { 'active' => 1 },
        'metrics' => { 'active' => 1 },
        'paging' => { 'active' => 1 },
        'ratelimit' => { 'active' => 1 },
        'retry' => { 'active' => 1 },
        'telemetry' => { 'active' => 1 },
        'test' => { 'active' => 1 },
        'timeout' => { 'active' => 1 },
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

