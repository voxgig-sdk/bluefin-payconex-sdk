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
(0, node_test_1.describe)('AccountUpdaterScheduleEntity', async () => {
    // Per-test live pacing. Delay is read from sdk-test-control.json's
    // `test.live.delayMs`; only sleeps when BLUEFIN_PAYCONEX_TEST_LIVE=TRUE.
    (0, node_test_1.afterEach)((0, utility_1.liveDelay)('BLUEFIN_PAYCONEX_TEST_LIVE'));
    (0, node_test_1.test)('instance', async () => {
        const testsdk = __1.BluefinPayconexSDK.test();
        const ent = testsdk.AccountUpdaterSchedule();
        (0, node_assert_1.default)(null != ent);
    });
    (0, node_test_1.test)('validate', async (t) => {
        if (null == __1.config.feature?.validate) {
            t.skip('feature not present in this SDK: validate');
            return;
        }
        const client = __1.BluefinPayconexSDK.test(undefined, { feature: { validate: { active: true } } });
        await node_assert_1.default.rejects(client.AccountUpdaterSchedule().create({ "account_id": 1, "periodId": "x", "tokens": "x" }), (err) => 'validate_failed' === err.code);
    });
    (0, node_test_1.test)('basic', async (t) => {
        const live = 'TRUE' === process.env.BLUEFIN_PAYCONEX_TEST_LIVE;
        for (const op of ['create']) {
            if (!live && (0, utility_1.maybeSkipControl)(t, 'entityOp', 'account_updater_schedule.' + op, live))
                return;
        }
        const setup = basicSetup();
        if (setup.live) {
            return (0, live_entity_1.runLiveEntity)(setup, { "active": true, "alias": { "field": {} }, "fields": { "enabled": { "a": true, "h": "Enabled", "n": "enabled", "r": false, "sh": "Whether the schedule is enabled or disabled", "t": "`$BOOLEAN`", "key$": "enabled", "index$": 0 }, "periodDate": { "a": true, "fo": "date", "h": "Period Date", "n": "periodDate", "r": false, "sh": "The date that should be used for calculating when a token should be sent to card_sync", "t": "`$STRING`", "key$": "periodDate", "index$": 1 }, "periodId": { "a": true, "h": "Period Id", "n": "periodId", "r": true, "sh": "How often a specified action should happen.", "t": "`$STRING`", "key$": "periodId", "index$": 2 }, "responseFormat": { "a": true, "h": "Response Format", "n": "responseFormat", "r": false, "sh": "The formats that an Account Updater schedule can be created with, and that the values can be returned in.", "t": "`$STRING`", "key$": "responseFormat", "index$": 3 }, "tokens": { "a": true, "h": "Tokens", "n": "tokens", "r": true, "t": "`$ARRAY`", "union": { "branches": 2, "count": 1, "depth": 3 }, "key$": "tokens", "index$": 4 } }, "name": "account_updater_schedule", "op": { "create": { "input": "data", "name": "create", "points": [{ "a": true, "bf": ["enabled", "periodDate", "periodId", "responseFormat", "tokens"], "co": { "id": "POST /api/v4/accounts/{accountId}/account-updater/payconex/subscribe", "source": "openapi3", "version": 2 }, "g": { "params": [{ "a": true, "ex": "120615523104", "k": "param", "n": "account_id", "or": "accountId", "r": true, "t": "`$STRING`", "index$": 0 }] }, "k": "http", "m": "POST", "o": "/api/v4/accounts/{accountId}/account-updater/payconex/subscribe", "q": { "exist": ["account_id"] }, "r": { "param": { "accountId": "account_id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "api" }, { "lit": "v4" }, { "lit": "accounts" }, { "var": "account_id" }, { "lit": "account-updater" }, { "lit": "payconex" }, { "lit": "subscribe" }], "t": { "req": { "enabled": "`reqdata.enabled`", "periodDate": "`reqdata.period_date`", "periodId": "`reqdata.period_id`", "responseFormat": "`reqdata.response_format`", "tokens": "`reqdata.token`" }, "res": "`body`" }, "index$": 0 }], "key$": "create" } }, "relations": { "ancestors": [] }, "key$": "account_updater_schedule", "name__orig": "account_updater_schedule", "Name": "AccountUpdaterSchedule", "name_": "account_updater_schedule", "name-": "account-updater-schedule", "NAME": "ACCOUNT_UPDATER_SCHEDULE", "index$": 1 }, { "active": true, "entity": "account_updater_schedule", "key$": "BasicAccountUpdaterScheduleFlow", "kind": "basic", "name": "BasicAccountUpdaterScheduleFlow", "param": {}, "step": [{ "a": true, "d": {}, "i": { "ref": "account_updater_schedule_ref01" }, "m": { "account_id": "account01" }, "o": "create", "s": [], "v": [], "index$": 0 }] }, 'AccountUpdaterSchedule', { "POST /api/v4/accounts/{accountId}/account-updater/payconex/subscribe": { "protocol": "http", "requestBody": { "description": "Transaction Details.", "required": true, "content": { "application/json": { "schema": { "required": ["periodId", "tokens"], "type": "object", "properties": { "responseFormat": { "type": "string", "description": "The formats that an Account Updater schedule can be created with, and that the values can be returned in.\n\n\n# Allowed Values\n| **Format**  | **Description**                   |\n|:-----------:|-----------------------------------|\n|  payconex   | The record is a PayConex token    |\n| shieldconex | The record is a ShieldConex token |\n|     pan     | The record is a raw card number   |\n", "enum": ["payconex", "shieldconex", "pan"], "x-ref": "#/components/schemas/AccountUpdaterScheduleFormat", "key$": "responseFormat" }, "tokens": { "type": "array", "items": { "required": ["token"], "type": "object", "properties": { "token": { "oneOf": [] }, "enabled": { "type": "boolean", "description": "Whether this schedule should be sent to AccountUpdater or not" } }, "additionalProperties": false, "x-ref": "#/components/schemas/AccountUpdaterTokenUpdate" }, "key$": "tokens" }, "periodDate": { "type": "string", "description": "The date that should be used for calculating when a token should be sent to card_sync", "format": "date", "key$": "periodDate" }, "periodId": { "type": "string", "description": "How often a specified action should happen. For example, when creating an account updater schedule, this value will determine how often a PAN will be sent to the Account Updater service to check for updates\n\n# Allowed Values\n\n| **Period Name** | **Description**                           | **Requires Date** |\n|-----------------|-------------------------------------------|:-----------------:|\n| PERIOD_1W       | Every one week                            |        Yes        |\n| PERIOD_2W       | Every two weeks                           |        Yes        |\n| PERIOD_1M       | Every one month                           |        Yes        |\n| PERIOD_2M       | Every two months                          |        Yes        |\n| PERIOD_3M       | Every three months                        |        Yes        |\n| PERIOD_6M       | Every six months                          |        Yes        |\n| PERIOD_1Y       | Every one year                            |        Yes        |\n| MONTHLY_1_15    | On the first and fifteenth of every month |        No         |\n| MONTHLY_5_20    | On the fifth and twentieth of every month |        No         |\n| MONTHLY_FIRST   | On the first day of each month            |        No         |\n| MONTHLY_LAST    | On the last day of each month             |        No         |\n| QUARTERLY_1     | On the first day of each quarter          |        No         |\n| QUARTERLY_LAST  | On the last day of each quarter           |        No         |\n| YEARLY_Q1_1     | Once a year on the first day of Q1        |        No         |\n| YEARLY_Q2_1     | Once a year on the first day of Q3        |        No         |\n| YEARLY_Q3_1     | Once a year on the first day of Q4        |        No         |\n", "example": "PERIOD_1W", "enum": ["PERIOD_1W", "PERIOD_2W", "PERIOD_1M", "PERIOD_2M", "PERIOD_3M", "PERIOD_6M", "PERIOD_1Y", "MONTHLY_1_15", "MONTHLY_5_20", "MONTHLY_FIRST", "MONTHLY_LAST", "QUARTERLY_1", "QUARTERLY_LAST", "YEARLY_Q1_1", "YEARLY_Q2_1", "YEARLY_Q3_1"], "x-ref": "#/components/schemas/PeriodsEnum", "key$": "periodId" }, "enabled": { "type": "boolean", "description": "Whether the schedule is enabled or disabled", "key$": "enabled" } }, "additionalProperties": false, "x-ref": "#/components/schemas/AccountUpdaterConexSubscriptionRequest", "index$": 1 } } } }, "parameters": [{ "name": "accountId", "in": "path", "required": true, "schema": { "type": "string", "example": "120615523104", "pattern": "^\\d{12}$" }, "index$": 0 }] } }, { strict: LIVE_STRICT, t });
        }
        const client = setup.client;
        const struct = setup.struct;
        const isempty = struct.isempty;
        const select = struct.select;
        // CREATE
        const account_updater_schedule_ref01_ent = client.AccountUpdaterSchedule();
        let account_updater_schedule_ref01_data = setup.data.new.account_updater_schedule['account_updater_schedule_ref01'];
        account_updater_schedule_ref01_data['account_id'] = setup.idmap['account01'];
        account_updater_schedule_ref01_data = (await account_updater_schedule_ref01_ent.create(account_updater_schedule_ref01_data)).data();
        (0, node_assert_1.default)(null != account_updater_schedule_ref01_data);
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
    const entityDataFile = node_path_1.default.resolve(__dirname, '../../../../.sdk/test/entity/account_updater_schedule/AccountUpdaterScheduleTestData.json');
    // TODO: file ready util needed?
    const entityDataSource = Fs.readFileSync(entityDataFile).toString('utf8');
    // TODO: need a xlang JSON parse utility in voxgig/struct with better error msgs
    const entityData = JSON.parse(entityDataSource);
    options.entity = entityData.existing;
    let client = __1.BluefinPayconexSDK.test(options, extra);
    const struct = client.utility().struct;
    const merge = struct.merge;
    const transform = struct.transform;
    let idmap = transform(['account_updater_schedule01', 'account_updater_schedule02', 'account_updater_schedule03', 'account01'], {
        '`$PACK`': ['', {
                '`$KEY`': '`$COPY`',
                '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
            }]
    });
    const env = (0, utility_1.envOverride)({
        'BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_SCHEDULE_ENTID': idmap,
        'BLUEFIN_PAYCONEX_TEST_LIVE': 'FALSE',
        'BLUEFIN_PAYCONEX_TEST_EXPLAIN': 'FALSE',
        'BLUEFIN_PAYCONEX_APIKEY': '',
        'BLUEFIN_PAYCONEX_SECRET': '',
    });
    idmap = env['BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_SCHEDULE_ENTID'];
    const live = 'TRUE' === env.BLUEFIN_PAYCONEX_TEST_LIVE;
    const transport = (0, live_runner_1.createLiveTransport)();
    if (live) {
        const rawIds = process.env['BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_SCHEDULE_ENTID'];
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
//# sourceMappingURL=AccountUpdaterScheduleEntity.test.js.map