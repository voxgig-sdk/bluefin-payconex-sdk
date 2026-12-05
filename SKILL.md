---
name: bluefin-payconex-sdk
description: "Call the PayConex 4 API through its generated SDK in C, Clojure, C++, C#, Dart, Elixir, Go, Haskell, Java, JavaScript, Kotlin, Lean, Lua, OCaml, Perl, PHP, Python, Ruby, Rust, Scala, Swift, TypeScript, Zig: build a client, test offline with the mock client, and use its entities (Account, AccountUpdaterScheduleWithResult, AccountUpdaterSubscriptionWithResult, AccountUpdaterUpdate, ApiKey, ApiKeyScope, ApplePayMerchantDetail, ApplePaySession, DynamicDescriptor, Iframe, IframeInstance, N3D, Record, Subscription, ThreeDSecureBrowserAuthenticate, ThreeDSecureBrowserInit, TransactionDetail, TransactionMeta, Webhook). Use when writing or changing code that calls this API."
---

# BluefinPayconex SDK

## Set up

- C (`c/`): install it from the release tag at https://github.com/voxgig-sdk/bluefin-payconex-sdk/tags. The test client is `test_sdk(NULL, NULL)`.
- Clojure (`clojure/`): install it from the release tag at https://github.com/voxgig-sdk/bluefin-payconex-sdk/tags. The test client is `(api/test-sdk nil nil)`.
- C++ (`cpp/`): install it from the release tag at https://github.com/voxgig-sdk/bluefin-payconex-sdk/tags. The test client is `BluefinPayconexSDK::testSDK()`.
- C# (`csharp/`): install it from the release tag at https://github.com/voxgig-sdk/bluefin-payconex-sdk/tags. The test client is `BluefinPayconexSDK.TestSDK(null, null)`.
- Dart (`dart/`): install it from the release tag at https://github.com/voxgig-sdk/bluefin-payconex-sdk/tags. The test client is its test-mode constructor, as its README shows.
- Elixir (`elixir/`): install it from the release tag at https://github.com/voxgig-sdk/bluefin-payconex-sdk/tags. The test client is `BluefinPayconex.test()`.
- Go (`go/`): install it with `go get github.com/voxgig-sdk/bluefin-payconex-sdk/go@latest`. The test client is `sdk.Test()`.
- Haskell (`haskell/`): install it from the release tag at https://github.com/voxgig-sdk/bluefin-payconex-sdk/tags. The test client is its test-mode constructor, as its README shows.
- Java (`java/`): install it from the release tag at https://github.com/voxgig-sdk/bluefin-payconex-sdk/tags. The test client is `BluefinPayconexSDK.testSDK(null, null)`.
- JavaScript (`js/`): install it from the release tag at https://github.com/voxgig-sdk/bluefin-payconex-sdk/tags. The test client is `BluefinPayconexSDK.test()`.
- Kotlin (`kotlin/`): install it from the release tag at https://github.com/voxgig-sdk/bluefin-payconex-sdk/tags. The test client is `BluefinPayconexSDK.testSDK(null, null)`.
- Lean (`lean/`): install it from the release tag at https://github.com/voxgig-sdk/bluefin-payconex-sdk/tags. The test client is its test-mode constructor, as its README shows.
- Lua (`lua/`): install it from the release tag at https://github.com/voxgig-sdk/bluefin-payconex-sdk/tags. The test client is `sdk.test()`.
- OCaml (`ocaml/`): install it from the release tag at https://github.com/voxgig-sdk/bluefin-payconex-sdk/tags. The test client is `Sdk_client.test ()`.
- Perl (`perl/`): install it from the release tag at https://github.com/voxgig-sdk/bluefin-payconex-sdk/tags. The test client is `BluefinPayconexSDK->test()`.
- PHP (`php/`): install it from the release tag at https://github.com/voxgig-sdk/bluefin-payconex-sdk/tags. The test client is `BluefinPayconexSDK::test()`.
- Python (`py/`): install it from the release tag at https://github.com/voxgig-sdk/bluefin-payconex-sdk/tags. The test client is `BluefinPayconexSDK.test()`.
- Ruby (`rb/`): install it from the release tag at https://github.com/voxgig-sdk/bluefin-payconex-sdk/tags. The test client is `BluefinPayconexSDK.test`.
- Rust (`rust/`): install it from the release tag at https://github.com/voxgig-sdk/bluefin-payconex-sdk/tags. The test client is `test_sdk(Value::Noval, Value::Noval)`.
- Scala (`scala/`): install it from the release tag at https://github.com/voxgig-sdk/bluefin-payconex-sdk/tags. The test client is `BluefinPayconexSDK.testSDK(null, null)`.
- Swift (`swift/`): install it from the release tag at https://github.com/voxgig-sdk/bluefin-payconex-sdk/tags. The test client is `BluefinPayconexSDK.testSDK(nil, nil)`.
- TypeScript (`ts/`): install it from the release tag at https://github.com/voxgig-sdk/bluefin-payconex-sdk/tags. The test client is `BluefinPayconexSDK.test()`.
- Zig (`zig/`): install it from the release tag at https://github.com/voxgig-sdk/bluefin-payconex-sdk/tags. The test client is `sdk.test_sdk(h.vnull(), h.vnull())`.

## Rules

- Every entity operation returns the entity, not plain data: `list`
  returns one entity per record, and the record is read through the
  entity's data accessor. In Lean, an operation returns its result as a
  plain value: that SDK has no entity instance.
- The test client answers from an in-memory mock, with no network and no
  credentials, so a first test needs neither.
- The client's direct method sends a request to a route no entity
  covers, and its prepare method builds the request without sending it.
  In Lean, the client has neither method: every call is an entity
  operation.

## Entities

### Account

No operation; reach its routes with `direct()`, which Lean does not have.

### AccountUpdaterScheduleWithResult

| Operation | Method | Route |
| --- | --- | --- |
| `list` | GET | `/api/v4/accounts/{account}/account-updater/schedules/{scheduleId}/results` |

### AccountUpdaterSubscriptionWithResult

| Operation | Method | Route |
| --- | --- | --- |
| `create` | POST | `/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/pan` |

### AccountUpdaterUpdate

| Operation | Method | Route |
| --- | --- | --- |
| `list` | GET | `/api/v4/accounts/{account}/account-updater/updates/{updateId}` |

### ApiKey

| Operation | Method | Route |
| --- | --- | --- |
| `list` | GET | `/api/v4/accounts/{accountId}/api-keys` |
| `load` | GET | `/api/v4/accounts/{accountId}/api-keys/{resourceId}` |
| `create` | POST | `/api/v4/accounts/{accountId}/api-keys` |
| `update` | PATCH | `/api/v4/accounts/{accountId}/api-keys/{resourceId}` |
| `remove` | DELETE | `/api/v4/accounts/{accountId}/api-keys/{resourceId}` |

### ApiKeyScope

| Operation | Method | Route |
| --- | --- | --- |
| `list` | GET | `/api/v4/api-key-scopes` |

### ApplePayMerchantDetail

| Operation | Method | Route |
| --- | --- | --- |
| `load` | GET | `/api/v4/accounts/{accountId}/applePay/enrollment` |
| `create` | POST | `/api/v4/accounts/{accountId}/applePay/enrollment` |

### ApplePaySession

| Operation | Method | Route |
| --- | --- | --- |
| `create` | POST | `/api/v4/accounts/{accountId}/applePay/session` |

### DynamicDescriptor

| Operation | Method | Route |
| --- | --- | --- |
| `list` | GET | `/api/v4/accounts/{accountId}/dynamic_descriptors` |
| `load` | GET | `/api/v4/accounts/{accountId}/dynamic_descriptors/{id}` |
| `create` | POST | `/api/v4/accounts/{accountId}/dynamic_descriptors` |
| `update` | PATCH | `/api/v4/accounts/{accountId}/dynamic_descriptors/{id}` |
| `remove` | DELETE | `/api/v4/accounts/{accountId}/dynamic_descriptors/{id}` |

### Iframe

| Operation | Method | Route |
| --- | --- | --- |
| `list` | GET | `/api/v4/accounts/{accountId}/payment-iframe` |
| `load` | GET | `/api/v4/accounts/{accountId}/payment-iframe/{iframeId}` |
| `create` | POST | `/api/v4/accounts/{accountId}/payment-iframe` |
| `update` | PATCH | `/api/v4/accounts/{accountId}/payment-iframe/{iframeId}` |
| `remove` | DELETE | `/api/v4/accounts/{accountId}/payment-iframe/{iframeId}` |

### IframeInstance

| Operation | Method | Route |
| --- | --- | --- |
| `load` | GET | `/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/{iframeInstanceId}` |
| `create` | POST | `/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/init` |

### N3D

No operation; reach its routes with `direct()`, which Lean does not have.

### Record

| Operation | Method | Route |
| --- | --- | --- |
| `remove` | DELETE | `/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/records/{recordId}` |

### Subscription

| Operation | Method | Route |
| --- | --- | --- |
| `load` | GET | `/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}` |
| `update` | PATCH | `/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}` |
| `remove` | DELETE | `/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}` |

### ThreeDSecureBrowserAuthenticate

| Operation | Method | Route |
| --- | --- | --- |
| `create` | POST | `/api/v4/accounts/{accountId}/3DS/{resourceId}/browser-authenticate` |

### ThreeDSecureBrowserInit

| Operation | Method | Route |
| --- | --- | --- |
| `create` | POST | `/api/v4/accounts/{accountId}/3DS/init-card-details` |

### TransactionDetail

| Operation | Method | Route |
| --- | --- | --- |
| `load` | GET | `/api/v4/accounts/{accountId}/payments/{transactionId}` |
| `update` | PATCH | `/api/v4/accounts/{accountId}/payments/{transactionId}` |

### TransactionMeta

| Operation | Method | Route |
| --- | --- | --- |
| `create` | POST | `/api/v4/accounts/{accountId}/payments/init` |

### Webhook

| Operation | Method | Route |
| --- | --- | --- |
| `list` | GET | `/api/v4/accounts/{accountId}/webhooks` |
| `load` | GET | `/api/v4/accounts/{accountId}/webhooks/{webhookID}` |
| `create` | POST | `/api/v4/accounts/{accountId}/webhooks` |
| `update` | PATCH | `/api/v4/accounts/{accountId}/webhooks/{webhookID}` |
| `remove` | DELETE | `/api/v4/accounts/{accountId}/webhooks/{webhookID}` |

## Reference

Each language directory holds its own README.md, REFERENCE.md and SKILL.md.
