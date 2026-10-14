"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
const node_test_1 = require("node:test");
const __1 = require("..");
const definition_runner_1 = require("./definition-runner");
const utility_1 = require("./utility");
// Generated from the API definition, not from the model this SDK was built
// from: the route, the declared query parameters, the credential the security
// scheme names, and the definition's own response example.
const PLAN = [
    {
        "entity": "account_updater",
        "accessor": "AccountUpdater",
        "op": "remove",
        "method": "DELETE",
        "path": "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/records/{recordId}",
        "args": [
            {
                "name": "account_id",
                "wire": "account",
                "value": 120615523104
            },
            {
                "name": "record_id",
                "wire": "recordId",
                "value": 120615523104
            },
            {
                "name": "subscription_id",
                "wire": "subscriptionId",
                "value": 120615523104
            }
        ],
        "select": {},
        "headers": [],
        "cookies": [],
        "query": [],
        "queryArgs": [],
        "auth": [
            [
                {
                    "in": "header",
                    "name": "authorization",
                    "scheme": "basic"
                }
            ]
        ],
        "status": 204,
        "sample": null,
        "idField": "id"
    },
    {
        "entity": "account_updater",
        "accessor": "AccountUpdater",
        "op": "remove",
        "method": "DELETE",
        "path": "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}",
        "args": [
            {
                "name": "account_id",
                "wire": "account",
                "value": 120615523104
            },
            {
                "name": "subscription_id",
                "wire": "subscriptionId",
                "value": 120615523104
            }
        ],
        "select": {},
        "headers": [],
        "cookies": [],
        "query": [],
        "queryArgs": [],
        "auth": [
            [
                {
                    "in": "header",
                    "name": "authorization",
                    "scheme": "basic"
                }
            ]
        ],
        "status": 204,
        "sample": null,
        "idField": "id"
    },
    {
        "entity": "account_updater_schedule",
        "accessor": "AccountUpdaterSchedule",
        "op": "create",
        "method": "POST",
        "path": "/api/v4/accounts/{accountId}/account-updater/payconex/subscribe",
        "args": [
            {
                "name": "account_id",
                "wire": "accountId",
                "value": "120615523104"
            }
        ],
        "select": {},
        "headers": [],
        "cookies": [],
        "responseMedia": [
            "application/json"
        ],
        "query": [],
        "queryArgs": [],
        "auth": [
            [
                {
                    "in": "header",
                    "name": "authorization",
                    "scheme": "basic"
                }
            ]
        ],
        "status": 201,
        "sample": {
            "id": "x",
            "periodId": "PERIOD_1W",
            "periodDate": "2026-01-01",
            "responseFormat": "payconex",
            "enabled": true,
            "createdAt": "2026-01-01T00:00:00Z",
            "updatedAt": "2026-01-01T00:00:00Z",
            "tokens": [
                {
                    "id": "cssr_5cd5614dd4514735ae2d274597824c5e",
                    "token": "x",
                    "createdAt": "2026-01-01T00:00:00Z",
                    "updatedAt": "2026-01-01T00:00:00Z",
                    "type": "payconex",
                    "enabled": true,
                    "expiry": "1230"
                }
            ]
        },
        "idField": "id"
    },
    {
        "entity": "account_updater_schedule_with_result",
        "accessor": "AccountUpdaterScheduleWithResult",
        "op": "list",
        "method": "GET",
        "path": "/api/v4/accounts/{account}/account-updater/schedules/{scheduleId}/results",
        "args": [
            {
                "name": "account_id",
                "wire": "account",
                "value": 120615523104
            },
            {
                "name": "schedule_id",
                "wire": "scheduleId",
                "value": "css_42ffe2fd59e74d719970f1c966430323"
            }
        ],
        "select": {},
        "headers": [],
        "cookies": [],
        "responseMedia": [
            "application/json"
        ],
        "query": [],
        "queryArgs": [],
        "auth": [
            [
                {
                    "in": "header",
                    "name": "authorization",
                    "scheme": "basic"
                }
            ]
        ],
        "status": 200,
        "sample": {
            "id": "css_d4c2c2cd09924d71abad464ac3004a17",
            "periodId": "PERIOD_1W",
            "periodDate": "2026-01-01",
            "responseFormat": "payconex",
            "enabled": true,
            "createdAt": "2026-01-01T00:00:00Z",
            "updatedAt": "2026-01-01T00:00:00Z",
            "templateRef": "x",
            "records": [
                {
                    "id": "x",
                    "token": "x",
                    "createdAt": "2026-01-01T00:00:00Z",
                    "updatedAt": "2026-01-01T00:00:00Z",
                    "type": "payconex",
                    "enabled": true,
                    "expiry": "1230",
                    "mostRecentUpdate": {
                        "id": "auru_2f418b31a4ce4736a54ed7d90126d8fe",
                        "oldExpiry": "1230",
                        "newExpiry": "1235",
                        "oldToken": "123456789101",
                        "newToken": "4444333322221111",
                        "updateId": "aupres_7d7366c9b6564b9abff22829c3b9ce66",
                        "updatedAt": "2026-01-01T00:00:00Z",
                        "status": "valid",
                        "recurringSchedules": [
                            1
                        ],
                        "accountUpdaterScheduleRecordId": "cssr_d468d4061ab44c309a46d3c3f4fd96e0",
                        "format": "payconex"
                    }
                }
            ]
        },
        "idField": "id"
    },
    {
        "entity": "account_updater_subscription_with_result",
        "accessor": "AccountUpdaterSubscriptionWithResult",
        "op": "create",
        "method": "POST",
        "path": "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/pan",
        "args": [
            {
                "name": "account_id",
                "wire": "account",
                "value": 120615523104
            },
            {
                "name": "subscription_id",
                "wire": "subscriptionId",
                "value": "css_42ffe2fd59e74d719970f1c966430323"
            }
        ],
        "select": {
            "account_updater_pan_updates": "v1"
        },
        "headers": [],
        "cookies": [],
        "responseMedia": [
            "application/json"
        ],
        "query": [],
        "queryArgs": [],
        "auth": [
            [
                {
                    "in": "header",
                    "name": "authorization",
                    "scheme": "basic"
                }
            ]
        ],
        "status": 200,
        "sample": {
            "id": "css_d4c2c2cd09924d71abad464ac3004a17",
            "periodId": "PERIOD_1W",
            "periodDate": "2026-01-01",
            "responseFormat": "payconex",
            "enabled": true,
            "createdAt": "2026-01-01T00:00:00Z",
            "updatedAt": "2026-01-01T00:00:00Z",
            "templateRef": "x",
            "records": [
                {
                    "id": "x",
                    "token": "x",
                    "createdAt": "2026-01-01T00:00:00Z",
                    "updatedAt": "2026-01-01T00:00:00Z",
                    "type": "payconex",
                    "enabled": true,
                    "expiry": "1230"
                }
            ]
        },
        "idField": "id"
    },
    {
        "entity": "account_updater_subscription_with_result",
        "accessor": "AccountUpdaterSubscriptionWithResult",
        "op": "create",
        "method": "POST",
        "path": "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/shieldconex",
        "args": [
            {
                "name": "account_id",
                "wire": "account",
                "value": 120615523104
            },
            {
                "name": "subscription_id",
                "wire": "subscriptionId",
                "value": "css_42ffe2fd59e74d719970f1c966430323"
            }
        ],
        "select": {
            "account_updater_shieldconex_updates": "v1"
        },
        "headers": [],
        "cookies": [],
        "responseMedia": [
            "application/json"
        ],
        "query": [],
        "queryArgs": [],
        "auth": [
            [
                {
                    "in": "header",
                    "name": "authorization",
                    "scheme": "basic"
                }
            ]
        ],
        "status": 200,
        "sample": {
            "id": "css_d4c2c2cd09924d71abad464ac3004a17",
            "periodId": "PERIOD_1W",
            "periodDate": "2026-01-01",
            "responseFormat": "payconex",
            "enabled": true,
            "createdAt": "2026-01-01T00:00:00Z",
            "updatedAt": "2026-01-01T00:00:00Z",
            "templateRef": "x",
            "records": [
                {
                    "id": "x",
                    "token": "x",
                    "createdAt": "2026-01-01T00:00:00Z",
                    "updatedAt": "2026-01-01T00:00:00Z",
                    "type": "payconex",
                    "enabled": true,
                    "expiry": "1230"
                }
            ]
        },
        "idField": "id"
    },
    {
        "entity": "account_updater_subscription_with_result",
        "accessor": "AccountUpdaterSubscriptionWithResult",
        "op": "create",
        "method": "POST",
        "path": "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/payconex",
        "args": [
            {
                "name": "account_id",
                "wire": "account",
                "value": 120615523104
            },
            {
                "name": "subscription_id",
                "wire": "subscriptionId",
                "value": "css_42ffe2fd59e74d719970f1c966430323"
            }
        ],
        "select": {
            "account_updater_token_updates": "v1"
        },
        "headers": [],
        "cookies": [],
        "responseMedia": [
            "application/json"
        ],
        "query": [],
        "queryArgs": [],
        "auth": [
            [
                {
                    "in": "header",
                    "name": "authorization",
                    "scheme": "basic"
                }
            ]
        ],
        "status": 200,
        "sample": {
            "id": "css_d4c2c2cd09924d71abad464ac3004a17",
            "periodId": "PERIOD_1W",
            "periodDate": "2026-01-01",
            "responseFormat": "payconex",
            "enabled": true,
            "createdAt": "2026-01-01T00:00:00Z",
            "updatedAt": "2026-01-01T00:00:00Z",
            "templateRef": "x",
            "records": [
                {
                    "id": "x",
                    "token": "x",
                    "createdAt": "2026-01-01T00:00:00Z",
                    "updatedAt": "2026-01-01T00:00:00Z",
                    "type": "payconex",
                    "enabled": true,
                    "expiry": "1230"
                }
            ]
        },
        "idField": "id"
    },
    {
        "entity": "account_updater_subscription_with_result",
        "accessor": "AccountUpdaterSubscriptionWithResult",
        "op": "load",
        "method": "GET",
        "path": "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}",
        "args": [
            {
                "name": "account_id",
                "wire": "account",
                "value": 120615523104
            },
            {
                "name": "subscription_id",
                "wire": "subscriptionId",
                "value": "css_42ffe2fd59e74d719970f1c966430323"
            }
        ],
        "select": {},
        "headers": [],
        "cookies": [],
        "responseMedia": [
            "application/json"
        ],
        "query": [],
        "queryArgs": [],
        "auth": [
            [
                {
                    "in": "header",
                    "name": "authorization",
                    "scheme": "basic"
                }
            ]
        ],
        "status": 200,
        "sample": {
            "id": "css_d4c2c2cd09924d71abad464ac3004a17",
            "periodId": "PERIOD_1W",
            "periodDate": "2026-01-01",
            "responseFormat": "payconex",
            "enabled": true,
            "createdAt": "2026-01-01T00:00:00Z",
            "updatedAt": "2026-01-01T00:00:00Z",
            "templateRef": "x",
            "records": [
                {
                    "id": "x",
                    "token": "x",
                    "createdAt": "2026-01-01T00:00:00Z",
                    "updatedAt": "2026-01-01T00:00:00Z",
                    "type": "payconex",
                    "enabled": true,
                    "expiry": "1230"
                }
            ]
        },
        "idField": "id"
    },
    {
        "entity": "account_updater_subscription_with_result",
        "accessor": "AccountUpdaterSubscriptionWithResult",
        "op": "update",
        "method": "PATCH",
        "path": "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}",
        "args": [
            {
                "name": "account_id",
                "wire": "account",
                "value": 120615523104
            },
            {
                "name": "subscription_id",
                "wire": "subscriptionId",
                "value": "css_42ffe2fd59e74d719970f1c966430323"
            }
        ],
        "select": {},
        "headers": [],
        "cookies": [],
        "responseMedia": [
            "application/json"
        ],
        "query": [],
        "queryArgs": [],
        "auth": [
            [
                {
                    "in": "header",
                    "name": "authorization",
                    "scheme": "basic"
                }
            ]
        ],
        "status": 200,
        "sample": {
            "id": "css_d4c2c2cd09924d71abad464ac3004a17",
            "periodId": "PERIOD_1W",
            "periodDate": "2026-01-01",
            "responseFormat": "payconex",
            "enabled": true,
            "createdAt": "2026-01-01T00:00:00Z",
            "updatedAt": "2026-01-01T00:00:00Z",
            "templateRef": "x",
            "records": [
                {
                    "id": "x",
                    "token": "x",
                    "createdAt": "2026-01-01T00:00:00Z",
                    "updatedAt": "2026-01-01T00:00:00Z",
                    "type": "payconex",
                    "enabled": true,
                    "expiry": "1230"
                }
            ]
        },
        "idField": "id"
    },
    {
        "entity": "account_updater_update",
        "accessor": "AccountUpdaterUpdate",
        "op": "load",
        "method": "GET",
        "path": "/api/v4/accounts/{account}/account-updater/updates/{updateId}",
        "args": [
            {
                "name": "account_id",
                "wire": "account",
                "value": 120615523104
            },
            {
                "name": "id",
                "wire": "updateId",
                "value": 120615523104
            }
        ],
        "select": {},
        "headers": [],
        "cookies": [],
        "responseMedia": [
            "application/json"
        ],
        "query": [],
        "queryArgs": [],
        "auth": [
            [
                {
                    "in": "header",
                    "name": "authorization",
                    "scheme": "basic"
                }
            ]
        ],
        "status": 200,
        "sample": [
            {
                "id": "auru_2f418b31a4ce4736a54ed7d90126d8fe",
                "oldExpiry": "1230",
                "newExpiry": "1235",
                "oldToken": "123456789101",
                "newToken": "4444333322221111",
                "updateId": "aupres_7d7366c9b6564b9abff22829c3b9ce66",
                "updatedAt": "2026-01-01T00:00:00Z",
                "status": "valid",
                "recurringSchedules": [
                    1
                ],
                "accountUpdaterScheduleRecordId": "cssr_d468d4061ab44c309a46d3c3f4fd96e0",
                "format": "payconex"
            }
        ],
        "idField": "id"
    },
    {
        "entity": "api_key",
        "accessor": "ApiKey",
        "op": "create",
        "method": "POST",
        "path": "/api/v4/accounts/{accountId}/api-keys",
        "args": [
            {
                "name": "account_id",
                "wire": "accountId",
                "value": "120615523104"
            }
        ],
        "select": {},
        "headers": [],
        "cookies": [],
        "responseMedia": [
            "application/json"
        ],
        "query": [],
        "queryArgs": [],
        "auth": [
            [
                {
                    "in": "header",
                    "name": "authorization",
                    "scheme": "basic"
                }
            ]
        ],
        "status": 201,
        "sample": {
            "id": "api_a8528675043b354b8ed06528c6c82fa2",
            "label": "Test server key",
            "methods": [
                "HMAC"
            ],
            "accounts": [
                "120615523104"
            ],
            "scopes": [
                "pcx:account_updater:results:read"
            ],
            "expiresAt": "2026-01-01T00:00:00Z",
            "enabled": true
        },
        "idField": "id"
    },
    {
        "entity": "api_key",
        "accessor": "ApiKey",
        "op": "list",
        "method": "GET",
        "path": "/api/v4/accounts/{accountId}/api-keys",
        "args": [
            {
                "name": "account_id",
                "wire": "accountId",
                "value": 180000027666
            }
        ],
        "select": {
            "limit": 25,
            "page": 5,
            "query": "words to search"
        },
        "headers": [],
        "cookies": [],
        "responseMedia": [
            "application/json"
        ],
        "query": [
            "page",
            "limit",
            "query"
        ],
        "queryArgs": [
            {
                "name": "limit",
                "wire": "limit"
            },
            {
                "name": "page",
                "wire": "page"
            },
            {
                "name": "query",
                "wire": "query"
            }
        ],
        "auth": [
            [
                {
                    "in": "header",
                    "name": "authorization",
                    "scheme": "basic"
                }
            ]
        ],
        "status": 200,
        "sample": [
            {
                "id": "api_a8528675043b354b8ed06528c6c82fa2",
                "label": "Test server key",
                "methods": [
                    "HMAC"
                ],
                "accounts": [
                    "120615523104"
                ],
                "scopes": [
                    "pcx:account_updater:results:read"
                ],
                "expiresAt": "2026-01-01T00:00:00Z",
                "enabled": true
            }
        ],
        "idField": "id"
    },
    {
        "entity": "api_key",
        "accessor": "ApiKey",
        "op": "load",
        "method": "GET",
        "path": "/api/v4/accounts/{accountId}/api-keys/{resourceId}",
        "args": [
            {
                "name": "account_id",
                "wire": "accountId",
                "value": 180000027666
            },
            {
                "name": "id",
                "wire": "resourceId",
                "value": "api_d193148ac2624de7b43a191682a8822f"
            }
        ],
        "select": {},
        "headers": [],
        "cookies": [],
        "responseMedia": [
            "application/json"
        ],
        "query": [],
        "queryArgs": [],
        "auth": [
            [
                {
                    "in": "header",
                    "name": "authorization",
                    "scheme": "basic"
                }
            ]
        ],
        "status": 200,
        "sample": {
            "id": "api_a8528675043b354b8ed06528c6c82fa2",
            "label": "Test server key",
            "methods": [
                "HMAC"
            ],
            "accounts": [
                "120615523104"
            ],
            "scopes": [
                "pcx:account_updater:results:read"
            ],
            "expiresAt": "2026-01-01T00:00:00Z",
            "enabled": true
        },
        "idField": "id"
    },
    {
        "entity": "api_key",
        "accessor": "ApiKey",
        "op": "remove",
        "method": "DELETE",
        "path": "/api/v4/accounts/{accountId}/api-keys/{resourceId}",
        "args": [
            {
                "name": "account_id",
                "wire": "accountId",
                "value": 180000027666
            },
            {
                "name": "id",
                "wire": "resourceId",
                "value": "api_d193148ac2624de7b43a191682a8822f"
            }
        ],
        "select": {},
        "headers": [],
        "cookies": [],
        "query": [],
        "queryArgs": [],
        "auth": [
            [
                {
                    "in": "header",
                    "name": "authorization",
                    "scheme": "basic"
                }
            ]
        ],
        "status": 204,
        "sample": null,
        "idField": "id"
    },
    {
        "entity": "api_key",
        "accessor": "ApiKey",
        "op": "update",
        "method": "PATCH",
        "path": "/api/v4/accounts/{accountId}/api-keys/{resourceId}",
        "args": [
            {
                "name": "account_id",
                "wire": "accountId",
                "value": 180000027666
            },
            {
                "name": "id",
                "wire": "resourceId",
                "value": "api_d193148ac2624de7b43a191682a8822f"
            }
        ],
        "select": {},
        "headers": [],
        "cookies": [],
        "responseMedia": [
            "application/json"
        ],
        "query": [],
        "queryArgs": [],
        "auth": [
            [
                {
                    "in": "header",
                    "name": "authorization",
                    "scheme": "basic"
                }
            ]
        ],
        "status": 200,
        "sample": {
            "id": "api_a8528675043b354b8ed06528c6c82fa2",
            "label": "Test server key",
            "methods": [
                "HMAC"
            ],
            "accounts": [
                "120615523104"
            ],
            "scopes": [
                "pcx:account_updater:results:read"
            ],
            "expiresAt": "2026-01-01T00:00:00Z",
            "enabled": true
        },
        "idField": "id"
    },
    {
        "entity": "apple_pay_merchant_detail",
        "accessor": "ApplePayMerchantDetail",
        "op": "create",
        "method": "POST",
        "path": "/api/v4/accounts/{accountId}/applePay/enrollment",
        "args": [
            {
                "name": "account_id",
                "wire": "accountId",
                "value": "p1"
            }
        ],
        "select": {},
        "headers": [],
        "cookies": [],
        "responseMedia": [
            "application/json"
        ],
        "query": [],
        "queryArgs": [],
        "auth": [
            [
                {
                    "in": "header",
                    "name": "authorization",
                    "scheme": "basic"
                }
            ]
        ],
        "status": 200,
        "sample": {
            "domains": [
                "test.com",
                "example.com"
            ],
            "merchantUrl": "https://test.com",
            "payconexAccountId": "18000000000",
            "partnerMerchantName": "ABC Corp LTD"
        },
        "idField": "id"
    },
    {
        "entity": "apple_pay_merchant_detail",
        "accessor": "ApplePayMerchantDetail",
        "op": "list",
        "method": "GET",
        "path": "/api/v4/accounts/{accountId}/applePay/enrollment",
        "args": [
            {
                "name": "account_id",
                "wire": "accountId",
                "value": "p1"
            }
        ],
        "select": {},
        "headers": [],
        "cookies": [],
        "responseMedia": [
            "application/json"
        ],
        "query": [],
        "queryArgs": [],
        "auth": [
            [
                {
                    "in": "header",
                    "name": "authorization",
                    "scheme": "basic"
                }
            ]
        ],
        "status": 200,
        "sample": {
            "domains": [
                "test.com",
                "example.com"
            ],
            "merchantUrl": "https://test.com",
            "payconexAccountId": "18000000000",
            "partnerMerchantName": "ABC Corp LTD"
        },
        "idField": "id"
    },
    {
        "entity": "apple_pay_session",
        "accessor": "ApplePaySession",
        "op": "create",
        "method": "POST",
        "path": "/api/v4/accounts/{accountId}/applePay/session",
        "args": [
            {
                "name": "account_id",
                "wire": "accountId",
                "value": "p1"
            }
        ],
        "select": {},
        "headers": [],
        "cookies": [],
        "responseMedia": [
            "application/json"
        ],
        "query": [],
        "queryArgs": [],
        "auth": [],
        "status": 200,
        "sample": {
            "epochTimestamp": 1,
            "expiresAt": 1,
            "merchantSessionIdentifier": "x",
            "nonce": 1,
            "merchantIdentifier": "x",
            "domainName": "x",
            "displayName": "x",
            "signature": "x",
            "operationalAnalyticsIdentifier": "x",
            "retries": 1
        },
        "idField": "id"
    },
    {
        "entity": "dynamic_descriptor",
        "accessor": "DynamicDescriptor",
        "op": "create",
        "method": "POST",
        "path": "/api/v4/accounts/{accountId}/dynamic_descriptors",
        "args": [
            {
                "name": "account_id",
                "wire": "accountId",
                "value": 180000027666
            }
        ],
        "select": {},
        "headers": [],
        "cookies": [],
        "responseMedia": [
            "application/json"
        ],
        "query": [],
        "queryArgs": [],
        "auth": [
            [
                {
                    "in": "header",
                    "name": "authorization",
                    "scheme": "basic"
                }
            ]
        ],
        "status": 201,
        "sample": {
            "id": "ddesc_e98d063fdc384f22998a2161ffb99292",
            "name": "001 PCX",
            "city": "Kansas City",
            "state": "GA",
            "descriptor": "PayConex Store 001"
        },
        "idField": "id"
    },
    {
        "entity": "dynamic_descriptor",
        "accessor": "DynamicDescriptor",
        "op": "list",
        "method": "GET",
        "path": "/api/v4/accounts/{accountId}/dynamic_descriptors",
        "args": [
            {
                "name": "account_id",
                "wire": "accountId",
                "value": 180000027666
            }
        ],
        "select": {
            "limit": 25,
            "page": 5,
            "query": "words to search"
        },
        "headers": [],
        "cookies": [],
        "responseMedia": [
            "application/json"
        ],
        "query": [
            "page",
            "limit",
            "query"
        ],
        "queryArgs": [
            {
                "name": "limit",
                "wire": "limit"
            },
            {
                "name": "page",
                "wire": "page"
            },
            {
                "name": "query",
                "wire": "query"
            }
        ],
        "auth": [
            [
                {
                    "in": "header",
                    "name": "authorization",
                    "scheme": "basic"
                }
            ]
        ],
        "status": 200,
        "sample": [
            {
                "id": "ddesc_e98d063fdc384f22998a2161ffb99292",
                "name": "001 PCX",
                "city": "Kansas City",
                "state": "GA",
                "descriptor": "PayConex Store 001"
            }
        ],
        "idField": "id"
    },
    {
        "entity": "dynamic_descriptor",
        "accessor": "DynamicDescriptor",
        "op": "load",
        "method": "GET",
        "path": "/api/v4/accounts/{accountId}/dynamic_descriptors/{id}",
        "args": [
            {
                "name": "account_id",
                "wire": "accountId",
                "value": 180000027666
            },
            {
                "name": "id",
                "wire": "id",
                "value": "ddesc_1669911404412ae74cd5eef8f463495d6b"
            }
        ],
        "select": {},
        "headers": [],
        "cookies": [],
        "responseMedia": [
            "application/json"
        ],
        "query": [],
        "queryArgs": [],
        "auth": [
            [
                {
                    "in": "header",
                    "name": "authorization",
                    "scheme": "basic"
                }
            ]
        ],
        "status": 200,
        "sample": {
            "id": "ddesc_e98d063fdc384f22998a2161ffb99292",
            "name": "001 PCX",
            "city": "Kansas City",
            "state": "GA",
            "descriptor": "PayConex Store 001"
        },
        "idField": "id"
    },
    {
        "entity": "dynamic_descriptor",
        "accessor": "DynamicDescriptor",
        "op": "remove",
        "method": "DELETE",
        "path": "/api/v4/accounts/{accountId}/dynamic_descriptors/{id}",
        "args": [
            {
                "name": "account_id",
                "wire": "accountId",
                "value": 180000027666
            },
            {
                "name": "id",
                "wire": "id",
                "value": "ddesc_1669911404412ae74cd5eef8f463495d6b"
            }
        ],
        "select": {},
        "headers": [],
        "cookies": [],
        "query": [],
        "queryArgs": [],
        "auth": [
            [
                {
                    "in": "header",
                    "name": "authorization",
                    "scheme": "basic"
                }
            ]
        ],
        "status": 204,
        "sample": null,
        "idField": "id"
    },
    {
        "entity": "dynamic_descriptor",
        "accessor": "DynamicDescriptor",
        "op": "update",
        "method": "PATCH",
        "path": "/api/v4/accounts/{accountId}/dynamic_descriptors/{id}",
        "args": [
            {
                "name": "account_id",
                "wire": "accountId",
                "value": 180000027666
            },
            {
                "name": "id",
                "wire": "id",
                "value": "ddesc_1669911404412ae74cd5eef8f463495d6b"
            }
        ],
        "select": {},
        "headers": [],
        "cookies": [],
        "responseMedia": [
            "application/json"
        ],
        "query": [],
        "queryArgs": [],
        "auth": [
            [
                {
                    "in": "header",
                    "name": "authorization",
                    "scheme": "basic"
                }
            ]
        ],
        "status": 200,
        "sample": {
            "id": "ddesc_e98d063fdc384f22998a2161ffb99292",
            "name": "001 PCX",
            "city": "Kansas City",
            "state": "GA",
            "descriptor": "PayConex Store 001"
        },
        "idField": "id"
    },
    {
        "entity": "i_frame_create_instance",
        "accessor": "IFrameCreateInstance",
        "op": "create",
        "method": "POST",
        "path": "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/init",
        "args": [
            {
                "name": "account_id",
                "wire": "accountId",
                "value": 120615523104
            },
            {
                "name": "payment_iframe_id",
                "wire": "iframeId",
                "value": "ifr_2a08d8fc30b64a8a9d8b9f0ec37b59c9"
            }
        ],
        "select": {},
        "headers": [],
        "cookies": [],
        "responseMedia": [
            "application/json"
        ],
        "query": [],
        "queryArgs": [],
        "auth": [
            [
                {
                    "in": "header",
                    "name": "authorization",
                    "scheme": "basic"
                }
            ]
        ],
        "status": 201,
        "sample": {
            "id": "x",
            "bearerToken": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIxMjM0NTY3ODkwIiwibmFtZSI6IkpvaG4gRG9lIiwiaWF0IjoxNTE2MjM5MDIyfQ.SflKxwRJSMeKKF2QT4fwpMeJf36POk6yJV_adQssw5c",
            "transactionId": "120615523104"
        },
        "idField": "id"
    },
    {
        "entity": "i_frame_instance",
        "accessor": "IFrameInstance",
        "op": "load",
        "method": "GET",
        "path": "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/{iframeInstanceId}",
        "args": [
            {
                "name": "account_id",
                "wire": "accountId",
                "value": 120615523104
            },
            {
                "name": "id",
                "wire": "iframeInstanceId",
                "value": "ifri_2a08d8fc30b64a8a9d8b9f0ec37b59c9"
            },
            {
                "name": "payment_iframe_id",
                "wire": "iframeId",
                "value": "ifr_2a08d8fc30b64a8a9d8b9f0ec37b59c9"
            }
        ],
        "select": {},
        "headers": [],
        "cookies": [],
        "responseMedia": [
            "application/json"
        ],
        "query": [],
        "queryArgs": [],
        "auth": [
            [
                {
                    "in": "header",
                    "name": "authorization",
                    "scheme": "basic"
                }
            ]
        ],
        "status": 201,
        "sample": {
            "id": "x",
            "label": "Card only iframe",
            "reference": "c73bcdcc-2669-4bf6-81d3-e4ae73fb11fd",
            "tokens": [
                "ewogICJwYXlsb2FkIiA6ICJjYXJkIiwKICAic291cmNlIiA6ICJpZnJhbWVfdjIiLAogICJzY3hQYXJ0bmVyS2V5IiA6ICIwNzUwZTA4NDA3YTc0NjExOWZjMTNjOTFhZTRlYjgyYSIsCiAgInR5cGUiIDogIm5ldHdvcmsiLAogICJ0b2tlbiIgOiB7CiAgICAibWVzc2FnZUlkIjogIjEyMDIyMTAyMDE1MDgwOTEwMTE5MjQ0OTgiLAogICAgInJlZmVyZW5jZSI6ICJtZXJjaGFudFJlZjEyMyIsCiAgICAiYmZpZCI6ICJkakk2TVRJd01qSXhNREl3TVRVd09EQTVNVEF4TVRreU5EUTVPSHhtTldKaU5XTmxNR1kxWmpJMVptSTRPRE15WlRSaVl6Y3paamcwTXpCbU9YeDhmQT09IiwKICAgICJ2YWx1ZXMiOiBbCiAgICAgIHsKICAgICAgICAibmFtZSI6ICJzY3hfdG9rZW5fY2FyZF9leHBpcmF0aW9uIiwKICAgICAgICAidmFsdWUiOiAiMDY3NyIKICAgICAgfSwKICAgICAgewogICAgICAgICJuYW1lIjogInNjeF90b2tlbl9jYXJkX251bWJlciIsCiAgICAgICAgInZhbHVlIjogIjQxMTExMTIyMzE2MDExMTEiCiAgICAgIH0KICAgIF0KICB9LAogICJjcmVhdGVkQXQiIDogIjIwMjItMTAtMjBUMTU6MTA6MjcuNjMyWiIsCiAgInNpZ25hdHVyZSIgOiAiU09BRVc2WjRIQ0NHU0xaSllaUU1HRlFZMlNZNlpLT1BJQUtVUTVWWlk2Q1cyM1dXWVJOSFRRV1ZPQSIKfQ"
            ],
            "customer": {
                "name": "Jane Smith",
                "email": "jsmith@example.com",
                "phone": 14441234321,
                "billingAddress": {
                    "address1": "123 Plain St",
                    "address2": "West Side",
                    "city": "Atlanta",
                    "state": "GA",
                    "zip": "90210",
                    "country": "USA",
                    "company": "Acme Inc."
                }
            },
            "language": "ENGLISH",
            "timeout": 600,
            "amount": "27.98",
            "currency": "USD"
        },
        "idField": "id"
    },
    {
        "entity": "iframe",
        "accessor": "Iframe",
        "op": "create",
        "method": "POST",
        "path": "/api/v4/accounts/{accountId}/payment-iframe",
        "args": [
            {
                "name": "account_id",
                "wire": "accountId",
                "value": "120615523104"
            }
        ],
        "select": {},
        "headers": [],
        "cookies": [],
        "responseMedia": [
            "application/json"
        ],
        "query": [],
        "queryArgs": [],
        "auth": [
            [
                {
                    "in": "header",
                    "name": "authorization",
                    "scheme": "basic"
                }
            ]
        ],
        "status": 201,
        "sample": {
            "id": "x",
            "label": "Card only iframe",
            "language": "ENGLISH",
            "timeout": 600,
            "currency": "USD",
            "allowedPaymentMethods": [
                "CARD",
                "ACH",
                "APPLE_PAY"
            ],
            "allowedParentDomains": [
                "tiredwindow.com",
                "*.payconex.net"
            ],
            "cardSettings": {
                "cvv": "required",
                "billingAddress": "required",
                "contactInfo": "required",
                "savePaymentOption": "required"
            },
            "clickToPaySettings": {
                "srcDpaId": "x",
                "dpaName": "x",
                "dpaPresentationName": "x",
                "allowedCardBrands": [
                    "VISA",
                    "MASTERCARD",
                    "AMERICAN_EXPRESS"
                ],
                "savePaymentOption": "required"
            },
            "achSettings": {
                "savePaymentOption": "required"
            }
        },
        "idField": "id"
    },
    {
        "entity": "iframe",
        "accessor": "Iframe",
        "op": "list",
        "method": "GET",
        "path": "/api/v4/accounts/{accountId}/payment-iframe",
        "args": [
            {
                "name": "account_id",
                "wire": "accountId",
                "value": "120615523104"
            }
        ],
        "select": {},
        "headers": [],
        "cookies": [],
        "responseMedia": [
            "application/json"
        ],
        "query": [],
        "queryArgs": [],
        "auth": [
            [
                {
                    "in": "header",
                    "name": "authorization",
                    "scheme": "basic"
                }
            ]
        ],
        "status": 200,
        "sample": [
            {
                "id": "x",
                "label": "Card only iframe",
                "language": "ENGLISH",
                "timeout": 600,
                "currency": "USD",
                "allowedPaymentMethods": [
                    "CARD",
                    "ACH",
                    "APPLE_PAY"
                ],
                "allowedParentDomains": [
                    "tiredwindow.com",
                    "*.payconex.net"
                ],
                "cardSettings": {
                    "cvv": "required",
                    "billingAddress": "required",
                    "contactInfo": "required",
                    "savePaymentOption": "required"
                },
                "clickToPaySettings": {
                    "srcDpaId": "x",
                    "dpaName": "x",
                    "dpaPresentationName": "x",
                    "allowedCardBrands": [
                        "VISA",
                        "MASTERCARD",
                        "AMERICAN_EXPRESS"
                    ],
                    "savePaymentOption": "required"
                },
                "achSettings": {
                    "savePaymentOption": "required"
                }
            }
        ],
        "idField": "id"
    },
    {
        "entity": "iframe",
        "accessor": "Iframe",
        "op": "load",
        "method": "GET",
        "path": "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}",
        "args": [
            {
                "name": "account_id",
                "wire": "accountId",
                "value": 120615523104
            },
            {
                "name": "iframe_id",
                "wire": "iframeId",
                "value": "ifr_d193148ac2624de7b43a191682a8822f"
            }
        ],
        "select": {},
        "headers": [],
        "cookies": [],
        "responseMedia": [
            "application/json"
        ],
        "query": [],
        "queryArgs": [],
        "auth": [
            [
                {
                    "in": "header",
                    "name": "authorization",
                    "scheme": "basic"
                }
            ]
        ],
        "status": 201,
        "sample": {
            "id": "x",
            "label": "Card only iframe",
            "language": "ENGLISH",
            "timeout": 600,
            "currency": "USD",
            "allowedPaymentMethods": [
                "CARD",
                "ACH",
                "APPLE_PAY"
            ],
            "allowedParentDomains": [
                "tiredwindow.com",
                "*.payconex.net"
            ],
            "cardSettings": {
                "cvv": "required",
                "billingAddress": "required",
                "contactInfo": "required",
                "savePaymentOption": "required"
            },
            "clickToPaySettings": {
                "srcDpaId": "x",
                "dpaName": "x",
                "dpaPresentationName": "x",
                "allowedCardBrands": [
                    "VISA",
                    "MASTERCARD",
                    "AMERICAN_EXPRESS"
                ],
                "savePaymentOption": "required"
            },
            "achSettings": {
                "savePaymentOption": "required"
            }
        },
        "idField": "id"
    },
    {
        "entity": "iframe",
        "accessor": "Iframe",
        "op": "update",
        "method": "PATCH",
        "path": "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}",
        "args": [
            {
                "name": "account_id",
                "wire": "accountId",
                "value": 120615523104
            },
            {
                "name": "iframe_id",
                "wire": "iframeId",
                "value": "ifr_d193148ac2624de7b43a191682a8822f"
            }
        ],
        "select": {},
        "headers": [],
        "cookies": [],
        "responseMedia": [
            "application/json"
        ],
        "query": [],
        "queryArgs": [],
        "auth": [
            [
                {
                    "in": "header",
                    "name": "authorization",
                    "scheme": "basic"
                }
            ]
        ],
        "status": 201,
        "sample": {
            "id": "x",
            "label": "Card only iframe",
            "language": "ENGLISH",
            "timeout": 600,
            "currency": "USD",
            "allowedPaymentMethods": [
                "CARD",
                "ACH",
                "APPLE_PAY"
            ],
            "allowedParentDomains": [
                "tiredwindow.com",
                "*.payconex.net"
            ],
            "cardSettings": {
                "cvv": "required",
                "billingAddress": "required",
                "contactInfo": "required",
                "savePaymentOption": "required"
            },
            "clickToPaySettings": {
                "srcDpaId": "x",
                "dpaName": "x",
                "dpaPresentationName": "x",
                "allowedCardBrands": [
                    "VISA",
                    "MASTERCARD",
                    "AMERICAN_EXPRESS"
                ],
                "savePaymentOption": "required"
            },
            "achSettings": {
                "savePaymentOption": "required"
            }
        },
        "idField": "id"
    },
    {
        "entity": "init",
        "accessor": "Init",
        "op": "create",
        "method": "POST",
        "path": "/api/v4/accounts/{accountId}/payments/init",
        "args": [
            {
                "name": "account_id",
                "wire": "accountId",
                "value": "120615523104"
            }
        ],
        "select": {},
        "headers": [],
        "cookies": [],
        "responseMedia": [
            "application/json"
        ],
        "query": [],
        "queryArgs": [],
        "auth": [
            [
                {
                    "in": "header",
                    "name": "authorization",
                    "scheme": "basic"
                }
            ]
        ],
        "status": 201,
        "sample": {
            "id": "10020121212",
            "status": "APPROVED",
            "description": "my transaction description",
            "customer": {
                "name": "Jane Smith",
                "email": "jsmith@example.com",
                "phone": 14441234321,
                "billingAddress": {
                    "address1": "123 Plain St",
                    "address2": "West Side",
                    "city": "Atlanta",
                    "state": "GA",
                    "zip": "90210",
                    "country": "USA",
                    "company": "Acme Inc."
                }
            },
            "shippingAddress": {
                "address1": "123 Plain St",
                "address2": "West Side",
                "city": "Atlanta",
                "state": "GA",
                "zip": "90210",
                "country": "USA",
                "company": "Acme Inc."
            },
            "level2": {
                "merchantReference": "121231",
                "orderId": "1234567",
                "tax": "10.00",
                "zip": "90210"
            },
            "level3": {
                "merchantVatRegistrationNumber": "1234567",
                "customerVatRegistrationNumber": "1234567",
                "summaryCommodityCode": "ABCD",
                "discountAmount": "30.00",
                "freightAmount": "2.00",
                "dutyAmount": "1.00",
                "destinationZip": "90210",
                "shipFromZip": "30350",
                "destinationCountryCode": "840",
                "vatInvoiceRefNumber": "ABC123",
                "orderDate": "20220125",
                "vatAmount": "3.00",
                "vatRate": "1000",
                "alternateTaxAmount": "0.00",
                "nationalTaxAmount": "0.00"
            },
            "items": [
                {
                    "quantity": "1",
                    "brandName": "ACME",
                    "category": "Electronics",
                    "commodityCode": "123ABC",
                    "description": "Acme Electronics unit",
                    "productCode": "ABC123",
                    "unitOfMeasure": "??",
                    "unitCost": "12.95",
                    "vatAmount": "0.90",
                    "vatRate": "700",
                    "discountAmount": "0.00",
                    "lineItemTotal": "12.95",
                    "alternateTaxId": "987654321054321",
                    "vatType": "1234",
                    "discountCode": "2",
                    "netGrossCode": "1",
                    "extendedItemAmount": "12.95",
                    "debitCreditCode": "2",
                    "discountRate": "500"
                }
            ],
            "trace": {
                "cashier": "A920:0820617507",
                "clientIp": "192.168.0.100",
                "sourceIp": "192.168.0.101",
                "source": "PointConex",
                "gpsLocation": {
                    "latitude": "39.477446",
                    "longitude": "-98.059873",
                    "accuracy": "100"
                },
                "customId": "asdf123",
                "timestamp": "2017-05-08T12:15:29.000Z",
                "tags": [
                    "ACX42342"
                ]
            }
        },
        "idField": "id"
    },
    {
        "entity": "list_api_key_scopes_entry",
        "accessor": "ListApiKeyScopesEntry",
        "op": "list",
        "method": "GET",
        "path": "/api/v4/api-key-scopes",
        "args": [],
        "select": {},
        "headers": [],
        "cookies": [],
        "responseMedia": [
            "application/json"
        ],
        "query": [],
        "queryArgs": [],
        "auth": [
            [
                {
                    "in": "header",
                    "name": "authorization",
                    "scheme": "basic"
                }
            ]
        ],
        "status": 200,
        "sample": [
            {
                "scope": "pcx:account_updater:results:read",
                "description": "Permission to view API Key details",
                "category": "Account Updater",
                "level": 0,
                "enabled": true
            }
        ],
        "idField": "id"
    },
    {
        "entity": "payment_iframe",
        "accessor": "PaymentIframe",
        "op": "remove",
        "method": "DELETE",
        "path": "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}",
        "args": [
            {
                "name": "account_id",
                "wire": "accountId",
                "value": 120615523104
            },
            {
                "name": "id",
                "wire": "iframeId",
                "value": "ifr_d193148ac2624de7b43a191682a8822f"
            }
        ],
        "select": {},
        "headers": [],
        "cookies": [],
        "query": [],
        "queryArgs": [],
        "auth": [
            [
                {
                    "in": "header",
                    "name": "authorization",
                    "scheme": "basic"
                }
            ]
        ],
        "status": 204,
        "sample": null,
        "idField": "id"
    },
    {
        "entity": "three_d_secure_auth",
        "accessor": "ThreeDSecureAuth",
        "op": "create",
        "method": "POST",
        "path": "/api/v4/accounts/{accountId}/3DS/{resourceId}/browser-authenticate",
        "args": [
            {
                "name": "account_id",
                "wire": "accountId",
                "value": "120615523104"
            },
            {
                "name": "resource_id",
                "wire": "resourceId",
                "value": "tds_23d0e53de3c64e94887116da65abc8ce"
            }
        ],
        "select": {},
        "headers": [],
        "cookies": [],
        "responseMedia": [
            "application/json"
        ],
        "query": [],
        "queryArgs": [],
        "auth": [
            [
                {
                    "in": "header",
                    "name": "authorization",
                    "scheme": "basic"
                }
            ]
        ],
        "status": 200,
        "sample": {
            "threeDSecureId": "tds_facb050d8567583cfaa36f3351cf43b7",
            "status": "READY_FOR_AUTH_REQUEST",
            "serverTransactionID": "809d2199-895e-46b5-8b7e-01ce9ac8703d",
            "challenge": {
                "form": [
                    {
                        "id": "submitForm",
                        "inputs": [
                            {
                                "name": "creq",
                                "type": "hidden",
                                "value": "eyJhbiI6IjQwMDAwMjAwMDk5OTk5NTQifQ"
                            }
                        ],
                        "action": "https://test.tecs.at/challengeRequest",
                        "method": "post",
                        "name": "submitForm"
                    }
                ],
                "responseCode": "0",
                "responseMessage": "redirect",
                "transactionID": "tds_267a4c39aa384cf6be8113e907699bbb"
            }
        },
        "idField": "id"
    },
    {
        "entity": "three_d_secure_browser_init",
        "accessor": "ThreeDSecureBrowserInit",
        "op": "create",
        "method": "POST",
        "path": "/api/v4/accounts/{accountId}/3DS/init-card-details",
        "args": [
            {
                "name": "account_id",
                "wire": "accountId",
                "value": "120615523104"
            }
        ],
        "select": {},
        "headers": [],
        "cookies": [],
        "responseMedia": [
            "application/json"
        ],
        "query": [],
        "queryArgs": [],
        "auth": [
            [
                {
                    "in": "header",
                    "name": "authorization",
                    "scheme": "basic"
                }
            ]
        ],
        "status": 200,
        "sample": {
            "threeDSecureId": "tds_facb050d8567583cfaa36f3351cf43b7",
            "status": "READY_FOR_AUTH_REQUEST",
            "serverTransactionID": "809d2199-895e-46b5-8b7e-01ce9ac8703d",
            "threeDSecureData": "eyJ0aHJlZURTTWV0aG9kTm90aWZpY2F0aW9uVVJMIjoiaHR0cHM6XC9cL3Rlc3QudGVjcy5hdFwvbXBpLTItdmlzYVwvcmVxdWVzdG9yXC9tZXRob2RcL25vdGlmeSIsInRocmVlRFNTZXJ2ZXJUcmFuc0lEIjoiYjU1Mzk0YWItZWVlNC00OGE1LTkxN2EtMDg5ODAxYjNmNDdhIn0=",
            "acsUrl": "https://test.tecs.at/mpi-2-simulators/acs/visa/method/5",
            "acsResultUrl": "https://test.tecs.at/mpi-2-visa/requestor/method/notify/result/ajax/b55394ab-eee4-48a5-917a-089801b3f47a",
            "paymentDetailsReference": "pdd_5249941f13564471b3be9f96a6d532c1"
        },
        "idField": "id"
    },
    {
        "entity": "three_d_secure_status",
        "accessor": "ThreeDSecureStatus",
        "op": "load",
        "method": "GET",
        "path": "/api/v4/accounts/{accountId}/3DS/{resourceId}/status",
        "args": [
            {
                "name": "account_id",
                "wire": "accountId",
                "value": "120615523104"
            },
            {
                "name": "resource_id",
                "wire": "resourceId",
                "value": "tds_23d0e53de3c64e94887116da65abc8ce"
            }
        ],
        "select": {},
        "headers": [],
        "cookies": [],
        "responseMedia": [
            "application/json"
        ],
        "query": [],
        "queryArgs": [],
        "auth": [
            [
                {
                    "in": "header",
                    "name": "authorization",
                    "scheme": "basic"
                }
            ]
        ],
        "status": 200,
        "sample": {
            "threeDSecureId": "tds_facb050d8567583cfaa36f3351cf43b7",
            "status": "READY_FOR_AUTH_REQUEST",
            "serverTransactionID": "809d2199-895e-46b5-8b7e-01ce9ac8703d",
            "threeDSecure": {
                "authenticationValue": "MTIzNDU2Nzg5MDA5ODc2NTQzMjE=",
                "dsTransId": "0b470d4f-fdf8-429f-9147-505b1a589883",
                "amexDsTransId": "020200000b470d4ffdf8429f9147505b1a589883",
                "eci": "05",
                "version": "2.2.0",
                "status": "Y"
            },
            "info": {
                "cardBrand": "VISA",
                "threeDSecureServerTransactionId": "6afa6072-9412-446b-9673-2f98b3ee98a2",
                "transactionOutcomeMessage": "3DS Authentication/Account Verification was Successful",
                "enrolled": true,
                "challenged": true
            },
            "error": {
                "dsTransId": "0b470d4f-fdf8-429f-9147-505b1a589883",
                "acsTransactionId": "375d90ad-3873-498b-9133-380cbbc8d99d",
                "threeDSecureServerTransactionId": "6afa6072-9412-446b-9673-2f98b3ee98a2",
                "sdkTransactionId": "b2385523-a66c-4907-ac3c-91848e8c0067",
                "errorCode": "203",
                "errorDescription": "Data element not in the required format. Not numeric or wrong length.",
                "errorDetails": "billAddrCountry,billAddrPostCode,dsURL",
                "errorMessageType": "AReq",
                "internalMessage": "3DS Attempts Processing Performed, but 3DS process failed"
            }
        },
        "idField": "id"
    },
    {
        "entity": "transaction_detail",
        "accessor": "TransactionDetail",
        "op": "load",
        "method": "GET",
        "path": "/api/v4/accounts/{accountId}/payments/{transactionId}",
        "args": [
            {
                "name": "account_id",
                "wire": "accountId",
                "value": "120615523104"
            },
            {
                "name": "transaction_id",
                "wire": "transactionId",
                "value": 1861
            }
        ],
        "select": {},
        "headers": [],
        "cookies": [],
        "responseMedia": [
            "application/json"
        ],
        "query": [],
        "queryArgs": [],
        "auth": [
            [
                {
                    "in": "header",
                    "name": "authorization",
                    "scheme": "basic"
                }
            ]
        ],
        "status": 200,
        "sample": {
            "description": "my transaction description",
            "customer": {
                "name": "Jane Smith",
                "email": "jsmith@example.com",
                "phone": 14441234321,
                "billingAddress": {
                    "address1": "123 Plain St",
                    "address2": "West Side",
                    "city": "Atlanta",
                    "state": "GA",
                    "zip": "90210",
                    "country": "USA",
                    "company": "Acme Inc."
                }
            },
            "shippingAddress": {
                "address1": "123 Plain St",
                "address2": "West Side",
                "city": "Atlanta",
                "state": "GA",
                "zip": "90210",
                "country": "USA",
                "company": "Acme Inc."
            },
            "level2": {
                "merchantReference": "121231",
                "orderId": "1234567",
                "tax": "10.00",
                "zip": "90210"
            },
            "level3": {
                "merchantVatRegistrationNumber": "1234567",
                "customerVatRegistrationNumber": "1234567",
                "summaryCommodityCode": "ABCD",
                "discountAmount": "30.00",
                "freightAmount": "2.00",
                "dutyAmount": "1.00",
                "destinationZip": "90210",
                "shipFromZip": "30350",
                "destinationCountryCode": "840",
                "vatInvoiceRefNumber": "ABC123",
                "orderDate": "20220125",
                "vatAmount": "3.00",
                "vatRate": "1000",
                "alternateTaxAmount": "0.00",
                "nationalTaxAmount": "0.00"
            },
            "items": [
                {
                    "quantity": "1",
                    "brandName": "ACME",
                    "category": "Electronics",
                    "commodityCode": "123ABC",
                    "description": "Acme Electronics unit",
                    "productCode": "ABC123",
                    "unitOfMeasure": "??",
                    "unitCost": "12.95",
                    "vatAmount": "0.90",
                    "vatRate": "700",
                    "discountAmount": "0.00",
                    "lineItemTotal": "12.95",
                    "alternateTaxId": "987654321054321",
                    "vatType": "1234",
                    "discountCode": "2",
                    "netGrossCode": "1",
                    "extendedItemAmount": "12.95",
                    "debitCreditCode": "2",
                    "discountRate": "500"
                }
            ],
            "trace": {
                "cashier": "A920:0820617507",
                "clientIp": "192.168.0.100",
                "sourceIp": "192.168.0.101",
                "source": "PointConex",
                "gpsLocation": {
                    "latitude": "39.477446",
                    "longitude": "-98.059873",
                    "accuracy": "100"
                },
                "customId": "asdf123",
                "timestamp": "2017-05-08T12:15:29.000Z",
                "tags": [
                    "ACX42342"
                ]
            },
            "status": "APPROVED",
            "id": "000000001861",
            "timestamp": "2026-01-01T00:00:00Z",
            "card": {
                "name": "Jane Smith",
                "brand": "VISA",
                "last4": "1234",
                "expiry": "1230"
            },
            "auth": {
                "code": "OK7805",
                "message": "APPROVED",
                "processorMessage": "APPROVED"
            },
            "amounts": {
                "currency": "USD",
                "total": "27.50",
                "gratuity": "2",
                "cashback": "10.50",
                "surcharge": "3.00",
                "additionalFee": "2.00"
            }
        },
        "idField": "id"
    },
    {
        "entity": "transaction_detail",
        "accessor": "TransactionDetail",
        "op": "update",
        "method": "PATCH",
        "path": "/api/v4/accounts/{accountId}/payments/{transactionId}",
        "args": [
            {
                "name": "account_id",
                "wire": "accountId",
                "value": "120615523104"
            },
            {
                "name": "transaction_id",
                "wire": "transactionId",
                "value": 1861
            }
        ],
        "select": {},
        "headers": [],
        "cookies": [],
        "responseMedia": [
            "application/json"
        ],
        "query": [],
        "queryArgs": [],
        "auth": [
            [
                {
                    "in": "header",
                    "name": "authorization",
                    "scheme": "basic"
                }
            ]
        ],
        "status": 200,
        "sample": {
            "description": "my transaction description",
            "customer": {
                "name": "Jane Smith",
                "email": "jsmith@example.com",
                "phone": 14441234321,
                "billingAddress": {
                    "address1": "123 Plain St",
                    "address2": "West Side",
                    "city": "Atlanta",
                    "state": "GA",
                    "zip": "90210",
                    "country": "USA",
                    "company": "Acme Inc."
                }
            },
            "shippingAddress": {
                "address1": "123 Plain St",
                "address2": "West Side",
                "city": "Atlanta",
                "state": "GA",
                "zip": "90210",
                "country": "USA",
                "company": "Acme Inc."
            },
            "level2": {
                "merchantReference": "121231",
                "orderId": "1234567",
                "tax": "10.00",
                "zip": "90210"
            },
            "level3": {
                "merchantVatRegistrationNumber": "1234567",
                "customerVatRegistrationNumber": "1234567",
                "summaryCommodityCode": "ABCD",
                "discountAmount": "30.00",
                "freightAmount": "2.00",
                "dutyAmount": "1.00",
                "destinationZip": "90210",
                "shipFromZip": "30350",
                "destinationCountryCode": "840",
                "vatInvoiceRefNumber": "ABC123",
                "orderDate": "20220125",
                "vatAmount": "3.00",
                "vatRate": "1000",
                "alternateTaxAmount": "0.00",
                "nationalTaxAmount": "0.00"
            },
            "items": [
                {
                    "quantity": "1",
                    "brandName": "ACME",
                    "category": "Electronics",
                    "commodityCode": "123ABC",
                    "description": "Acme Electronics unit",
                    "productCode": "ABC123",
                    "unitOfMeasure": "??",
                    "unitCost": "12.95",
                    "vatAmount": "0.90",
                    "vatRate": "700",
                    "discountAmount": "0.00",
                    "lineItemTotal": "12.95",
                    "alternateTaxId": "987654321054321",
                    "vatType": "1234",
                    "discountCode": "2",
                    "netGrossCode": "1",
                    "extendedItemAmount": "12.95",
                    "debitCreditCode": "2",
                    "discountRate": "500"
                }
            ],
            "trace": {
                "cashier": "A920:0820617507",
                "clientIp": "192.168.0.100",
                "sourceIp": "192.168.0.101",
                "source": "PointConex",
                "gpsLocation": {
                    "latitude": "39.477446",
                    "longitude": "-98.059873",
                    "accuracy": "100"
                },
                "customId": "asdf123",
                "timestamp": "2017-05-08T12:15:29.000Z",
                "tags": [
                    "ACX42342"
                ]
            },
            "status": "APPROVED",
            "id": "000000001861",
            "timestamp": "2026-01-01T00:00:00Z",
            "card": {
                "name": "Jane Smith",
                "brand": "VISA",
                "last4": "1234",
                "expiry": "1230"
            },
            "auth": {
                "code": "OK7805",
                "message": "APPROVED",
                "processorMessage": "APPROVED"
            },
            "amounts": {
                "currency": "USD",
                "total": "27.50",
                "gratuity": "2",
                "cashback": "10.50",
                "surcharge": "3.00",
                "additionalFee": "2.00"
            }
        },
        "idField": "id"
    },
    {
        "entity": "webhook",
        "accessor": "Webhook",
        "op": "create",
        "method": "POST",
        "path": "/api/v4/accounts/{accountId}/webhooks",
        "args": [
            {
                "name": "account_id",
                "wire": "accountId",
                "value": "120615523104"
            }
        ],
        "select": {},
        "headers": [],
        "cookies": [],
        "responseMedia": [
            "application/json"
        ],
        "query": [],
        "queryArgs": [],
        "auth": [
            [
                {
                    "in": "header",
                    "name": "authorization",
                    "scheme": "basic"
                }
            ]
        ],
        "status": 201,
        "sample": {
            "url": "https://thetiredwindow.com/bfaccountupdate/webhook",
            "event": "ACCOUNT_UPDATER_BATCH_UPDATES",
            "id": "x"
        },
        "idField": "id"
    },
    {
        "entity": "webhook",
        "accessor": "Webhook",
        "op": "list",
        "method": "GET",
        "path": "/api/v4/accounts/{accountId}/webhooks",
        "args": [
            {
                "name": "account_id",
                "wire": "accountId",
                "value": "120615523104"
            }
        ],
        "select": {},
        "headers": [],
        "cookies": [],
        "responseMedia": [
            "application/json"
        ],
        "query": [],
        "queryArgs": [],
        "auth": [
            [
                {
                    "in": "header",
                    "name": "authorization",
                    "scheme": "basic"
                }
            ]
        ],
        "status": 200,
        "sample": [
            {
                "url": "https://thetiredwindow.com/bfaccountupdate/webhook",
                "event": "ACCOUNT_UPDATER_BATCH_UPDATES",
                "id": "x"
            }
        ],
        "idField": "id"
    },
    {
        "entity": "webhook",
        "accessor": "Webhook",
        "op": "load",
        "method": "GET",
        "path": "/api/v4/accounts/{accountId}/webhooks/{webhookID}",
        "args": [
            {
                "name": "account_id",
                "wire": "accountId",
                "value": 120615523104
            },
            {
                "name": "id",
                "wire": "webhookID",
                "value": "wbh_d193148ac2624de7b43a191682a8822f"
            }
        ],
        "select": {},
        "headers": [],
        "cookies": [],
        "responseMedia": [
            "application/json"
        ],
        "query": [],
        "queryArgs": [],
        "auth": [
            [
                {
                    "in": "header",
                    "name": "authorization",
                    "scheme": "basic"
                }
            ]
        ],
        "status": 200,
        "sample": {
            "url": "https://thetiredwindow.com/bfaccountupdate/webhook",
            "event": "ACCOUNT_UPDATER_BATCH_UPDATES",
            "id": "x"
        },
        "idField": "id"
    },
    {
        "entity": "webhook",
        "accessor": "Webhook",
        "op": "remove",
        "method": "DELETE",
        "path": "/api/v4/accounts/{accountId}/webhooks/{webhookID}",
        "args": [
            {
                "name": "account_id",
                "wire": "accountId",
                "value": 120615523104
            },
            {
                "name": "id",
                "wire": "webhookID",
                "value": "wbh_d193148ac2624de7b43a191682a8822f"
            }
        ],
        "select": {},
        "headers": [],
        "cookies": [],
        "query": [],
        "queryArgs": [],
        "auth": [
            [
                {
                    "in": "header",
                    "name": "authorization",
                    "scheme": "basic"
                }
            ]
        ],
        "status": 204,
        "sample": null,
        "idField": "id"
    },
    {
        "entity": "webhook",
        "accessor": "Webhook",
        "op": "update",
        "method": "PATCH",
        "path": "/api/v4/accounts/{accountId}/webhooks/{webhookID}",
        "args": [
            {
                "name": "account_id",
                "wire": "accountId",
                "value": 120615523104
            },
            {
                "name": "id",
                "wire": "webhookID",
                "value": "wbh_d193148ac2624de7b43a191682a8822f"
            }
        ],
        "select": {},
        "headers": [],
        "cookies": [],
        "responseMedia": [
            "application/json"
        ],
        "query": [],
        "queryArgs": [],
        "auth": [
            [
                {
                    "in": "header",
                    "name": "authorization",
                    "scheme": "basic"
                }
            ]
        ],
        "status": 200,
        "sample": {
            "url": "https://thetiredwindow.com/bfaccountupdate/webhook",
            "event": "ACCOUNT_UPDATER_BATCH_UPDATES",
            "id": "x"
        },
        "idField": "id"
    }
];
(0, node_test_1.describe)('definition', () => {
    for (const point of PLAN) {
        (0, node_test_1.test)(point.entity + '.' + point.op + ' ' + point.method + ' ' + point.path, async (t) => {
            const control = (0, utility_1.isControlSkipped)('entityOp', point.entity + '.' + point.op, 'definition');
            if (control.skip) {
                t.skip(control.reason || 'skipped via sdk-test-control.json');
                return;
            }
            await (0, definition_runner_1.runDefinitionPoint)(__1.SDK, point);
        });
    }
});
//# sourceMappingURL=definition.test.js.map