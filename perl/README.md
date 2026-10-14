# BluefinPayconex Perl SDK



The Perl SDK for the BluefinPayconex API — an entity-oriented client
following idiomatic Perl conventions.

The SDK exposes the API as capitalised, semantic **Entities** — for example `$client->AccountUpdater` — each
carrying a small, uniform set of operations (`list`, `load`, `create`, `update`, `remove`) instead of raw URL
paths and query strings. You work with named resources and verbs, which
keeps the cognitive load low.

> Other languages, the CLI, and MCP server live alongside this one — see
> the [top-level README](../README.md).


## Install
The SDK needs perl 5.18 or later.

This package is not yet published to CPAN. Install it from the GitHub
release tag (`perl/vX.Y.Z`, see [Tags](https://github.com/voxgig-sdk/bluefin-payconex-sdk/tags)) or
from a source checkout.

The SDK is pure Perl with zero non-core runtime dependencies, so no build
step is required — just put its `lib` directory on `@INC`:

```perl
use lib 'lib';
use BluefinPayconexSDK;
```


## Tutorial: your first API call

This tutorial walks through creating a client, listing entities, and
loading a specific record.

### 1. Create a client

```perl
use lib 'lib';
use BluefinPayconexSDK;

my $client = BluefinPayconexSDK->new({
    'apikey' => $ENV{'BLUEFIN_PAYCONEX_APIKEY'},
});
```

### 3. Load an iframeinstance

IFrameInstance is nested under account, so provide the `account_id`.
`load()` returns the ENTITY — call data_get for the record — and dies on error.

```perl
my $iframeinstance = eval { $client->IFrameInstance->load({ 'account_id' => 'example_account_id', 'payment_iframe_id' => 'example_payment_iframe_id', 'id' => 'example_id' }) };
if (my $err = $@) {
    print "load failed: $err\n";
}
else {
    print $iframeinstance->data_get->{id}, "\n";
}
```

### 4. Create, update, and remove

```perl
# Remove
$client->AccountUpdater->remove({ 'account_id' => 'example_account_id', 'subscription_id' => 'example_subscription_id' });
```


## Error handling

Entity operations reject on failure, so wrap them in `try` / `catch`:

```ts
try {
  const threedsecurestatus = await client.ThreeDSecureStatus().load({ account_id: "example", resource_id: "example" })
  console.log(threedsecurestatus.data())
} catch (err) {
  console.error('load failed:', err)
}
```

The low-level `direct()` method does **not** throw — it returns the
result envelope. Branch on `ok`; on failure `status` holds the HTTP status
(for error responses) and `err` holds the error:

```ts
const result = await client.direct({
  path: '/api/resource/{id}',
  method: 'GET',
  params: { id: 'example_id' },
})

if (!result.ok) {
  console.error('request failed:', result.status, result.err)
}
```


## How-to guides

### Make a direct HTTP request

For endpoints not covered by entity methods:

```perl
my $result = $client->direct({
    'path' => '/api/resource/{id}',
    'method' => 'GET',
    'params' => { 'id' => 'example' },
});

if ($result->{ok}) {
    print $result->{status}, "\n";  # 200
    print $result->{data}, "\n";    # response body
}
else {
    # A non-2xx response carries status + data (the error body); a
    # transport-level failure carries err instead. Only one is present, so
    # read whichever is defined.
    print $result->{status}, ' ', ($result->{err} // ''), "\n";
}
```

### Prepare a request without sending it

```perl
# prepare() returns the fetch definition and dies on error.
my $fetchdef = $client->prepare({
    'path' => '/api/resource/{id}',
    'method' => 'DELETE',
    'params' => { 'id' => 'example' },
});

print $fetchdef->{url}, "\n";
print $fetchdef->{method}, "\n";
print $fetchdef->{headers}, "\n";
```

### Use test mode

Create a mock client for unit testing — no server required:

```perl
my $client = BluefinPayconexSDK->test(undef, undef);

# Entity ops return the entity, and list one per record; they die on error.
my $threedsecurestatus = $client->ThreeDSecureStatus->load();
# data_get on an entity reads its mock response record
```

### Use a custom fetch function

Replace the HTTP transport with your own coderef:

```perl
my $mock_fetch = sub {
    my ($url, $init) = @_;
    return ({
        'status' => 200,
        'statusText' => 'OK',
        'headers' => {},
        'json' => sub { { 'id' => 'mock01' } },
    }, undef);
};

my $client = BluefinPayconexSDK->new({
    'base' => 'http://localhost:8080',
    'system' => { 'fetch' => $mock_fetch },
});
```

### Run live tests

Create a `.env.local` file at the project root:

```
BLUEFIN_PAYCONEX_TEST_LIVE=TRUE
BLUEFIN_PAYCONEX_APIKEY=<your-key>
```

Then run:

```bash
cd perl && prove -Ilib t/
```


## Reference

### BluefinPayconexSDK

```perl
use lib 'lib';
use BluefinPayconexSDK;

my $client = BluefinPayconexSDK->new($options);
```

Creates a new SDK client.

| Option | Type | Description |
| --- | --- | --- |
| `apikey` | `string` | API key for authentication. |
| `base` | `string` | Base URL of the API server. |
| `prefix` | `string` | URL path prefix prepended to all requests. |
| `suffix` | `string` | URL path suffix appended to all requests. |
| `feature` | `hashref` | Feature activation flags. |
| `extend` | `arrayref` | Additional feature instances to load. |
| `system` | `hashref` | System overrides (e.g. custom `fetch` coderef). |

### test

```perl
my $client = BluefinPayconexSDK->test($testopts, $sdkopts);
```

Creates a test-mode client with mock transport. Both arguments may be `undef`.

### BluefinPayconexSDK methods

| Method | Signature | Description |
| --- | --- | --- |
| `options_map` | `() -> hashref` | Deep copy of current SDK options. |
| `get_utility` | `() -> utility` | Copy of the SDK utility object. |
| `prepare` | `($fetchargs) -> hashref` | Build an HTTP request definition without sending. Dies on error. |
| `direct` | `($fetchargs) -> hashref` | Build and send an HTTP request. Returns a result hashref (branch on `ok`). |
| `AccountUpdater` | `($data) -> AccountUpdater entity` | Create an AccountUpdater entity instance. |
| `AccountUpdaterSchedule` | `($data) -> AccountUpdaterSchedule entity` | Create an AccountUpdaterSchedule entity instance. |
| `AccountUpdaterScheduleWithResult` | `($data) -> AccountUpdaterScheduleWithResult entity` | Create an AccountUpdaterScheduleWithResult entity instance. |
| `AccountUpdaterSubscriptionWithResult` | `($data) -> AccountUpdaterSubscriptionWithResult entity` | Create an AccountUpdaterSubscriptionWithResult entity instance. |
| `AccountUpdaterUpdate` | `($data) -> AccountUpdaterUpdate entity` | Create an AccountUpdaterUpdate entity instance. |
| `ApiKey` | `($data) -> ApiKey entity` | Create an ApiKey entity instance. |
| `ApplePayMerchantDetail` | `($data) -> ApplePayMerchantDetail entity` | Create an ApplePayMerchantDetail entity instance. |
| `ApplePaySession` | `($data) -> ApplePaySession entity` | Create an ApplePaySession entity instance. |
| `DynamicDescriptor` | `($data) -> DynamicDescriptor entity` | Create a DynamicDescriptor entity instance. |
| `IFrameCreateInstance` | `($data) -> IFrameCreateInstance entity` | Create an IFrameCreateInstance entity instance. |
| `IFrameInstance` | `($data) -> IFrameInstance entity` | Create an IFrameInstance entity instance. |
| `Iframe` | `($data) -> Iframe entity` | Create an Iframe entity instance. |
| `Init` | `($data) -> Init entity` | Create an Init entity instance. |
| `ListApiKeyScopesEntry` | `($data) -> ListApiKeyScopesEntry entity` | Create a ListApiKeyScopesEntry entity instance. |
| `PaymentIframe` | `($data) -> PaymentIframe entity` | Create a PaymentIframe entity instance. |
| `ThreeDSecureAuth` | `($data) -> ThreeDSecureAuth entity` | Create a ThreeDSecureAuth entity instance. |
| `ThreeDSecureBrowserInit` | `($data) -> ThreeDSecureBrowserInit entity` | Create a ThreeDSecureBrowserInit entity instance. |
| `ThreeDSecureStatus` | `($data) -> ThreeDSecureStatus entity` | Create a ThreeDSecureStatus entity instance. |
| `TransactionDetail` | `($data) -> TransactionDetail entity` | Create a TransactionDetail entity instance. |
| `Webhook` | `($data) -> Webhook entity` | Create a Webhook entity instance. |

### Entity interface

All entities share the same interface.

| Method | Signature | Description |
| --- | --- | --- |
| `load` | `($reqmatch, $ctrl) -> entity` | Load a single entity by match criteria, and return it. Dies on error. |
| `list` | `($reqmatch, $ctrl) -> arrayref` | List entities matching the criteria, one per record. Dies on error. |
| `create` | `($reqdata, $ctrl) -> entity` | Create a new entity, and return it. Dies on error. |
| `update` | `($reqdata, $ctrl) -> entity` | Update an existing entity, and return it. Dies on error. |
| `remove` | `($reqmatch, $ctrl) -> entity` | Remove an entity, and return it marked as deleted. Dies on error. |
| `data_get` | `() -> hashref` | Get entity data. |
| `data_set` | `($data)` | Set entity data. |
| `match_get` | `() -> hashref` | Get entity match criteria. |
| `match_set` | `($match)` | Set entity match criteria. |
| `make` | `() -> entity` | Create a new instance with the same options. |
| `get_name` | `() -> string` | Return the entity name. |

### Result shape

Entity operations return the entity, and `list` an `arrayref` of
entities, one per record; `data_get` reads an entity's record (a
`hashref`). They die on error, so wrap calls in `eval { ... }` and
inspect `$@` to handle failures.

The `direct()` escape hatch never dies — it returns a result `hashref`
you branch on via `$result->{ok}`:

| Key | Type | Description |
| --- | --- | --- |
| `ok` | `boolean` | True if the HTTP status is 2xx. |
| `status` | `integer` | HTTP status code. |
| `headers` | `hashref` | Response headers. |
| `data` | `any` | Parsed JSON response body. |

On error, `ok` is false and `err` contains the error value.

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
| `account_updater_pan_updates` | Details about the subscription to create |
| `account_updater_shieldconex_updates` | Details about the records to add to the existing subscription |
| `account_updater_token_updates` | Details about the subscription to create |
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
| `challenge` |  |
| `customer` |  |
| `purchase` |  |
| `serverTransactionID` | server transaction id |
| `shipping` |  |
| `status` | 3DS Internal status |
| `threeDSecureChallengeIndicator` |  |
| `threeDSecureId` | 3DSecure transaction id |
| `trace` |  |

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

Create an instance: `my $account_updater = $client->AccountUpdater;`

#### Operations

| Method | Description |
| --- | --- |
| `remove($match)` | Remove the matching entity. |


### AccountUpdaterSchedule

Create an instance: `my $account_updater_schedule = $client->AccountUpdaterSchedule;`

#### Operations

| Method | Description |
| --- | --- |
| `create($data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `enabled` | `boolean` | Whether the schedule is enabled or disabled |
| `periodDate` | `string` | The date that should be used for calculating when a token should be sent to card_sync |
| `periodId` | `string` | How often a specified action should happen. |
| `responseFormat` | `string` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `tokens` | `arrayref` |  |

#### Example: Create

```perl
my $account_updater_schedule = $client->AccountUpdaterSchedule->create({
    'account_id' => 'example_account_id',  # string
    'periodId' => 'example_periodId',  # string
    'tokens' => [],  # arrayref
});
```


### AccountUpdaterScheduleWithResult

Create an instance: `my $account_updater_schedule_with_result = $client->AccountUpdaterScheduleWithResult;`

#### Operations

| Method | Description |
| --- | --- |
| `create($data)` | Create a new entity with the given data. |
| `list()` | List entities, optionally matching the given criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `cards` | `arrayref` |  |
| `createdAt` | `string` | When this record was created |
| `enabled` | `boolean` | Whether the schedule is enabled or disabled |
| `expiry` | `string` | The card expiration of the record |
| `id` | `string` | The ID of this record |
| `mostRecentUpdate` | `hashref` |  |
| `periodDate` | `string` | The date that should be used for calculating when a token should be sent to card_sync |
| `periodId` | `string` | How often a specified action should happen. |
| `responseFormat` | `string` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `token` | `string` | The token that can be used to fetch the real PAN to be updated |
| `tokens` | `arrayref` |  |
| `type` | `string` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `updatedAt` | `string` | When this record was updated |

#### Example: List

```perl
# an arrayref of entities, one per record; data_get reads each record
my $account_updater_schedule_with_results = $client->AccountUpdaterScheduleWithResult->list({ 'account_id' => 'example', 'schedule_id' => 'example' });
print $_->data_get->{id}, "\n" for @$account_updater_schedule_with_results;
```

#### Example: Create

```perl
my $account_updater_schedule_with_result = $client->AccountUpdaterScheduleWithResult->create({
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


### AccountUpdaterSubscriptionWithResult

Create an instance: `my $account_updater_subscription_with_result = $client->AccountUpdaterSubscriptionWithResult;`

#### Operations

| Method | Description |
| --- | --- |
| `create($data)` | Create a new entity with the given data. |
| `load($match)` | Load a single entity by match criteria. |
| `update($data)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `account_updater_pan_updates` | `arrayref` | Details about the subscription to create |
| `account_updater_shieldconex_updates` | `arrayref` | Details about the records to add to the existing subscription |
| `account_updater_token_updates` | `arrayref` | Details about the subscription to create |
| `createdAt` | `string` | When this schedule was created |
| `enabled` | `boolean` | Whether this schedule is enabled or not |
| `id` | `string` | The ID of the schedule |
| `periodDate` | `string` | The date that should be used to calculate when a schedule should run |
| `periodId` | `string` | How often a specified action should happen. |
| `records` | `arrayref` |  |
| `responseFormat` | `string` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `string` | The ShieldConex template reference |
| `updatedAt` | `string` | When this record was last updated |

#### Example: Load

```perl
my $account_updater_subscription_with_result = $client->AccountUpdaterSubscriptionWithResult->load({ 'account_id' => 'account_id', 'subscription_id' => 'subscription_id' });
```

#### Example: Create

```perl
my $account_updater_subscription_with_result = $client->AccountUpdaterSubscriptionWithResult->create({
    'account_id' => 'example_account_id',  # string
    'subscription_id' => 'example_subscription_id',  # string
});
```


### AccountUpdaterUpdate

Create an instance: `my $account_updater_update = $client->AccountUpdaterUpdate;`

#### Operations

| Method | Description |
| --- | --- |
| `load($match)` | Load a single entity by match criteria. |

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
| `recurringSchedules` | `arrayref` | The list of PayConex recurring schedules associated with this update |
| `status` | `string` | The status that was returned for a specific update request from the AccountUpdater Service. |
| `updateId` | `string` | The ID linking updates together |
| `updatedAt` | `string` | The time that the record was updated at |

#### Example: Load

```perl
my $account_updater_update = $client->AccountUpdaterUpdate->load({ 'id' => 'account_updater_update_id', 'account_id' => 'account_id' });
```


### ApiKey

Create an instance: `my $api_key = $client->ApiKey;`

#### Operations

| Method | Description |
| --- | --- |
| `create($data)` | Create a new entity with the given data. |
| `list()` | List entities, optionally matching the given criteria. |
| `load($match)` | Load a single entity by match criteria. |
| `remove($match)` | Remove the matching entity. |
| `update($data)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `accounts` | `arrayref` |  |
| `enabled` | `boolean` | Indicates if the key is enabled. |
| `expiresAt` | `string` | Timestamp at which point this API Key will expire. |
| `expiresIn` | `string` | How long this key should live for. |
| `id` | `string` | The ID of this APIKey |
| `label` | `string` | A word or short phrase that describes an API Key. |
| `methods` | `arrayref` |  |
| `scopes` | `arrayref` |  |
| `secret` | `string` | Secret Key. |

#### Example: Load

```perl
my $api_key = $client->ApiKey->load({ 'id' => 'api_key_id', 'account_id' => 'account_id' });
```

#### Example: List

```perl
# an arrayref of entities, one per record; data_get reads each record
my $api_keys = $client->ApiKey->list({ 'account_id' => 'example' });
print $_->data_get->{id}, "\n" for @$api_keys;
```

#### Example: Create

```perl
my $api_key = $client->ApiKey->create({
    'account_id' => 'example_account_id',  # string
});
```


### ApplePayMerchantDetail

Create an instance: `my $apple_pay_merchant_detail = $client->ApplePayMerchantDetail;`

#### Operations

| Method | Description |
| --- | --- |
| `create($data)` | Create a new entity with the given data. |
| `list()` | List entities, optionally matching the given criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `domains` | `arrayref` | The list of domains registered with ApplePay |
| `merchantUrl` | `string` | The Merchant URL |
| `partnerMerchantName` | `string` | The display name of the merchant |
| `payconexAccountId` | `string` | The Account ID of the account that made the request |

#### Example: List

```perl
# an arrayref of entities, one per record; data_get reads each record
my $apple_pay_merchant_details = $client->ApplePayMerchantDetail->list({ 'account_id' => 1 });
print $_->data_get->{id}, "\n" for @$apple_pay_merchant_details;
```

#### Example: Create

```perl
my $apple_pay_merchant_detail = $client->ApplePayMerchantDetail->create({
    'account_id' => 1,  # integer
    'domains' => [],  # arrayref
    'merchantUrl' => 'example_merchantUrl',  # string
    'payconexAccountId' => 'example_payconexAccountId',  # string
});
```


### ApplePaySession

Create an instance: `my $apple_pay_session = $client->ApplePaySession;`

#### Operations

| Method | Description |
| --- | --- |
| `create($data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `displayName` | `string` | The name that will be printed on the button |
| `display_name` | `string` | The name to be displayed on the payment sheet |
| `domainName` | `string` | The domain that requested the payment session |
| `epochTimestamp` | `integer` | The timestamp for when the session was requested |
| `expiresAt` | `integer` | When the session expires |
| `merchantIdentifier` | `string` | The Base64 representation of the merhchant identifier |
| `merchantSessionIdentifier` | `string` | The identifier for the current session |
| `nonce` | `integer` | A unique nonce |
| `operationalAnalyticsIdentifier` | `string` | Identifier for Apple Analytics |
| `referrer` | `string` | The domain that the button will be loaded on |
| `retries` | `integer` | The number of retries |
| `signature` | `string` | The signature returned by Apple |

#### Example: Create

```perl
my $apple_pay_session = $client->ApplePaySession->create({
    'account_id' => 1,  # integer
    'referrer' => 'example_referrer',  # string
});
```


### DynamicDescriptor

Create an instance: `my $dynamic_descriptor = $client->DynamicDescriptor;`

#### Operations

| Method | Description |
| --- | --- |
| `create($data)` | Create a new entity with the given data. |
| `list()` | List entities, optionally matching the given criteria. |
| `load($match)` | Load a single entity by match criteria. |
| `remove($match)` | Remove the matching entity. |
| `update($data)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `city` | `string` | City for the dynamic descriptor |
| `descriptor` | `string` | Descriptor content |
| `id` | `string` | The Alphanumeric ID of the dynamic descriptor |
| `name` | `string` | Name of the dynamic descriptor |
| `state` | `string` |  |

#### Example: Load

```perl
my $dynamic_descriptor = $client->DynamicDescriptor->load({ 'id' => 'dynamic_descriptor_id', 'account_id' => 'account_id' });
```

#### Example: List

```perl
# an arrayref of entities, one per record; data_get reads each record
my $dynamic_descriptors = $client->DynamicDescriptor->list({ 'account_id' => 'example' });
print $_->data_get->{id}, "\n" for @$dynamic_descriptors;
```

#### Example: Create

```perl
my $dynamic_descriptor = $client->DynamicDescriptor->create({
    'account_id' => 'example_account_id',  # string
});
```


### IFrameCreateInstance

Create an instance: `my $i_frame_create_instance = $client->IFrameCreateInstance;`

#### Operations

| Method | Description |
| --- | --- |
| `create($data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `amount` | `string` | The amount that the payment iFrame is for |
| `currency` | `string` |  |
| `customer` | `hashref` |  |
| `initializeTransaction` | `boolean` | Make a tranaction init in the background |
| `label` | `string` | A word or short phrase that describes the iframe instance. |
| `language` | `string` |  |
| `reference` | `string` | Merchant reference. |
| `timeout` | `number` | timeout in seconds |
| `tokens` | `arrayref` |  |

#### Example: Create

```perl
my $i_frame_create_instance = $client->IFrameCreateInstance->create({
    'account_id' => 'example_account_id',  # string
    'payment_iframe_id' => 'example_payment_iframe_id',  # string
    'label' => 'example_label',  # string
});
```


### IFrameInstance

Create an instance: `my $i_frame_instance = $client->IFrameInstance;`

#### Operations

| Method | Description |
| --- | --- |
| `load($match)` | Load a single entity by match criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `id` | `string` |  |

#### Example: Load

```perl
my $i_frame_instance = $client->IFrameInstance->load({ 'id' => 'i_frame_instance_id', 'account_id' => 'account_id', 'payment_iframe_id' => 'payment_iframe_id' });
```


### Iframe

Create an instance: `my $iframe = $client->Iframe;`

#### Operations

| Method | Description |
| --- | --- |
| `create($data)` | Create a new entity with the given data. |
| `list()` | List entities, optionally matching the given criteria. |
| `load($match)` | Load a single entity by match criteria. |
| `update($data)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `achSettings` | `hashref` |  |
| `allowedParentDomains` | `arrayref` | Only load the iframe if the parent page's domain matches one of the values. |
| `allowedPaymentMethods` | `arrayref` |  |
| `cardSettings` | `hashref` |  |
| `clickToPaySettings` | `hashref` | Settings for Click to Pay |
| `currency` | `string` |  |
| `id` | `string` |  |
| `label` | `string` | A word or short phrase that describes the iframe instance. |
| `language` | `string` | The language to render the payment form in |
| `timeout` | `number` | timeout in seconds |

#### Example: Load

```perl
my $iframe = $client->Iframe->load({ 'account_id' => 'account_id', 'iframe_id' => 'iframe_id' });
```

#### Example: List

```perl
# an arrayref of entities, one per record; data_get reads each record
my $iframes = $client->Iframe->list({ 'account_id' => 'example' });
print $_->data_get->{id}, "\n" for @$iframes;
```

#### Example: Create

```perl
my $iframe = $client->Iframe->create({
    'account_id' => 'example_account_id',  # string
    'allowedParentDomains' => [],  # arrayref
    'allowedPaymentMethods' => [],  # arrayref
    'label' => 'example_label',  # string
});
```


### Init

Create an instance: `my $init = $client->Init;`

#### Operations

| Method | Description |
| --- | --- |
| `create($data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `customer` | `hashref` |  |
| `description` | `string` |  |
| `items` | `arrayref` |  |
| `level2` | `hashref` |  |
| `level3` | `hashref` |  |
| `shippingAddress` | `hashref` |  |
| `trace` | `hashref` |  |

#### Example: Create

```perl
my $init = $client->Init->create({
    'account_id' => 'example_account_id',  # string
    'shippingAddress' => {},  # hashref
});
```


### ListApiKeyScopesEntry

Create an instance: `my $list_api_key_scopes_entry = $client->ListApiKeyScopesEntry;`

#### Operations

| Method | Description |
| --- | --- |
| `list()` | List entities, optionally matching the given criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `category` | `string` | Scoped category |
| `description` | `string` | A short description for the scope |
| `enabled` | `boolean` | Indicates if the scope is enabled. |
| `level` | `integer` | The scopes level. |
| `scope` | `string` | | **Scope** | **Description** | |---------------------------------------|------------------------------------| | `pcx:account_updater:results:read` |View Account Updater results | | `pcx:account_updater:schedules:create` |Create an Account… |

#### Example: List

```perl
# an arrayref of entities, one per record; data_get reads each record
my $list_api_key_scopes_entrys = $client->ListApiKeyScopesEntry->list;
print $_->data_get->{id}, "\n" for @$list_api_key_scopes_entrys;
```


### PaymentIframe

Create an instance: `my $payment_iframe = $client->PaymentIframe;`

#### Operations

| Method | Description |
| --- | --- |
| `remove($match)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `id` | `string` |  |


### ThreeDSecureAuth

Create an instance: `my $three_d_secure_auth = $client->ThreeDSecureAuth;`

#### Operations

| Method | Description |
| --- | --- |
| `create($data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `browser` | `hashref` |  |
| `card` | `hashref` |  |
| `challenge` | `hashref` |  |
| `customer` | `hashref` |  |
| `purchase` | `hashref` |  |
| `serverTransactionID` | `string` | server transaction id |
| `shipping` | `hashref` |  |
| `status` | `string` | 3DS Internal status |
| `threeDSecureChallengeIndicator` | `string` |  |
| `threeDSecureId` | `string` | 3DSecure transaction id |
| `trace` | `hashref` |  |

#### Example: Create

```perl
my $three_d_secure_auth = $client->ThreeDSecureAuth->create({
    'account_id' => 'example_account_id',  # string
    'resource_id' => 'example_resource_id',  # string
    'browser' => {},  # hashref
    'card' => {},  # hashref
    'purchase' => {},  # hashref
    'shipping' => {},  # hashref
});
```


### ThreeDSecureBrowserInit

Create an instance: `my $three_d_secure_browser_init = $client->ThreeDSecureBrowserInit;`

#### Operations

| Method | Description |
| --- | --- |
| `create($data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `acsResultUrl` | `string` | acs result checker url |
| `acsUrl` | `string` | acs url |
| `cvv` | `string` |  |
| `expiry` | `string` | The expiration date of the card |
| `pan` | `string` |  |
| `paymentDetailsReference` | `string` | This is a reference to your payment details, separate to your Bluefin Payment token reference |
| `serverTransactionID` | `string` | server transaction id |
| `status` | `string` | 3DS Internal status |
| `threeDSecureData` | `string` | Acs method base 64 encoded url and token |
| `threeDSecureId` | `string` | 3DSecure transaction id |

#### Example: Create

```perl
my $three_d_secure_browser_init = $client->ThreeDSecureBrowserInit->create({
    'account_id' => 'example_account_id',  # string
    'expiry' => 'example_expiry',  # string
    'pan' => 'example_pan',  # string
});
```


### ThreeDSecureStatus

Create an instance: `my $three_d_secure_status = $client->ThreeDSecureStatus;`

#### Operations

| Method | Description |
| --- | --- |
| `load($match)` | Load a single entity by match criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `error` | `hashref` |  |
| `info` | `hashref` |  |
| `serverTransactionID` | `string` | server transaction id |
| `status` | `string` | 3DS Internal status |
| `threeDSecure` | `hashref` |  |
| `threeDSecureId` | `string` | 3DSecure transaction id |

#### Example: Load

```perl
my $three_d_secure_status = $client->ThreeDSecureStatus->load({ 'account_id' => 'account_id', 'resource_id' => 'resource_id' });
```


### TransactionDetail

Create an instance: `my $transaction_detail = $client->TransactionDetail;`

#### Operations

| Method | Description |
| --- | --- |
| `load($match)` | Load a single entity by match criteria. |
| `update($data)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `amounts` | `hashref` |  |
| `auth` | `hashref` |  |
| `card` | `hashref` | Details about the card used for the transaction |
| `customer` | `hashref` |  |
| `description` | `string` |  |
| `id` | `string` | Transaction id. |
| `items` | `arrayref` |  |
| `level2` | `hashref` |  |
| `level3` | `hashref` |  |
| `overrides` | `hashref` |  |
| `shippingAddress` | `hashref` |  |
| `status` | `string` | The status of the transaction | Status | Description | | ------------- | --------------------------------------------- | | `APPROVED` | The transaction was approved | | `DECLINED` | The transaction was declined | | `FAILED` | ??? |
| `timestamp` | `string` |  |
| `trace` | `hashref` |  |

#### Example: Load

```perl
my $transaction_detail = $client->TransactionDetail->load({ 'account_id' => 'account_id', 'transaction_id' => 'transaction_id' });
```


### Webhook

Create an instance: `my $webhook = $client->Webhook;`

#### Operations

| Method | Description |
| --- | --- |
| `create($data)` | Create a new entity with the given data. |
| `list()` | List entities, optionally matching the given criteria. |
| `load($match)` | Load a single entity by match criteria. |
| `remove($match)` | Remove the matching entity. |
| `update($data)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `event` | `string` |  |
| `id` | `string` |  |
| `url` | `string` | Where we should sent a notification about updates |

#### Example: Load

```perl
my $webhook = $client->Webhook->load({ 'id' => 'webhook_id', 'account_id' => 'account_id' });
```

#### Example: List

```perl
# an arrayref of entities, one per record; data_get reads each record
my $webhooks = $client->Webhook->list({ 'account_id' => 'example' });
print $_->data_get->{id}, "\n" for @$webhooks;
```

#### Example: Create

```perl
my $webhook = $client->Webhook->create({
    'account_id' => 'example_account_id',  # string
    'event' => 'example_event',  # string
    'url' => 'example_url',  # string
});
```

## Features

This SDK ships 12 optional features. Each is **inactive until you
switch it on**, so an SDK you have not configured behaves exactly as if none of
them existed — no retries, no cache, no logging, no measurable overhead.

Activate a feature by name in the client options, alongside the options shown
above:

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

Set `feature.audit.active` to enable it, then override any of the options above.

### clienttrack

Client tracking.

| Option | Default |
|---|---|
| `active` | `false` |
| `clientVersion` | `'0.0.1'` |

Set `feature.clienttrack.active` to enable it, then override any of the options above.

### debug

Debug capture.

| Option | Default |
|---|---|
| `active` | `false` |
| `max` | `100` |
| `redact` | `['authorization', 'cookie', 'set-cookie', 'api-key', 'apikey', 'x-api-key', 'idempotency-key']` |

Set `feature.debug.active` to enable it, then override any of the options above.

### idempotency

Idempotency.

| Option | Default |
|---|---|
| `active` | `false` |
| `header` | `'Idempotency-Key'` |
| `methods` | `['POST', 'PUT', 'PATCH', 'DELETE']` |
| `ops` | `['create', 'update', 'remove']` |

Set `feature.idempotency.active` to enable it, then override any of the options above.

### log

Logging.

| Option | Default |
|---|---|
| `active` | `true` |

Set `feature.log.active` to enable it, then override any of the options above.

### metrics

Metrics.

| Option | Default |
|---|---|
| `active` | `false` |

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
| `pageParam` | `'page'` |
| `startPage` | `1` |

Set `feature.paging.active` to enable it, then override any of the options above.

### ratelimit

Rate limiting.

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

Retry.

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

Telemetry.

| Option | Default |
|---|---|
| `active` | `false` |

Set `feature.telemetry.active` to enable it, then override any of the options above.

### test

Test transport.

| Option | Default |
|---|---|
| `active` | `false` |

Set `feature.test.active` to enable it, then override any of the options above.

### timeout

Timeout.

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

Features are the extension mechanism. A feature is an object with a
`hooks` map. Each hook key is a pipeline stage name, and the value is
a function that receives the context.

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

### Data as hashrefs

The Perl SDK uses plain hashrefs and arrayrefs throughout rather than typed
objects. This mirrors the dynamic nature of the API and keeps the SDK
flexible — no code generation is needed when the API schema changes.

Use `BluefinPayconexHelpers::to_map()` to safely validate that a value
is a hashref.

### Module structure

```
perl/
├── lib/BluefinPayconexSDK.pm    -- Main SDK module (package BluefinPayconexSDK)
├── config.pm                    -- Configuration
├── schema.pm                    -- Generated option + entity specs
├── features.pm                  -- Feature factory
├── core/                        -- Core types and context
├── entity/                      -- Entity implementations
├── feature/                     -- Built-in features (base, test, log)
├── utility/                     -- Utility functions
├── lib/Voxgig/Struct.pm         -- Vendored struct library
└── t/                           -- Test suites
```

Load the main module with `use lib 'lib'; use BluefinPayconexSDK;` — it
pulls in the config, features, and core modules for you. Require entity or
utility modules directly only when needed.

### Entity state

Entity instances are stateful. After a successful `load`, the entity
stores the returned data and match criteria internally. Subsequent
calls on the same instance can rely on this state.

```ts
const threedsecurestatus = client.ThreeDSecureStatus()
await threedsecurestatus.load({ account_id: "example", resource_id: "example" })

// threedsecurestatus.data() now returns the threedsecurestatus data from the last `load`
// threedsecurestatus.match() returns the last match criteria
```

Call `make()` to create a fresh instance with the same configuration
but no stored state.

### Direct vs entity access

The entity interface handles URL construction, parameter placement,
and response parsing automatically. Use it for standard CRUD operations.

The `direct` method gives full control over the HTTP request. Use it
for non-standard endpoints, bulk operations, or any path not modelled
as an entity. The `prepare` method is useful for debugging — it
shows exactly what `direct` would send.


## Full Reference

See [REFERENCE.md](REFERENCE.md) for complete API reference
documentation including all method signatures, entity field schemas,
and detailed usage examples.
