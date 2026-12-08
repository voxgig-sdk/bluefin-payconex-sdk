"use strict";
var __createBinding = (this && this.__createBinding) || (Object.create ? (function(o, m, k, k2) {
    if (k2 === undefined) k2 = k;
    var desc = Object.getOwnPropertyDescriptor(m, k);
    if (!desc || ("get" in desc ? !m.__esModule : desc.writable || desc.configurable)) {
      desc = { enumerable: true, get: function() { return m[k]; } };
    }
    Object.defineProperty(o, k2, desc);
}) : (function(o, m, k, k2) {
    if (k2 === undefined) k2 = k;
    o[k2] = m[k];
}));
var __setModuleDefault = (this && this.__setModuleDefault) || (Object.create ? (function(o, v) {
    Object.defineProperty(o, "default", { enumerable: true, value: v });
}) : function(o, v) {
    o["default"] = v;
});
var __importStar = (this && this.__importStar) || (function () {
    var ownKeys = function(o) {
        ownKeys = Object.getOwnPropertyNames || function (o) {
            var ar = [];
            for (var k in o) if (Object.prototype.hasOwnProperty.call(o, k)) ar[ar.length] = k;
            return ar;
        };
        return ownKeys(o);
    };
    return function (mod) {
        if (mod && mod.__esModule) return mod;
        var result = {};
        if (mod != null) for (var k = ownKeys(mod), i = 0; i < k.length; i++) if (k[i] !== "default") __createBinding(result, mod, k[i]);
        __setModuleDefault(result, mod);
        return result;
    };
})();
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
const node_path_1 = __importDefault(require("node:path"));
const Fs = __importStar(require("node:fs"));
const node_test_1 = require("node:test");
const node_assert_1 = __importDefault(require("node:assert"));
const live_runner_1 = require("../../live-runner");
const live_entity_1 = require("../../live-entity");
const __1 = require("../../..");
const utility_1 = require("../../utility");
(0, utility_1.loadEnvLocal)(__dirname + '/../../../../.env.local');
(0, node_test_1.describe)('ApiKeyEntity', async () => {
    // Per-test live pacing. Delay is read from sdk-test-control.json's
    // `test.live.delayMs`; only sleeps when BLUEFIN_PAYCONEX_TEST_LIVE=TRUE.
    (0, node_test_1.afterEach)((0, utility_1.liveDelay)('BLUEFIN_PAYCONEX_TEST_LIVE'));
    (0, node_test_1.test)('instance', async () => {
        const testsdk = __1.BluefinPayconexSDK.test();
        const ent = testsdk.ApiKey();
        (0, node_assert_1.default)(null != ent);
    });
    (0, node_test_1.test)('validate', async (t) => {
        if (null == __1.config.feature?.validate) {
            t.skip('feature not present in this SDK: validate');
            return;
        }
        const client = __1.BluefinPayconexSDK.test(undefined, { feature: { validate: { active: true } } });
        await node_assert_1.default.rejects(client.ApiKey().list({ "account_id": 1 }), (err) => 'validate_failed' === err.code);
    });
    (0, node_test_1.test)('create-route', async () => {
        const client = __1.BluefinPayconexSDK.test();
        const given = { account_id: "route101" };
        const dflt = __1.BluefinPayconexSDK.test(undefined, { params: given });
        for (const [ent, data] of [[client.ApiKey(given), {}], [client.ApiKey(), given], [dflt.ApiKey(), {}]]) {
            const explain = {};
            await ent.create({ ...data }, { explain });
            for (const val of Object.values(given)) {
                (0, node_assert_1.default)(String(explain.fetchdef?.url).includes(String(val)), String(explain.fetchdef?.url));
            }
        }
    });
    (0, node_test_1.test)('direct-route', async () => {
        const given = { account_id: "route101" };
        const fetchdef = await __1.BluefinPayconexSDK.test(undefined, { params: given })
            .prepare({ path: "/api/v4/accounts/{accountId}/api-keys", method: 'GET' });
        for (const val of Object.values(given)) {
            (0, node_assert_1.default)(String(fetchdef?.url).includes(String(val)), String(fetchdef?.url ?? fetchdef));
        }
    });
    (0, node_test_1.test)('basic', async (t) => {
        const live = 'TRUE' === process.env.BLUEFIN_PAYCONEX_TEST_LIVE;
        for (const op of ['create', 'list', 'update', 'load', 'remove']) {
            if (!live && (0, utility_1.maybeSkipControl)(t, 'entityOp', 'api_key.' + op, live))
                return;
        }
        const setup = basicSetup();
        if (setup.live) {
            return (0, live_entity_1.runLiveEntity)(setup, { "active": true, "alias": { "field": {} }, "fields": { "accounts": { "a": true, "h": "Accounts", "n": "accounts", "r": false, "t": "`$ARRAY`", "key$": "accounts", "index$": 0 }, "enabled": { "a": true, "h": "Enabled", "n": "enabled", "r": false, "sh": "Indicates if the key is enabled.", "t": "`$BOOLEAN`", "key$": "enabled", "index$": 1 }, "expiresAt": { "a": true, "fo": "date-time", "h": "Expires At", "n": "expiresAt", "r": false, "sh": "Timestamp at which point this API Key will expire.", "t": "`$STRING`", "key$": "expiresAt", "index$": 2 }, "expiresIn": { "a": true, "h": "Expires In", "n": "expiresIn", "r": false, "sh": "How long this key should live for.", "t": "`$STRING`", "key$": "expiresIn", "index$": 3 }, "id": { "a": true, "h": "Id", "n": "id", "r": false, "sh": "The ID of this APIKey", "t": "`$STRING`", "key$": "id", "index$": 4 }, "label": { "a": true, "h": "Label", "n": "label", "op": { "create": { "req": true, "type": "`$STRING`" } }, "r": false, "sh": "A word or short phrase that describes an API Key.", "t": "`$STRING`", "key$": "label", "index$": 5 }, "methods": { "a": true, "h": "Methods", "n": "methods", "r": false, "t": "`$ARRAY`", "key$": "methods", "index$": 6 }, "scopes": { "a": true, "h": "Scopes", "n": "scopes", "op": { "create": { "req": true, "type": "`$ARRAY`" } }, "r": false, "t": "`$ARRAY`", "key$": "scopes", "index$": 7 }, "secret": { "a": true, "h": "Secret", "n": "secret", "r": false, "sh": "Secret Key.", "t": "`$STRING`", "key$": "secret", "index$": 8 } }, "id": { "field": "id", "name": "id" }, "name": "api_key", "op": { "create": { "input": "data", "name": "create", "points": [{ "a": true, "bf": ["accounts", "enabled", "expiresAt", "expiresIn", "label", "methods", "scopes"], "co": { "id": "POST /api/v4/accounts/{accountId}/api-keys", "source": "openapi3", "version": 2 }, "g": { "params": [{ "a": true, "ex": "120615523104", "k": "param", "n": "account_id", "or": "accountId", "r": true, "t": "`$STRING`", "index$": 0 }] }, "k": "http", "m": "POST", "o": "/api/v4/accounts/{accountId}/api-keys", "q": { "exist": ["account_id"] }, "r": { "param": { "accountId": "account_id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "api" }, { "lit": "v4" }, { "lit": "accounts" }, { "var": "account_id" }, { "lit": "api-keys" }], "t": { "req": { "accounts": "`reqdata.account`", "enabled": "`reqdata.enabled`", "expiresAt": "`reqdata.expires_at`", "expiresIn": "`reqdata.expires_in`", "label": "`reqdata.label`", "methods": "`reqdata.method`", "scopes": "`reqdata.scope`" }, "res": "`body`" }, "index$": 0 }], "key$": "create" }, "list": { "input": "data", "name": "list", "points": [{ "a": true, "co": { "id": "GET /api/v4/accounts/{accountId}/api-keys", "source": "openapi3", "version": 2 }, "g": { "params": [{ "a": true, "ex": 180000027666, "k": "param", "n": "account_id", "or": "accountId", "r": true, "t": "`$STRING`", "index$": 0 }], "query": [{ "a": true, "ex": 25, "explode": true, "k": "query", "n": "limit", "or": "limit", "r": false, "style": "form", "t": "`$INTEGER`", "index$": 0 }, { "a": true, "ex": 5, "explode": true, "k": "query", "n": "page", "or": "page", "r": false, "style": "form", "t": "`$INTEGER`", "index$": 1 }, { "a": true, "ex": "words to search", "explode": true, "k": "query", "n": "query", "or": "query", "r": false, "style": "form", "t": "`$STRING`", "index$": 2 }] }, "k": "http", "m": "GET", "o": "/api/v4/accounts/{accountId}/api-keys", "q": { "exist": ["account_id"] }, "r": { "param": { "accountId": "account_id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "api" }, { "lit": "v4" }, { "lit": "accounts" }, { "var": "account_id" }, { "lit": "api-keys" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 0 }], "key$": "list" }, "load": { "input": "data", "name": "load", "points": [{ "a": true, "co": { "id": "GET /api/v4/accounts/{accountId}/api-keys/{resourceId}", "source": "openapi3", "version": 2 }, "g": { "params": [{ "a": true, "ex": 180000027666, "k": "param", "n": "account_id", "or": "accountId", "r": true, "t": "`$STRING`", "index$": 0 }, { "a": true, "ex": "api_d193148ac2624de7b43a191682a8822f", "k": "param", "n": "id", "or": "resourceId", "r": true, "t": "`$STRING`", "index$": 1 }] }, "k": "http", "m": "GET", "o": "/api/v4/accounts/{accountId}/api-keys/{resourceId}", "q": { "exist": ["account_id", "id"] }, "r": { "param": { "accountId": "account_id", "resourceId": "id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "api" }, { "lit": "v4" }, { "lit": "accounts" }, { "var": "account_id" }, { "lit": "api-keys" }, { "var": "id" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 0 }], "key$": "load" }, "remove": { "input": "data", "name": "remove", "points": [{ "a": true, "co": { "id": "DELETE /api/v4/accounts/{accountId}/api-keys/{resourceId}", "source": "openapi3", "version": 2 }, "g": { "params": [{ "a": true, "ex": 180000027666, "k": "param", "n": "account_id", "or": "accountId", "r": true, "t": "`$STRING`", "index$": 0 }, { "a": true, "ex": "api_d193148ac2624de7b43a191682a8822f", "k": "param", "n": "id", "or": "resourceId", "r": true, "t": "`$STRING`", "index$": 1 }] }, "k": "http", "m": "DELETE", "o": "/api/v4/accounts/{accountId}/api-keys/{resourceId}", "q": { "exist": ["account_id", "id"] }, "r": { "param": { "accountId": "account_id", "resourceId": "id" } }, "s": [{ "lit": "api" }, { "lit": "v4" }, { "lit": "accounts" }, { "var": "account_id" }, { "lit": "api-keys" }, { "var": "id" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 0 }], "key$": "remove" }, "update": { "input": "data", "name": "update", "points": [{ "a": true, "bf": ["accounts", "enabled", "expiresAt", "expiresIn", "label", "methods", "scopes"], "co": { "id": "PATCH /api/v4/accounts/{accountId}/api-keys/{resourceId}", "source": "openapi3", "version": 2 }, "g": { "params": [{ "a": true, "ex": 180000027666, "k": "param", "n": "account_id", "or": "accountId", "r": true, "t": "`$STRING`", "index$": 0 }, { "a": true, "ex": "api_d193148ac2624de7b43a191682a8822f", "k": "param", "n": "id", "or": "resourceId", "r": true, "t": "`$STRING`", "index$": 1 }] }, "k": "http", "m": "PATCH", "o": "/api/v4/accounts/{accountId}/api-keys/{resourceId}", "q": { "exist": ["account_id", "id"] }, "r": { "param": { "accountId": "account_id", "resourceId": "id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "api" }, { "lit": "v4" }, { "lit": "accounts" }, { "var": "account_id" }, { "lit": "api-keys" }, { "var": "id" }], "t": { "req": { "accounts": "`reqdata.account`", "enabled": "`reqdata.enabled`", "expiresAt": "`reqdata.expires_at`", "expiresIn": "`reqdata.expires_in`", "label": "`reqdata.label`", "methods": "`reqdata.method`", "scopes": "`reqdata.scope`" }, "res": "`body`" }, "index$": 0 }], "key$": "update" } }, "relations": { "ancestors": [["$.main.kit.entity.account"]] }, "key$": "api_key", "fact": { "desc": { "cell": "", "code": "", "codecell": "", "flat": "", "inline": "", "label": "", "link": "", "raw": "", "text": "", "vendor": true } }, "name__orig": "api_key", "Name": "ApiKey", "name_": "api_key", "name-": "api-key", "NAME": "API_KEY", "index$": 4 }, { "active": true, "entity": "api_key", "key$": "BasicApiKeyFlow", "kind": "basic", "name": "BasicApiKeyFlow", "param": {}, "step": [{ "a": true, "d": {}, "i": { "ref": "api_key_ref01" }, "m": { "account_id": "account01" }, "o": "create", "s": [], "v": [], "index$": 0 }, { "a": true, "d": {}, "i": {}, "m": { "account_id": "account01" }, "o": "list", "s": [], "v": [{ "apply": "ItemExists", "def": { "ref": "api_key_ref01" } }], "index$": 1 }, { "a": true, "d": { "account_id": "account01" }, "i": { "ref": "api_key_ref01", "srcdatavar": "api_key_ref01_data", "suffix": "_up0", "textfield": "expiresAt" }, "m": {}, "o": "update", "s": [{ "apply": "TextFieldMark", "def": { "mark": "Mark01-api_key_ref01" } }], "v": [], "index$": 2 }, { "a": true, "d": {}, "i": { "ref": "api_key_ref01", "srcdatavar": "api_key_ref01_data", "suffix": "_dt0" }, "m": { "account_id": "account01", "id": "api_key01" }, "o": "load", "s": [], "v": [{ "apply": "TextFieldMark", "def": { "mark": "Mark01-api_key_ref01" } }], "index$": 3, "route": "GET /api/v4/accounts/{accountId}/api-keys/{resourceId}", "record": {} }, { "a": true, "d": {}, "i": { "ref": "api_key_ref01", "suffix": "_rm0" }, "m": { "account_id": "account01", "id": "api_key01" }, "o": "remove", "s": [], "v": [], "index$": 4 }, { "a": true, "d": {}, "i": { "suffix": "_rt0" }, "m": { "account_id": "account01" }, "o": "list", "s": [], "v": [{ "apply": "ItemNotExists", "def": { "ref": "api_key_ref01" } }], "index$": 5 }] }, 'ApiKey', { "POST /api/v4/accounts/{accountId}/api-keys": { "protocol": "http", "requestBody": { "required": true, "description": "Create API Key Body", "content": { "application/json": { "schema": { "required": ["label", "scopes"], "type": "object", "properties": { "label": { "pattern": "^[0-9a-zA-z-_\\s]{3,100}$", "type": "string", "description": "A word or short phrase that describes an API Key.", "example": "Test server key", "key$": "label" }, "methods": { "type": "array", "items": { "type": "string", "enum": ["HMAC", "BASIC", "ALL"] }, "key$": "methods" }, "accounts": { "type": "array", "items": { "pattern": "^\\d{12}$", "type": "string", "description": "List of sub accounts this key can be used on.", "example": "120615523104" }, "key$": "accounts" }, "scopes": { "type": "array", "items": { "type": "string", "description": "\n| **Scope**                              | **Description**                                    |\n|---------------------------------------|------------------------------------|\n| `pcx:account_updater:results:read`     |View Account Updater results                        |\n| `pcx:account_updater:schedules:create` |Create an Account Updater Schedule                  |\n| `pcx:account_updater:schedules:delete` |Delete an Account Updater Schedule                  |\n| `pcx:account_updater:schedules:patch`  |Update an Account Updater Schedule                  |\n| `pcx:account_updater:schedules:post`   |Add data to Account Updater Schedule                |\n| `pcx:api_key:*`                        |Perform all API Key actions                         |\n| `pcx:api_key:create`                   |Create API Key                                      |\n| `pcx:api_key:delete`                   |Delete API Key                                      |\n| `pcx:api_key:read`                     |View API Key settings                               |\n| `pcx:api_key:update`                   |Update API Key settings                             |\n| `pcx:apple_pay:*`                      |Perform all Apple Pay actions                       |\n| `pcx:apple_pay:account:*`              |Perform all actions on Apple Pay Accounts           |\n| `pcx:apple_pay:account:create`         |Create an Apple Pay Account                         |\n| `pcx:apple_pay:account:view`           |View an Apple Pay Account settings                  |\n| `pcx:apple_pay:session:get`            |Fetch an ApplePay session                           |\n| `pcx:dynamic_descriptors:*`            |Perform all Dynamic Descriptor actions              |\n| `pcx:dynamic_descriptors:create`       |Create a Dynamic Descriptor                         |\n| `pcx:dynamic_descriptors:delete`       |Delete a Dynamic Descriptor                         |\n| `pcx:dynamic_descriptors:read`         |View a Dynamic Descriptor details                   |\n| `pcx:dynamic_descriptors:update`       |Update a Dynamic Descriptor                         |\n| `pcx:iframe:*`                         |Perform all secure iframe checkout related actions  |\n| `pcx:iframe:create`                    |Create a secure iframe checkout                     |\n| `pcx:iframe:delete`                    |Delete a secure iframe checkout                     |\n| `pcx:iframe:instance:*`                |Perform all secure iframe checkout instance actions |\n| `pcx:iframe:instance:create`           |Create a secure iframe checkout instance            |\n| `pcx:iframe:instance:read`             |View a secure iframe checkout instance details      |\n| `pcx:iframe:read`                      |View a secure iframe checkout details               |\n| `pcx:iframe:update`                    |Update a secure iframe checkout settings            |\n| `pcx:payments:*`                       |Perform all Payment related actions                 |\n| `pcx:payments:create`                  |Initialize a Payment                                |\n| `pcx:payments:read`                    |View Payment Details                                |\n| `pcx:payments:update`                  |Update a Payment                                    |\n| `pcx:webhooks:*`                       |Perform all Webhook related actions                 |\n| `pcx:webhooks:create`                  |Create a Webhook                                    |\n| `pcx:webhooks:delete`                  |Delete a Webhook                                    |\n| `pcx:webhooks:read`                    |View Webhook details                                |\n| `pcx:webhooks:update`                  |Update a Webhook                                    |\n", "enum": ["pcx:account_updater:results:read", "pcx:account_updater:schedules:create", "pcx:account_updater:schedules:delete", "pcx:account_updater:schedules:patch", "pcx:account_updater:schedules:post", "pcx:api_key:*", "pcx:api_key:create", "pcx:api_key:delete", "pcx:api_key:read", "pcx:api_key:update", "pcx:apple_pay:*", "pcx:apple_pay:account:*", "pcx:apple_pay:account:create", "pcx:apple_pay:account:view", "pcx:apple_pay:session:get", "pcx:dynamic_descriptors:*", "pcx:dynamic_descriptors:create", "pcx:dynamic_descriptors:delete", "pcx:dynamic_descriptors:read", "pcx:dynamic_descriptors:update", "pcx:iframe:*", "pcx:iframe:create", "pcx:iframe:delete", "pcx:iframe:instance:*", "pcx:iframe:instance:create", "pcx:iframe:instance:read", "pcx:iframe:read", "pcx:iframe:update", "pcx:payments:*", "pcx:payments:create", "pcx:payments:read", "pcx:payments:update", "pcx:webhooks:*", "pcx:webhooks:create", "pcx:webhooks:delete", "pcx:webhooks:read", "pcx:webhooks:update"], "x-ref": "#/components/schemas/APIKeyScopes" }, "key$": "scopes" }, "expiresIn": { "pattern": "[\\d]* (second[s]?|minute[s]?||hour[s]?|day[s]?|week[s]?|month[s]?|year[s])", "type": "string", "description": "How long this key should live for. (not used if the expiresAt param is provided)", "example": "1 hour", "key$": "expiresIn" }, "expiresAt": { "type": "string", "description": "Timestamp at which point this API Key will expire. Note that this field takes precedence over the expiresIn field.", "format": "date-time", "nullable": true, "key$": "expiresAt" }, "enabled": { "type": "boolean", "description": "Indicates if the key is enabled.", "example": true, "key$": "enabled" } }, "additionalProperties": false, "x-ref": "#/components/schemas/CreateApiKeyRequest" } } } }, "parameters": [{ "name": "accountId", "in": "path", "required": true, "schema": { "type": "string", "example": "120615523104", "pattern": "^\\d{12}$" }, "index$": 0 }] }, "GET /api/v4/accounts/{accountId}/api-keys": { "protocol": "http", "parameters": [{ "name": "accountId", "in": "path", "description": "Numeric ID of the account", "required": true, "schema": { "pattern": "^\\d{12}$", "type": "string" }, "example": 180000027666, "x-ref": "#/components/parameters/AccountId", "index$": 0 }, { "name": "page", "in": "query", "description": "The page number for the paginator.", "required": false, "schema": { "type": "integer", "default": 1 }, "example": 5, "x-ref": "#/components/parameters/SearchPage", "index$": 1 }, { "name": "limit", "in": "query", "description": "The number of descriptors to return in the response.", "required": false, "schema": { "type": "integer", "default": 100 }, "example": 25, "x-ref": "#/components/parameters/SearchLimit", "index$": 2 }, { "name": "query", "in": "query", "description": "A query parameter that filters the list of accounts. It performs matches against the \"name\" and \"descriptor\" values.", "required": false, "schema": { "type": "string", "nullable": true }, "example": "words to search", "x-ref": "#/components/parameters/SearchQuery", "index$": 3 }] }, "GET /api/v4/accounts/{accountId}/api-keys/{resourceId}": { "protocol": "http", "parameters": [{ "name": "accountId", "in": "path", "description": "Numeric ID of the account", "required": true, "schema": { "pattern": "^\\d{12}$", "type": "string" }, "example": 180000027666, "x-ref": "#/components/parameters/AccountId", "index$": 0 }, { "name": "resourceId", "required": true, "in": "path", "schema": { "type": "string", "maxLength": 40, "pattern": "^api_[a-z-0-9]{32}$" }, "description": "The alphanumeric reference for the specific object", "example": "api_d193148ac2624de7b43a191682a8822f", "x-ref": "#/components/parameters/ApiKeyId", "index$": 1 }] }, "DELETE /api/v4/accounts/{accountId}/api-keys/{resourceId}": { "protocol": "http", "parameters": [{ "name": "accountId", "in": "path", "description": "Numeric ID of the account", "required": true, "schema": { "pattern": "^\\d{12}$", "type": "string" }, "example": 180000027666, "x-ref": "#/components/parameters/AccountId", "index$": 0 }, { "name": "resourceId", "required": true, "in": "path", "schema": { "type": "string", "maxLength": 40, "pattern": "^api_[a-z-0-9]{32}$" }, "description": "The alphanumeric reference for the specific object", "example": "api_d193148ac2624de7b43a191682a8822f", "x-ref": "#/components/parameters/ApiKeyId", "index$": 1 }] }, "PATCH /api/v4/accounts/{accountId}/api-keys/{resourceId}": { "protocol": "http", "requestBody": { "description": "The details to be patched.", "required": true, "content": { "application/json": { "schema": { "type": "object", "properties": { "label": { "pattern": "^[0-9a-zA-z-_\\s]{3,100}$", "type": "string", "description": "A word or short phrase that describes an API Key.", "example": "Test server key", "key$": "label" }, "methods": { "type": "array", "items": { "type": "string", "enum": ["HMAC", "BASIC", "ALL"] }, "key$": "methods" }, "accounts": { "type": "array", "items": { "pattern": "^\\d{12}$", "type": "string", "description": "List of sub accounts this key can be used on.", "example": "120615523104" }, "key$": "accounts" }, "scopes": { "type": "array", "items": { "type": "string", "description": "\n| **Scope**                              | **Description**                                    |\n|---------------------------------------|------------------------------------|\n| `pcx:account_updater:results:read`     |View Account Updater results                        |\n| `pcx:account_updater:schedules:create` |Create an Account Updater Schedule                  |\n| `pcx:account_updater:schedules:delete` |Delete an Account Updater Schedule                  |\n| `pcx:account_updater:schedules:patch`  |Update an Account Updater Schedule                  |\n| `pcx:account_updater:schedules:post`   |Add data to Account Updater Schedule                |\n| `pcx:api_key:*`                        |Perform all API Key actions                         |\n| `pcx:api_key:create`                   |Create API Key                                      |\n| `pcx:api_key:delete`                   |Delete API Key                                      |\n| `pcx:api_key:read`                     |View API Key settings                               |\n| `pcx:api_key:update`                   |Update API Key settings                             |\n| `pcx:apple_pay:*`                      |Perform all Apple Pay actions                       |\n| `pcx:apple_pay:account:*`              |Perform all actions on Apple Pay Accounts           |\n| `pcx:apple_pay:account:create`         |Create an Apple Pay Account                         |\n| `pcx:apple_pay:account:view`           |View an Apple Pay Account settings                  |\n| `pcx:apple_pay:session:get`            |Fetch an ApplePay session                           |\n| `pcx:dynamic_descriptors:*`            |Perform all Dynamic Descriptor actions              |\n| `pcx:dynamic_descriptors:create`       |Create a Dynamic Descriptor                         |\n| `pcx:dynamic_descriptors:delete`       |Delete a Dynamic Descriptor                         |\n| `pcx:dynamic_descriptors:read`         |View a Dynamic Descriptor details                   |\n| `pcx:dynamic_descriptors:update`       |Update a Dynamic Descriptor                         |\n| `pcx:iframe:*`                         |Perform all secure iframe checkout related actions  |\n| `pcx:iframe:create`                    |Create a secure iframe checkout                     |\n| `pcx:iframe:delete`                    |Delete a secure iframe checkout                     |\n| `pcx:iframe:instance:*`                |Perform all secure iframe checkout instance actions |\n| `pcx:iframe:instance:create`           |Create a secure iframe checkout instance            |\n| `pcx:iframe:instance:read`             |View a secure iframe checkout instance details      |\n| `pcx:iframe:read`                      |View a secure iframe checkout details               |\n| `pcx:iframe:update`                    |Update a secure iframe checkout settings            |\n| `pcx:payments:*`                       |Perform all Payment related actions                 |\n| `pcx:payments:create`                  |Initialize a Payment                                |\n| `pcx:payments:read`                    |View Payment Details                                |\n| `pcx:payments:update`                  |Update a Payment                                    |\n| `pcx:webhooks:*`                       |Perform all Webhook related actions                 |\n| `pcx:webhooks:create`                  |Create a Webhook                                    |\n| `pcx:webhooks:delete`                  |Delete a Webhook                                    |\n| `pcx:webhooks:read`                    |View Webhook details                                |\n| `pcx:webhooks:update`                  |Update a Webhook                                    |\n", "enum": ["pcx:account_updater:results:read", "pcx:account_updater:schedules:create", "pcx:account_updater:schedules:delete", "pcx:account_updater:schedules:patch", "pcx:account_updater:schedules:post", "pcx:api_key:*", "pcx:api_key:create", "pcx:api_key:delete", "pcx:api_key:read", "pcx:api_key:update", "pcx:apple_pay:*", "pcx:apple_pay:account:*", "pcx:apple_pay:account:create", "pcx:apple_pay:account:view", "pcx:apple_pay:session:get", "pcx:dynamic_descriptors:*", "pcx:dynamic_descriptors:create", "pcx:dynamic_descriptors:delete", "pcx:dynamic_descriptors:read", "pcx:dynamic_descriptors:update", "pcx:iframe:*", "pcx:iframe:create", "pcx:iframe:delete", "pcx:iframe:instance:*", "pcx:iframe:instance:create", "pcx:iframe:instance:read", "pcx:iframe:read", "pcx:iframe:update", "pcx:payments:*", "pcx:payments:create", "pcx:payments:read", "pcx:payments:update", "pcx:webhooks:*", "pcx:webhooks:create", "pcx:webhooks:delete", "pcx:webhooks:read", "pcx:webhooks:update"], "x-ref": "#/components/schemas/APIKeyScopes" }, "key$": "scopes" }, "expiresAt": { "type": "string", "description": "Timestamp at which point this API Key will expire. Note that this field takes precedence over the expiresIn field.", "format": "date-time", "nullable": true, "key$": "expiresAt" }, "expiresIn": { "pattern": "[\\d]* (second[s]?|minute[s]?||hour[s]?|day[s]?|week[s]?|month[s]?|year[s])", "type": "string", "description": "How long this key should live for. (not used if the expiresAt param is provided)", "example": "1 hour", "key$": "expiresIn" }, "enabled": { "type": "boolean", "description": "Indicates if the key is enabled.", "example": true, "key$": "enabled" } }, "additionalProperties": false, "x-ref": "#/components/schemas/UpdateApiKeyRequest" } } } }, "parameters": [{ "name": "accountId", "in": "path", "description": "Numeric ID of the account", "required": true, "schema": { "pattern": "^\\d{12}$", "type": "string" }, "example": 180000027666, "x-ref": "#/components/parameters/AccountId", "index$": 0 }, { "name": "resourceId", "required": true, "in": "path", "schema": { "type": "string", "maxLength": 40, "pattern": "^api_[a-z-0-9]{32}$" }, "description": "The alphanumeric reference for the specific object", "example": "api_d193148ac2624de7b43a191682a8822f", "x-ref": "#/components/parameters/ApiKeyId", "index$": 1 }] } }, { strict: LIVE_STRICT, t }, 'TRUE' === process.env.VOXGIG_GETONLY_GUARD ? { "api_key.create.0": "GET-only live run: needs POST /api/v4/accounts/{accountId}/api-keys", "api_key.update.2": "GET-only live run: needs PATCH /api/v4/accounts/{accountId}/api-keys/{resourceId}", "api_key.remove.4": "GET-only live run: needs DELETE /api/v4/accounts/{accountId}/api-keys/{resourceId}", "api_key.list.5": "GET-only live run: checks a removal this run does not make" } : {});
        }
        const client = setup.client;
        const struct = setup.struct;
        const isempty = struct.isempty;
        const select = struct.select;
        // CREATE
        const api_key_ref01_ent = client.ApiKey();
        let api_key_ref01_data = setup.data.new.api_key['api_key_ref01'];
        api_key_ref01_data['account_id'] = setup.idmap['account01'];
        api_key_ref01_data = (await api_key_ref01_ent.create(api_key_ref01_data)).data();
        (0, node_assert_1.default)(null != api_key_ref01_data.id);
        // LIST
        const api_key_ref01_match = {};
        api_key_ref01_match['account_id'] = setup.idmap['account01'];
        const api_key_ref01_list = (await api_key_ref01_ent.list(api_key_ref01_match)).map((e) => e.data());
        (0, node_assert_1.default)(!isempty(select(api_key_ref01_list, { id: api_key_ref01_data.id })));
        // UPDATE
        const api_key_ref01_data_up0 = {};
        api_key_ref01_data_up0.id = api_key_ref01_data.id;
        api_key_ref01_data_up0['account_id'] = setup.idmap['account_id'] ?? setup.idmap['account01'];
        const api_key_ref01_markdef_up0 = { name: 'expiresAt', value: 'Mark01-api_key_ref01_' + setup.now };
        api_key_ref01_data_up0[api_key_ref01_markdef_up0.name] = api_key_ref01_markdef_up0.value;
        const api_key_ref01_resdata_up0 = (await api_key_ref01_ent.update(api_key_ref01_data_up0)).data();
        (0, node_assert_1.default)(api_key_ref01_resdata_up0.id === api_key_ref01_data_up0.id);
        (0, node_assert_1.default)(api_key_ref01_resdata_up0[api_key_ref01_markdef_up0.name] === api_key_ref01_markdef_up0.value);
        // LOAD
        const api_key_ref01_match_dt0 = {};
        api_key_ref01_match_dt0.id = api_key_ref01_data.id;
        api_key_ref01_match_dt0['account_id'] = setup.idmap['account_id'] ?? setup.idmap['account01'];
        const api_key_ref01_data_dt0 = (await api_key_ref01_ent.load(api_key_ref01_match_dt0)).data();
        (0, node_assert_1.default)(api_key_ref01_data_dt0.id === api_key_ref01_data.id);
        // REMOVE
        const api_key_ref01_match_rm0 = { id: api_key_ref01_data.id };
        api_key_ref01_match_rm0['account_id'] = setup.idmap['account_id'] ?? setup.idmap['account01'];
        await api_key_ref01_ent.remove(api_key_ref01_match_rm0);
        // LIST
        const api_key_ref01_match_rt0 = {};
        api_key_ref01_match_rt0['account_id'] = setup.idmap['account01'];
        const api_key_ref01_list_rt0 = (await api_key_ref01_ent.list(api_key_ref01_match_rt0)).map((e) => e.data());
        (0, node_assert_1.default)(isempty(select(api_key_ref01_list_rt0, { id: api_key_ref01_data.id })));
    });
    // <[SLOT:file]>
});
// main.kit.test.live.strict is true (the default is true): a live
// request that fails, or a live test missing an input it needs,
// fails the test.
// An account with no record for a test to read skips it either way.
const LIVE_STRICT = true;
function basicSetup(extra) {
    // TODO: fix test def options
    const options = {}; // null
    // TODO: needs test utility to resolve path
    const entityDataFile = node_path_1.default.resolve(__dirname, '../../../../.sdk/test/entity/api_key/ApiKeyTestData.json');
    // TODO: file ready util needed?
    const entityDataSource = Fs.readFileSync(entityDataFile).toString('utf8');
    // TODO: need a xlang JSON parse utility in voxgig/struct with better error msgs
    const entityData = JSON.parse(entityDataSource);
    options.entity = entityData.existing;
    let client = __1.BluefinPayconexSDK.test(options, extra);
    const struct = client.utility().struct;
    const merge = struct.merge;
    const transform = struct.transform;
    let idmap = transform(['api_key01', 'api_key02', 'api_key03', 'account01', 'account02', 'account03'], {
        '`$PACK`': ['', {
                '`$KEY`': '`$COPY`',
                '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
            }]
    });
    const env = (0, utility_1.envOverride)({
        'BLUEFIN_PAYCONEX_TEST_API_KEY_ENTID': idmap,
        'BLUEFIN_PAYCONEX_TEST_LIVE': 'FALSE',
        'BLUEFIN_PAYCONEX_TEST_EXPLAIN': 'FALSE',
        'BLUEFIN_PAYCONEX_APIKEY': '',
        'BLUEFIN_PAYCONEX_SECRET': '',
    });
    idmap = env['BLUEFIN_PAYCONEX_TEST_API_KEY_ENTID'];
    const live = 'TRUE' === env.BLUEFIN_PAYCONEX_TEST_LIVE;
    const transport = (0, live_runner_1.createLiveTransport)();
    if (live) {
        const rawIds = process.env['BLUEFIN_PAYCONEX_TEST_API_KEY_ENTID'];
        idmap = rawIds && rawIds.trim() ? JSON.parse(rawIds) : {};
        if (!idmap || Array.isArray(idmap) || typeof idmap !== 'object') {
            throw new Error('Live ENTID must be a JSON object');
        }
        client = new __1.BluefinPayconexSDK(merge([
            // FIRST, so the generated fields below win: sdk-test-control.json's
            // test.client.options adds to the live client, it does not redirect it.
            (0, utility_1.liveClientOptions)(),
            {
                apikey: env.BLUEFIN_PAYCONEX_APIKEY,
                secret: env.BLUEFIN_PAYCONEX_SECRET,
            },
            // 'extra || {}', not a bare 'extra': struct.merge returns UNDEFINED when the
            // last entry is undefined, and basicSetup is normally called with no
            // argument at all - so a bare 'extra' silently discarded the apikey
            // and server values above and handed the SDK undefined. Harmless
            // while there was nothing in that object; not harmless now.
            extra || {},
            { system: { fetch: transport.fetch } }
        ]));
    }
    const setup = {
        idmap,
        env,
        options,
        client,
        struct,
        data: entityData,
        explain: 'TRUE' === env.BLUEFIN_PAYCONEX_TEST_EXPLAIN,
        live,
        transport,
        now: Date.now(),
    };
    return setup;
}
//# sourceMappingURL=ApiKeyEntity.test.js.map