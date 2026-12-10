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
| `$options->{secret}` | `string` | API secret for authentication. |
| `$options->{base}` | `string` | Base URL of the API server. |
| `$options->{prefix}` | `string` | URL path prefix prepended to all requests. |
| `$options->{suffix}` | `string` | URL path suffix appended to all requests. |
| `$options->{headers}` | `hashref` | Headers sent with every request. |
| `$options->{params}` | `hashref` | Defaults for the path and query parameters an operation declares, keyed by the model's name or the API's: used where the call and the entity give none, and for the placeholders of a direct request's path. A parameter no operation declares is never sent. |
| `$options->{feature}` | `hashref` | Feature activation flags. |
| `$options->{extend}` | `arrayref` | Additional feature instances to load. |
| `$options->{system}` | `hashref` | System overrides, such as a custom fetch function. |
| `$options->{tls}` | `hashref` | Trust for the transport's TLS: `fingerprint`, the server certificate's SHA-256, bare or colon-paired, or `ca`, a PEM trusted as the authority. Verification stays on. |


### Servers

The API declares these servers. Pass a name from the table as the `server`
option to send each request to that server's URL. A `base` option wins over
it, and with neither the client uses the first server.

| Name | URL |
| --- | --- |
| `prod` | `https://api.payconex.net/` |
| `cert` | `https://api-cert.payconex.net` |


### Static Methods

#### `BluefinPayconexSDK->test($testopts, $sdkopts)`

Create a test client with mock features active. Both arguments may be `undef`.

```perl
my $client = BluefinPayconexSDK->test();
```


### Instance Methods

#### `Account($entopts)`

Create a new `Account` entity instance. Pass `undef` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `AccountUpdaterScheduleWithResult($entopts)`

Create a new `AccountUpdaterScheduleWithResult` entity instance. Pass `undef` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `AccountUpdaterSubscriptionWithResult($entopts)`

Create a new `AccountUpdaterSubscriptionWithResult` entity instance. Pass `undef` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `AccountUpdaterUpdate($entopts)`

Create a new `AccountUpdaterUpdate` entity instance. Pass `undef` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `ApiKey($entopts)`

Create a new `ApiKey` entity instance. Pass `undef` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `ApiKeyScope($entopts)`

Create a new `ApiKeyScope` entity instance. Pass `undef` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `ApplePayMerchantDetail($entopts)`

Create a new `ApplePayMerchantDetail` entity instance. Pass `undef` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `ApplePaySession($entopts)`

Create a new `ApplePaySession` entity instance. Pass `undef` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `DynamicDescriptor($entopts)`

Create a new `DynamicDescriptor` entity instance. Pass `undef` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Iframe($entopts)`

Create a new `Iframe` entity instance. Pass `undef` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `IframeInstance($entopts)`

Create a new `IframeInstance` entity instance. Pass `undef` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `N3D($entopts)`

Create a new `N3D` entity instance. Pass `undef` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Record($entopts)`

Create a new `Record` entity instance. Pass `undef` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Subscription($entopts)`

Create a new `Subscription` entity instance. Pass `undef` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `ThreeDSecureBrowserAuthenticate($entopts)`

Create a new `ThreeDSecureBrowserAuthenticate` entity instance. Pass `undef` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `ThreeDSecureBrowserInit($entopts)`

Create a new `ThreeDSecureBrowserInit` entity instance. Pass `undef` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `TransactionDetail($entopts)`

Create a new `TransactionDetail` entity instance. Pass `undef` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `TransactionMeta($entopts)`

Create a new `TransactionMeta` entity instance. Pass `undef` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Webhook($entopts)`

Create a new `Webhook` entity instance. Pass `undef` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `options_map() -> hashref`

Return a deep copy of the current SDK options.

#### `get_utility() -> utility`

Return a copy of the SDK utility object.

#### `direct($fetchargs) -> hashref`

Make a direct HTTP request to any API endpoint. Returns a result `hashref` with `ok`, `status`, `headers`, `data`, and `text` (or `err` on failure). This escape hatch never dies — branch on `$result->{ok}`.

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

## Account entity

```perl
my $account = $client->Account;
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `string` | No |  |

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

Create a new `Account` entity instance with the same options.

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
| `createdAt` | `string` | Yes | When this record was created |
| `enabled` | `boolean` | Yes | Whether this record is enabled or not |
| `expiry` | `string` | No | The card expiration of the record |
| `id` | `string` | Yes | The ID of this record |
| `mostRecentUpdate` | `hashref` | No |  |
| `token` | `string` | Yes | The token that can be used to fetch the real PAN to be updated |
| `type` | `string` | Yes | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `updatedAt` | `string` | Yes | When this record was updated |

### Operations

#### `list($reqmatch, $ctrl) -> arrayref`

List entities matching the given criteria. The match must include `account_id`, `schedule_id`. Returns an arrayref of entities, one per record (`data_get` reads each record), and dies on error.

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

#### `list($reqmatch, $ctrl) -> arrayref`

List entities matching the given criteria. The match must include `account_id`, `update_id`. Returns an arrayref of entities, one per record (`data_get` reads each record), and dies on error.

```perl
my $results = $client->AccountUpdaterUpdate->list({ 'account_id' => 'example', 'update_id' => 'example' });
for my $account_updater_update (@$results) {
    print $account_updater_update->data_get->{id}, "\n";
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

#### `list($reqmatch, $ctrl) -> arrayref`

List entities matching the given criteria. The match must include `account_id`. Returns an arrayref of entities, one per record (`data_get` reads each record), and dies on error.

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

#### `create($reqdata, $ctrl) -> ApiKeyEntity`

Create a new entity with the given data. Returns the created entity and dies on error.

```perl
my $result = $client->ApiKey->create({
    'account_id' => 'example_account_id',  # string
    'label' => 'example_label',  # string
    'scopes' => [],  # arrayref
});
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

#### `remove($reqmatch, $ctrl) -> ApiKeyEntity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and dies on error.

```perl
my $result = $client->ApiKey->remove({ 'id' => 'api_key_id', 'account_id' => 'account_id' });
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

## ApiKeyScope entity

```perl
my $api_key_scope = $client->ApiKeyScope;
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `category` | `string` | No | Scoped category |
| `description` | `string` | No | A short description for the scope |
| `enabled` | `boolean` | No | Indicates if the scope is enabled. |
| `level` | `integer` | No | The scopes level. |
| `scope` | `string` | No | \| **Scope** \| **Description** \| \|---------------------------------------\|------------------------------------\| \| `pcx:account_updater:results:read` \|View Account Updater results \| \| `pcx:account_updater:schedules:create` \|Create an… |

### Operations

#### `list($reqmatch, $ctrl) -> arrayref`

List entities matching the given criteria. The match is optional — call `list` with no argument to list all records. Returns an arrayref of entities, one per record (`data_get` reads each record), and dies on error.

```perl
my $results = $client->ApiKeyScope->list;
for my $api_key_scope (@$results) {
    print $api_key_scope->data_get->{id}, "\n";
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

Create a new `ApiKeyScope` entity instance with the same options.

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

| Field | load | create |
| --- | --- | --- |
| `domains` | - | - |
| `merchantUrl` | - | Yes |
| `partnerMerchantName` | - | - |
| `payconexAccountId` | - | - |

### Operations

#### `load($reqmatch, $ctrl) -> ApplePayMerchantDetailEntity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get` reads, and dies on error.

```perl
my $result = $client->ApplePayMerchantDetail->load({ 'account_id' => 1 });
```

#### `create($reqdata, $ctrl) -> ApplePayMerchantDetailEntity`

Create a new entity with the given data. Returns the created entity and dies on error.

```perl
my $result = $client->ApplePayMerchantDetail->create({
    'account_id' => 1,  # integer
    'domains' => [],  # arrayref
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

#### `list($reqmatch, $ctrl) -> arrayref`

List entities matching the given criteria. The match must include `account_id`. Returns an arrayref of entities, one per record (`data_get` reads each record), and dies on error.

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

#### `create($reqdata, $ctrl) -> DynamicDescriptorEntity`

Create a new entity with the given data. Returns the created entity and dies on error.

```perl
my $result = $client->DynamicDescriptor->create({
    'account_id' => 'example_account_id',  # string
    'city' => 'example_city',  # string
    'descriptor' => 'example_descriptor',  # string
    'name' => 'example_name',  # string
    'state' => 'example_state',  # string
});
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

#### `remove($reqmatch, $ctrl) -> DynamicDescriptorEntity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and dies on error.

```perl
my $result = $client->DynamicDescriptor->remove({ 'id' => 'dynamic_descriptor_id', 'account_id' => 'account_id' });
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

#### `list($reqmatch, $ctrl) -> arrayref`

List entities matching the given criteria. The match must include `account_id`. Returns an arrayref of entities, one per record (`data_get` reads each record), and dies on error.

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

#### `update($reqdata, $ctrl) -> IframeEntity`

Update an existing entity. Returns the updated entity and dies on error.

```perl
my $result = $client->Iframe->update({
    'account_id' => 'account_id',
    'iframe_id' => 'iframe_id',
    # Fields to update
});
```

#### `remove($reqmatch, $ctrl) -> IframeEntity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and dies on error.

```perl
my $result = $client->Iframe->remove({ 'account_id' => 'account_id', 'iframe_id' => 'iframe_id' });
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

## IframeInstance entity

```perl
my $iframe_instance = $client->IframeInstance;
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `amount` | `string` | No | The amount that the payment iFrame is for |
| `currency` | `string` | No |  |
| `customer` | `hashref` | No |  |
| `id` | `string` | No |  |
| `initializeTransaction` | `boolean` | No | Make a tranaction init in the background |
| `label` | `string` | Yes | A word or short phrase that describes the iframe instance. |
| `language` | `string` | No |  |
| `reference` | `string` | No | Merchant reference. |
| `timeout` | `number` | No | timeout in seconds |
| `tokens` | `arrayref` | No |  |

### Operations

#### `load($reqmatch, $ctrl) -> IframeInstanceEntity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get` reads, and dies on error.

```perl
my $result = $client->IframeInstance->load({ 'id' => 'iframe_instance_id', 'account_id' => 'account_id', 'payment_iframe_id' => 'payment_iframe_id' });
```

#### `create($reqdata, $ctrl) -> IframeInstanceEntity`

Create a new entity with the given data. Returns the created entity and dies on error.

```perl
my $result = $client->IframeInstance->create({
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

Create a new `IframeInstance` entity instance with the same options.

#### `get_name() -> string`

Return the entity name.


---

## N3D entity

```perl
my $n3_d = $client->N3D;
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

Create a new `N3D` entity instance with the same options.

#### `get_name() -> string`

Return the entity name.


---

## Record entity

```perl
my $record = $client->Record;
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `string` | No |  |

### Operations

#### `remove($reqmatch, $ctrl) -> RecordEntity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and dies on error.

```perl
my $result = $client->Record->remove({ 'id' => 'record_id', 'account_id' => 'account_id', 'subscription_id' => 'subscription_id' });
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

Create a new `Record` entity instance with the same options.

#### `get_name() -> string`

Return the entity name.


---

## Subscription entity

```perl
my $subscription = $client->Subscription;
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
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

#### `load($reqmatch, $ctrl) -> SubscriptionEntity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get` reads, and dies on error.

```perl
my $result = $client->Subscription->load({ 'id' => 'subscription_id', 'account_id' => 'account_id' });
```

#### `update($reqdata, $ctrl) -> SubscriptionEntity`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and dies on error.

```perl
my $result = $client->Subscription->update({
    'id' => 'subscription_id',
    'account_id' => 'account_id',
    # Fields to update
});
```

#### `remove($reqmatch, $ctrl) -> SubscriptionEntity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and dies on error.

```perl
my $result = $client->Subscription->remove({ 'id' => 'subscription_id', 'account_id' => 'account_id' });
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

Create a new `Subscription` entity instance with the same options.

#### `get_name() -> string`

Return the entity name.


---

## ThreeDSecureBrowserAuthenticate entity

```perl
my $three_d_secure_browser_authenticate = $client->ThreeDSecureBrowserAuthenticate;
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `browser` | `hashref` | No |  |
| `card` | `hashref` | No |  |
| `challenge` | `hashref` | No |  |
| `customer` | `scalar` | No |  |
| `purchase` | `hashref` | No |  |
| `serverTransactionID` | `string` | No | server transaction id |
| `shipping` | `hashref` | No |  |
| `status` | `string` | No | 3DS Internal status |
| `threeDSecureChallengeIndicator` | `string` | No |  |
| `threeDSecureId` | `string` | No | 3DSecure transaction id |
| `trace` | `hashref` | No |  |

### Operations

#### `create($reqdata, $ctrl) -> ThreeDSecureBrowserAuthenticateEntity`

Create a new entity with the given data. Returns the created entity and dies on error.

```perl
my $result = $client->ThreeDSecureBrowserAuthenticate->create({
    'account_id' => 'example_account_id',  # string
    'resource_id' => 'example_resource_id',  # string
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

Create a new `ThreeDSecureBrowserAuthenticate` entity instance with the same options.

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
| `acsResultUrl` | `scalar` | No | acs result checker url |
| `acsUrl` | `scalar` | No | acs url |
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

## TransactionDetail entity

```perl
my $transaction_detail = $client->TransactionDetail;
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `amounts` | `hashref` | No |  |
| `auth` | `hashref` | No |  |
| `card` | `hashref` | No | Details about the card used for the transaction |
| `customer` | `hashref` | No |  |
| `description` | `string` | No |  |
| `id` | `string` | No | Transaction id. |
| `items` | `arrayref` | No |  |
| `level2` | `hashref` | No |  |
| `level3` | `hashref` | No |  |
| `overrides` | `hashref` | No |  |
| `shippingAddress` | `hashref` | No |  |
| `status` | `string` | Yes | The status of the transaction \| Status \| Description \| \| ------------- \| --------------------------------------------- \| \| `APPROVED` \| The transaction was approved \| \| `DECLINED` \| The transaction was declined \| \| `FAILED` \| ??? |
| `timestamp` | `string` | No |  |
| `trace` | `hashref` | No |  |

### Operations

#### `load($reqmatch, $ctrl) -> TransactionDetailEntity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get` reads, and dies on error.

```perl
my $result = $client->TransactionDetail->load({ 'account_id' => 'account_id', 'transaction_id' => 'transaction_id' });
```

#### `update($reqdata, $ctrl) -> TransactionDetailEntity`

Update an existing entity. Returns the updated entity and dies on error.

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

## TransactionMeta entity

```perl
my $transaction_meta = $client->TransactionMeta;
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `customer` | `hashref` | No |  |
| `description` | `string` | No |  |
| `items` | `arrayref` | No |  |
| `level2` | `hashref` | No |  |
| `level3` | `hashref` | No |  |
| `shippingAddress` | `hashref` | No |  |
| `trace` | `hashref` | No |  |

### Operations

#### `create($reqdata, $ctrl) -> TransactionMetaEntity`

Create a new entity with the given data. Returns the created entity and dies on error.

```perl
my $result = $client->TransactionMeta->create({
    'account_id' => 'example_account_id',  # string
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

Create a new `TransactionMeta` entity instance with the same options.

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

#### `list($reqmatch, $ctrl) -> arrayref`

List entities matching the given criteria. The match must include `account_id`. Returns an arrayref of entities, one per record (`data_get` reads each record), and dies on error.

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

#### `create($reqdata, $ctrl) -> WebhookEntity`

Create a new entity with the given data. Returns the created entity and dies on error.

```perl
my $result = $client->Webhook->create({
    'account_id' => 'example_account_id',  # string
    'event' => 'example_event',  # string
    'url' => 'example_url',  # string
});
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

#### `remove($reqmatch, $ctrl) -> WebhookEntity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and dies on error.

```perl
my $result = $client->Webhook->remove({ 'id' => 'webhook_id', 'account_id' => 'account_id' });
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

```perl
my $client = BluefinPayconexSDK->new({
    'feature' => {
        'audit' => { 'active' => 1 },
        'clienttrack' => { 'active' => 1 },
        'debug' => { 'active' => 1 },
        'hmac' => { 'active' => 1 },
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

