# PayConex 4

The PayConex 4 API.

## Start here

This guide introduces the API, the client libraries, and the companion tools in this repository. Start with the API capabilities, choose a client for your application, and use the linked reference when you need exact request and response details.

The selected API surface contains 20 entities and 44 HTTP routes. There are 23 SDK targets and 2 companion tools.

An entity groups related API operations. An operation can have several routes with different inputs or authentication requirements. The SDK exposes the entity and its operations using the conventions of the selected language.

## What the API provides

### [AccountUpdater](docs/api/account_updater.html)

Results: The schedule record was disabled and unsubscribed; The schedule records are disabled and unsubscribed.

SDK operations: `remove`.

### [AccountUpdaterSchedule](docs/api/account_updater_schedule.html)

Results: Response Object.

SDK operations: `create`.

Key fields to recognise:

- `enabled`: Whether this record is enabled or not
- `periodDate`: The date that should be used for calculating when a token should be sent to card_sync
- `periodId`: How often a specified action should happen. For example, when creating an account updater schedule, this value will determine how often a PAN will be sent to the Account Updater service to check for updates # Allowed Values | **Period Name** | **Description** | **Requires Date** | |-----------------|-------------------------------------------|:-----------------:| | PERIOD_1W | Every one week | Yes | | PERIOD_2W | Every two weeks | Yes | | PERIOD_1M | Every one month | Yes | | PERIOD_2M | Every two months | Yes | | PERIOD_3M | Every three months | Yes | | PERIOD_6M | Every six months | Yes | | PERIOD_1Y | Every one year | Yes | | MONTHLY_1_15 | On the first and fifteenth of every month | No | | MONTHLY_5_20 | On the fifth and twentieth of every month | No | | MONTHLY_FIRST | On the first day of each month | No | | MONTHLY_LAST | On the last day of each month | No | | QUARTERLY_1 | On the first day of each quarter | No | | QUARTERLY_LAST | On the last day of each quarter | No | | YEARLY_Q1_1 | Once a year on the first day of Q1 | No | | YEARLY_Q2_1 | Once a year on the first day of Q3 | No | | YEARLY_Q3_1 | Once a year on the first day of Q4 | No |
- `responseFormat`: The formats that an Account Updater schedule can be created with, and that the values can be returned in. # Allowed Values | **Format** | **Description** | |:-----------:|-----------------------------------| | payconex | The record is a PayConex token | | shieldconex | The record is a ShieldConex token | | pan | The record is a raw card number |

### [AccountUpdaterScheduleWithResult](docs/api/account_updater_schedule_with_result.html)

Results: Response Object.

SDK operations: `create`, `list`.

Key fields to recognise:

- `createdAt`: When this schedule was created
- `enabled`: Whether this schedule is enabled or not
- `expiry`: The card expiration of the record
- `id`: The ID of the schedule
- `periodDate`: The date that should be used to calculate when a schedule should run

### [AccountUpdaterSubscriptionWithResult](docs/api/account_updater_subscription_with_result.html)

Results: Schedule update; Response Object.

SDK operations: `create`, `load`, `update`.

Key fields to recognise:

- `createdAt`: When this schedule was created
- `enabled`: Whether this schedule is enabled or not
- `id`: The ID of the schedule
- `periodDate`: The date that should be used to calculate when a schedule should run
- `periodId`: How often a specified action should happen. For example, when creating an account updater schedule, this value will determine how often a PAN will be sent to the Account Updater service to check for updates # Allowed Values | **Period Name** | **Description** | **Requires Date** | |-----------------|-------------------------------------------|:-----------------:| | PERIOD_1W | Every one week | Yes | | PERIOD_2W | Every two weeks | Yes | | PERIOD_1M | Every one month | Yes | | PERIOD_2M | Every two months | Yes | | PERIOD_3M | Every three months | Yes | | PERIOD_6M | Every six months | Yes | | PERIOD_1Y | Every one year | Yes | | MONTHLY_1_15 | On the first and fifteenth of every month | No | | MONTHLY_5_20 | On the fifth and twentieth of every month | No | | MONTHLY_FIRST | On the first day of each month | No | | MONTHLY_LAST | On the last day of each month | No | | QUARTERLY_1 | On the first day of each quarter | No | | QUARTERLY_LAST | On the last day of each quarter | No | | YEARLY_Q1_1 | Once a year on the first day of Q1 | No | | YEARLY_Q2_1 | Once a year on the first day of Q3 | No | | YEARLY_Q3_1 | Once a year on the first day of Q4 | No |

### [AccountUpdaterUpdate](docs/api/account_updater_update.html)

Results: Response Object.

SDK operations: `load`.

Key fields to recognise:

- `accountUpdaterScheduleRecordId`: The Account Updater Schedule record associated with this update
- `format`: The formats that an Account Updater schedule can be created with, and that the values can be returned in. # Allowed Values | **Format** | **Description** | |:-----------:|-----------------------------------| | payconex | The record is a PayConex token | | shieldconex | The record is a ShieldConex token | | pan | The record is a raw card number |
- `id`: The ID of this specific update
- `newExpiry`: The new expiry that was fetched from the Account Updater
- `newToken`: The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, or a raw PAN, depending on the requested format)

### [ApiKey](docs/api/api_key.html)

Results: Response Object; Successful operation.

SDK operations: `create`, `list`, `load`, `remove`, `update`.

Key fields to recognise:

- `enabled`: Indicates if the key is enabled.
- `expiresAt`: Timestamp at which point this API Key will expire. Note that this field takes precedence over the expiresIn field.
- `expiresIn`: How long this key should live for.
- `id`: The ID of this APIKey
- `label`: A word or short phrase that describes an API Key.

### [ApplePayMerchantDetail](docs/api/apple_pay_merchant_detail.html)

Results: Successful operation.

SDK operations: `create`, `list`.

Key fields to recognise:

- `domains`: The list of domains registered with ApplePay
- `merchantUrl`: The Merchant URL
- `partnerMerchantName`: The display name of the merchant
- `payconexAccountId`: The Account ID of the account that made the request

### [ApplePaySession](docs/api/apple_pay_session.html)

Results: Successful operation.

SDK operations: `create`.

Key fields to recognise:

- `displayName`: The name that will be printed on the button
- `display_name`: The name to be displayed on the payment sheet
- `domainName`: The domain that requested the payment session
- `epochTimestamp`: The timestamp for when the session was requested
- `expiresAt`: When the session expires

### [DynamicDescriptor](docs/api/dynamic_descriptor.html)

Results: The Dynamic descriptor was created successfully; Successful operation.

SDK operations: `create`, `list`, `load`, `remove`, `update`.

Key fields to recognise:

- `city`: City for the dynamic descriptor
- `descriptor`: Descriptor content
- `id`: The Alphanumeric ID of the dynamic descriptor
- `name`: Name of the dynamic descriptor

### [IFrameCreateInstance](docs/api/i_frame_create_instance.html)

Results: Response Object.

SDK operations: `create`.

Key fields to recognise:

- `amount`: The amount that the payment iFrame is for
- `initializeTransaction`: Make a tranaction init in the background
- `label`: A word or short phrase that describes the iframe instance.
- `reference`: Merchant reference.
- `timeout`: timeout in seconds

### [IFrameInstance](docs/api/i_frame_instance.html)

Results: Response Object.

SDK operations: `load`.

### [Iframe](docs/api/iframe.html)

Results: Response Object.

SDK operations: `create`, `list`, `load`, `update`.

Key fields to recognise:

- `allowedParentDomains`: Only load the iframe if the parent page&#39;s domain matches one of the values. Can be empty if the iframe is loaded with an iframe instance id. If a value is set and an iframe instance id is specified the parent domain must match the value.
- `clickToPaySettings`: Settings for Click to Pay
- `label`: A word or short phrase that describes the iframe instance.
- `language`: The language to render the payment form in
- `timeout`: timeout in seconds

### [Init](docs/api/init.html)

Results: The payment was created successfully.

SDK operations: `create`.

### [ListApiKeyScopesEntry](docs/api/list_api_key_scopes_entry.html)

Results: Response Object.

SDK operations: `list`.

Key fields to recognise:

- `category`: Scoped category
- `description`: A short description for the scope
- `enabled`: Indicates if the scope is enabled.
- `level`: The scopes level. Child scopes have a higher level.
- `scope`: | **Scope** | **Description** | |---------------------------------------|------------------------------------| | `pcx:account_updater:results:read` |View Account Updater results | | `pcx:account_updater:schedules:create` |Create an Account Updater Schedule | | `pcx:account_updater:schedules:delete` |Delete an Account Updater Schedule | | `pcx:account_updater:schedules:patch` |Update an Account Updater Schedule | | `pcx:account_updater:schedules:post` |Add data to Account Updater Schedule | | `pcx:api_key:*` |Perform all API Key actions | | `pcx:api_key:create` |Create API Key | | `pcx:api_key:delete` |Delete API Key | | `pcx:api_key:read` |View API Key settings | | `pcx:api_key:update` |Update API Key settings | | `pcx:apple_pay:*` |Perform all Apple Pay actions | | `pcx:apple_pay:account:*` |Perform all actions on Apple Pay Accounts | | `pcx:apple_pay:account:create` |Create an Apple Pay Account | | `pcx:apple_pay:account:view` |View an Apple Pay Account settings | | `pcx:apple_pay:session:get` |Fetch an ApplePay session | | `pcx:dynamic_descriptors:*` |Perform all Dynamic Descriptor actions | | `pcx:dynamic_descriptors:create` |Create a Dynamic Descriptor | | `pcx:dynamic_descriptors:delete` |Delete a Dynamic Descriptor | | `pcx:dynamic_descriptors:read` |View a Dynamic Descriptor details | | `pcx:dynamic_descriptors:update` |Update a Dynamic Descriptor | | `pcx:iframe:*` |Perform all secure iframe checkout related actions | | `pcx:iframe:create` |Create a secure iframe checkout | | `pcx:iframe:delete` |Delete a secure iframe checkout | | `pcx:iframe:instance:*` |Perform all secure iframe checkout instance actions | | `pcx:iframe:instance:create` |Create a secure iframe checkout instance | | `pcx:iframe:instance:read` |View a secure iframe checkout instance details | | `pcx:iframe:read` |View a secure iframe checkout details | | `pcx:iframe:update` |Update a secure iframe checkout settings | | `pcx:payments:*` |Perform all Payment related actions | | `pcx:payments:create` |Initialize a Payment | | `pcx:payments:read` |View Payment Details | | `pcx:payments:update` |Update a Payment | | `pcx:webhooks:*` |Perform all Webhook related actions | | `pcx:webhooks:create` |Create a Webhook | | `pcx:webhooks:delete` |Delete a Webhook | | `pcx:webhooks:read` |View Webhook details | | `pcx:webhooks:update` |Update a Webhook |

### [PaymentIframe](docs/api/payment_iframe.html)

Results: The Iframe was deleted successfully.

SDK operations: `remove`.

### [ThreeDSecureAuth](docs/api/three_d_secure_auth.html)

Results: Successful operation.

SDK operations: `create`.

Key fields to recognise:

- `responseCode`: Response code
- `responseMessage`: Response Message
- `transactionID`: 3D Secure Id

### [ThreeDSecureBrowserInit](docs/api/three_d_secure_browser_init.html)

Results: browser init call response; Successful operation (not final).

SDK operations: `create`.

Key fields to recognise:

- `acsResultUrl`: acs result checker url
- `acsUrl`: acs url
- `expiry`: The expiration date of the card
- `paymentDetailsReference`: This is a reference to your payment details, separate to your Bluefin Payment token reference
- `serverTransactionID`: server transaction id

### [ThreeDSecureStatus](docs/api/three_d_secure_status.html)

Results: Successful operation.

SDK operations: `load`.

Key fields to recognise:

- `serverTransactionID`: server transaction id
- `status`: 3DS Internal status
- `threeDSecureId`: 3DSecure transaction id

### [TransactionDetail](docs/api/transaction_detail.html)

Results: Response Object.

SDK operations: `load`, `update`.

Key fields to recognise:

- `card`: Details about the card used for the transaction
- `id`: Transaction id.
- `status`: The status of the transaction | Status | Description | | ------------- | --------------------------------------------- | | `APPROVED` | The transaction was approved | | `DECLINED` | The transaction was declined | | `FAILED` | ??? | | `CAPTURED` | The Authorization was captured | | `PENDING` | The transaction is pending processing | | `INITIALIZED` | A transaction ID has been created | | `AUTHORIZED` | The authorization was approved | | `VOIDED` | The unsettled transaction was reversed | | `SAVED` | The card was stored | | `REFUNDED` | The settled transaction was reversed | | `CREDITED` | Funds have transferred to the cardholder | | `ERROR` | There was an error processing the transaction |

### [Webhook](docs/api/webhook.html)

Results: Response Object; The webhook was deleted successfully.

SDK operations: `create`, `list`, `load`, `remove`, `update`.

Key fields to recognise:

- `url`: Where we should sent a notification about updates

### Route map

Use this map to locate a capability. Consult the entity reference before supplying request data; routes for the same operation can require different fields.

| Entity | SDK operation | HTTP route | Authentication |
| --- | --- | --- | --- |
| [AccountUpdater](docs/api/account_updater.html) | `remove` | `DELETE /api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/records/{recordId}` | Required |
| [AccountUpdater](docs/api/account_updater.html) | `remove` | `DELETE /api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}` | Required |
| [AccountUpdaterSchedule](docs/api/account_updater_schedule.html) | `create` | `POST /api/v4/accounts/{accountId}/account-updater/payconex/subscribe` | Required |
| [AccountUpdaterScheduleWithResult](docs/api/account_updater_schedule_with_result.html) | `create` | `POST /api/v4/accounts/{accountId}/account-updater/pan/subscribe` | Required |
| [AccountUpdaterScheduleWithResult](docs/api/account_updater_schedule_with_result.html) | `create` | `POST /api/v4/accounts/{accountId}/account-updater/shieldconex/subscribe` | Required |
| [AccountUpdaterScheduleWithResult](docs/api/account_updater_schedule_with_result.html) | `list` | `GET /api/v4/accounts/{account}/account-updater/schedules/{scheduleId}/results` | Required |
| [AccountUpdaterSubscriptionWithResult](docs/api/account_updater_subscription_with_result.html) | `create` | `POST /api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/pan` | Required |
| [AccountUpdaterSubscriptionWithResult](docs/api/account_updater_subscription_with_result.html) | `create` | `POST /api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/payconex` | Required |
| [AccountUpdaterSubscriptionWithResult](docs/api/account_updater_subscription_with_result.html) | `create` | `POST /api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/shieldconex` | Required |
| [AccountUpdaterSubscriptionWithResult](docs/api/account_updater_subscription_with_result.html) | `load` | `GET /api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}` | Required |
| [AccountUpdaterSubscriptionWithResult](docs/api/account_updater_subscription_with_result.html) | `update` | `PATCH /api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}` | Required |
| [AccountUpdaterUpdate](docs/api/account_updater_update.html) | `load` | `GET /api/v4/accounts/{account}/account-updater/updates/{updateId}` | Required |
| [ApiKey](docs/api/api_key.html) | `create` | `POST /api/v4/accounts/{accountId}/api-keys` | Required |
| [ApiKey](docs/api/api_key.html) | `list` | `GET /api/v4/accounts/{accountId}/api-keys` | Required |
| [ApiKey](docs/api/api_key.html) | `load` | `GET /api/v4/accounts/{accountId}/api-keys/{resourceId}` | Required |
| [ApiKey](docs/api/api_key.html) | `remove` | `DELETE /api/v4/accounts/{accountId}/api-keys/{resourceId}` | Required |
| [ApiKey](docs/api/api_key.html) | `update` | `PATCH /api/v4/accounts/{accountId}/api-keys/{resourceId}` | Required |
| [ApplePayMerchantDetail](docs/api/apple_pay_merchant_detail.html) | `create` | `POST /api/v4/accounts/{accountId}/applePay/enrollment` | Required |
| [ApplePayMerchantDetail](docs/api/apple_pay_merchant_detail.html) | `list` | `GET /api/v4/accounts/{accountId}/applePay/enrollment` | Required |
| [ApplePaySession](docs/api/apple_pay_session.html) | `create` | `POST /api/v4/accounts/{accountId}/applePay/session` | Not required |
| [DynamicDescriptor](docs/api/dynamic_descriptor.html) | `create` | `POST /api/v4/accounts/{accountId}/dynamic_descriptors` | Required |
| [DynamicDescriptor](docs/api/dynamic_descriptor.html) | `list` | `GET /api/v4/accounts/{accountId}/dynamic_descriptors` | Required |
| [DynamicDescriptor](docs/api/dynamic_descriptor.html) | `load` | `GET /api/v4/accounts/{accountId}/dynamic_descriptors/{id}` | Required |
| [DynamicDescriptor](docs/api/dynamic_descriptor.html) | `remove` | `DELETE /api/v4/accounts/{accountId}/dynamic_descriptors/{id}` | Required |
| [DynamicDescriptor](docs/api/dynamic_descriptor.html) | `update` | `PATCH /api/v4/accounts/{accountId}/dynamic_descriptors/{id}` | Required |
| [IFrameCreateInstance](docs/api/i_frame_create_instance.html) | `create` | `POST /api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/init` | Required |
| [IFrameInstance](docs/api/i_frame_instance.html) | `load` | `GET /api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/{iframeInstanceId}` | Required |
| [Iframe](docs/api/iframe.html) | `create` | `POST /api/v4/accounts/{accountId}/payment-iframe` | Required |
| [Iframe](docs/api/iframe.html) | `list` | `GET /api/v4/accounts/{accountId}/payment-iframe` | Required |
| [Iframe](docs/api/iframe.html) | `load` | `GET /api/v4/accounts/{accountId}/payment-iframe/{iframeId}` | Required |
| [Iframe](docs/api/iframe.html) | `update` | `PATCH /api/v4/accounts/{accountId}/payment-iframe/{iframeId}` | Required |
| [Init](docs/api/init.html) | `create` | `POST /api/v4/accounts/{accountId}/payments/init` | Required |
| [ListApiKeyScopesEntry](docs/api/list_api_key_scopes_entry.html) | `list` | `GET /api/v4/api-key-scopes` | Required |
| [PaymentIframe](docs/api/payment_iframe.html) | `remove` | `DELETE /api/v4/accounts/{accountId}/payment-iframe/{iframeId}` | Required |
| [ThreeDSecureAuth](docs/api/three_d_secure_auth.html) | `create` | `POST /api/v4/accounts/{accountId}/3DS/{resourceId}/browser-authenticate` | Required |
| [ThreeDSecureBrowserInit](docs/api/three_d_secure_browser_init.html) | `create` | `POST /api/v4/accounts/{accountId}/3DS/init-card-details` | Required |
| [ThreeDSecureStatus](docs/api/three_d_secure_status.html) | `load` | `GET /api/v4/accounts/{accountId}/3DS/{resourceId}/status` | Required |
| [TransactionDetail](docs/api/transaction_detail.html) | `load` | `GET /api/v4/accounts/{accountId}/payments/{transactionId}` | Required |
| [TransactionDetail](docs/api/transaction_detail.html) | `update` | `PATCH /api/v4/accounts/{accountId}/payments/{transactionId}` | Required |
| [Webhook](docs/api/webhook.html) | `create` | `POST /api/v4/accounts/{accountId}/webhooks` | Required |
| [Webhook](docs/api/webhook.html) | `list` | `GET /api/v4/accounts/{accountId}/webhooks` | Required |
| [Webhook](docs/api/webhook.html) | `load` | `GET /api/v4/accounts/{accountId}/webhooks/{webhookID}` | Required |
| [Webhook](docs/api/webhook.html) | `remove` | `DELETE /api/v4/accounts/{accountId}/webhooks/{webhookID}` | Required |
| [Webhook](docs/api/webhook.html) | `update` | `PATCH /api/v4/accounts/{accountId}/webhooks/{webhookID}` | Required |

## Connect to the API

- API server: `https://api.payconex.net/`

The default credential is sent in the `Authorization` header with the `Basic` prefix.

Check authentication for the route you plan to call. A route that declares no authentication can be used without credentials; this does not change the requirements of other routes. Keep credentials in environment variables or a configured secret provider, and keep them out of source control and logs.

## Make a first request

1. Choose the API server and an operation that matches your task.
2. Check the operation’s required input and authentication. Use values valid for your account and environment.
3. Send one request and inspect the returned data before adding retries, concurrency, or a larger batch.

For an SDK call, install or build the chosen client, create a client instance with its documented configuration, and call the required entity operation. Language references describe the argument shape, asynchronous behaviour, and returned values.

## Choose an SDK

Choose the language already used by your application or service. The clients represent the same API model, while package setup, naming, and return types follow each language. Check the selected client’s reference and tests before integrating it into an existing application.

| Client | Repository directory | Distribution |
| --- | --- | --- |
| [C](docs/sdks/c.html) | `c/` | Build from source |
| [Clojure](docs/sdks/clojure.html) | `clojure/` | Build from source |
| [C++](docs/sdks/cpp.html) | `cpp/` | Build from source |
| [C#](docs/sdks/csharp.html) | `csharp/` | Build from source |
| [Dart](docs/sdks/dart.html) | `dart/` | Build from source |
| [Elixir](docs/sdks/elixir.html) | `elixir/` | Build from source |
| [Golang](docs/sdks/go.html) | `go/` | Build from source |
| [Haskell](docs/sdks/haskell.html) | `haskell/` | Build from source |
| [Java](docs/sdks/java.html) | `java/` | Build from source |
| [JavaScript](docs/sdks/js.html) | `js/` | Build from source |
| [Kotlin](docs/sdks/kotlin.html) | `kotlin/` | Build from source |
| [Lean](docs/sdks/lean.html) | `lean/` | Build from source |
| [Lua](docs/sdks/lua.html) | `lua/` | Build from source |
| [OCaml](docs/sdks/ocaml.html) | `ocaml/` | Build from source |
| [Perl](docs/sdks/perl.html) | `perl/` | Build from source |
| [PHP](docs/sdks/php.html) | `php/` | Build from source |
| [Python](docs/sdks/py.html) | `py/` | Build from source |
| [Ruby](docs/sdks/rb.html) | `rb/` | Build from source |
| [Rust](docs/sdks/rust.html) | `rust/` | Build from source |
| [Scala](docs/sdks/scala.html) | `scala/` | Build from source |
| [Swift](docs/sdks/swift.html) | `swift/` | Build from source |
| [TypeScript](docs/sdks/ts.html) | `ts/` | Build from source |
| [Zig](docs/sdks/zig.html) | `zig/` | Build from source |

Build-from-source entries are not marked as published in the project model. Follow the build instructions in that target’s README, then consume the resulting package using your language’s local dependency mechanism. Published entries give the installation command recorded for that client.

## Companion tools

These targets provide another way to use the API. Their available commands or tools can cover a smaller set of operations than the client libraries.

### [Go CLI](docs/tools/go-cli.html)

Use the command-line interface for shell-based tasks and scripts.

Repository directory: `go-cli/`. Not published. Build from the go-cli directory.


### [Go MCP server](docs/tools/go-mcp.html)

Use the MCP server to expose supported API operations to an MCP client.

Repository directory: `go-mcp/`. Not published. Build from the go-mcp directory.

- `bluefin-payconex_list`: List records for an entity. Supported entities: `account_updater_schedule_with_result`, `api_key`, `apple_pay_merchant_detail`, `dynamic_descriptor`, `iframe`, `list_api_key_scopes_entry`, `webhook`.
- `bluefin-payconex_load`: Load one record for an entity. Supported entities: `account_updater_subscription_with_result`, `account_updater_update`, `api_key`, `dynamic_descriptor`, `i_frame_instance`, `iframe`, `three_d_secure_status`, `transaction_detail`, `webhook`.

## Operational features

Features supply behaviour around API calls, such as request handling, diagnostics, or local testing. Inclusion in this project does not mean a feature is enabled at runtime. Check the selected SDK’s supported features and configuration defaults, then enable the behaviour your application needs.

- [`audit`](docs/features/audit.html): Structured audit trail of operations
- [`clienttrack`](docs/features/clienttrack.html): Client identity and per-request correlation headers
- [`debug`](docs/features/debug.html): Request/response capture ring buffer for debugging
- [`idempotency`](docs/features/idempotency.html): Idempotency keys for safe retries of mutating operations
- [`log`](docs/features/log.html): Structured request and response logging
- [`metrics`](docs/features/metrics.html): Statistics capture: per-operation counters and latency
- [`paging`](docs/features/paging.html): Pagination signals for list operations
- [`ratelimit`](docs/features/ratelimit.html): Client-side rate limiting via a token bucket
- [`retry`](docs/features/retry.html): Automatic retry of transient failures with exponential backoff
- [`telemetry`](docs/features/telemetry.html): Distributed tracing spans with W3C trace-context propagation
- [`test`](docs/features/test.html): In-memory mock transport for testing without a live server
- [`timeout`](docs/features/timeout.html): Per-request timeout with transport abort

Start with the default client configuration. Add request limits and diagnostics as needed, test error paths, and review retry behaviour before using operations that change data. A retry can repeat an operation unless the API provides a suitable guarantee.

## Continue with the documentation

- Follow the [first-call guide](docs/guides/first-call.html) for the setup sequence.
- Read the [authentication guide](docs/guides/authentication.html) before using protected routes.
- Use the [API reference](docs/api/index.html) for request schemas, response formats, and status codes.
- Check the chosen SDK or companion tool reference for its configuration and supported operations.

