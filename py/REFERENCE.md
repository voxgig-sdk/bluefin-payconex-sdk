# BluefinPayconex Python SDK Reference

Complete API reference for the BluefinPayconex Python SDK.


## BluefinPayconexSDK

### Constructor

```python
from bluefinpayconex_sdk import BluefinPayconexSDK

client = BluefinPayconexSDK(options)
```

Create a new SDK client instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `options` | `dict` | SDK configuration options. |
| `options["apikey"]` | `str` | API key for authentication. |
| `options["secret"]` | `str` | API secret for authentication. |
| `options["base"]` | `str` | Base URL of the API server. |
| `options["prefix"]` | `str` | URL path prefix prepended to all requests. |
| `options["suffix"]` | `str` | URL path suffix appended to all requests. |
| `options["headers"]` | `dict` | Headers sent with every request. |
| `options["params"]` | `dict` | Defaults for the path and query parameters an operation declares, keyed by the model's name or the API's: used where the call and the entity give none, and for the placeholders of a direct request's path. A parameter no operation declares is never sent. |
| `options["feature"]` | `dict` | Feature activation flags. |
| `options["extend"]` | `list` | Additional feature instances to load. |
| `options["system"]` | `dict` | System overrides, such as a custom fetch function. |
| `options["tls"]` | `dict` | Trust for the transport's TLS: `fingerprint`, the server certificate's SHA-256, bare or colon-paired, or `ca`, a PEM trusted as the authority. Verification stays on. |


### Servers

The API declares these servers. Pass a name from the table as the `server`
option to send each request to that server's URL. A `base` option wins over
it, and with neither the client uses the first server.

| Name | URL |
| --- | --- |
| `prod` | `https://api.payconex.net/` |
| `cert` | `https://api-cert.payconex.net` |


### Static Methods

#### `BluefinPayconexSDK.test(testopts=None, sdkopts=None)`

Create a test client with mock features active. Both arguments may be `None`.

```python
client = BluefinPayconexSDK.test()
```


### Instance Methods

#### `Account(data=None)`

Create a new `AccountEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `AccountUpdaterScheduleWithResult(data=None)`

Create a new `AccountUpdaterScheduleWithResultEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `AccountUpdaterSubscriptionWithResult(data=None)`

Create a new `AccountUpdaterSubscriptionWithResultEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `AccountUpdaterUpdate(data=None)`

Create a new `AccountUpdaterUpdateEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `ApiKey(data=None)`

Create a new `ApiKeyEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `ApiKeyScope(data=None)`

Create a new `ApiKeyScopeEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `ApplePayMerchantDetail(data=None)`

Create a new `ApplePayMerchantDetailEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `ApplePaySession(data=None)`

Create a new `ApplePaySessionEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `DynamicDescriptor(data=None)`

Create a new `DynamicDescriptorEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Iframe(data=None)`

Create a new `IframeEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `IframeInstance(data=None)`

Create a new `IframeInstanceEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `N3D(data=None)`

Create a new `N3DEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Record(data=None)`

Create a new `RecordEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Subscription(data=None)`

Create a new `SubscriptionEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `ThreeDSecureBrowserAuthenticate(data=None)`

Create a new `ThreeDSecureBrowserAuthenticateEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `ThreeDSecureBrowserInit(data=None)`

Create a new `ThreeDSecureBrowserInitEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `TransactionDetail(data=None)`

Create a new `TransactionDetailEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `TransactionMeta(data=None)`

Create a new `TransactionMetaEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Webhook(data=None)`

Create a new `WebhookEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `options_map() -> dict`

Return a deep copy of the current SDK options.

#### `get_utility() -> Utility`

Return a copy of the SDK utility object.

#### `direct(fetchargs=None) -> dict`

Make a direct HTTP request to any API endpoint. Returns a result `dict` with `ok`, `status`, `headers`, `data`, and `text` (or `err` on failure). This escape hatch never raises — branch on `result["ok"]`.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `fetchargs["path"]` | `str` | URL path with optional `{param}` placeholders. |
| `fetchargs["method"]` | `str` | HTTP method (default: `"GET"`). |
| `fetchargs["params"]` | `dict` | Path parameter values. |
| `fetchargs["query"]` | `dict` | Query string parameters. |
| `fetchargs["headers"]` | `dict` | Request headers (merged with defaults). |
| `fetchargs["body"]` | `any` | Request body (dicts are JSON-serialized). |

**Returns:** `result_dict`

#### `prepare(fetchargs=None) -> dict`

Prepare a fetch definition without sending. Returns the `fetchdef` and raises on error.


---

## AccountEntity

```python
account = client.Account()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `str` | No |  |

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `AccountEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## AccountUpdaterScheduleWithResultEntity

```python
account_updater_schedule_with_result = client.AccountUpdaterScheduleWithResult()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `createdAt` | `str` | Yes | When this record was created |
| `enabled` | `bool` | Yes | Whether this record is enabled or not |
| `expiry` | `str` | No | The card expiration of the record |
| `id` | `str` | Yes | The ID of this record |
| `mostRecentUpdate` | `dict` | No |  |
| `token` | `str` | Yes | The token that can be used to fetch the real PAN to be updated |
| `type` | `str` | Yes | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `updatedAt` | `str` | Yes | When this record was updated |

### Operations

#### `list(reqmatch=None, ctrl=None) -> list[AccountUpdaterScheduleWithResultEntity]`

List entities matching the given criteria. The match must include `account_id`, `schedule_id`. Returns a list of entities, one per record, and raises on error.

```python
results = client.AccountUpdaterScheduleWithResult().list({"account_id": "example", "schedule_id": "example"})
for account_updater_schedule_with_result in results:
    print(account_updater_schedule_with_result.data_get())
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `AccountUpdaterScheduleWithResultEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## AccountUpdaterSubscriptionWithResultEntity

```python
account_updater_subscription_with_result = client.AccountUpdaterSubscriptionWithResult()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `account_updater_pan_updates` | `list` | No | Details about the subscription to create |
| `createdAt` | `str` | No | When this schedule was created |
| `enabled` | `bool` | No | Whether this schedule is enabled or not |
| `id` | `str` | No | The ID of the schedule |
| `periodDate` | `str` | No | The date that should be used to calculate when a schedule should run |
| `periodId` | `str` | No | How often a specified action should happen. |
| `records` | `list` | No |  |
| `responseFormat` | `str` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `str` | No | The ShieldConex template reference |
| `updatedAt` | `str` | No | When this record was last updated |

### Operations

#### `create(reqdata, ctrl=None) -> AccountUpdaterSubscriptionWithResultEntity`

Create a new entity with the given data. Returns the created entity and raises on error.

```python
result = client.AccountUpdaterSubscriptionWithResult().create({
    "account_id": "example_account_id",  # str
    "subscription_id": "example_subscription_id",  # str
})
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `AccountUpdaterSubscriptionWithResultEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## AccountUpdaterUpdateEntity

```python
account_updater_update = client.AccountUpdaterUpdate()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `accountUpdaterScheduleRecordId` | `str` | No | The Account Updater Schedule record associated with this update |
| `format` | `str` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `id` | `str` | No | The ID of this specific update |
| `newExpiry` | `str` | No | The new expiry that was fetched from the Account Updater |
| `newToken` | `str` | No | The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, or a raw PAN, depending on the requested format) |
| `oldExpiry` | `str` | No | The old expiry from before the update happened |
| `oldToken` | `str` | No | The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, depending on how the schedule was created) |
| `recurringSchedules` | `list` | No | The list of PayConex recurring schedules associated with this update |
| `status` | `str` | No | The status that was returned for a specific update request from the AccountUpdater Service. |
| `updateId` | `str` | No | The ID linking updates together |
| `updatedAt` | `str` | No | The time that the record was updated at |

### Operations

#### `list(reqmatch=None, ctrl=None) -> list[AccountUpdaterUpdateEntity]`

List entities matching the given criteria. The match must include `account_id`, `update_id`. Returns a list of entities, one per record, and raises on error.

```python
results = client.AccountUpdaterUpdate().list({"account_id": "example", "update_id": "example"})
for account_updater_update in results:
    print(account_updater_update.data_get())
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `AccountUpdaterUpdateEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## ApiKeyEntity

```python
api_key = client.ApiKey()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `accounts` | `list` | No |  |
| `enabled` | `bool` | No | Indicates if the key is enabled. |
| `expiresAt` | `str` | No | Timestamp at which point this API Key will expire. |
| `expiresIn` | `str` | No | How long this key should live for. |
| `id` | `str` | No | The ID of this APIKey |
| `label` | `str` | No | A word or short phrase that describes an API Key. |
| `methods` | `list` | No |  |
| `scopes` | `list` | No |  |
| `secret` | `str` | No | Secret Key. |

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

#### `list(reqmatch=None, ctrl=None) -> list[ApiKeyEntity]`

List entities matching the given criteria. The match must include `account_id`. Returns a list of entities, one per record, and raises on error.

```python
results = client.ApiKey().list({"account_id": "example"})
for api_key in results:
    print(api_key.data_get())
```

#### `load(reqmatch, ctrl=None) -> ApiKeyEntity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get()` reads, and raises on error.

```python
result = client.ApiKey().load({"id": "api_key_id", "account_id": "account_id"})
```

#### `create(reqdata, ctrl=None) -> ApiKeyEntity`

Create a new entity with the given data. Returns the created entity and raises on error.

```python
result = client.ApiKey().create({
    "account_id": "example_account_id",  # str
    "label": "example_label",  # str
    "scopes": [],  # list
})
```

#### `update(reqdata, ctrl=None) -> ApiKeyEntity`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and raises on error.

```python
result = client.ApiKey().update({
    "id": "api_key_id",
    "account_id": "account_id",
    # Fields to update
})
```

#### `remove(reqmatch, ctrl=None) -> ApiKeyEntity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```python
result = client.ApiKey().remove({"id": "api_key_id", "account_id": "account_id"})
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `ApiKeyEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## ApiKeyScopeEntity

```python
api_key_scope = client.ApiKeyScope()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `category` | `str` | No | Scoped category |
| `description` | `str` | No | A short description for the scope |
| `enabled` | `bool` | No | Indicates if the scope is enabled. |
| `level` | `int` | No | The scopes level. |
| `scope` | `str` | No | \| **Scope** \| **Description** \| \|---------------------------------------\|------------------------------------\| \| `pcx:account_updater:results:read` \|View Account Updater results \| \| `pcx:account_updater:schedules:create` \|Create an… |

### Operations

#### `list(reqmatch=None, ctrl=None) -> list[ApiKeyScopeEntity]`

List entities matching the given criteria. The match is optional — call `list()` with no argument to list all records. Returns a list of entities, one per record, and raises on error.

```python
results = client.ApiKeyScope().list()
for api_key_scope in results:
    print(api_key_scope.data_get())
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `ApiKeyScopeEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## ApplePayMerchantDetailEntity

```python
apple_pay_merchant_detail = client.ApplePayMerchantDetail()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `domains` | `list` | Yes | The list of domains registered with ApplePay |
| `merchantUrl` | `str` | Yes | The Merchant URL |
| `partnerMerchantName` | `str` | No | The display name of the merchant |
| `payconexAccountId` | `str` | Yes | The Account ID of the account that made the request |

### Field Usage by Operation

| Field | load | create |
| --- | --- | --- |
| `domains` | - | - |
| `merchantUrl` | - | Yes |
| `partnerMerchantName` | - | - |
| `payconexAccountId` | - | - |

### Operations

#### `load(reqmatch, ctrl=None) -> ApplePayMerchantDetailEntity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get()` reads, and raises on error.

```python
result = client.ApplePayMerchantDetail().load({"account_id": 1})
```

#### `create(reqdata, ctrl=None) -> ApplePayMerchantDetailEntity`

Create a new entity with the given data. Returns the created entity and raises on error.

```python
result = client.ApplePayMerchantDetail().create({
    "account_id": 1,  # int
    "domains": [],  # list
})
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `ApplePayMerchantDetailEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## ApplePaySessionEntity

```python
apple_pay_session = client.ApplePaySession()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `displayName` | `str` | No | The name that will be printed on the button |
| `display_name` | `str` | No | The name to be displayed on the payment sheet |
| `domainName` | `str` | No | The domain that requested the payment session |
| `epochTimestamp` | `int` | No | The timestamp for when the session was requested |
| `expiresAt` | `int` | No | When the session expires |
| `merchantIdentifier` | `str` | No | The Base64 representation of the merhchant identifier |
| `merchantSessionIdentifier` | `str` | No | The identifier for the current session |
| `nonce` | `int` | No | A unique nonce |
| `operationalAnalyticsIdentifier` | `str` | No | Identifier for Apple Analytics |
| `referrer` | `str` | Yes | The domain that the button will be loaded on |
| `retries` | `int` | No | The number of retries |
| `signature` | `str` | No | The signature returned by Apple |

### Operations

#### `create(reqdata, ctrl=None) -> ApplePaySessionEntity`

Create a new entity with the given data. Returns the created entity and raises on error.

```python
result = client.ApplePaySession().create({
    "account_id": 1,  # int
    "referrer": "example_referrer",  # str
})
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `ApplePaySessionEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## DynamicDescriptorEntity

```python
dynamic_descriptor = client.DynamicDescriptor()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `city` | `str` | No | City for the dynamic descriptor |
| `descriptor` | `str` | No | Descriptor content |
| `id` | `str` | No | The Alphanumeric ID of the dynamic descriptor |
| `name` | `str` | No | Name of the dynamic descriptor |
| `state` | `str` | No |  |

### Field Usage by Operation

| Field | load | list | create | update | remove |
| --- | --- | --- | --- | --- | --- |
| `city` | - | - | Yes | - | - |
| `descriptor` | - | - | Yes | - | - |
| `id` | - | - | - | - | - |
| `name` | - | - | Yes | - | - |
| `state` | - | - | Yes | - | - |

### Operations

#### `list(reqmatch=None, ctrl=None) -> list[DynamicDescriptorEntity]`

List entities matching the given criteria. The match must include `account_id`. Returns a list of entities, one per record, and raises on error.

```python
results = client.DynamicDescriptor().list({"account_id": "example"})
for dynamic_descriptor in results:
    print(dynamic_descriptor.data_get())
```

#### `load(reqmatch, ctrl=None) -> DynamicDescriptorEntity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get()` reads, and raises on error.

```python
result = client.DynamicDescriptor().load({"id": "dynamic_descriptor_id", "account_id": "account_id"})
```

#### `create(reqdata, ctrl=None) -> DynamicDescriptorEntity`

Create a new entity with the given data. Returns the created entity and raises on error.

```python
result = client.DynamicDescriptor().create({
    "account_id": "example_account_id",  # str
    "city": "example_city",  # str
    "descriptor": "example_descriptor",  # str
    "name": "example_name",  # str
    "state": "example_state",  # str
})
```

#### `update(reqdata, ctrl=None) -> DynamicDescriptorEntity`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and raises on error.

```python
result = client.DynamicDescriptor().update({
    "id": "dynamic_descriptor_id",
    "account_id": "account_id",
    # Fields to update
})
```

#### `remove(reqmatch, ctrl=None) -> DynamicDescriptorEntity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```python
result = client.DynamicDescriptor().remove({"id": "dynamic_descriptor_id", "account_id": "account_id"})
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `DynamicDescriptorEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## IframeEntity

```python
iframe = client.Iframe()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `achSettings` | `dict` | No |  |
| `allowedParentDomains` | `list` | Yes | Only load the iframe if the parent page's domain matches one of the values. |
| `allowedPaymentMethods` | `list` | Yes |  |
| `cardSettings` | `dict` | No |  |
| `clickToPaySettings` | `dict` | No | Settings for Click to Pay |
| `currency` | `str` | No |  |
| `id` | `str` | No |  |
| `label` | `str` | Yes | A word or short phrase that describes the iframe instance. |
| `language` | `str` | No | The language to render the payment form in |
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

#### `list(reqmatch=None, ctrl=None) -> list[IframeEntity]`

List entities matching the given criteria. The match must include `account_id`. Returns a list of entities, one per record, and raises on error.

```python
results = client.Iframe().list({"account_id": "example"})
for iframe in results:
    print(iframe.data_get())
```

#### `load(reqmatch, ctrl=None) -> IframeEntity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get()` reads, and raises on error.

```python
result = client.Iframe().load({"account_id": "account_id", "iframe_id": "iframe_id"})
```

#### `create(reqdata, ctrl=None) -> IframeEntity`

Create a new entity with the given data. Returns the created entity and raises on error.

```python
result = client.Iframe().create({
    "account_id": "example_account_id",  # str
    "allowedParentDomains": [],  # list
    "allowedPaymentMethods": [],  # list
    "label": "example_label",  # str
})
```

#### `update(reqdata, ctrl=None) -> IframeEntity`

Update an existing entity. Returns the updated entity and raises on error.

```python
result = client.Iframe().update({
    "account_id": "account_id",
    "iframe_id": "iframe_id",
    # Fields to update
})
```

#### `remove(reqmatch, ctrl=None) -> IframeEntity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```python
result = client.Iframe().remove({"account_id": "account_id", "iframe_id": "iframe_id"})
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `IframeEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## IframeInstanceEntity

```python
iframe_instance = client.IframeInstance()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `amount` | `str` | No | The amount that the payment iFrame is for |
| `currency` | `str` | No |  |
| `customer` | `dict` | No |  |
| `id` | `str` | No |  |
| `initializeTransaction` | `bool` | No | Make a tranaction init in the background |
| `label` | `str` | Yes | A word or short phrase that describes the iframe instance. |
| `language` | `str` | No |  |
| `reference` | `str` | No | Merchant reference. |
| `timeout` | `float` | No | timeout in seconds |
| `tokens` | `list` | No |  |

### Operations

#### `load(reqmatch, ctrl=None) -> IframeInstanceEntity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get()` reads, and raises on error.

```python
result = client.IframeInstance().load({"id": "iframe_instance_id", "account_id": "account_id", "payment_iframe_id": "payment_iframe_id"})
```

#### `create(reqdata, ctrl=None) -> IframeInstanceEntity`

Create a new entity with the given data. Returns the created entity and raises on error.

```python
result = client.IframeInstance().create({
    "account_id": "example_account_id",  # str
    "payment_iframe_id": "example_payment_iframe_id",  # str
    "label": "example_label",  # str
})
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `IframeInstanceEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## N3DEntity

```python
n3_d = client.N3D()
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `N3DEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## RecordEntity

```python
record = client.Record()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `str` | No |  |

### Operations

#### `remove(reqmatch, ctrl=None) -> RecordEntity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```python
result = client.Record().remove({"id": "record_id", "account_id": "account_id", "subscription_id": "subscription_id"})
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `RecordEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## SubscriptionEntity

```python
subscription = client.Subscription()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `createdAt` | `str` | No | When this schedule was created |
| `enabled` | `bool` | No | Whether this schedule is enabled or not |
| `id` | `str` | No | The ID of the schedule |
| `periodDate` | `str` | No | The date that should be used to calculate when a schedule should run |
| `periodId` | `str` | No | How often a specified action should happen. |
| `records` | `list` | No |  |
| `responseFormat` | `str` | No | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `str` | No | The ShieldConex template reference |
| `updatedAt` | `str` | No | When this record was last updated |

### Operations

#### `load(reqmatch, ctrl=None) -> SubscriptionEntity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get()` reads, and raises on error.

```python
result = client.Subscription().load({"id": "subscription_id", "account_id": "account_id"})
```

#### `update(reqdata, ctrl=None) -> SubscriptionEntity`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and raises on error.

```python
result = client.Subscription().update({
    "id": "subscription_id",
    "account_id": "account_id",
    # Fields to update
})
```

#### `remove(reqmatch, ctrl=None) -> SubscriptionEntity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```python
result = client.Subscription().remove({"id": "subscription_id", "account_id": "account_id"})
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `SubscriptionEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## ThreeDSecureBrowserAuthenticateEntity

```python
three_d_secure_browser_authenticate = client.ThreeDSecureBrowserAuthenticate()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `browser` | `dict` | No |  |
| `card` | `dict` | No |  |
| `challenge` | `dict` | No |  |
| `customer` | `dict \| None` | No |  |
| `purchase` | `dict` | No |  |
| `serverTransactionID` | `str` | No | server transaction id |
| `shipping` | `dict` | No |  |
| `status` | `str` | No | 3DS Internal status |
| `threeDSecureChallengeIndicator` | `str` | No |  |
| `threeDSecureId` | `str` | No | 3DSecure transaction id |
| `trace` | `dict` | No |  |

### Operations

#### `create(reqdata, ctrl=None) -> ThreeDSecureBrowserAuthenticateEntity`

Create a new entity with the given data. Returns the created entity and raises on error.

```python
result = client.ThreeDSecureBrowserAuthenticate().create({
    "account_id": "example_account_id",  # str
    "resource_id": "example_resource_id",  # str
})
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `ThreeDSecureBrowserAuthenticateEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## ThreeDSecureBrowserInitEntity

```python
three_d_secure_browser_init = client.ThreeDSecureBrowserInit()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `acsResultUrl` | `str \| None` | No | acs result checker url |
| `acsUrl` | `str \| None` | No | acs url |
| `cvv` | `str` | No |  |
| `expiry` | `str` | Yes | The expiration date of the card |
| `pan` | `str` | Yes |  |
| `paymentDetailsReference` | `str` | No | This is a reference to your payment details, separate to your Bluefin Payment token reference |
| `serverTransactionID` | `str` | No | server transaction id |
| `status` | `str` | No | 3DS Internal status |
| `threeDSecureData` | `str` | No | Acs method base 64 encoded url and token |
| `threeDSecureId` | `str` | No | 3DSecure transaction id |

### Operations

#### `create(reqdata, ctrl=None) -> ThreeDSecureBrowserInitEntity`

Create a new entity with the given data. Returns the created entity and raises on error.

```python
result = client.ThreeDSecureBrowserInit().create({
    "account_id": "example_account_id",  # str
    "expiry": "example_expiry",  # str
    "pan": "example_pan",  # str
})
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `ThreeDSecureBrowserInitEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## TransactionDetailEntity

```python
transaction_detail = client.TransactionDetail()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `amounts` | `dict` | No |  |
| `auth` | `dict` | No |  |
| `card` | `dict` | No | Details about the card used for the transaction |
| `customer` | `dict` | No |  |
| `description` | `str` | No |  |
| `id` | `str` | No | Transaction id. |
| `items` | `list` | No |  |
| `level2` | `dict` | No |  |
| `level3` | `dict` | No |  |
| `overrides` | `dict` | No |  |
| `shippingAddress` | `dict` | No |  |
| `status` | `str` | Yes | The status of the transaction \| Status \| Description \| \| ------------- \| --------------------------------------------- \| \| `APPROVED` \| The transaction was approved \| \| `DECLINED` \| The transaction was declined \| \| `FAILED` \| ??? |
| `timestamp` | `str` | No |  |
| `trace` | `dict` | No |  |

### Operations

#### `load(reqmatch, ctrl=None) -> TransactionDetailEntity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get()` reads, and raises on error.

```python
result = client.TransactionDetail().load({"account_id": "account_id", "transaction_id": "transaction_id"})
```

#### `update(reqdata, ctrl=None) -> TransactionDetailEntity`

Update an existing entity. Returns the updated entity and raises on error.

```python
result = client.TransactionDetail().update({
    "account_id": "account_id",
    "transaction_id": "transaction_id",
    # Fields to update
})
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `TransactionDetailEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## TransactionMetaEntity

```python
transaction_meta = client.TransactionMeta()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `customer` | `dict` | No |  |
| `description` | `str` | No |  |
| `items` | `list` | No |  |
| `level2` | `dict` | No |  |
| `level3` | `dict` | No |  |
| `shippingAddress` | `dict` | No |  |
| `trace` | `dict` | No |  |

### Operations

#### `create(reqdata, ctrl=None) -> TransactionMetaEntity`

Create a new entity with the given data. Returns the created entity and raises on error.

```python
result = client.TransactionMeta().create({
    "account_id": "example_account_id",  # str
})
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `TransactionMetaEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## WebhookEntity

```python
webhook = client.Webhook()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `event` | `str` | Yes |  |
| `id` | `str` | No |  |
| `url` | `str` | Yes | Where we should sent a notification about updates |

### Operations

#### `list(reqmatch=None, ctrl=None) -> list[WebhookEntity]`

List entities matching the given criteria. The match must include `account_id`. Returns a list of entities, one per record, and raises on error.

```python
results = client.Webhook().list({"account_id": "example"})
for webhook in results:
    print(webhook.data_get())
```

#### `load(reqmatch, ctrl=None) -> WebhookEntity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get()` reads, and raises on error.

```python
result = client.Webhook().load({"id": "webhook_id", "account_id": "account_id"})
```

#### `create(reqdata, ctrl=None) -> WebhookEntity`

Create a new entity with the given data. Returns the created entity and raises on error.

```python
result = client.Webhook().create({
    "account_id": "example_account_id",  # str
    "event": "example_event",  # str
    "url": "example_url",  # str
})
```

#### `update(reqdata, ctrl=None) -> WebhookEntity`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and raises on error.

```python
result = client.Webhook().update({
    "id": "webhook_id",
    "account_id": "account_id",
    # Fields to update
})
```

#### `remove(reqmatch, ctrl=None) -> WebhookEntity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```python
result = client.Webhook().remove({"id": "webhook_id", "account_id": "account_id"})
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `WebhookEntity` instance with the same options.

#### `get_name() -> str`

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

```python
client = BluefinPayconexSDK({
    "feature": {
        "audit": {"active": True},
        "clienttrack": {"active": True},
        "debug": {"active": True},
        "hmac": {"active": True},
        "idempotency": {"active": True},
        "log": {"active": True},
        "metrics": {"active": True},
        "paging": {"active": True},
        "ratelimit": {"active": True},
        "retry": {"active": True},
        "telemetry": {"active": True},
        "test": {"active": True},
        "timeout": {"active": True},
    },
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

