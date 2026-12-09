# BluefinPayconex C SDK



The C SDK for the BluefinPayconex API — an entity-oriented client following idiomatic C conventions (explicit structs, function-pointer vtables, and a trailing `PNError**` out-param for errors).

The SDK exposes the API as semantic **Entities** — for example `bluefinpayconex_account(client, NULL)` — each
carrying a small, uniform set of operations (`list`, `load`, `create`, `update`, `remove`) instead of raw URL
paths and query strings. You work with named resources and verbs, which
keeps the cognitive load low.

> Other languages, the CLI, and MCP server live alongside this one — see
> the [top-level README](../README.md).


## Install
C has no central package registry — a release is the git tag
(`c/vX.Y.Z`, see [Tags](https://github.com/voxgig-sdk/bluefin-payconex-sdk/tags)). Build from a
source checkout with the bundled `Makefile`; the voxgig struct library is
vendored under `utility/struct`, so there are no external dependencies to
fetch:

```bash
cd c && make lib      # builds libsdk.a
cd c && make test     # builds + runs the test binaries
```

Link your program against `libsdk.a` and the libraries `make -s ldlibs`
prints, and include `core/api.h`:

```bash
cc -iquote c -I c/core -I c/utility/struct \
   myapp.c c/libsdk.a $(make -s -C c ldlibs) -o myapp
```

Every global name in `libsdk.a` carries this SDK's prefix
(`bluefinpayconex_sdk_prepare`, `bluefinpayconex_cmap`, ...), so one program can link several
generated SDKs. `make` maps each short name to its prefixed one in
`c/core/prefix.h`, which the SDK is compiled with, and each name its
headers declare in `c/core/prefix_api.h`, which `core/api.h` includes,
so your code keeps the short names and the SDK's private names never rename
your own. Include `core/api.h` before any other SDK header, and give each SDK
a source file of its own: the headers of two SDKs declare the same type names.


### On Windows

The Makefile's `all`, `build`, `check-tls`, `clean`, `lib`, and `test` recipes run Unix shell commands: on Windows, run
them from Git Bash or WSL. Its other recipes call the toolchain
directly and run from any shell, and each one names the command it runs.

## Set up with a coding agent

To add this SDK to a project with a coding agent, paste this prompt into
the agent in that project:

```text
Add the PayConex 4 SDK for C to this project.
Install it from the release tag at https://github.com/voxgig-sdk/bluefin-payconex-sdk/tags. Its test client is `test_sdk(NULL, NULL)`.
Write one test that builds the test client, which answers from an
in-memory mock with no network or credentials, calls one entity
operation and checks the result. Entity operations return the entity,
not plain data. Run the test until it passes.
Then show me how to build the live client with my API key.
```


## Tutorial: your first API call

This tutorial walks through creating a client.

### 1. Create a client

```c
#include <stdio.h>
#include <stdlib.h>
#include "core/api.h"

PNError* err = NULL;
BluefinPayconexSDK* client = bluefinpayconex_sdk_new(cmap(2,
    "apikey", v_str(getenv("BLUEFIN_PAYCONEX_APIKEY")),
    "secret", v_str(getenv("BLUEFIN_PAYCONEX_SECRET"))), &err);
if (NULL == client) {
    fprintf(stderr, "%s\n", err->msg);
    exit(1);
}
```

### 2. Load an apikey

ApiKey is nested under account, so provide the `account_id`.
`load()` returns the entity and sets `*err` on failure; `vt->data` reads
its record.

```c
Entity* api_key = bluefinpayconex_api_key(client, NULL);
Entity* loaded = api_key->vt->load(api_key, cmap(2, "account_id", v_str("example_account_id"), "id", v_str("example_id")), NULL, &err);
if (err) {
    fprintf(stderr, "load failed: %s\n", err->msg);
} else {
    printf("%s\n", voxgig_to_json(loaded->vt->data(loaded, NULL)));
}
```


## Error handling

Entity operations set `*err` on failure, so check `err` after each call:

```c
Entity* iframe_instance = bluefinpayconex_iframe_instance(client, NULL);
PNError* err = NULL;
iframe_instance->vt->load(iframe_instance, cmap(3, "account_id", v_str("example"), "id", v_str("example_id"), "payment_iframe_id", v_str("example")), NULL, &err);
if (err) {
    fprintf(stderr, "load failed: %s\n", err->msg);
} else {
    printf("%s\n", voxgig_to_json(iframe_instance->vt->data(iframe_instance, NULL)));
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

`sdk_direct()` does **not** set `*err` for an error response — it
returns the result map. Branch on `ok`; on failure `status` holds the HTTP
status (for error responses) and `err` holds a transport error:

```c
PNError* err = NULL;
voxgig_value* result = sdk_direct(client, cmap(3,
    "path", v_str("/api/v4/accounts/{accountId}/account-updater/pan/subscribe"),
    "method", v_str("POST"),
    "params", cmap(1, "accountId", v_str("example_id"))), &err);

if (!voxgig_as_bool(getp(result, "ok"))) {
    fprintf(stderr, "request failed: %lld %s\n",
        (long long)to_int(getp(result, "status")), voxgig_to_json(getp(result, "err")));
}
```


## How-to guides

### Make a direct HTTP request

For endpoints not covered by entity operations:

```c
PNError* err = NULL;
voxgig_value* result = sdk_direct(client, cmap(3,
    "path", v_str("/api/v4/accounts/{accountId}/account-updater/pan/subscribe"),
    "method", v_str("POST"),
    "params", cmap(1, "accountId", v_str("example"))), &err);

if (voxgig_as_bool(getp(result, "ok"))) {
    printf("%lld\n", (long long)to_int(getp(result, "status")));  // 200
    printf("%s\n", voxgig_to_json(getp(result, "data")));         // response body
} else {
    // A non-2xx response carries status + data (the error body); a
    // transport-level failure carries err instead. Only one is present.
    printf("%s\n", voxgig_to_json(getp(result, "err")));
}
```

`sdk_direct()` never sets `*err` for a non-2xx response — it always returns
a result map you branch on via `getp(result, "ok")`.

### Prepare a request without sending it

```c
PNError* err = NULL;
voxgig_value* fetchdef = sdk_prepare(client, cmap(3,
    "path", v_str("/api/v4/accounts/{accountId}/account-updater/pan/subscribe"),
    "method", v_str("POST"),
    "params", cmap(1, "accountId", v_str("example"))), &err);

printf("%s\n", get_str(fetchdef, "url"));
printf("%s\n", get_str(fetchdef, "method"));
printf("%s\n", voxgig_to_json(getp(fetchdef, "headers")));
```

### Use test mode

Create a mock client for unit testing — no server required:

```c
BluefinPayconexSDK* client = test_sdk(NULL, NULL);
PNError* err = NULL;

// Entity ops return the entity and set *err on failure.
Entity* iframe_instance = bluefinpayconex_iframe_instance(client, NULL);
Entity* result = iframe_instance->vt->load(iframe_instance, cmap(3, "id", v_str("test01"), "account_id", v_str("example"), "payment_iframe_id", v_str("example")), NULL, &err);
// result->vt->data(result, NULL) is the mock response record
```

### Send requests over HTTP and HTTPS

On a POSIX system the SDK sends each request itself: HTTP/1.1 on a
socket, one request per connection. It reads a response framed by
`Content-Length`, by chunks or by the connection closing, gives up on an
exchange 30 seconds after it starts to connect, refuses a response larger
than 32 MiB, and follows no redirect. Looking up the host comes before those
30 seconds, and is bounded by the system resolver alone. A failure to
connect, send or read is a `fetch_transport` error. On Windows there is no
default transport: supply `options.system.fetch`, described next.

`https://` binds the platform's OpenSSL: `make` uses it wherever its headers
are installed (`make TLS=openssl` insists on it), and a program linking
`libsdk.a` links what `make -s ldlibs` prints. The server's certificate is
verified against the system's trust store and its name against the host, and
nothing turns that off. A build made with `TLS=none` links no TLS library and
refuses every `https://` request. The `tls` client option changes what is
trusted, for a local service with a self-signed certificate:

- `tls.fingerprint` is the SHA-256 fingerprint of the one certificate to
  trust in place of any store, bare or colon-paired.
  `openssl x509 -noout -fingerprint -sha256 -in cert.pem` prints it, and the
  host name is still checked against that certificate.
- `tls.ca` is PEM text, the only authority trusted; with a fingerprint
  beside it, both must hold.

Where the option sets neither, two environment variables do:
`BLUEFIN_PAYCONEX_CA_BUNDLE` names a PEM file of roots added to the system's, and
`BLUEFIN_PAYCONEX_TLS_PIN` is a fingerprint, as `tls.fingerprint` is.


### Use a custom fetch function

Replace the HTTP transport with your own function (the same shape the test
transport uses). A response is read through its `json` only when it carries
a `body`:

```c
static voxgig_value* mock_fetch(void* ud, voxgig_value* args) {
    (void)ud; (void)args;
    return cmap(5,
        "status", v_num(200),
        "statusText", v_str("OK"),
        "headers", v_map(),
        "body", v_str("{\"id\":\"mock01\"}"),
        "json", json_thunk(cmap(1, "id", v_str("mock01"))));
}

PNError* err = NULL;
BluefinPayconexSDK* client = bluefinpayconex_sdk_new(cmap(4,
    "apikey", v_str(getenv("BLUEFIN_PAYCONEX_APIKEY")),
    "secret", v_str(getenv("BLUEFIN_PAYCONEX_SECRET")),
    "base", v_str("http://localhost:8080"),
    "system", cmap(1, "fetch", vfn(mock_fetch, NULL))), &err);
if (NULL == client) fprintf(stderr, "%s\n", err->msg);
```

### Point at a different server

Override the base URL to reach a local or staging server:

```c
PNError* err = NULL;
BluefinPayconexSDK* client = bluefinpayconex_sdk_new(cmap(3,
    "apikey", v_str(getenv("BLUEFIN_PAYCONEX_APIKEY")),
    "secret", v_str(getenv("BLUEFIN_PAYCONEX_SECRET")),
    "base", v_str("http://localhost:8080")), &err);
if (NULL == client) fprintf(stderr, "%s\n", err->msg);
```

### Run the test suite

The generated suite runs offline, against the mock transport. This SDK
has no live tests.

```bash
cd c && make test
```


## Reference

### BluefinPayconexSDK

```c
#include "core/api.h"

PNError* err = NULL;
BluefinPayconexSDK* client = bluefinpayconex_sdk_new(options, &err);
```

Creates a new SDK client. `options` is a `voxgig_value*` map (`NULL` for
none) carrying any of the following keys:

| Option | Value type | Description |
| --- | --- | --- |
| `apikey` | `string` | API key for authentication. |
| `secret` | `string` | API secret for authentication. |
| `base` | `string` | Base URL of the API server. |
| `prefix` | `string` | URL path prefix prepended to all requests. |
| `suffix` | `string` | URL path suffix appended to all requests. |
| `headers` | `map` | Headers sent with every request. |
| `params` | `map` | Defaults for the path and query parameters an operation declares, keyed by the model's name or the API's: used where the call and the entity give none, and for the placeholders of a direct request's path. A parameter no operation declares is never sent. |
| `feature` | `map` | Feature activation flags. |
| `system` | `map` | System overrides, such as a custom fetch function. |
| `tls` | `map` | Trust for the transport's TLS: `fingerprint`, the server certificate's SHA-256, bare or colon-paired, or `ca`, a PEM trusted as the authority. Verification stays on. |

### test_sdk

```c
BluefinPayconexSDK* client = test_sdk(testopts, sdkopts);
```

Creates a test-mode client with mock transport. Both arguments may be
`NULL`.

### BluefinPayconexSDK functions

| Function | Signature | Description |
| --- | --- | --- |
| `sdk_prepare` | `(BluefinPayconexSDK*, fetchargs, PNError**) -> voxgig_value*` | Build an HTTP request definition without sending. |
| `sdk_direct` | `(BluefinPayconexSDK*, fetchargs, PNError**) -> voxgig_value*` | Build and send an HTTP request. Returns a result map (branch on `ok`). |
| `bluefinpayconex_account` | `(BluefinPayconexSDK*, entopts) -> Entity*` | Create an Account entity instance. |
| `bluefinpayconex_account_updater_schedule_with_result` | `(BluefinPayconexSDK*, entopts) -> Entity*` | Create an AccountUpdaterScheduleWithResult entity instance. |
| `bluefinpayconex_account_updater_subscription_with_result` | `(BluefinPayconexSDK*, entopts) -> Entity*` | Create an AccountUpdaterSubscriptionWithResult entity instance. |
| `bluefinpayconex_account_updater_update` | `(BluefinPayconexSDK*, entopts) -> Entity*` | Create an AccountUpdaterUpdate entity instance. |
| `bluefinpayconex_api_key` | `(BluefinPayconexSDK*, entopts) -> Entity*` | Create an ApiKey entity instance. |
| `bluefinpayconex_api_key_scope` | `(BluefinPayconexSDK*, entopts) -> Entity*` | Create an ApiKeyScope entity instance. |
| `bluefinpayconex_apple_pay_merchant_detail` | `(BluefinPayconexSDK*, entopts) -> Entity*` | Create an ApplePayMerchantDetail entity instance. |
| `bluefinpayconex_apple_pay_session` | `(BluefinPayconexSDK*, entopts) -> Entity*` | Create an ApplePaySession entity instance. |
| `bluefinpayconex_dynamic_descriptor` | `(BluefinPayconexSDK*, entopts) -> Entity*` | Create a DynamicDescriptor entity instance. |
| `bluefinpayconex_iframe` | `(BluefinPayconexSDK*, entopts) -> Entity*` | Create an Iframe entity instance. |
| `bluefinpayconex_iframe_instance` | `(BluefinPayconexSDK*, entopts) -> Entity*` | Create an IframeInstance entity instance. |
| `bluefinpayconex_n3_d` | `(BluefinPayconexSDK*, entopts) -> Entity*` | Create a N3D entity instance. |
| `bluefinpayconex_record` | `(BluefinPayconexSDK*, entopts) -> Entity*` | Create a Record entity instance. |
| `bluefinpayconex_subscription` | `(BluefinPayconexSDK*, entopts) -> Entity*` | Create a Subscription entity instance. |
| `bluefinpayconex_three_d_secure_browser_authenticate` | `(BluefinPayconexSDK*, entopts) -> Entity*` | Create a ThreeDSecureBrowserAuthenticate entity instance. |
| `bluefinpayconex_three_d_secure_browser_init` | `(BluefinPayconexSDK*, entopts) -> Entity*` | Create a ThreeDSecureBrowserInit entity instance. |
| `bluefinpayconex_transaction_detail` | `(BluefinPayconexSDK*, entopts) -> Entity*` | Create a TransactionDetail entity instance. |
| `bluefinpayconex_transaction_meta` | `(BluefinPayconexSDK*, entopts) -> Entity*` | Create a TransactionMeta entity instance. |
| `bluefinpayconex_webhook` | `(BluefinPayconexSDK*, entopts) -> Entity*` | Create a Webhook entity instance. |

### Entity interface (vtable)

All entities share the same `EntityVT` vtable, reached via `e->vt->...`.

| Method | Signature | Description |
| --- | --- | --- |
| `load` | `(Entity*, reqmatch, ctrl, PNError**) -> Entity*` | Load a single entity by match criteria. |
| `list` | `(Entity*, reqmatch, ctrl, PNError**) -> Entity**` | List entities matching the criteria: a `NULL`-terminated array, one per record. |
| `create` | `(Entity*, reqdata, ctrl, PNError**) -> Entity*` | Create a new entity. |
| `update` | `(Entity*, reqdata, ctrl, PNError**) -> Entity*` | Update an existing entity. |
| `remove` | `(Entity*, reqmatch, ctrl, PNError**) -> Entity*` | Remove an entity, which is returned marked as deleted. |
| `data` | `(Entity*, args) -> voxgig_value*` | Get entity data (pass a map to set). |
| `matchv` | `(Entity*, args) -> voxgig_value*` | Get entity match criteria (pass a map to set). |
| `make` | `(Entity*) -> Entity*` | Create a new instance with the same options. |
| `get_name` | `(Entity*) -> const char*` | Return the entity name. |

### Result shape

Entity operations return the entity, and `list` a `NULL`-terminated array
of entities, one per record; `vt->data` reads an entity's record. On
failure they return `NULL` and set `*err` to a `PNError*`. Always
initialise `PNError* err = NULL;` and check it after the call.

The `sdk_direct()` escape hatch never sets `*err` for a non-2xx response —
it returns a result map you branch on via `getp(result, "ok")`:

| Key | Type | Description |
| --- | --- | --- |
| `ok` | `bool` | `true` if the HTTP status is 2xx. |
| `status` | `number` | HTTP status code. |
| `headers` | `map` | Response headers. |
| `data` | `any` | Parsed JSON response body. |
| `text` | `string` | Response body as received, before parsing. |

`text` is empty when the response has no body, and absent when the body is
bytes rather than text or the client is in test mode.
On error, `ok` is `false` and `err` carries the error value.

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

Create an instance: `Entity* account = bluefinpayconex_account(client, NULL);`

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `id` | `char*` |  |


### AccountUpdaterScheduleWithResult

Create an instance: `Entity* account_updater_schedule_with_result = bluefinpayconex_account_updater_schedule_with_result(client, NULL);`

#### Operations

| Method | Description |
| --- | --- |
| `Entity** vt->list(e, reqmatch, ctrl, &err)` | List entities, optionally matching the given criteria: a `NULL`-terminated array, one per record. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `createdAt` | `char*` | When this record was created |
| `enabled` | `bool` | Whether this record is enabled or not |
| `expiry` | `char*` | The card expiration of the record |
| `id` | `char*` | The ID of this record |
| `mostRecentUpdate` | `voxgig_value* (map)` |  |
| `token` | `char*` | The token that can be used to fetch the real PAN to be updated |
| `type` | `char*` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `updatedAt` | `char*` | When this record was updated |

#### Example: List

```c
Entity* account_updater_schedule_with_result = bluefinpayconex_account_updater_schedule_with_result(client, NULL);
Entity** account_updater_schedule_with_result_list = account_updater_schedule_with_result->vt->list(account_updater_schedule_with_result, cmap(2, "account_id", v_str("example"), "schedule_id", v_str("example")), NULL, &err);
for (size_t i = 0; account_updater_schedule_with_result_list && account_updater_schedule_with_result_list[i]; i++) {
    printf("%s\n", voxgig_to_json(account_updater_schedule_with_result_list[i]->vt->data(account_updater_schedule_with_result_list[i], NULL)));
}
```


### AccountUpdaterSubscriptionWithResult

Create an instance: `Entity* account_updater_subscription_with_result = bluefinpayconex_account_updater_subscription_with_result(client, NULL);`

#### Operations

| Method | Description |
| --- | --- |
| `Entity* vt->create(e, reqdata, ctrl, &err)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `account_updater_pan_updates` | `voxgig_value* (list)` | Details about the subscription to create |
| `createdAt` | `char*` | When this schedule was created |
| `enabled` | `bool` | Whether this schedule is enabled or not |
| `id` | `char*` | The ID of the schedule |
| `periodDate` | `char*` | The date that should be used to calculate when a schedule should run |
| `periodId` | `char*` | How often a specified action should happen. |
| `records` | `voxgig_value* (list)` |  |
| `responseFormat` | `char*` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `char*` | The ShieldConex template reference |
| `updatedAt` | `char*` | When this record was last updated |

#### Example: Create

```c
Entity* account_updater_subscription_with_result = bluefinpayconex_account_updater_subscription_with_result(client, NULL);
Entity* created = account_updater_subscription_with_result->vt->create(account_updater_subscription_with_result, cmap(2,
    "account_id", v_str("example_account_id"),  // char*
    "subscription_id", v_str("example_subscription_id"))  // char*
, NULL, &err);
```


### AccountUpdaterUpdate

Create an instance: `Entity* account_updater_update = bluefinpayconex_account_updater_update(client, NULL);`

#### Operations

| Method | Description |
| --- | --- |
| `Entity** vt->list(e, reqmatch, ctrl, &err)` | List entities, optionally matching the given criteria: a `NULL`-terminated array, one per record. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `accountUpdaterScheduleRecordId` | `char*` | The Account Updater Schedule record associated with this update |
| `format` | `char*` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `id` | `char*` | The ID of this specific update |
| `newExpiry` | `char*` | The new expiry that was fetched from the Account Updater |
| `newToken` | `char*` | The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, or a raw PAN, depending on the requested format) |
| `oldExpiry` | `char*` | The old expiry from before the update happened |
| `oldToken` | `char*` | The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, depending on how the schedule was created) |
| `recurringSchedules` | `voxgig_value* (list)` | The list of PayConex recurring schedules associated with this update |
| `status` | `char*` | The status that was returned for a specific update request from the AccountUpdater Service. |
| `updateId` | `char*` | The ID linking updates together |
| `updatedAt` | `char*` | The time that the record was updated at |

#### Example: List

```c
Entity* account_updater_update = bluefinpayconex_account_updater_update(client, NULL);
Entity** account_updater_update_list = account_updater_update->vt->list(account_updater_update, cmap(2, "account_id", v_str("example"), "update_id", v_str("example")), NULL, &err);
for (size_t i = 0; account_updater_update_list && account_updater_update_list[i]; i++) {
    printf("%s\n", voxgig_to_json(account_updater_update_list[i]->vt->data(account_updater_update_list[i], NULL)));
}
```


### ApiKey

Create an instance: `Entity* api_key = bluefinpayconex_api_key(client, NULL);`

#### Operations

| Method | Description |
| --- | --- |
| `Entity** vt->list(e, reqmatch, ctrl, &err)` | List entities, optionally matching the given criteria: a `NULL`-terminated array, one per record. |
| `Entity* vt->load(e, reqmatch, ctrl, &err)` | Load a single entity by match criteria. |
| `Entity* vt->create(e, reqdata, ctrl, &err)` | Create a new entity with the given data. |
| `Entity* vt->update(e, reqdata, ctrl, &err)` | Update an existing entity. |
| `Entity* vt->remove(e, reqmatch, ctrl, &err)` | Remove the matching entity, which is returned marked as deleted. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `accounts` | `voxgig_value* (list)` |  |
| `enabled` | `bool` | Indicates if the key is enabled. |
| `expiresAt` | `char*` | Timestamp at which point this API Key will expire. |
| `expiresIn` | `char*` | How long this key should live for. |
| `id` | `char*` | The ID of this APIKey |
| `label` | `char*` | A word or short phrase that describes an API Key. |
| `methods` | `voxgig_value* (list)` |  |
| `scopes` | `voxgig_value* (list)` |  |
| `secret` | `char*` | Secret Key. |

#### Example: Load

```c
Entity* api_key = bluefinpayconex_api_key(client, NULL);
Entity* loaded = api_key->vt->load(api_key, cmap(2, "id", v_str("api_key_id"), "account_id", v_str("account_id")), NULL, &err);
if (loaded) {
    printf("%s\n", voxgig_to_json(loaded->vt->data(loaded, NULL)));
}
```

#### Example: List

```c
Entity* api_key = bluefinpayconex_api_key(client, NULL);
Entity** api_key_list = api_key->vt->list(api_key, cmap(1, "account_id", v_str("example")), NULL, &err);
for (size_t i = 0; api_key_list && api_key_list[i]; i++) {
    printf("%s\n", voxgig_to_json(api_key_list[i]->vt->data(api_key_list[i], NULL)));
}
```

#### Example: Create

```c
Entity* api_key = bluefinpayconex_api_key(client, NULL);
Entity* created = api_key->vt->create(api_key, cmap(3,
    "account_id", v_str("example_account_id"),  // char*
    "label", v_str("example_label"),  // char*
    "scopes", v_list())  // voxgig_value* (list)
, NULL, &err);
```


### ApiKeyScope

Create an instance: `Entity* api_key_scope = bluefinpayconex_api_key_scope(client, NULL);`

#### Operations

| Method | Description |
| --- | --- |
| `Entity** vt->list(e, reqmatch, ctrl, &err)` | List entities, optionally matching the given criteria: a `NULL`-terminated array, one per record. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `category` | `char*` | Scoped category |
| `description` | `char*` | A short description for the scope |
| `enabled` | `bool` | Indicates if the scope is enabled. |
| `level` | `int64_t` | The scopes level. |
| `scope` | `char*` | \| **Scope** \| **Description** \| \|---------------------------------------\|------------------------------------\| \| `pcx:account_updater:results:read` \|View Account Updater results \| \| `pcx:account_updater:schedules:create` \|Create an… |

#### Example: List

```c
Entity* api_key_scope = bluefinpayconex_api_key_scope(client, NULL);
Entity** api_key_scope_list = api_key_scope->vt->list(api_key_scope, NULL, NULL, &err);
for (size_t i = 0; api_key_scope_list && api_key_scope_list[i]; i++) {
    printf("%s\n", voxgig_to_json(api_key_scope_list[i]->vt->data(api_key_scope_list[i], NULL)));
}
```


### ApplePayMerchantDetail

Create an instance: `Entity* apple_pay_merchant_detail = bluefinpayconex_apple_pay_merchant_detail(client, NULL);`

#### Operations

| Method | Description |
| --- | --- |
| `Entity* vt->load(e, reqmatch, ctrl, &err)` | Load a single entity by match criteria. |
| `Entity* vt->create(e, reqdata, ctrl, &err)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `domains` | `voxgig_value* (list)` | The list of domains registered with ApplePay |
| `merchantUrl` | `char*` | The Merchant URL |
| `partnerMerchantName` | `char*` | The display name of the merchant |
| `payconexAccountId` | `char*` | The Account ID of the account that made the request |

#### Example: Load

```c
Entity* apple_pay_merchant_detail = bluefinpayconex_apple_pay_merchant_detail(client, NULL);
Entity* loaded = apple_pay_merchant_detail->vt->load(apple_pay_merchant_detail, cmap(1, "account_id", v_num(1)), NULL, &err);
if (loaded) {
    printf("%s\n", voxgig_to_json(loaded->vt->data(loaded, NULL)));
}
```

#### Example: Create

```c
Entity* apple_pay_merchant_detail = bluefinpayconex_apple_pay_merchant_detail(client, NULL);
Entity* created = apple_pay_merchant_detail->vt->create(apple_pay_merchant_detail, cmap(2,
    "account_id", v_num(1),  // int64_t
    "domains", v_list())  // voxgig_value* (list)
, NULL, &err);
```


### ApplePaySession

Create an instance: `Entity* apple_pay_session = bluefinpayconex_apple_pay_session(client, NULL);`

#### Operations

| Method | Description |
| --- | --- |
| `Entity* vt->create(e, reqdata, ctrl, &err)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `displayName` | `char*` | The name that will be printed on the button |
| `display_name` | `char*` | The name to be displayed on the payment sheet |
| `domainName` | `char*` | The domain that requested the payment session |
| `epochTimestamp` | `int64_t` | The timestamp for when the session was requested |
| `expiresAt` | `int64_t` | When the session expires |
| `merchantIdentifier` | `char*` | The Base64 representation of the merhchant identifier |
| `merchantSessionIdentifier` | `char*` | The identifier for the current session |
| `nonce` | `int64_t` | A unique nonce |
| `operationalAnalyticsIdentifier` | `char*` | Identifier for Apple Analytics |
| `referrer` | `char*` | The domain that the button will be loaded on |
| `retries` | `int64_t` | The number of retries |
| `signature` | `char*` | The signature returned by Apple |

#### Example: Create

```c
Entity* apple_pay_session = bluefinpayconex_apple_pay_session(client, NULL);
Entity* created = apple_pay_session->vt->create(apple_pay_session, cmap(2,
    "account_id", v_num(1),  // int64_t
    "referrer", v_str("example_referrer"))  // char*
, NULL, &err);
```


### DynamicDescriptor

Create an instance: `Entity* dynamic_descriptor = bluefinpayconex_dynamic_descriptor(client, NULL);`

#### Operations

| Method | Description |
| --- | --- |
| `Entity** vt->list(e, reqmatch, ctrl, &err)` | List entities, optionally matching the given criteria: a `NULL`-terminated array, one per record. |
| `Entity* vt->load(e, reqmatch, ctrl, &err)` | Load a single entity by match criteria. |
| `Entity* vt->create(e, reqdata, ctrl, &err)` | Create a new entity with the given data. |
| `Entity* vt->update(e, reqdata, ctrl, &err)` | Update an existing entity. |
| `Entity* vt->remove(e, reqmatch, ctrl, &err)` | Remove the matching entity, which is returned marked as deleted. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `city` | `char*` | City for the dynamic descriptor |
| `descriptor` | `char*` | Descriptor content |
| `id` | `char*` | The Alphanumeric ID of the dynamic descriptor |
| `name` | `char*` | Name of the dynamic descriptor |
| `state` | `char*` |  |

#### Example: Load

```c
Entity* dynamic_descriptor = bluefinpayconex_dynamic_descriptor(client, NULL);
Entity* loaded = dynamic_descriptor->vt->load(dynamic_descriptor, cmap(2, "id", v_str("dynamic_descriptor_id"), "account_id", v_str("account_id")), NULL, &err);
if (loaded) {
    printf("%s\n", voxgig_to_json(loaded->vt->data(loaded, NULL)));
}
```

#### Example: List

```c
Entity* dynamic_descriptor = bluefinpayconex_dynamic_descriptor(client, NULL);
Entity** dynamic_descriptor_list = dynamic_descriptor->vt->list(dynamic_descriptor, cmap(1, "account_id", v_str("example")), NULL, &err);
for (size_t i = 0; dynamic_descriptor_list && dynamic_descriptor_list[i]; i++) {
    printf("%s\n", voxgig_to_json(dynamic_descriptor_list[i]->vt->data(dynamic_descriptor_list[i], NULL)));
}
```

#### Example: Create

```c
Entity* dynamic_descriptor = bluefinpayconex_dynamic_descriptor(client, NULL);
Entity* created = dynamic_descriptor->vt->create(dynamic_descriptor, cmap(5,
    "account_id", v_str("example_account_id"),  // char*
    "city", v_str("example_city"),  // char*
    "descriptor", v_str("example_descriptor"),  // char*
    "name", v_str("example_name"),  // char*
    "state", v_str("example_state"))  // char*
, NULL, &err);
```


### Iframe

Create an instance: `Entity* iframe = bluefinpayconex_iframe(client, NULL);`

#### Operations

| Method | Description |
| --- | --- |
| `Entity** vt->list(e, reqmatch, ctrl, &err)` | List entities, optionally matching the given criteria: a `NULL`-terminated array, one per record. |
| `Entity* vt->load(e, reqmatch, ctrl, &err)` | Load a single entity by match criteria. |
| `Entity* vt->create(e, reqdata, ctrl, &err)` | Create a new entity with the given data. |
| `Entity* vt->update(e, reqdata, ctrl, &err)` | Update an existing entity. |
| `Entity* vt->remove(e, reqmatch, ctrl, &err)` | Remove the matching entity, which is returned marked as deleted. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `achSettings` | `voxgig_value* (map)` |  |
| `allowedParentDomains` | `voxgig_value* (list)` | Only load the iframe if the parent page's domain matches one of the values. |
| `allowedPaymentMethods` | `voxgig_value* (list)` |  |
| `cardSettings` | `voxgig_value* (map)` |  |
| `clickToPaySettings` | `voxgig_value* (map)` | Settings for Click to Pay |
| `currency` | `char*` |  |
| `id` | `char*` |  |
| `label` | `char*` | A word or short phrase that describes the iframe instance. |
| `language` | `char*` | The language to render the payment form in |
| `timeout` | `double` | timeout in seconds |

#### Example: Load

```c
Entity* iframe = bluefinpayconex_iframe(client, NULL);
Entity* loaded = iframe->vt->load(iframe, cmap(2, "account_id", v_str("account_id"), "iframe_id", v_str("iframe_id")), NULL, &err);
if (loaded) {
    printf("%s\n", voxgig_to_json(loaded->vt->data(loaded, NULL)));
}
```

#### Example: List

```c
Entity* iframe = bluefinpayconex_iframe(client, NULL);
Entity** iframe_list = iframe->vt->list(iframe, cmap(1, "account_id", v_str("example")), NULL, &err);
for (size_t i = 0; iframe_list && iframe_list[i]; i++) {
    printf("%s\n", voxgig_to_json(iframe_list[i]->vt->data(iframe_list[i], NULL)));
}
```

#### Example: Create

```c
Entity* iframe = bluefinpayconex_iframe(client, NULL);
Entity* created = iframe->vt->create(iframe, cmap(4,
    "account_id", v_str("example_account_id"),  // char*
    "allowedParentDomains", v_list(),  // voxgig_value* (list)
    "allowedPaymentMethods", v_list(),  // voxgig_value* (list)
    "label", v_str("example_label"))  // char*
, NULL, &err);
```


### IframeInstance

Create an instance: `Entity* iframe_instance = bluefinpayconex_iframe_instance(client, NULL);`

#### Operations

| Method | Description |
| --- | --- |
| `Entity* vt->load(e, reqmatch, ctrl, &err)` | Load a single entity by match criteria. |
| `Entity* vt->create(e, reqdata, ctrl, &err)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `amount` | `char*` | The amount that the payment iFrame is for |
| `currency` | `char*` |  |
| `customer` | `voxgig_value* (map)` |  |
| `id` | `char*` |  |
| `initializeTransaction` | `bool` | Make a tranaction init in the background |
| `label` | `char*` | A word or short phrase that describes the iframe instance. |
| `language` | `char*` |  |
| `reference` | `char*` | Merchant reference. |
| `timeout` | `double` | timeout in seconds |
| `tokens` | `voxgig_value* (list)` |  |

#### Example: Load

```c
Entity* iframe_instance = bluefinpayconex_iframe_instance(client, NULL);
Entity* loaded = iframe_instance->vt->load(iframe_instance, cmap(3, "id", v_str("iframe_instance_id"), "account_id", v_str("account_id"), "payment_iframe_id", v_str("payment_iframe_id")), NULL, &err);
if (loaded) {
    printf("%s\n", voxgig_to_json(loaded->vt->data(loaded, NULL)));
}
```

#### Example: Create

```c
Entity* iframe_instance = bluefinpayconex_iframe_instance(client, NULL);
Entity* created = iframe_instance->vt->create(iframe_instance, cmap(3,
    "account_id", v_str("example_account_id"),  // char*
    "payment_iframe_id", v_str("example_payment_iframe_id"),  // char*
    "label", v_str("example_label"))  // char*
, NULL, &err);
```


### N3D

Create an instance: `Entity* n3_d = bluefinpayconex_n3_d(client, NULL);`


### Record

Create an instance: `Entity* record = bluefinpayconex_record(client, NULL);`

#### Operations

| Method | Description |
| --- | --- |
| `Entity* vt->remove(e, reqmatch, ctrl, &err)` | Remove the matching entity, which is returned marked as deleted. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `id` | `char*` |  |


### Subscription

Create an instance: `Entity* subscription = bluefinpayconex_subscription(client, NULL);`

#### Operations

| Method | Description |
| --- | --- |
| `Entity* vt->load(e, reqmatch, ctrl, &err)` | Load a single entity by match criteria. |
| `Entity* vt->update(e, reqdata, ctrl, &err)` | Update an existing entity. |
| `Entity* vt->remove(e, reqmatch, ctrl, &err)` | Remove the matching entity, which is returned marked as deleted. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `createdAt` | `char*` | When this schedule was created |
| `enabled` | `bool` | Whether this schedule is enabled or not |
| `id` | `char*` | The ID of the schedule |
| `periodDate` | `char*` | The date that should be used to calculate when a schedule should run |
| `periodId` | `char*` | How often a specified action should happen. |
| `records` | `voxgig_value* (list)` |  |
| `responseFormat` | `char*` | The formats that an Account Updater schedule can be created with, and that the values can be returned in. |
| `templateRef` | `char*` | The ShieldConex template reference |
| `updatedAt` | `char*` | When this record was last updated |

#### Example: Load

```c
Entity* subscription = bluefinpayconex_subscription(client, NULL);
Entity* loaded = subscription->vt->load(subscription, cmap(2, "id", v_str("subscription_id"), "account_id", v_str("account_id")), NULL, &err);
if (loaded) {
    printf("%s\n", voxgig_to_json(loaded->vt->data(loaded, NULL)));
}
```


### ThreeDSecureBrowserAuthenticate

Create an instance: `Entity* three_d_secure_browser_authenticate = bluefinpayconex_three_d_secure_browser_authenticate(client, NULL);`

#### Operations

| Method | Description |
| --- | --- |
| `Entity* vt->create(e, reqdata, ctrl, &err)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `browser` | `voxgig_value* (map)` |  |
| `card` | `voxgig_value* (map)` |  |
| `challenge` | `voxgig_value* (map)` |  |
| `customer` | `voxgig_value*` |  |
| `purchase` | `voxgig_value* (map)` |  |
| `serverTransactionID` | `char*` | server transaction id |
| `shipping` | `voxgig_value* (map)` |  |
| `status` | `char*` | 3DS Internal status |
| `threeDSecureChallengeIndicator` | `char*` |  |
| `threeDSecureId` | `char*` | 3DSecure transaction id |
| `trace` | `voxgig_value* (map)` |  |

#### Example: Create

```c
Entity* three_d_secure_browser_authenticate = bluefinpayconex_three_d_secure_browser_authenticate(client, NULL);
Entity* created = three_d_secure_browser_authenticate->vt->create(three_d_secure_browser_authenticate, cmap(2,
    "account_id", v_str("example_account_id"),  // char*
    "resource_id", v_str("example_resource_id"))  // char*
, NULL, &err);
```


### ThreeDSecureBrowserInit

Create an instance: `Entity* three_d_secure_browser_init = bluefinpayconex_three_d_secure_browser_init(client, NULL);`

#### Operations

| Method | Description |
| --- | --- |
| `Entity* vt->create(e, reqdata, ctrl, &err)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `acsResultUrl` | `voxgig_value*` | acs result checker url |
| `acsUrl` | `voxgig_value*` | acs url |
| `cvv` | `char*` |  |
| `expiry` | `char*` | The expiration date of the card |
| `pan` | `char*` |  |
| `paymentDetailsReference` | `char*` | This is a reference to your payment details, separate to your Bluefin Payment token reference |
| `serverTransactionID` | `char*` | server transaction id |
| `status` | `char*` | 3DS Internal status |
| `threeDSecureData` | `char*` | Acs method base 64 encoded url and token |
| `threeDSecureId` | `char*` | 3DSecure transaction id |

#### Example: Create

```c
Entity* three_d_secure_browser_init = bluefinpayconex_three_d_secure_browser_init(client, NULL);
Entity* created = three_d_secure_browser_init->vt->create(three_d_secure_browser_init, cmap(3,
    "account_id", v_str("example_account_id"),  // char*
    "expiry", v_str("example_expiry"),  // char*
    "pan", v_str("example_pan"))  // char*
, NULL, &err);
```


### TransactionDetail

Create an instance: `Entity* transaction_detail = bluefinpayconex_transaction_detail(client, NULL);`

#### Operations

| Method | Description |
| --- | --- |
| `Entity* vt->load(e, reqmatch, ctrl, &err)` | Load a single entity by match criteria. |
| `Entity* vt->update(e, reqdata, ctrl, &err)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `amounts` | `voxgig_value* (map)` |  |
| `auth` | `voxgig_value* (map)` |  |
| `card` | `voxgig_value* (map)` | Details about the card used for the transaction |
| `customer` | `voxgig_value* (map)` |  |
| `description` | `char*` |  |
| `id` | `char*` | Transaction id. |
| `items` | `voxgig_value* (list)` |  |
| `level2` | `voxgig_value* (map)` |  |
| `level3` | `voxgig_value* (map)` |  |
| `overrides` | `voxgig_value* (map)` |  |
| `shippingAddress` | `voxgig_value* (map)` |  |
| `status` | `char*` | The status of the transaction \| Status \| Description \| \| ------------- \| --------------------------------------------- \| \| `APPROVED` \| The transaction was approved \| \| `DECLINED` \| The transaction was declined \| \| `FAILED` \| ??? |
| `timestamp` | `char*` |  |
| `trace` | `voxgig_value* (map)` |  |

#### Example: Load

```c
Entity* transaction_detail = bluefinpayconex_transaction_detail(client, NULL);
Entity* loaded = transaction_detail->vt->load(transaction_detail, cmap(2, "account_id", v_str("account_id"), "transaction_id", v_str("transaction_id")), NULL, &err);
if (loaded) {
    printf("%s\n", voxgig_to_json(loaded->vt->data(loaded, NULL)));
}
```


### TransactionMeta

Create an instance: `Entity* transaction_meta = bluefinpayconex_transaction_meta(client, NULL);`

#### Operations

| Method | Description |
| --- | --- |
| `Entity* vt->create(e, reqdata, ctrl, &err)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `customer` | `voxgig_value* (map)` |  |
| `description` | `char*` |  |
| `items` | `voxgig_value* (list)` |  |
| `level2` | `voxgig_value* (map)` |  |
| `level3` | `voxgig_value* (map)` |  |
| `shippingAddress` | `voxgig_value* (map)` |  |
| `trace` | `voxgig_value* (map)` |  |

#### Example: Create

```c
Entity* transaction_meta = bluefinpayconex_transaction_meta(client, NULL);
Entity* created = transaction_meta->vt->create(transaction_meta, cmap(1,
    "account_id", v_str("example_account_id"))  // char*
, NULL, &err);
```


### Webhook

Create an instance: `Entity* webhook = bluefinpayconex_webhook(client, NULL);`

#### Operations

| Method | Description |
| --- | --- |
| `Entity** vt->list(e, reqmatch, ctrl, &err)` | List entities, optionally matching the given criteria: a `NULL`-terminated array, one per record. |
| `Entity* vt->load(e, reqmatch, ctrl, &err)` | Load a single entity by match criteria. |
| `Entity* vt->create(e, reqdata, ctrl, &err)` | Create a new entity with the given data. |
| `Entity* vt->update(e, reqdata, ctrl, &err)` | Update an existing entity. |
| `Entity* vt->remove(e, reqmatch, ctrl, &err)` | Remove the matching entity, which is returned marked as deleted. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `event` | `char*` |  |
| `id` | `char*` |  |
| `url` | `char*` | Where we should sent a notification about updates |

#### Example: Load

```c
Entity* webhook = bluefinpayconex_webhook(client, NULL);
Entity* loaded = webhook->vt->load(webhook, cmap(2, "id", v_str("webhook_id"), "account_id", v_str("account_id")), NULL, &err);
if (loaded) {
    printf("%s\n", voxgig_to_json(loaded->vt->data(loaded, NULL)));
}
```

#### Example: List

```c
Entity* webhook = bluefinpayconex_webhook(client, NULL);
Entity** webhook_list = webhook->vt->list(webhook, cmap(1, "account_id", v_str("example")), NULL, &err);
for (size_t i = 0; webhook_list && webhook_list[i]; i++) {
    printf("%s\n", voxgig_to_json(webhook_list[i]->vt->data(webhook_list[i], NULL)));
}
```

#### Example: Create

```c
Entity* webhook = bluefinpayconex_webhook(client, NULL);
Entity* created = webhook->vt->create(webhook, cmap(3,
    "account_id", v_str("example_account_id"),  // char*
    "event", v_str("example_event"),  // char*
    "url", v_str("example_url"))  // char*
, NULL, &err);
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

Features are the extension mechanism. A feature is a struct whose first
member is a `Feature` holding its vtable. The vtable's `hook` function
receives each pipeline stage's name and the context.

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

### Data as `voxgig_value*`

The C SDK uses a single dynamic `voxgig_value*` type throughout rather than
a typed struct per entity. `voxgig_value` is the vendored voxgig struct
port (a JSON-shaped tagged union: string, number, bool, list, map, null,
undef). This mirrors the dynamic nature of the API and keeps the SDK
flexible: code that works with `voxgig_value` needs no regeneration when
the API schema changes. The typed models in `entity/types.h` follow the
schema only when the SDK is regenerated.

Build request maps with the `cmap` / `clist` / `v_str` / `v_num` /
`v_bool` helper builders, and read fields back with `getp` (or the typed
`get_str` / `get_bool` / `to_int`); use `to_map` to safely coerce a
value to a map.

Memory follows a retain-heavy, never-free discipline — pipeline values are
never released. This is safe (no use-after-free) and leaks are acceptable
for the short-lived SDK and test binaries.

### Error handling

Fallible functions return a `voxgig_value*` (or a struct pointer) and take a
trailing `PNError** err` out-param. On success `*err` is left `NULL`; on
failure `*err` points to a heap `PNError` carrying `code` and `msg`.
Always initialise `PNError* err = NULL;` and branch on it after each call.

### Project structure

```
c/
├── core/          -- Pipeline types, config, client (client.c), api.h + sdk.h
├── entity/        -- Per-entity implementations (one .c each)
├── feature/       -- Feature implementations
├── utility/       -- Utilities + the vendored voxgig struct port (utility/struct)
├── tests/         -- Test binaries (each a standalone main())
└── Makefile       -- Builds libsdk.a and runs every tests/*.c
```

The public entry header is `core/api.h` — it includes `core/sdk.h` (the
umbrella runtime header) and declares each entity's constructor and SDK
accessor. Include it and link against `libsdk.a`.

### Entity state

Entity instances are stateful. After a successful `load`, the entity
stores the returned data and match criteria internally.

```c
Entity* iframe_instance = bluefinpayconex_iframe_instance(client, NULL);
PNError* err = NULL;
iframe_instance->vt->load(iframe_instance, cmap(3, "account_id", v_str("example"), "id", v_str("example_id"), "payment_iframe_id", v_str("example")), NULL, &err);

// iframe_instance->vt->data(iframe_instance, NULL) now returns the iframe_instance data from the last load
// iframe_instance->vt->matchv(iframe_instance, NULL) returns the last match criteria
```

Call `vt->make` to create a fresh instance with the same configuration
but no stored state.

### Direct vs entity access

The entity interface handles URL construction, parameter placement,
and response parsing automatically. Use it for the operations each
entity declares.

`sdk_direct()` gives full control over the HTTP request. Use it for
non-standard endpoints, bulk operations, or any path not modelled as
an entity. `sdk_prepare()` builds the request without sending it — useful
for debugging or custom transport.


## Full Reference

See [REFERENCE.md](REFERENCE.md) for complete API reference
documentation including all method signatures, entity field schemas,
and detailed usage examples.
