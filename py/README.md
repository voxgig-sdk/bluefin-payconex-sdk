# BluefinPayconex Python SDK



The Python SDK for the BluefinPayconex API — an entity-oriented client following Pythonic conventions.

The SDK exposes the API as capitalised, semantic **Entities** — for example `client.AccountUpdater()` — each
carrying a small, uniform set of operations (`list`, `load`, `create`, `update`, `remove`) instead of raw URL
paths and query strings. You work with named resources and verbs, which
keeps the cognitive load low.

> Other languages, the CLI, and MCP server live alongside this one — see
> the [top-level README](../README.md).


## Install
This package is not yet published to PyPI. Install it from the GitHub
release tag (`py/vX.Y.Z`, see [Releases](https://github.com/voxgig-sdk/bluefin-payconex-sdk/releases)) or
from a source checkout:

```bash
pip install -e .
```


## Tutorial: your first API call

This tutorial walks through creating a client, listing entities, and
loading a specific record.

### 1. Create a client

```python
import os
from bluefinpayconex_sdk import BluefinPayconexSDK

client = BluefinPayconexSDK({
    "apikey": os.environ.get("BLUEFIN_PAYCONEX_APIKEY"),
})
```

### 3. Load an accountupdatersubscriptionwithresult

AccountUpdaterSubscriptionWithResult is nested under account, so provide the `account_id`.
`load()` returns the ENTITY — call data_get() for the record — and raises on error.

```python
try:
    accountupdatersubscriptionwithresult = client.AccountUpdaterSubscriptionWithResult().load({"account_id": "example_account_id", "subscription_id": "example_subscription_id"})
    print(accountupdatersubscriptionwithresult)
except Exception as err:
    print(f"load failed: {err}")
```

### 4. Create, update, and remove

```python
# Remove
client.AccountUpdater().remove({"account_id": "example_account_id", "subscription_id": "example_subscription_id"})
```


## Error handling

Entity operations raise on failure, so wrap them in `try` / `except`:

```python
try:
    threedsecurestatus = client.ThreeDSecureStatus().load({"3_d_id": "example", "account_id": "example"})
    print(threedsecurestatus)
except Exception as err:
    print(f"load failed: {err}")
```

`direct()` does **not** raise — it returns the result envelope. Branch
on `ok`; on failure `status` holds the HTTP status (for error responses)
and `err` holds a transport error, so read both defensively:

```python
result = client.direct({
    "path": "/api/resource/{id}",
    "method": "GET",
    "params": {"id": "example_id"},
})

if not result["ok"]:
    print("request failed:", result.get("status"), result.get("err"))
```


## How-to guides

### Make a direct HTTP request

For endpoints not covered by entity methods:

```python
result = client.direct({
    "path": "/api/resource/{id}",
    "method": "GET",
    "params": {"id": "example"},
})

if result["ok"]:
    print(result["status"])  # 200
    print(result["data"])    # response body
else:
    # A non-2xx response carries status + data (the error body); a
    # transport-level failure carries err instead. Only one is present, so
    # read both with .get() rather than indexing a key that may be absent.
    print(result.get("status"), result.get("err"))
```

### Prepare a request without sending it

```python
# prepare() returns the fetch definition and raises on error.
fetchdef = client.prepare({
    "path": "/api/resource/{id}",
    "method": "DELETE",
    "params": {"id": "example"},
})

print(fetchdef["url"])
print(fetchdef["method"])
print(fetchdef["headers"])
```

### Use test mode

Create a mock client for unit testing — no server required:

```python
client = BluefinPayconexSDK.test()

# Entity ops return the ENTITY and raises on error;
# call data_get() for the record.
threedsecurestatus = client.ThreeDSecureStatus().load({"3_d_id": "example", "account_id": "example"})
# threedsecurestatus contains the mock response record
```

### Use a custom fetch function

Replace the HTTP transport with your own function:

```python
def mock_fetch(url, init):
    return {
        "status": 200,
        "statusText": "OK",
        "headers": {},
        "json": lambda: {"id": "mock01"},
    }, None

client = BluefinPayconexSDK({
    "base": "http://localhost:8080",
    "system": {
        "fetch": mock_fetch,
    },
})
```

### Run live tests

Create a `.env.local` file at the project root:

```
BLUEFIN_PAYCONEX_TEST_LIVE=TRUE
BLUEFIN_PAYCONEX_APIKEY=<your-key>
```

Then run:

```bash
cd py && pytest test/
```


## Reference

### BluefinPayconexSDK

```python
from bluefinpayconex_sdk import BluefinPayconexSDK

client = BluefinPayconexSDK(options)
```

Creates a new SDK client.

| Option | Type | Description |
| --- | --- | --- |
| `apikey` | `str` | API key for authentication. |
| `base` | `str` | Base URL of the API server. |
| `prefix` | `str` | URL path prefix prepended to all requests. |
| `suffix` | `str` | URL path suffix appended to all requests. |
| `feature` | `dict` | Feature activation flags. |
| `extend` | `list` | Additional Feature instances to load. |
| `system` | `dict` | System overrides (e.g. custom `fetch` function). |

### test

```python
client = BluefinPayconexSDK.test(testopts, sdkopts)
```

Creates a test-mode client with mock transport. Both arguments may be `None`.

### BluefinPayconexSDK methods

| Method | Signature | Description |
| --- | --- | --- |
| `options_map` | `() -> dict` | Deep copy of current SDK options. |
| `get_utility` | `() -> Utility` | Copy of the SDK utility object. |
| `prepare` | `(fetchargs) -> dict` | Build an HTTP request definition without sending. Raises on error. |
| `direct` | `(fetchargs) -> dict` | Build and send an HTTP request. Returns a result dict (branch on `ok`). |
| `AccountUpdater` | `(data) -> AccountUpdaterEntity` | Create an AccountUpdater entity instance. |
| `AccountUpdaterSchedule` | `(data) -> AccountUpdaterScheduleEntity` | Create an AccountUpdaterSchedule entity instance. |
| `AccountUpdaterScheduleWithResult` | `(data) -> AccountUpdaterScheduleWithResultEntity` | Create an AccountUpdaterScheduleWithResult entity instance. |
| `AccountUpdaterSubscriptionWithResult` | `(data) -> AccountUpdaterSubscriptionWithResultEntity` | Create an AccountUpdaterSubscriptionWithResult entity instance. |
| `AccountUpdaterUpdate` | `(data) -> AccountUpdaterUpdateEntity` | Create an AccountUpdaterUpdate entity instance. |
| `ApiKey` | `(data) -> ApiKeyEntity` | Create an ApiKey entity instance. |
| `ApplePayMerchantDetail` | `(data) -> ApplePayMerchantDetailEntity` | Create an ApplePayMerchantDetail entity instance. |
| `ApplePaySession` | `(data) -> ApplePaySessionEntity` | Create an ApplePaySession entity instance. |
| `DynamicDescriptor` | `(data) -> DynamicDescriptorEntity` | Create a DynamicDescriptor entity instance. |
| `IFrameCreateInstance` | `(data) -> IFrameCreateInstanceEntity` | Create an IFrameCreateInstance entity instance. |
| `IFrameInstance` | `(data) -> IFrameInstanceEntity` | Create an IFrameInstance entity instance. |
| `Iframe` | `(data) -> IframeEntity` | Create an Iframe entity instance. |
| `Init` | `(data) -> InitEntity` | Create an Init entity instance. |
| `ListApiKeyScopesEntry` | `(data) -> ListApiKeyScopesEntryEntity` | Create a ListApiKeyScopesEntry entity instance. |
| `PaymentIframe` | `(data) -> PaymentIframeEntity` | Create a PaymentIframe entity instance. |
| `ThreeDSecureAuth` | `(data) -> ThreeDSecureAuthEntity` | Create a ThreeDSecureAuth entity instance. |
| `ThreeDSecureBrowserInit` | `(data) -> ThreeDSecureBrowserInitEntity` | Create a ThreeDSecureBrowserInit entity instance. |
| `ThreeDSecureStatus` | `(data) -> ThreeDSecureStatusEntity` | Create a ThreeDSecureStatus entity instance. |
| `TransactionDetail` | `(data) -> TransactionDetailEntity` | Create a TransactionDetail entity instance. |
| `Webhook` | `(data) -> WebhookEntity` | Create a Webhook entity instance. |

### Entity interface

All entities share the same interface.

| Method | Signature | Description |
| --- | --- | --- |
| `load` | `(reqmatch, ctrl) -> any` | Load a single entity by match criteria. Raises on error. |
| `list` | `(reqmatch, ctrl) -> list` | List entities matching the criteria. Raises on error. |
| `create` | `(reqdata, ctrl) -> any` | Create a new entity. Raises on error. |
| `update` | `(reqdata, ctrl) -> any` | Update an existing entity. Raises on error. |
| `remove` | `(reqmatch, ctrl) -> any` | Remove an entity. Raises on error. |
| `data_get` | `() -> dict` | Get entity data. |
| `data_set` | `(data)` | Set entity data. |
| `match_get` | `() -> dict` | Get entity match criteria. |
| `match_set` | `(match)` | Set entity match criteria. |
| `make` | `() -> Entity` | Create a new instance with the same options. |
| `get_name` | `() -> str` | Return the entity name. |

### Result shape

Entity operations return the ENTITY (call data_get() for the record) (a `dict` for single-entity
ops, a `list` for `list`) and raise on error. Wrap calls in
`try`/`except` to handle failures.

The `direct()` escape hatch never raises — it returns a result `dict`
you branch on via `result["ok"]`:

| Key | Type | Description |
| --- | --- | --- |
| `ok` | `bool` | `True` if the HTTP status is 2xx. |
| `status` | `int` | HTTP status code. |
| `headers` | `dict` | Response headers. |
| `data` | `any` | Parsed JSON response body. |

On error, `ok` is `False` and `err` contains the error value.

### Entities

#### AccountUpdater

| Field | Description |
| --- | --- |

Operations: Remove.

API path: `/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/records/{recordId}`

#### AccountUpdaterSchedule

| Field | Description |
| --- | --- |
| `enabled` | Whether the schedule is enabled or disabled |
| `periodDate` | The date that should be used for calculating when a token should be sent to card_sync |
| `periodId` | How often a specified action should happen. |
| `responseFormat` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `tokens` |  |

Operations: Create.

API path: `/api/v4/accounts/{accountId}/account-updater/payconex/subscribe`

#### AccountUpdaterScheduleWithResult

| Field | Description |
| --- | --- |
| `cards` |  |
| `createdAt` | When this record was created |
| `enabled` | Whether the schedule is enabled or disabled |
| `expiry` | The card expiration of the record |
| `id` | The ID of this record |
| `mostRecentUpdate` |  |
| `periodDate` | The date that should be used for calculating when a token should be sent to card_sync |
| `periodId` | How often a specified action should happen. |
| `responseFormat` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `token` | The token that can be used to fetch the real PAN to be updated |
| `tokens` |  |
| `type` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `updatedAt` | When this record was updated |

Operations: Create, List.

API path: `/api/v4/accounts/{accountId}/account-updater/pan/subscribe`

#### AccountUpdaterSubscriptionWithResult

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

Operations: Create, Load, Update.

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

Operations: Load.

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

Operations: Create, List, Load, Remove, Update.

API path: `/api/v4/accounts/{accountId}/api-keys`

#### ApplePayMerchantDetail

| Field | Description |
| --- | --- |
| `domains` | The list of domains registered with ApplePay |
| `merchantUrl` | The Merchant URL |
| `partnerMerchantName` | The display name of the merchant |
| `payconexAccountId` | The Account ID of the account that made the request |

Operations: Create, List.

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

Operations: Create.

API path: `/api/v4/accounts/{accountId}/applePay/session`

#### DynamicDescriptor

| Field | Description |
| --- | --- |
| `city` | City for the dynamic descriptor |
| `descriptor` | Descriptor content |
| `id` | The Alphanumeric ID of the dynamic descriptor |
| `name` | Name of the dynamic descriptor |
| `state` |  |

Operations: Create, List, Load, Remove, Update.

API path: `/api/v4/accounts/{accountId}/dynamic_descriptors`

#### IFrameCreateInstance

| Field | Description |
| --- | --- |
| `amount` | The amount that the payment iFrame is for |
| `currency` |  |
| `customer` |  |
| `initializeTransaction` | Make a tranaction init in the background |
| `label` | A word or short phrase that describes the iframe instance. |
| `language` |  |
| `reference` | Merchant reference. |
| `timeout` | timeout in seconds |
| `tokens` |  |

Operations: Create.

API path: `/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/init`

#### IFrameInstance

| Field | Description |
| --- | --- |
| `id` |  |

Operations: Load.

API path: `/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/{iframeInstanceId}`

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

Operations: Create, List, Load, Update.

API path: `/api/v4/accounts/{accountId}/payment-iframe`

#### Init

| Field | Description |
| --- | --- |
| `customer` |  |
| `description` |  |
| `items` |  |
| `level2` |  |
| `level3` |  |
| `shippingAddress` |  |
| `trace` |  |

Operations: Create.

API path: `/api/v4/accounts/{accountId}/payments/init`

#### ListApiKeyScopesEntry

| Field | Description |
| --- | --- |
| `category` | Scoped category |
| `description` | A short description for the scope |
| `enabled` | Indicates if the scope is enabled. |
| `level` | The scopes level. |
| `scope` | | **Scope** | **Description** | |---------------------------------------|------------------------------------| | `pcx:account_updater:results:read` |View Account Updater results | | `pcx:account_updater:schedules:create` |Create an Account… |

Operations: List.

API path: `/api/v4/api-key-scopes`

#### PaymentIframe

| Field | Description |
| --- | --- |
| `id` |  |

Operations: Remove.

API path: `/api/v4/accounts/{accountId}/payment-iframe/{iframeId}`

#### ThreeDSecureAuth

| Field | Description |
| --- | --- |
| `browser` |  |
| `card` |  |
| `customer` |  |
| `form` |  |
| `purchase` |  |
| `responseCode` | Response code |
| `responseMessage` | Response Message |
| `shipping` |  |
| `threeDSecureChallengeIndicator` |  |
| `trace` |  |
| `transactionID` | 3D Secure Id |

Operations: Create.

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

Operations: Create.

API path: `/api/v4/accounts/{accountId}/3DS/init-card-details`

#### ThreeDSecureStatus

| Field | Description |
| --- | --- |
| `error` |  |
| `info` |  |
| `serverTransactionID` | server transaction id |
| `status` | 3DS Internal status |
| `threeDSecure` |  |
| `threeDSecureId` | 3DSecure transaction id |

Operations: Load.

API path: `/api/v4/accounts/{accountId}/3DS/{resourceId}/status`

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
| `status` | The status of the transaction | Status | Description | | ------------- | --------------------------------------------- | | `APPROVED` | The transaction was approved | | `DECLINED` | The transaction was declined | | `FAILED` | ??? |
| `timestamp` |  |
| `trace` |  |

Operations: Load, Update.

API path: `/api/v4/accounts/{accountId}/payments/{transactionId}`

#### Webhook

| Field | Description |
| --- | --- |
| `event` |  |
| `id` |  |
| `url` | Where we should sent a notification about updates |

Operations: Create, List, Load, Remove, Update.

API path: `/api/v4/accounts/{accountId}/webhooks`



## Entities


### AccountUpdater

Create an instance: `account_updater = client.AccountUpdater()`

#### Operations

| Method | Description |
| --- | --- |
| `remove(match)` | Remove the matching entity. |


### AccountUpdaterSchedule

Create an instance: `account_updater_schedule = client.AccountUpdaterSchedule()`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `enabled` | `bool` | Whether the schedule is enabled or disabled |
| `periodDate` | `str` | The date that should be used for calculating when a token should be sent to card_sync |
| `periodId` | `str` | How often a specified action should happen. |
| `responseFormat` | `str` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `tokens` | `list` |  |

#### Example: Create

```python
account_updater_schedule = client.AccountUpdaterSchedule().create({
    "account_id": "example_account_id",  # str
    "periodId": "example_periodId",  # str
    "tokens": [],  # list
})
```


### AccountUpdaterScheduleWithResult

Create an instance: `account_updater_schedule_with_result = client.AccountUpdaterScheduleWithResult()`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. |
| `list()` | List entities, optionally matching the given criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `cards` | `list` |  |
| `createdAt` | `str` | When this record was created |
| `enabled` | `bool` | Whether the schedule is enabled or disabled |
| `expiry` | `str` | The card expiration of the record |
| `id` | `str` | The ID of this record |
| `mostRecentUpdate` | `dict` |  |
| `periodDate` | `str` | The date that should be used for calculating when a token should be sent to card_sync |
| `periodId` | `str` | How often a specified action should happen. |
| `responseFormat` | `str` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `token` | `str` | The token that can be used to fetch the real PAN to be updated |
| `tokens` | `list` |  |
| `type` | `str` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `updatedAt` | `str` | When this record was updated |

#### Example: List

```python
account_updater_schedule_with_results = client.AccountUpdaterScheduleWithResult().list({"account_id": "example", "schedule_id": "example"})
```

#### Example: Create

```python
account_updater_schedule_with_result = client.AccountUpdaterScheduleWithResult().create({
    "account_id": "example_account_id",  # str
    "cards": [],  # list
    "createdAt": "example_createdAt",  # str
    "id": "example_id",  # str
    "periodId": "example_periodId",  # str
    "token": "example_token",  # str
    "tokens": [],  # list
    "type": "example_type",  # str
    "updatedAt": "example_updatedAt",  # str
})
```


### AccountUpdaterSubscriptionWithResult

Create an instance: `account_updater_subscription_with_result = client.AccountUpdaterSubscriptionWithResult()`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. |
| `load(match)` | Load a single entity by match criteria. |
| `update(data)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `createdAt` | `str` | When this schedule was created |
| `enabled` | `bool` | Whether this schedule is enabled or not |
| `id` | `str` | The ID of the schedule |
| `periodDate` | `str` | The date that should be used to calculate when a schedule should run |
| `periodId` | `str` | How often a specified action should happen. |
| `records` | `list` |  |
| `responseFormat` | `str` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `str` | The ShieldConex template reference |
| `updatedAt` | `str` | When this record was last updated |

#### Example: Load

```python
account_updater_subscription_with_result = client.AccountUpdaterSubscriptionWithResult().load({"account_id": "account_id", "subscription_id": "subscription_id"})
```

#### Example: Create

```python
account_updater_subscription_with_result = client.AccountUpdaterSubscriptionWithResult().create({
    "account_id": "example_account_id",  # str
    "subscription_id": "example_subscription_id",  # str
})
```


### AccountUpdaterUpdate

Create an instance: `account_updater_update = client.AccountUpdaterUpdate()`

#### Operations

| Method | Description |
| --- | --- |
| `load(match)` | Load a single entity by match criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `accountUpdaterScheduleRecordId` | `str` | The Account Updater Schedule record associated with this update |
| `format` | `str` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `id` | `str` | The ID of this specific update |
| `newExpiry` | `str` | The new expiry that was fetched from the Account Updater |
| `newToken` | `str` | The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, or a raw PAN, depending on the requested format) |
| `oldExpiry` | `str` | The old expiry from before the update happened |
| `oldToken` | `str` | The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, depending on how the schedule was created) |
| `recurringSchedules` | `list` | The list of PayConex recurring schedules associated with this update |
| `status` | `str` | The status that was returned for a specific update request from the AccountUpdater Service. |
| `updateId` | `str` | The ID linking updates together |
| `updatedAt` | `str` | The time that the record was updated at |

#### Example: Load

```python
account_updater_update = client.AccountUpdaterUpdate().load({"id": "account_updater_update_id", "account_id": "account_id"})
```


### ApiKey

Create an instance: `api_key = client.ApiKey()`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. |
| `list()` | List entities, optionally matching the given criteria. |
| `load(match)` | Load a single entity by match criteria. |
| `remove(match)` | Remove the matching entity. |
| `update(data)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `accounts` | `list` |  |
| `enabled` | `bool` | Indicates if the key is enabled. |
| `expiresAt` | `str` | Timestamp at which point this API Key will expire. |
| `expiresIn` | `str` | How long this key should live for. |
| `id` | `str` | The ID of this APIKey |
| `label` | `str` | A word or short phrase that describes an API Key. |
| `methods` | `list` |  |
| `scopes` | `list` |  |
| `secret` | `str` | Secret Key. |

#### Example: Load

```python
api_key = client.ApiKey().load({"id": "api_key_id", "account_id": "account_id"})
```

#### Example: List

```python
api_keys = client.ApiKey().list({"account_id": "example"})
```

#### Example: Create

```python
api_key = client.ApiKey().create({
    "account_id": "example_account_id",  # str
})
```


### ApplePayMerchantDetail

Create an instance: `apple_pay_merchant_detail = client.ApplePayMerchantDetail()`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. |
| `list()` | List entities, optionally matching the given criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `domains` | `list` | The list of domains registered with ApplePay |
| `merchantUrl` | `str` | The Merchant URL |
| `partnerMerchantName` | `str` | The display name of the merchant |
| `payconexAccountId` | `str` | The Account ID of the account that made the request |

#### Example: List

```python
apple_pay_merchant_details = client.ApplePayMerchantDetail().list({"account_id": 1})
```

#### Example: Create

```python
apple_pay_merchant_detail = client.ApplePayMerchantDetail().create({
    "account_id": 1,  # int
    "domains": [],  # list
    "merchantUrl": "example_merchantUrl",  # str
    "payconexAccountId": "example_payconexAccountId",  # str
})
```


### ApplePaySession

Create an instance: `apple_pay_session = client.ApplePaySession()`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `displayName` | `str` | The name that will be printed on the button |
| `display_name` | `str` | The name to be displayed on the payment sheet |
| `domainName` | `str` | The domain that requested the payment session |
| `epochTimestamp` | `int` | The timestamp for when the session was requested |
| `expiresAt` | `int` | When the session expires |
| `merchantIdentifier` | `str` | The Base64 representation of the merhchant identifier |
| `merchantSessionIdentifier` | `str` | The identifier for the current session |
| `nonce` | `int` | A unique nonce |
| `operationalAnalyticsIdentifier` | `str` | Identifier for Apple Analytics |
| `referrer` | `str` | The domain that the button will be loaded on |
| `retries` | `int` | The number of retries |
| `signature` | `str` | The signature returned by Apple |

#### Example: Create

```python
apple_pay_session = client.ApplePaySession().create({
    "account_id": 1,  # int
    "referrer": "example_referrer",  # str
})
```


### DynamicDescriptor

Create an instance: `dynamic_descriptor = client.DynamicDescriptor()`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. |
| `list()` | List entities, optionally matching the given criteria. |
| `load(match)` | Load a single entity by match criteria. |
| `remove(match)` | Remove the matching entity. |
| `update(data)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `city` | `str` | City for the dynamic descriptor |
| `descriptor` | `str` | Descriptor content |
| `id` | `str` | The Alphanumeric ID of the dynamic descriptor |
| `name` | `str` | Name of the dynamic descriptor |
| `state` | `str` |  |

#### Example: Load

```python
dynamic_descriptor = client.DynamicDescriptor().load({"id": "dynamic_descriptor_id", "account_id": "account_id"})
```

#### Example: List

```python
dynamic_descriptors = client.DynamicDescriptor().list({"account_id": "example"})
```

#### Example: Create

```python
dynamic_descriptor = client.DynamicDescriptor().create({
    "account_id": "example_account_id",  # str
})
```


### IFrameCreateInstance

Create an instance: `i_frame_create_instance = client.IFrameCreateInstance()`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `amount` | `str` | The amount that the payment iFrame is for |
| `currency` | `str` |  |
| `customer` | `dict` |  |
| `initializeTransaction` | `bool` | Make a tranaction init in the background |
| `label` | `str` | A word or short phrase that describes the iframe instance. |
| `language` | `str` |  |
| `reference` | `str` | Merchant reference. |
| `timeout` | `float` | timeout in seconds |
| `tokens` | `list` |  |

#### Example: Create

```python
i_frame_create_instance = client.IFrameCreateInstance().create({
    "account_id": "example_account_id",  # str
    "payment_iframe_id": "example_payment_iframe_id",  # str
    "label": "example_label",  # str
})
```


### IFrameInstance

Create an instance: `i_frame_instance = client.IFrameInstance()`

#### Operations

| Method | Description |
| --- | --- |
| `load(match)` | Load a single entity by match criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `id` | `str` |  |

#### Example: Load

```python
i_frame_instance = client.IFrameInstance().load({"id": "i_frame_instance_id", "account_id": "account_id", "payment_iframe_id": "payment_iframe_id"})
```


### Iframe

Create an instance: `iframe = client.Iframe()`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. |
| `list()` | List entities, optionally matching the given criteria. |
| `load(match)` | Load a single entity by match criteria. |
| `update(data)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `achSettings` | `dict` |  |
| `allowedParentDomains` | `list` | Only load the iframe if the parent page's domain matches one of the values. |
| `allowedPaymentMethods` | `list` |  |
| `cardSettings` | `dict` |  |
| `clickToPaySettings` | `dict` | Settings for Click to Pay |
| `currency` | `str` |  |
| `id` | `str` |  |
| `label` | `str` | A word or short phrase that describes the iframe instance. |
| `language` | `str` | The language to render the payment form in |
| `timeout` | `float` | timeout in seconds |

#### Example: Load

```python
iframe = client.Iframe().load({"account_id": "account_id", "iframe_id": "iframe_id"})
```

#### Example: List

```python
iframes = client.Iframe().list({"account_id": "example"})
```

#### Example: Create

```python
iframe = client.Iframe().create({
    "account_id": "example_account_id",  # str
    "allowedParentDomains": [],  # list
    "allowedPaymentMethods": [],  # list
    "label": "example_label",  # str
})
```


### Init

Create an instance: `init = client.Init()`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `customer` | `dict` |  |
| `description` | `str` |  |
| `items` | `list` |  |
| `level2` | `dict` |  |
| `level3` | `dict` |  |
| `shippingAddress` | `dict` |  |
| `trace` | `dict` |  |

#### Example: Create

```python
init = client.Init().create({
    "account_id": "example_account_id",  # str
    "shippingAddress": {},  # dict
})
```


### ListApiKeyScopesEntry

Create an instance: `list_api_key_scopes_entry = client.ListApiKeyScopesEntry()`

#### Operations

| Method | Description |
| --- | --- |
| `list()` | List entities, optionally matching the given criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `category` | `str` | Scoped category |
| `description` | `str` | A short description for the scope |
| `enabled` | `bool` | Indicates if the scope is enabled. |
| `level` | `int` | The scopes level. |
| `scope` | `str` | | **Scope** | **Description** | |---------------------------------------|------------------------------------| | `pcx:account_updater:results:read` |View Account Updater results | | `pcx:account_updater:schedules:create` |Create an Account… |

#### Example: List

```python
list_api_key_scopes_entrys = client.ListApiKeyScopesEntry().list()
```


### PaymentIframe

Create an instance: `payment_iframe = client.PaymentIframe()`

#### Operations

| Method | Description |
| --- | --- |
| `remove(match)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `id` | `str` |  |


### ThreeDSecureAuth

Create an instance: `three_d_secure_auth = client.ThreeDSecureAuth()`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `browser` | `dict` |  |
| `card` | `dict` |  |
| `customer` | `dict` |  |
| `form` | `Any` |  |
| `purchase` | `dict` |  |
| `responseCode` | `str` | Response code |
| `responseMessage` | `str` | Response Message |
| `shipping` | `dict` |  |
| `threeDSecureChallengeIndicator` | `str` |  |
| `trace` | `dict` |  |
| `transactionID` | `str` | 3D Secure Id |

#### Example: Create

```python
three_d_secure_auth = client.ThreeDSecureAuth().create({
    "3_d_id": "example_3_d_id",  # str
    "account_id": "example_account_id",  # str
    "browser": {},  # dict
    "card": {},  # dict
    "purchase": {},  # dict
    "shipping": {},  # dict
})
```


### ThreeDSecureBrowserInit

Create an instance: `three_d_secure_browser_init = client.ThreeDSecureBrowserInit()`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `acsResultUrl` | `str` | acs result checker url |
| `acsUrl` | `str` | acs url |
| `cvv` | `str` |  |
| `expiry` | `str` | The expiration date of the card |
| `pan` | `str` |  |
| `paymentDetailsReference` | `str` | This is a reference to your payment details, separate to your Bluefin Payment token reference |
| `serverTransactionID` | `str` | server transaction id |
| `status` | `str` | 3DS Internal status |
| `threeDSecureData` | `str` | Acs method base 64 encoded url and token |
| `threeDSecureId` | `str` | 3DSecure transaction id |

#### Example: Create

```python
three_d_secure_browser_init = client.ThreeDSecureBrowserInit().create({
    "account_id": "example_account_id",  # str
    "expiry": "example_expiry",  # str
    "pan": "example_pan",  # str
})
```


### ThreeDSecureStatus

Create an instance: `three_d_secure_status = client.ThreeDSecureStatus()`

#### Operations

| Method | Description |
| --- | --- |
| `load(match)` | Load a single entity by match criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `error` | `dict` |  |
| `info` | `dict` |  |
| `serverTransactionID` | `str` | server transaction id |
| `status` | `str` | 3DS Internal status |
| `threeDSecure` | `dict` |  |
| `threeDSecureId` | `str` | 3DSecure transaction id |

#### Example: Load

```python
three_d_secure_status = client.ThreeDSecureStatus().load({"3_d_id": "3_d_id", "account_id": "account_id"})
```


### TransactionDetail

Create an instance: `transaction_detail = client.TransactionDetail()`

#### Operations

| Method | Description |
| --- | --- |
| `load(match)` | Load a single entity by match criteria. |
| `update(data)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `amounts` | `dict` |  |
| `auth` | `dict` |  |
| `card` | `dict` | Details about the card used for the transaction |
| `customer` | `dict` |  |
| `description` | `str` |  |
| `id` | `str` | Transaction id. |
| `items` | `list` |  |
| `level2` | `dict` |  |
| `level3` | `dict` |  |
| `overrides` | `dict` |  |
| `shippingAddress` | `dict` |  |
| `status` | `str` | The status of the transaction | Status | Description | | ------------- | --------------------------------------------- | | `APPROVED` | The transaction was approved | | `DECLINED` | The transaction was declined | | `FAILED` | ??? |
| `timestamp` | `str` |  |
| `trace` | `dict` |  |

#### Example: Load

```python
transaction_detail = client.TransactionDetail().load({"account_id": "account_id", "transaction_id": "transaction_id"})
```


### Webhook

Create an instance: `webhook = client.Webhook()`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. |
| `list()` | List entities, optionally matching the given criteria. |
| `load(match)` | Load a single entity by match criteria. |
| `remove(match)` | Remove the matching entity. |
| `update(data)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `event` | `str` |  |
| `id` | `str` |  |
| `url` | `str` | Where we should sent a notification about updates |

#### Example: Load

```python
webhook = client.Webhook().load({"id": "webhook_id", "account_id": "account_id"})
```

#### Example: List

```python
webhooks = client.Webhook().list({"account_id": "example"})
```

#### Example: Create

```python
webhook = client.Webhook().create({
    "account_id": "example_account_id",  # str
    "event": "example_event",  # str
    "url": "example_url",  # str
})
```

## Features

This SDK ships 12 optional features. Each is **inactive until you
switch it on**, so an SDK you have not configured behaves exactly as if none of
them existed — no retries, no cache, no logging, no measurable overhead.

Activate a feature by name in the client options, alongside the options shown
above:

| Feature | What it does |
|---|---|
| [`audit`](#audit) | Structured audit trail of operations |
| [`clienttrack`](#clienttrack) | Client identity and per-request correlation headers |
| [`debug`](#debug) | Request/response capture ring buffer for debugging |
| [`idempotency`](#idempotency) | Idempotency keys for safe retries of mutating operations |
| [`log`](#log) | Structured request and response logging |
| [`metrics`](#metrics) | Statistics capture: per-operation counters and latency |
| [`paging`](#paging) | Pagination signals for list operations |
| [`ratelimit`](#ratelimit) | Client-side rate limiting via a token bucket |
| [`retry`](#retry) | Automatic retry of transient failures with exponential backoff |
| [`telemetry`](#telemetry) | Distributed tracing spans with W3C trace-context propagation |
| [`test`](#test) | In-memory mock transport for testing without a live server |
| [`timeout`](#timeout) | Per-request timeout with transport abort |

> **Order matters for `ratelimit`, `retry`, `timeout`.** These wrap the
> transport, so each one wraps whatever is already installed: the order you
> activate them in IS the nesting order. Activating them as an ordered list
> rather than a map is what fixes that order.

### audit

Structured audit trail of operations.

| Option | Default |
|---|---|
| `active` | `false` |
| `actor` | `'anonymous'` |
| `max` | `1000` |

Set `feature.audit.active` to enable it, then override any of the options above.

### clienttrack

Client identity and per-request correlation headers.

| Option | Default |
|---|---|
| `active` | `false` |
| `clientVersion` | `'0.0.1'` |

Set `feature.clienttrack.active` to enable it, then override any of the options above.

### debug

Request/response capture ring buffer for debugging.

| Option | Default |
|---|---|
| `active` | `false` |
| `max` | `100` |
| `redact` | `['authorization', 'cookie', 'set-cookie', 'api-key', 'apikey', 'x-api-key', 'idempotency-key']` |

Set `feature.debug.active` to enable it, then override any of the options above.

### idempotency

Idempotency keys for safe retries of mutating operations.

| Option | Default |
|---|---|
| `active` | `false` |
| `header` | `'Idempotency-Key'` |
| `methods` | `['POST', 'PUT', 'PATCH', 'DELETE']` |
| `ops` | `['create', 'update', 'remove']` |

Set `feature.idempotency.active` to enable it, then override any of the options above.

### log

Structured request and response logging.

| Option | Default |
|---|---|
| `active` | `true` |

Set `feature.log.active` to enable it, then override any of the options above.

### metrics

Statistics capture: per-operation counters and latency.

| Option | Default |
|---|---|
| `active` | `false` |

Set `feature.metrics.active` to enable it, then override any of the options above.

### paging

Pagination signals for list operations.

| Option | Default |
|---|---|
| `active` | `false` |
| `afterVar` | `'after'` |
| `cursorParam` | `'cursor'` |
| `firstVar` | `'first'` |
| `limitParam` | `'limit'` |
| `pageParam` | `'page'` |
| `startPage` | `1` |

Set `feature.paging.active` to enable it, then override any of the options above.

### ratelimit

Client-side rate limiting via a token bucket.

| Option | Default |
|---|---|
| `active` | `false` |
| `burst` | `5` |
| `rate` | `5` |

Set `feature.ratelimit.active` to enable it, then override any of the options above.

`ratelimit` wraps the transport, so its position among the other
transport features decides what it sees. A feature activated later wraps one
activated earlier.

### retry

Automatic retry of transient failures with exponential backoff.

| Option | Default |
|---|---|
| `active` | `false` |
| `factor` | `2` |
| `maxDelay` | `2000` |
| `minDelay` | `50` |
| `retries` | `2` |
| `statuses` | `[408, 425, 429, 500, 502, 503, 504]` |

Set `feature.retry.active` to enable it, then override any of the options above.

`retry` wraps the transport, so its position among the other
transport features decides what it sees. A feature activated later wraps one
activated earlier.

### telemetry

Distributed tracing spans with W3C trace-context propagation.

| Option | Default |
|---|---|
| `active` | `false` |

Set `feature.telemetry.active` to enable it, then override any of the options above.

### test

In-memory mock transport for testing without a live server.

| Option | Default |
|---|---|
| `active` | `false` |

Set `feature.test.active` to enable it, then override any of the options above.

### timeout

Per-request timeout with transport abort.

| Option | Default |
|---|---|
| `active` | `false` |
| `ms` | `30000` |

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

- **PrePoint**: Resolves which API endpoint to call based on the
  operation name and entity configuration.
- **PreSpec**: Builds the HTTP spec — URL, method, headers, body —
  from the resolved point and the caller's parameters.
- **PreRequest**: Sends the HTTP request. Features can intercept here
  to replace the transport (as TestFeature does with mocks).
- **PreResponse**: Parses the raw HTTP response.
- **PreResult**: Extracts the business data from the parsed response.
- **PreDone**: Final stage before returning to the caller. Entity
  state (match, data) is updated here.

If any stage errors, the pipeline short-circuits and the error surfaces
to the caller — see [Error handling](#error-handling) for how that looks
in this language.

### Features and hooks

Features are the extension mechanism. A feature is a Python class
with hook methods named after pipeline stages (e.g. `PrePoint`,
`PreSpec`). Each method receives the context.

The SDK ships with built-in features:

- **AuditFeature**: Structured audit trail of operations
- **ClienttrackFeature**: Client identity and per-request correlation headers
- **DebugFeature**: Request/response capture ring buffer for debugging
- **IdempotencyFeature**: Idempotency keys for safe retries of mutating operations
- **LogFeature**: Structured request and response logging
- **MetricsFeature**: Statistics capture: per-operation counters and latency
- **PagingFeature**: Pagination signals for list operations
- **RatelimitFeature**: Client-side rate limiting via a token bucket
- **RetryFeature**: Automatic retry of transient failures with exponential backoff
- **TelemetryFeature**: Distributed tracing spans with W3C trace-context propagation
- **TestFeature**: In-memory mock transport for testing without a live server
- **TimeoutFeature**: Per-request timeout with transport abort

Features are initialized in order. Hooks fire in the order features
were added, so later features can override earlier ones.

### Data as dicts

The Python SDK uses plain dicts throughout rather than typed
objects. This mirrors the dynamic nature of the API and keeps the
SDK flexible — no code generation is needed when the API schema
changes.

Use `helpers.to_map()` to safely validate that a value is a dict.

### Module structure

```
py/
├── bluefinpayconex_sdk.py         -- Main SDK module
├── config.py                    -- Configuration
├── features.py                  -- Feature factory
├── core/                        -- Core types and context
├── entity/                      -- Entity implementations
├── feature/                     -- Built-in features (Base, Test, Log)
├── utility/                     -- Utility functions and struct library
└── test/                        -- Test suites
```

The main module (`bluefinpayconex_sdk`) exports the SDK class.
Import entity or utility modules directly only when needed.

### Entity state

Entity instances are stateful. After a successful `load`, the entity
stores the returned data and match criteria internally.

```python
threedsecurestatus = client.ThreeDSecureStatus()
threedsecurestatus.load({"3_d_id": "example", "account_id": "example"})

# threedsecurestatus.data_get() now returns the threedsecurestatus data from the last load
# threedsecurestatus.match_get() returns the last match criteria
```

Call `make()` to create a fresh instance with the same configuration
but no stored state.

### Direct vs entity access

The entity interface handles URL construction, parameter placement,
and response parsing automatically. Use it for standard CRUD operations.

`direct()` gives full control over the HTTP request. Use it for
non-standard endpoints, bulk operations, or any path not modelled as
an entity. `prepare()` builds the request without sending it — useful
for debugging or custom transport.


## Full Reference

See [REFERENCE.md](REFERENCE.md) for complete API reference
documentation including all method signatures, entity field schemas,
and detailed usage examples.
