---
name: bluefin-payconex-sdk-lean
description: "Call the PayConex 4 API through its generated SDK for Lean: build a client, test offline with the mock client, and use its entities (Account, AccountUpdaterScheduleWithResult, AccountUpdaterSubscriptionWithResult, AccountUpdaterUpdate, ApiKey, ApiKeyScope, ApplePayMerchantDetail, ApplePaySession, DynamicDescriptor, Iframe, IframeInstance, N3D, Record, Subscription, ThreeDSecureBrowserAuthenticate, ThreeDSecureBrowserInit, TransactionDetail, TransactionMeta, Webhook). Use when writing or changing code that calls this API."
---

# BluefinPayconex SDK for Lean

## Set up

- Lean: install it from the release tag at https://github.com/voxgig-sdk/bluefin-payconex-sdk/tags. The test client is its test-mode constructor, as its README shows.

## Rules

- Every entity operation returns its result as a plain value: this SDK
  has no entity instance, so there is no data accessor to read.
- The test client answers from an in-memory mock, with no network and no
  credentials, so a first test needs neither.
- The client has no direct or prepare method: every call is an entity
  operation.

## Entities

### Account

No operation, and this SDK has no `direct()` to reach its routes.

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

No operation, and this SDK has no `direct()` to reach its routes.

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

README.md and REFERENCE.md beside this file give every signature and example.
