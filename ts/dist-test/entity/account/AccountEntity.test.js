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
(0, node_test_1.describe)('AccountEntity', async () => {
    // Per-test live pacing. Delay is read from sdk-test-control.json's
    // `test.live.delayMs`; only sleeps when BLUEFIN_PAYCONEX_TEST_LIVE=TRUE.
    (0, node_test_1.afterEach)((0, utility_1.liveDelay)('BLUEFIN_PAYCONEX_TEST_LIVE'));
    (0, node_test_1.test)('instance', async () => {
        const testsdk = __1.BluefinPayconexSDK.test();
        const ent = testsdk.Account();
        (0, node_assert_1.default)(null != ent);
    });
    (0, node_test_1.test)('basic', async (t) => {
        const live = 'TRUE' === process.env.BLUEFIN_PAYCONEX_TEST_LIVE;
        for (const op of []) {
            if (!live && (0, utility_1.maybeSkipControl)(t, 'entityOp', 'account.' + op, live))
                return;
        }
        const setup = basicSetup();
        if (setup.live) {
            return (0, live_entity_1.runLiveEntity)(setup, { "active": true, "alias": { "field": {} }, "fields": { "id": { "a": true, "h": "Id", "n": "id", "r": false, "syn": true, "t": "`$STRING`", "key$": "id", "index$": 0 } }, "id": { "field": "id", "name": "id" }, "name": "account", "op": { "create": { "input": "data", "name": "create", "points": [{ "a": true, "bf": ["cards", "enabled", "periodDate", "periodId", "responseFormat"], "co": { "id": "POST /api/v4/accounts/{accountId}/account-updater/pan/subscribe", "source": "openapi3", "version": 2 }, "g": { "params": [{ "a": true, "ex": "120615523104", "k": "param", "n": "id", "or": "accountId", "r": true, "t": "`$STRING`", "index$": 0 }] }, "k": "http", "m": "POST", "o": "/api/v4/accounts/{accountId}/account-updater/pan/subscribe", "q": { "$action": "account_updater_pan_subscribe", "exist": ["id"] }, "r": { "param": { "accountId": "id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "api" }, { "lit": "v4" }, { "lit": "accounts" }, { "var": "id" }, { "lit": "account-updater" }, { "lit": "pan" }, { "lit": "subscribe" }], "t": { "req": { "cards": "`reqdata.card`", "enabled": "`reqdata.enabled`", "periodDate": "`reqdata.period_date`", "periodId": "`reqdata.period_id`", "responseFormat": "`reqdata.response_format`" }, "res": "`body`" }, "index$": 0 }, { "a": true, "bf": ["enabled", "periodDate", "periodId", "responseFormat", "tokens"], "co": { "id": "POST /api/v4/accounts/{accountId}/account-updater/payconex/subscribe", "source": "openapi3", "version": 2 }, "g": { "params": [{ "a": true, "ex": "120615523104", "k": "param", "n": "id", "or": "accountId", "r": true, "t": "`$STRING`", "index$": 0 }] }, "k": "http", "m": "POST", "o": "/api/v4/accounts/{accountId}/account-updater/payconex/subscribe", "q": { "$action": "account_updater_payconex_subscribe", "exist": ["id"] }, "r": { "param": { "accountId": "id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "api" }, { "lit": "v4" }, { "lit": "accounts" }, { "var": "id" }, { "lit": "account-updater" }, { "lit": "payconex" }, { "lit": "subscribe" }], "t": { "req": { "enabled": "`reqdata.enabled`", "periodDate": "`reqdata.period_date`", "periodId": "`reqdata.period_id`", "responseFormat": "`reqdata.response_format`", "tokens": "`reqdata.token`" }, "res": "`body`" }, "index$": 1 }, { "a": true, "bf": ["enabled", "periodDate", "periodId", "responseFormat", "tokens"], "co": { "id": "POST /api/v4/accounts/{accountId}/account-updater/shieldconex/subscribe", "source": "openapi3", "version": 2 }, "g": { "params": [{ "a": true, "ex": "120615523104", "k": "param", "n": "id", "or": "accountId", "r": true, "t": "`$STRING`", "index$": 0 }] }, "k": "http", "m": "POST", "o": "/api/v4/accounts/{accountId}/account-updater/shieldconex/subscribe", "q": { "$action": "account_updater_shieldconex_subscribe", "exist": ["id"] }, "r": { "param": { "accountId": "id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "api" }, { "lit": "v4" }, { "lit": "accounts" }, { "var": "id" }, { "lit": "account-updater" }, { "lit": "shieldconex" }, { "lit": "subscribe" }], "t": { "req": { "enabled": "`reqdata.enabled`", "periodDate": "`reqdata.period_date`", "periodId": "`reqdata.period_id`", "responseFormat": "`reqdata.response_format`", "tokens": "`reqdata.token`" }, "res": "`body`" }, "index$": 2 }], "key$": "create" } }, "relations": { "ancestors": [] }, "key$": "account", "fact": { "desc": { "cell": "", "code": "", "codecell": "", "flat": "", "inline": "", "label": "", "link": "", "raw": "", "text": "", "vendor": true } }, "name__orig": "account", "Name": "Account", "name_": "account", "name-": "account", "NAME": "ACCOUNT", "index$": 0 }, { "active": true, "entity": "account", "key$": "BasicAccountFlow", "kind": "basic", "name": "BasicAccountFlow", "param": {}, "step": [{ "a": false, "d": {}, "i": { "ref": "account_ref01" }, "m": { "account_id": "account01" }, "o": "create", "s": [], "v": [], "unreachable": true }] }, 'Account', { "POST /api/v4/accounts/{accountId}/account-updater/pan/subscribe": { "protocol": "http", "requestBody": { "description": "Details about the subscription to create", "required": true, "content": { "application/json": { "schema": { "required": ["cards", "periodId"], "type": "object", "properties": { "responseFormat": { "type": "string", "description": "The formats that an Account Updater schedule can be created with, and that the values can be returned in.\n\n\n# Allowed Values\n| **Format**  | **Description**                   |\n|:-----------:|-----------------------------------|\n|  payconex   | The record is a PayConex token    |\n| shieldconex | The record is a ShieldConex token |\n|     pan     | The record is a raw card number   |\n", "enum": ["payconex", "shieldconex", "pan"], "x-ref": "#/components/schemas/AccountUpdaterScheduleFormat" }, "cards": { "type": "array", "items": { "required": ["expiry", "pan"], "type": "object", "properties": { "pan": { "maxLength": 19, "minLength": 13, "type": "string", "description": "The PAN to be submitted to AccountUpdater", "example": "4444333322221111" }, "expiry": { "maxLength": 4, "minLength": 4, "type": "string", "description": "The expiration of the card", "example": "1230" }, "enabled": { "type": "boolean", "description": "Whether this schedule should be sent to AccountUpdater or not" } }, "additionalProperties": false, "x-ref": "#/components/schemas/AccountUpdaterPANUpdate" } }, "periodDate": { "type": "string", "description": "The date that should be used for calculating when a token should be sent to card_sync", "format": "date" }, "periodId": { "type": "string", "description": "How often a specified action should happen. For example, when creating an account updater schedule, this value will determine how often a PAN will be sent to the Account Updater service to check for updates\n\n# Allowed Values\n\n| **Period Name** | **Description**                           | **Requires Date** |\n|-----------------|-------------------------------------------|:-----------------:|\n| PERIOD_1W       | Every one week                            |        Yes        |\n| PERIOD_2W       | Every two weeks                           |        Yes        |\n| PERIOD_1M       | Every one month                           |        Yes        |\n| PERIOD_2M       | Every two months                          |        Yes        |\n| PERIOD_3M       | Every three months                        |        Yes        |\n| PERIOD_6M       | Every six months                          |        Yes        |\n| PERIOD_1Y       | Every one year                            |        Yes        |\n| MONTHLY_1_15    | On the first and fifteenth of every month |        No         |\n| MONTHLY_5_20    | On the fifth and twentieth of every month |        No         |\n| MONTHLY_FIRST   | On the first day of each month            |        No         |\n| MONTHLY_LAST    | On the last day of each month             |        No         |\n| QUARTERLY_1     | On the first day of each quarter          |        No         |\n| QUARTERLY_LAST  | On the last day of each quarter           |        No         |\n| YEARLY_Q1_1     | Once a year on the first day of Q1        |        No         |\n| YEARLY_Q2_1     | Once a year on the first day of Q3        |        No         |\n| YEARLY_Q3_1     | Once a year on the first day of Q4        |        No         |\n", "example": "PERIOD_1W", "enum": ["PERIOD_1W", "PERIOD_2W", "PERIOD_1M", "PERIOD_2M", "PERIOD_3M", "PERIOD_6M", "PERIOD_1Y", "MONTHLY_1_15", "MONTHLY_5_20", "MONTHLY_FIRST", "MONTHLY_LAST", "QUARTERLY_1", "QUARTERLY_LAST", "YEARLY_Q1_1", "YEARLY_Q2_1", "YEARLY_Q3_1"], "x-ref": "#/components/schemas/PeriodsEnum" }, "enabled": { "type": "boolean", "description": "Whether the schedule is enabled or disabled" } }, "additionalProperties": false, "x-ref": "#/components/schemas/AccountUpdaterPANSubscriptionRequest" } } } }, "parameters": [{ "name": "accountId", "in": "path", "required": true, "schema": { "type": "string", "example": "120615523104", "pattern": "^\\d{12}$" }, "index$": 0 }] }, "POST /api/v4/accounts/{accountId}/account-updater/payconex/subscribe": { "protocol": "http", "requestBody": { "description": "Transaction Details.", "required": true, "content": { "application/json": { "schema": { "required": ["periodId", "tokens"], "type": "object", "properties": { "responseFormat": { "type": "string", "description": "The formats that an Account Updater schedule can be created with, and that the values can be returned in.\n\n\n# Allowed Values\n| **Format**  | **Description**                   |\n|:-----------:|-----------------------------------|\n|  payconex   | The record is a PayConex token    |\n| shieldconex | The record is a ShieldConex token |\n|     pan     | The record is a raw card number   |\n", "enum": ["payconex", "shieldconex", "pan"], "x-ref": "#/components/schemas/AccountUpdaterScheduleFormat" }, "tokens": { "type": "array", "items": { "required": ["token"], "type": "object", "properties": { "token": { "oneOf": [] }, "enabled": { "type": "boolean", "description": "Whether this schedule should be sent to AccountUpdater or not" } }, "additionalProperties": false, "x-ref": "#/components/schemas/AccountUpdaterTokenUpdate" } }, "periodDate": { "type": "string", "description": "The date that should be used for calculating when a token should be sent to card_sync", "format": "date" }, "periodId": { "type": "string", "description": "How often a specified action should happen. For example, when creating an account updater schedule, this value will determine how often a PAN will be sent to the Account Updater service to check for updates\n\n# Allowed Values\n\n| **Period Name** | **Description**                           | **Requires Date** |\n|-----------------|-------------------------------------------|:-----------------:|\n| PERIOD_1W       | Every one week                            |        Yes        |\n| PERIOD_2W       | Every two weeks                           |        Yes        |\n| PERIOD_1M       | Every one month                           |        Yes        |\n| PERIOD_2M       | Every two months                          |        Yes        |\n| PERIOD_3M       | Every three months                        |        Yes        |\n| PERIOD_6M       | Every six months                          |        Yes        |\n| PERIOD_1Y       | Every one year                            |        Yes        |\n| MONTHLY_1_15    | On the first and fifteenth of every month |        No         |\n| MONTHLY_5_20    | On the fifth and twentieth of every month |        No         |\n| MONTHLY_FIRST   | On the first day of each month            |        No         |\n| MONTHLY_LAST    | On the last day of each month             |        No         |\n| QUARTERLY_1     | On the first day of each quarter          |        No         |\n| QUARTERLY_LAST  | On the last day of each quarter           |        No         |\n| YEARLY_Q1_1     | Once a year on the first day of Q1        |        No         |\n| YEARLY_Q2_1     | Once a year on the first day of Q3        |        No         |\n| YEARLY_Q3_1     | Once a year on the first day of Q4        |        No         |\n", "example": "PERIOD_1W", "enum": ["PERIOD_1W", "PERIOD_2W", "PERIOD_1M", "PERIOD_2M", "PERIOD_3M", "PERIOD_6M", "PERIOD_1Y", "MONTHLY_1_15", "MONTHLY_5_20", "MONTHLY_FIRST", "MONTHLY_LAST", "QUARTERLY_1", "QUARTERLY_LAST", "YEARLY_Q1_1", "YEARLY_Q2_1", "YEARLY_Q3_1"], "x-ref": "#/components/schemas/PeriodsEnum" }, "enabled": { "type": "boolean", "description": "Whether the schedule is enabled or disabled" } }, "additionalProperties": false, "x-ref": "#/components/schemas/AccountUpdaterConexSubscriptionRequest" } } } }, "parameters": [{ "name": "accountId", "in": "path", "required": true, "schema": { "type": "string", "example": "120615523104", "pattern": "^\\d{12}$" }, "index$": 0 }] }, "POST /api/v4/accounts/{accountId}/account-updater/shieldconex/subscribe": { "protocol": "http", "requestBody": { "description": "Details about the subscription to create", "required": true, "content": { "application/json": { "schema": { "required": ["periodId", "tokens"], "type": "object", "properties": { "responseFormat": { "type": "string", "description": "The formats that an Account Updater schedule can be created with, and that the values can be returned in.\n\n\n# Allowed Values\n| **Format**  | **Description**                   |\n|:-----------:|-----------------------------------|\n|  payconex   | The record is a PayConex token    |\n| shieldconex | The record is a ShieldConex token |\n|     pan     | The record is a raw card number   |\n", "enum": ["payconex", "shieldconex", "pan"], "x-ref": "#/components/schemas/AccountUpdaterScheduleFormat" }, "tokens": { "type": "array", "items": { "required": ["bfid", "expiry", "token"], "type": "object", "properties": { "token": { "oneOf": [] }, "bfid": { "maxLength": 1024, "minLength": 1, "type": "string", "example": "djE6MTIwMjAxMTEzMTE1NTA1MTAzMTAzMDQyMXxhZDhkNDQzNDhjNWVhNzc5NmMxMjVmNjZkY2Q1MDIxNHw2czdyYXp5djIvMD18U1ZUMjAxOTA0MTgxMkRFVg==" }, "enabled": { "type": "boolean", "description": "Whether this schedule should be sent to AccountUpdater or not" }, "expiry": { "pattern": "^\\d{4}$", "type": "string", "description": "The expiration of the card", "example": "1230" } }, "additionalProperties": false, "x-ref": "#/components/schemas/AccountUpdaterShieldconexUpdate" } }, "periodDate": { "type": "string", "description": "The date that should be used for calculating when a token should be sent to card_sync", "format": "date" }, "periodId": { "type": "string", "description": "How often a specified action should happen. For example, when creating an account updater schedule, this value will determine how often a PAN will be sent to the Account Updater service to check for updates\n\n# Allowed Values\n\n| **Period Name** | **Description**                           | **Requires Date** |\n|-----------------|-------------------------------------------|:-----------------:|\n| PERIOD_1W       | Every one week                            |        Yes        |\n| PERIOD_2W       | Every two weeks                           |        Yes        |\n| PERIOD_1M       | Every one month                           |        Yes        |\n| PERIOD_2M       | Every two months                          |        Yes        |\n| PERIOD_3M       | Every three months                        |        Yes        |\n| PERIOD_6M       | Every six months                          |        Yes        |\n| PERIOD_1Y       | Every one year                            |        Yes        |\n| MONTHLY_1_15    | On the first and fifteenth of every month |        No         |\n| MONTHLY_5_20    | On the fifth and twentieth of every month |        No         |\n| MONTHLY_FIRST   | On the first day of each month            |        No         |\n| MONTHLY_LAST    | On the last day of each month             |        No         |\n| QUARTERLY_1     | On the first day of each quarter          |        No         |\n| QUARTERLY_LAST  | On the last day of each quarter           |        No         |\n| YEARLY_Q1_1     | Once a year on the first day of Q1        |        No         |\n| YEARLY_Q2_1     | Once a year on the first day of Q3        |        No         |\n| YEARLY_Q3_1     | Once a year on the first day of Q4        |        No         |\n", "example": "PERIOD_1W", "enum": ["PERIOD_1W", "PERIOD_2W", "PERIOD_1M", "PERIOD_2M", "PERIOD_3M", "PERIOD_6M", "PERIOD_1Y", "MONTHLY_1_15", "MONTHLY_5_20", "MONTHLY_FIRST", "MONTHLY_LAST", "QUARTERLY_1", "QUARTERLY_LAST", "YEARLY_Q1_1", "YEARLY_Q2_1", "YEARLY_Q3_1"], "x-ref": "#/components/schemas/PeriodsEnum" }, "enabled": { "type": "boolean", "description": "Whether the schedule is enabled or disabled" } }, "additionalProperties": false, "x-ref": "#/components/schemas/AccountUpdaterShieldSubscriptionRequest" } } } }, "parameters": [{ "name": "accountId", "in": "path", "required": true, "schema": { "type": "string", "example": "120615523104", "pattern": "^\\d{12}$" }, "index$": 0 }] } }, { strict: LIVE_STRICT, t }, 'TRUE' === process.env.VOXGIG_GETONLY_GUARD ? { "account.create.0": "GET-only live run: needs POST /api/v4/accounts/{accountId}/account-updater/pan/subscribe" } : {});
        }
        const client = setup.client;
        const struct = setup.struct;
        const isempty = struct.isempty;
        const select = struct.select;
        let account_ref01_data = Object.values(setup.data.existing.account)[0];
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
    const entityDataFile = node_path_1.default.resolve(__dirname, '../../../../.sdk/test/entity/account/AccountTestData.json');
    // TODO: file ready util needed?
    const entityDataSource = Fs.readFileSync(entityDataFile).toString('utf8');
    // TODO: need a xlang JSON parse utility in voxgig/struct with better error msgs
    const entityData = JSON.parse(entityDataSource);
    options.entity = entityData.existing;
    let client = __1.BluefinPayconexSDK.test(options, extra);
    const struct = client.utility().struct;
    const merge = struct.merge;
    const transform = struct.transform;
    let idmap = transform(['account01', 'account02', 'account03'], {
        '`$PACK`': ['', {
                '`$KEY`': '`$COPY`',
                '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
            }]
    });
    const env = (0, utility_1.envOverride)({
        'BLUEFIN_PAYCONEX_TEST_ACCOUNT_ENTID': idmap,
        'BLUEFIN_PAYCONEX_TEST_LIVE': 'FALSE',
        'BLUEFIN_PAYCONEX_TEST_EXPLAIN': 'FALSE',
        'BLUEFIN_PAYCONEX_APIKEY': '',
        'BLUEFIN_PAYCONEX_SECRET': '',
    });
    idmap = env['BLUEFIN_PAYCONEX_TEST_ACCOUNT_ENTID'];
    const live = 'TRUE' === env.BLUEFIN_PAYCONEX_TEST_LIVE;
    const transport = (0, live_runner_1.createLiveTransport)();
    if (live) {
        const rawIds = process.env['BLUEFIN_PAYCONEX_TEST_ACCOUNT_ENTID'];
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
//# sourceMappingURL=AccountEntity.test.js.map