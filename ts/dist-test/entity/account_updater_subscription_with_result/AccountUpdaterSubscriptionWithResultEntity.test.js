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
(0, utility_1.loadEnvLocal)(__dirname + '/../../../.env.local');
(0, node_test_1.describe)('AccountUpdaterSubscriptionWithResultEntity', async () => {
    // Per-test live pacing. Delay is read from sdk-test-control.json's
    // `test.live.delayMs`; only sleeps when BLUEFIN_PAYCONEX_TEST_LIVE=TRUE.
    (0, node_test_1.afterEach)((0, utility_1.liveDelay)('BLUEFIN_PAYCONEX_TEST_LIVE'));
    (0, node_test_1.test)('instance', async () => {
        const testsdk = __1.BluefinPayconexSDK.test();
        const ent = testsdk.AccountUpdaterSubscriptionWithResult();
        (0, node_assert_1.default)(null != ent);
    });
    (0, node_test_1.test)('validate', async (t) => {
        if (null == __1.config.feature?.validate) {
            t.skip('feature not present in this SDK: validate');
            return;
        }
        const client = __1.BluefinPayconexSDK.test(undefined, { feature: { validate: { active: true } } });
        await node_assert_1.default.rejects(client.AccountUpdaterSubscriptionWithResult().load({ "account_id": 1, "subscription_id": "x" }), (err) => 'validate_failed' === err.code);
    });
    (0, node_test_1.test)('basic', async (t) => {
        const live = 'TRUE' === process.env.BLUEFIN_PAYCONEX_TEST_LIVE;
        for (const op of ['create', 'update', 'load']) {
            if (!live && (0, utility_1.maybeSkipControl)(t, 'entityOp', 'account_updater_subscription_with_result.' + op, live))
                return;
        }
        const setup = basicSetup();
        if (setup.live) {
            return (0, live_entity_1.runLiveEntity)(setup, { "active": true, "alias": { "field": {} }, "fields": { "account_updater_pan_updates": { "a": true, "h": "Account Updater Pan Updates", "n": "account_updater_pan_updates", "r": false, "sh": "Details about the subscription to create", "t": "`$ARRAY`", "key$": "account_updater_pan_updates", "index$": 0 }, "account_updater_shieldconex_updates": { "a": true, "h": "Account Updater Shieldconex Updates", "n": "account_updater_shieldconex_updates", "r": false, "sh": "Details about the records to add to the existing subscription", "t": "`$ARRAY`", "key$": "account_updater_shieldconex_updates", "index$": 1 }, "account_updater_token_updates": { "a": true, "h": "Account Updater Token Updates", "n": "account_updater_token_updates", "r": false, "sh": "Details about the subscription to create", "t": "`$ARRAY`", "key$": "account_updater_token_updates", "index$": 2 }, "createdAt": { "a": true, "fo": "date-time", "h": "Created At", "n": "createdAt", "r": false, "sh": "When this schedule was created", "t": "`$STRING`", "key$": "createdAt", "index$": 3 }, "enabled": { "a": true, "h": "Enabled", "n": "enabled", "r": false, "sh": "Whether this schedule is enabled or not", "t": "`$BOOLEAN`", "key$": "enabled", "index$": 4 }, "id": { "a": true, "h": "Id", "n": "id", "r": false, "sh": "The ID of the schedule", "t": "`$STRING`", "key$": "id", "index$": 5 }, "periodDate": { "a": true, "fo": "date", "h": "Period Date", "n": "periodDate", "r": false, "sh": "The date that should be used to calculate when a schedule should run", "t": "`$STRING`", "key$": "periodDate", "index$": 6 }, "periodId": { "a": true, "h": "Period Id", "n": "periodId", "r": false, "sh": "How often a specified action should happen.", "t": "`$STRING`", "key$": "periodId", "index$": 7 }, "records": { "a": true, "h": "Records", "n": "records", "r": false, "t": "`$ARRAY`", "key$": "records", "index$": 8 }, "responseFormat": { "a": true, "h": "Response Format", "n": "responseFormat", "r": false, "sh": "The formats that an Account Updater schedule can be created with, and that the values can be returned in.", "t": "`$STRING`", "key$": "responseFormat", "index$": 9 }, "templateRef": { "a": true, "h": "Template Ref", "n": "templateRef", "r": false, "sh": "The ShieldConex template reference", "t": "`$STRING`", "key$": "templateRef", "index$": 10 }, "updatedAt": { "a": true, "fo": "date-time", "h": "Updated At", "n": "updatedAt", "r": false, "sh": "When this record was last updated", "t": "`$STRING`", "key$": "updatedAt", "index$": 11 } }, "id": { "field": "id", "name": "id" }, "name": "account_updater_subscription_with_result", "op": { "create": { "input": "data", "name": "create", "points": [{ "a": true, "bf": ["account_updater_pan_updates"], "co": { "id": "POST /api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/pan", "source": "openapi3", "version": 2 }, "g": { "params": [{ "a": true, "ex": 120615523104, "k": "param", "n": "account_id", "or": "account", "r": true, "t": "`$STRING`", "index$": 0 }, { "a": true, "ex": "css_42ffe2fd59e74d719970f1c966430323", "k": "param", "n": "subscription_id", "or": "subscriptionId", "r": true, "t": "`$STRING`", "index$": 1 }] }, "k": "http", "m": "POST", "o": "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/pan", "q": { "exist": ["account_id", "account_updater_pan_updates", "subscription_id"] }, "r": { "param": { "account": "account_id", "subscriptionId": "subscription_id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "api" }, { "lit": "v4" }, { "lit": "accounts" }, { "var": "account_id" }, { "lit": "account-updater" }, { "lit": "subscriptions" }, { "var": "subscription_id" }, { "lit": "pan" }], "t": { "req": "`reqdata.account_updater_pan_updates`", "res": "`body`" }, "index$": 0 }, { "a": true, "bf": ["account_updater_shieldconex_updates"], "co": { "id": "POST /api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/shieldconex", "source": "openapi3", "version": 2 }, "g": { "params": [{ "a": true, "ex": 120615523104, "k": "param", "n": "account_id", "or": "account", "r": true, "t": "`$STRING`", "index$": 0 }, { "a": true, "ex": "css_42ffe2fd59e74d719970f1c966430323", "k": "param", "n": "subscription_id", "or": "subscriptionId", "r": true, "t": "`$STRING`", "index$": 1 }] }, "k": "http", "m": "POST", "o": "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/shieldconex", "q": { "exist": ["account_id", "account_updater_shieldconex_updates", "subscription_id"] }, "r": { "param": { "account": "account_id", "subscriptionId": "subscription_id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "api" }, { "lit": "v4" }, { "lit": "accounts" }, { "var": "account_id" }, { "lit": "account-updater" }, { "lit": "subscriptions" }, { "var": "subscription_id" }, { "lit": "shieldconex" }], "t": { "req": "`reqdata.account_updater_shieldconex_updates`", "res": "`body`" }, "index$": 1 }, { "a": true, "bf": ["account_updater_token_updates"], "co": { "id": "POST /api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/payconex", "source": "openapi3", "version": 2 }, "g": { "params": [{ "a": true, "ex": 120615523104, "k": "param", "n": "account_id", "or": "account", "r": true, "t": "`$STRING`", "index$": 0 }, { "a": true, "ex": "css_42ffe2fd59e74d719970f1c966430323", "k": "param", "n": "subscription_id", "or": "subscriptionId", "r": true, "t": "`$STRING`", "index$": 1 }] }, "k": "http", "m": "POST", "o": "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/payconex", "q": { "exist": ["account_id", "account_updater_token_updates", "subscription_id"] }, "r": { "param": { "account": "account_id", "subscriptionId": "subscription_id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "api" }, { "lit": "v4" }, { "lit": "accounts" }, { "var": "account_id" }, { "lit": "account-updater" }, { "lit": "subscriptions" }, { "var": "subscription_id" }, { "lit": "payconex" }], "t": { "req": "`reqdata.account_updater_token_updates`", "res": "`body`" }, "index$": 2 }], "key$": "create" }, "load": { "input": "data", "name": "load", "points": [{ "a": true, "co": { "id": "GET /api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}", "source": "openapi3", "version": 2 }, "g": { "params": [{ "a": true, "ex": 120615523104, "k": "param", "n": "account_id", "or": "account", "r": true, "t": "`$STRING`", "index$": 0 }, { "a": true, "ex": "css_42ffe2fd59e74d719970f1c966430323", "k": "param", "n": "subscription_id", "or": "subscriptionId", "r": true, "t": "`$STRING`", "index$": 1 }] }, "k": "http", "m": "GET", "o": "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}", "q": { "exist": ["account_id", "subscription_id"] }, "r": { "param": { "account": "account_id", "subscriptionId": "subscription_id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "api" }, { "lit": "v4" }, { "lit": "accounts" }, { "var": "account_id" }, { "lit": "account-updater" }, { "lit": "subscriptions" }, { "var": "subscription_id" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 0 }], "key$": "load" }, "update": { "input": "data", "name": "update", "points": [{ "a": true, "bf": ["enabled", "periodDate", "periodId", "responseFormat"], "co": { "id": "PATCH /api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}", "source": "openapi3", "version": 2 }, "g": { "params": [{ "a": true, "ex": 120615523104, "k": "param", "n": "account_id", "or": "account", "r": true, "t": "`$STRING`", "index$": 0 }, { "a": true, "ex": "css_42ffe2fd59e74d719970f1c966430323", "k": "param", "n": "subscription_id", "or": "subscriptionId", "r": true, "t": "`$STRING`", "index$": 1 }] }, "k": "http", "m": "PATCH", "o": "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}", "q": { "exist": ["account_id", "subscription_id"] }, "r": { "param": { "account": "account_id", "subscriptionId": "subscription_id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "api" }, { "lit": "v4" }, { "lit": "accounts" }, { "var": "account_id" }, { "lit": "account-updater" }, { "lit": "subscriptions" }, { "var": "subscription_id" }], "t": { "req": { "enabled": "`reqdata.enabled`", "periodDate": "`reqdata.period_date`", "periodId": "`reqdata.period_id`", "responseFormat": "`reqdata.response_format`" }, "res": "`body`" }, "index$": 0 }], "key$": "update" } }, "relations": { "ancestors": [] }, "key$": "account_updater_subscription_with_result", "name__orig": "account_updater_subscription_with_result", "Name": "AccountUpdaterSubscriptionWithResult", "name_": "account_updater_subscription_with_result", "name-": "account-updater-subscription-with-result", "NAME": "ACCOUNT_UPDATER_SUBSCRIPTION_WITH_RESULT", "index$": 3 }, { "active": true, "entity": "account_updater_subscription_with_result", "key$": "BasicAccountUpdaterSubscriptionWithResultFlow", "kind": "basic", "name": "BasicAccountUpdaterSubscriptionWithResultFlow", "param": {}, "step": [{ "a": true, "d": {}, "i": { "ref": "account_updater_subscription_with_result_ref01" }, "m": { "account_id": "account01", "subscription_id": "subscription01" }, "o": "create", "s": [], "v": [], "index$": 0 }, { "a": true, "d": { "account_id": "account01" }, "i": { "ref": "account_updater_subscription_with_result_ref01", "srcdatavar": "account_updater_subscription_with_result_ref01_data", "suffix": "_up0", "textfield": "createdAt" }, "m": {}, "o": "update", "s": [{ "apply": "TextFieldMark", "def": { "mark": "Mark01-account_updater_subscription_with_result_ref01" } }], "v": [], "index$": 1 }, { "a": true, "d": {}, "i": { "ref": "account_updater_subscription_with_result_ref01", "srcdatavar": "account_updater_subscription_with_result_ref01_data", "suffix": "_dt0" }, "m": { "account_id": "account01", "id": "account_updater_subscription_with_result01" }, "o": "load", "s": [], "v": [{ "apply": "TextFieldMark", "def": { "mark": "Mark01-account_updater_subscription_with_result_ref01" } }], "index$": 2 }] }, 'AccountUpdaterSubscriptionWithResult', { "POST /api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/pan": { "protocol": "http", "requestBody": { "description": "Details about the subscription to create", "required": true, "content": { "application/json": { "schema": { "type": "array", "items": { "required": ["expiry", "pan"], "type": "object", "properties": { "pan": { "maxLength": 19, "minLength": 13, "type": "string", "description": "The PAN to be submitted to AccountUpdater", "example": "4444333322221111" }, "expiry": { "maxLength": 4, "minLength": 4, "type": "string", "description": "The expiration of the card", "example": "1230" }, "enabled": { "type": "boolean", "description": "Whether this schedule should be sent to AccountUpdater or not" } }, "additionalProperties": false, "x-ref": "#/components/schemas/AccountUpdaterPANUpdate" }, "index$": 1 } } } }, "parameters": [{ "name": "account", "in": "path", "required": true, "schema": { "type": "string", "example": 120615523104, "pattern": "^\\d{12}$" }, "index$": 0 }, { "name": "subscriptionId", "in": "path", "required": true, "schema": { "type": "string", "example": "css_42ffe2fd59e74d719970f1c966430323", "pattern": "^css_[\\dA-Za-z]{32}$" }, "index$": 1 }] }, "POST /api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/shieldconex": { "protocol": "http", "requestBody": { "description": "Details about the records to add to the existing subscription", "required": true, "content": { "application/json": { "schema": { "type": "array", "items": { "required": ["bfid", "expiry", "token"], "type": "object", "properties": { "token": { "oneOf": [{ "pattern": "^[0-9]{1,12}$", "type": "string", "description": "The PayConex transaction ID", "example": "100001234567", "x-ref": "#/components/schemas/PayconexTokenString" }, { "maximum": 999999999999, "minimum": 1, "type": "integer", "description": "The PayConex transaction ID", "example": 100001234567, "x-ref": "#/components/schemas/PayconexTokenInt" }] }, "bfid": { "maxLength": 1024, "minLength": 1, "type": "string", "example": "djE6MTIwMjAxMTEzMTE1NTA1MTAzMTAzMDQyMXxhZDhkNDQzNDhjNWVhNzc5NmMxMjVmNjZkY2Q1MDIxNHw2czdyYXp5djIvMD18U1ZUMjAxOTA0MTgxMkRFVg==" }, "enabled": { "type": "boolean", "description": "Whether this schedule should be sent to AccountUpdater or not" }, "expiry": { "pattern": "^\\d{4}$", "type": "string", "description": "The expiration of the card", "example": "1230" } }, "additionalProperties": false, "x-ref": "#/components/schemas/AccountUpdaterShieldconexUpdate" }, "index$": 1 } } } }, "parameters": [{ "name": "account", "in": "path", "required": true, "schema": { "type": "string", "example": 120615523104, "pattern": "^\\d{12}$" }, "index$": 0 }, { "name": "subscriptionId", "in": "path", "required": true, "schema": { "type": "string", "example": "css_42ffe2fd59e74d719970f1c966430323", "pattern": "^css_[\\dA-Za-z]{32}$" }, "index$": 1 }] }, "POST /api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/payconex": { "protocol": "http", "requestBody": { "description": "Details about the subscription to create", "required": true, "content": { "application/json": { "schema": { "type": "array", "items": { "required": ["token"], "type": "object", "properties": { "token": { "oneOf": [{ "pattern": "^[0-9]{1,12}$", "type": "string", "description": "The PayConex transaction ID", "example": "100001234567", "x-ref": "#/components/schemas/PayconexTokenString" }, { "maximum": 999999999999, "minimum": 1, "type": "integer", "description": "The PayConex transaction ID", "example": 100001234567, "x-ref": "#/components/schemas/PayconexTokenInt" }] }, "enabled": { "type": "boolean", "description": "Whether this schedule should be sent to AccountUpdater or not" } }, "additionalProperties": false, "x-ref": "#/components/schemas/AccountUpdaterTokenUpdate" }, "index$": 1 } } } }, "parameters": [{ "name": "account", "in": "path", "required": true, "schema": { "type": "string", "example": 120615523104, "pattern": "^\\d{12}$" }, "index$": 0 }, { "name": "subscriptionId", "in": "path", "required": true, "schema": { "type": "string", "example": "css_42ffe2fd59e74d719970f1c966430323", "pattern": "^css_[\\dA-Za-z]{32}$" }, "index$": 1 }] }, "GET /api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}": { "protocol": "http", "parameters": [{ "name": "account", "in": "path", "required": true, "schema": { "type": "string", "example": 120615523104, "pattern": "^\\d{12}$" }, "index$": 0 }, { "name": "subscriptionId", "in": "path", "required": true, "schema": { "type": "string", "example": "css_42ffe2fd59e74d719970f1c966430323", "pattern": "^css_[\\dA-Za-z]{32}$" }, "index$": 1 }] }, "PATCH /api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}": { "protocol": "http", "requestBody": { "description": "Details about the subscription to create", "required": true, "content": { "application/json": { "schema": { "type": "object", "properties": { "responseFormat": { "type": "string", "description": "The formats that an Account Updater schedule can be created with, and that the values can be returned in.\n\n\n# Allowed Values\n| **Format**  | **Description**                   |\n|:-----------:|-----------------------------------|\n|  payconex   | The record is a PayConex token    |\n| shieldconex | The record is a ShieldConex token |\n|     pan     | The record is a raw card number   |\n", "enum": ["payconex", "shieldconex", "pan"], "x-ref": "#/components/schemas/AccountUpdaterScheduleFormat", "key$": "responseFormat" }, "periodDate": { "type": "string", "description": "The date that should be used for calculating when a token should be sent to card_sync", "format": "date", "key$": "periodDate" }, "periodId": { "type": "string", "description": "How often a specified action should happen. For example, when creating an account updater schedule, this value will determine how often a PAN will be sent to the Account Updater service to check for updates\n\n# Allowed Values\n\n| **Period Name** | **Description**                           | **Requires Date** |\n|-----------------|-------------------------------------------|:-----------------:|\n| PERIOD_1W       | Every one week                            |        Yes        |\n| PERIOD_2W       | Every two weeks                           |        Yes        |\n| PERIOD_1M       | Every one month                           |        Yes        |\n| PERIOD_2M       | Every two months                          |        Yes        |\n| PERIOD_3M       | Every three months                        |        Yes        |\n| PERIOD_6M       | Every six months                          |        Yes        |\n| PERIOD_1Y       | Every one year                            |        Yes        |\n| MONTHLY_1_15    | On the first and fifteenth of every month |        No         |\n| MONTHLY_5_20    | On the fifth and twentieth of every month |        No         |\n| MONTHLY_FIRST   | On the first day of each month            |        No         |\n| MONTHLY_LAST    | On the last day of each month             |        No         |\n| QUARTERLY_1     | On the first day of each quarter          |        No         |\n| QUARTERLY_LAST  | On the last day of each quarter           |        No         |\n| YEARLY_Q1_1     | Once a year on the first day of Q1        |        No         |\n| YEARLY_Q2_1     | Once a year on the first day of Q3        |        No         |\n| YEARLY_Q3_1     | Once a year on the first day of Q4        |        No         |\n", "example": "PERIOD_1W", "enum": ["PERIOD_1W", "PERIOD_2W", "PERIOD_1M", "PERIOD_2M", "PERIOD_3M", "PERIOD_6M", "PERIOD_1Y", "MONTHLY_1_15", "MONTHLY_5_20", "MONTHLY_FIRST", "MONTHLY_LAST", "QUARTERLY_1", "QUARTERLY_LAST", "YEARLY_Q1_1", "YEARLY_Q2_1", "YEARLY_Q3_1"], "x-ref": "#/components/schemas/PeriodsEnum", "key$": "periodId" }, "enabled": { "type": "boolean", "description": "Whether the schedule is enabled or disabled", "key$": "enabled" } }, "additionalProperties": false, "x-ref": "#/components/schemas/AccountUpdaterSubscriptionRequest", "index$": 1 } } } }, "parameters": [{ "name": "account", "in": "path", "required": true, "schema": { "type": "string", "example": 120615523104, "pattern": "^\\d{12}$" }, "index$": 0 }, { "name": "subscriptionId", "in": "path", "required": true, "schema": { "type": "string", "example": "css_42ffe2fd59e74d719970f1c966430323", "pattern": "^css_[\\dA-Za-z]{32}$" }, "index$": 1 }] } }, { strict: LIVE_STRICT, t });
        }
        const client = setup.client;
        const struct = setup.struct;
        const isempty = struct.isempty;
        const select = struct.select;
        // CREATE
        const account_updater_subscription_with_result_ref01_ent = client.AccountUpdaterSubscriptionWithResult();
        let account_updater_subscription_with_result_ref01_data = setup.data.new.account_updater_subscription_with_result['account_updater_subscription_with_result_ref01'];
        account_updater_subscription_with_result_ref01_data['account_id'] = setup.idmap['account01'];
        account_updater_subscription_with_result_ref01_data['subscription_id'] = setup.idmap['subscription01'];
        account_updater_subscription_with_result_ref01_data = (await account_updater_subscription_with_result_ref01_ent.create(account_updater_subscription_with_result_ref01_data)).data();
        (0, node_assert_1.default)(null != account_updater_subscription_with_result_ref01_data.id);
        // UPDATE
        const account_updater_subscription_with_result_ref01_data_up0 = {};
        account_updater_subscription_with_result_ref01_data_up0.id = account_updater_subscription_with_result_ref01_data.id;
        account_updater_subscription_with_result_ref01_data_up0['account_id'] = setup.idmap['account_id'] ?? setup.idmap['account01'];
        const account_updater_subscription_with_result_ref01_markdef_up0 = { name: 'createdAt', value: 'Mark01-account_updater_subscription_with_result_ref01_' + setup.now };
        account_updater_subscription_with_result_ref01_data_up0[account_updater_subscription_with_result_ref01_markdef_up0.name] = account_updater_subscription_with_result_ref01_markdef_up0.value;
        const account_updater_subscription_with_result_ref01_resdata_up0 = (await account_updater_subscription_with_result_ref01_ent.update(account_updater_subscription_with_result_ref01_data_up0)).data();
        (0, node_assert_1.default)(account_updater_subscription_with_result_ref01_resdata_up0.id === account_updater_subscription_with_result_ref01_data_up0.id);
        (0, node_assert_1.default)(account_updater_subscription_with_result_ref01_resdata_up0[account_updater_subscription_with_result_ref01_markdef_up0.name] === account_updater_subscription_with_result_ref01_markdef_up0.value);
        // LOAD
        const account_updater_subscription_with_result_ref01_match_dt0 = {};
        account_updater_subscription_with_result_ref01_match_dt0.id = account_updater_subscription_with_result_ref01_data.id;
        account_updater_subscription_with_result_ref01_match_dt0['account_id'] = setup.idmap['account_id'] ?? setup.idmap['account01'];
        const account_updater_subscription_with_result_ref01_data_dt0 = (await account_updater_subscription_with_result_ref01_ent.load(account_updater_subscription_with_result_ref01_match_dt0)).data();
        (0, node_assert_1.default)(account_updater_subscription_with_result_ref01_data_dt0.id === account_updater_subscription_with_result_ref01_data.id);
    });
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
    const entityDataFile = node_path_1.default.resolve(__dirname, '../../../../.sdk/test/entity/account_updater_subscription_with_result/AccountUpdaterSubscriptionWithResultTestData.json');
    // TODO: file ready util needed?
    const entityDataSource = Fs.readFileSync(entityDataFile).toString('utf8');
    // TODO: need a xlang JSON parse utility in voxgig/struct with better error msgs
    const entityData = JSON.parse(entityDataSource);
    options.entity = entityData.existing;
    let client = __1.BluefinPayconexSDK.test(options, extra);
    const struct = client.utility().struct;
    const merge = struct.merge;
    const transform = struct.transform;
    let idmap = transform(['account_updater_subscription_with_result01', 'account_updater_subscription_with_result02', 'account_updater_subscription_with_result03', 'account01', 'subscription01'], {
        '`$PACK`': ['', {
                '`$KEY`': '`$COPY`',
                '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
            }]
    });
    const env = (0, utility_1.envOverride)({
        'BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_SUBSCRIPTION_WITH_RESULT_ENTID': idmap,
        'BLUEFIN_PAYCONEX_TEST_LIVE': 'FALSE',
        'BLUEFIN_PAYCONEX_TEST_EXPLAIN': 'FALSE',
        'BLUEFIN_PAYCONEX_APIKEY': '',
        'BLUEFIN_PAYCONEX_SECRET': '',
    });
    idmap = env['BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_SUBSCRIPTION_WITH_RESULT_ENTID'];
    const live = 'TRUE' === env.BLUEFIN_PAYCONEX_TEST_LIVE;
    const transport = (0, live_runner_1.createLiveTransport)();
    if (live) {
        const rawIds = process.env['BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_SUBSCRIPTION_WITH_RESULT_ENTID'];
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
//# sourceMappingURL=AccountUpdaterSubscriptionWithResultEntity.test.js.map