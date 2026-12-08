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
        await node_assert_1.default.rejects(client.AccountUpdaterSubscriptionWithResult().create({ "account_id": 1, "subscription_id": "x" }), (err) => 'validate_failed' === err.code);
    });
    (0, node_test_1.test)('create-route', async () => {
        const client = __1.BluefinPayconexSDK.test();
        const given = { account_id: "route101", subscription_id: "route102" };
        const dflt = __1.BluefinPayconexSDK.test(undefined, { params: given });
        for (const [ent, data] of [[client.AccountUpdaterSubscriptionWithResult(given), {}], [client.AccountUpdaterSubscriptionWithResult(), given], [dflt.AccountUpdaterSubscriptionWithResult(), {}]]) {
            const explain = {};
            await ent.create({ ...data }, { explain });
            for (const val of Object.values(given)) {
                (0, node_assert_1.default)(String(explain.fetchdef?.url).includes(String(val)), String(explain.fetchdef?.url));
            }
        }
    });
    (0, node_test_1.test)('direct-route', async () => {
        const given = { account_id: "route101", subscription_id: "route102" };
        const fetchdef = await __1.BluefinPayconexSDK.test(undefined, { params: given })
            .prepare({ path: "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/pan", method: 'GET' });
        for (const val of Object.values(given)) {
            (0, node_assert_1.default)(String(fetchdef?.url).includes(String(val)), String(fetchdef?.url ?? fetchdef));
        }
    });
    (0, node_test_1.test)('basic', async (t) => {
        const live = 'TRUE' === process.env.BLUEFIN_PAYCONEX_TEST_LIVE;
        for (const op of ['create']) {
            if (!live && (0, utility_1.maybeSkipControl)(t, 'entityOp', 'account_updater_subscription_with_result.' + op, live))
                return;
        }
        const setup = basicSetup();
        if (setup.live) {
            return (0, live_entity_1.runLiveEntity)(setup, { "active": true, "alias": { "field": {} }, "fields": { "account_updater_pan_updates": { "a": true, "h": "Account Updater Pan Updates", "n": "account_updater_pan_updates", "r": false, "sh": "Details about the subscription to create", "syn": true, "t": "`$ARRAY`", "key$": "account_updater_pan_updates", "index$": 0 }, "createdAt": { "a": true, "fo": "date-time", "h": "Created At", "n": "createdAt", "r": false, "sh": "When this schedule was created", "t": "`$STRING`", "key$": "createdAt", "index$": 1 }, "enabled": { "a": true, "h": "Enabled", "n": "enabled", "r": false, "sh": "Whether this schedule is enabled or not", "t": "`$BOOLEAN`", "key$": "enabled", "index$": 2 }, "id": { "a": true, "h": "Id", "n": "id", "r": false, "sh": "The ID of the schedule", "t": "`$STRING`", "key$": "id", "index$": 3 }, "periodDate": { "a": true, "fo": "date", "h": "Period Date", "n": "periodDate", "r": false, "sh": "The date that should be used to calculate when a schedule should run", "t": "`$STRING`", "key$": "periodDate", "index$": 4 }, "periodId": { "a": true, "h": "Period Id", "n": "periodId", "r": false, "sh": "How often a specified action should happen.", "t": "`$STRING`", "key$": "periodId", "index$": 5 }, "records": { "a": true, "h": "Records", "n": "records", "r": false, "t": "`$ARRAY`", "key$": "records", "index$": 6 }, "responseFormat": { "a": true, "h": "Response Format", "n": "responseFormat", "r": false, "sh": "The formats that an Account Updater schedule can be created with, and that the values can be returned in.", "t": "`$STRING`", "key$": "responseFormat", "index$": 7 }, "templateRef": { "a": true, "h": "Template Ref", "n": "templateRef", "r": false, "sh": "The ShieldConex template reference", "t": "`$STRING`", "key$": "templateRef", "index$": 8 }, "updatedAt": { "a": true, "fo": "date-time", "h": "Updated At", "n": "updatedAt", "r": false, "sh": "When this record was last updated", "t": "`$STRING`", "key$": "updatedAt", "index$": 9 } }, "id": { "field": "id", "name": "id" }, "name": "account_updater_subscription_with_result", "op": { "create": { "input": "data", "name": "create", "points": [{ "a": true, "bf": ["account_updater_pan_updates"], "co": { "id": "POST /api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/pan", "source": "openapi3", "version": 2 }, "g": { "params": [{ "a": true, "ex": 120615523104, "k": "param", "n": "account_id", "or": "account", "r": true, "t": "`$STRING`", "index$": 0 }, { "a": true, "ex": "css_42ffe2fd59e74d719970f1c966430323", "k": "param", "n": "subscription_id", "or": "subscriptionId", "r": true, "t": "`$STRING`", "index$": 1 }] }, "k": "http", "m": "POST", "o": "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/pan", "q": { "exist": ["account_id", "account_updater_pan_updates", "subscription_id"] }, "r": { "param": { "account": "account_id", "subscriptionId": "subscription_id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "api" }, { "lit": "v4" }, { "lit": "accounts" }, { "var": "account_id" }, { "lit": "account-updater" }, { "lit": "subscriptions" }, { "var": "subscription_id" }, { "lit": "pan" }], "t": { "req": "`reqdata.account_updater_pan_updates`", "res": "`body`" }, "index$": 0 }, { "a": true, "bf": ["account_updater_token_updates"], "co": { "id": "POST /api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/payconex", "source": "openapi3", "version": 2 }, "g": { "params": [{ "a": true, "ex": 120615523104, "k": "param", "n": "account_id", "or": "account", "r": true, "t": "`$STRING`", "index$": 0 }, { "a": true, "ex": "css_42ffe2fd59e74d719970f1c966430323", "k": "param", "n": "subscription_id", "or": "subscriptionId", "r": true, "t": "`$STRING`", "index$": 1 }] }, "k": "http", "m": "POST", "o": "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/payconex", "q": { "$action": "payconex", "exist": ["account_id", "account_updater_token_updates", "subscription_id"] }, "r": { "param": { "account": "account_id", "subscriptionId": "subscription_id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "api" }, { "lit": "v4" }, { "lit": "accounts" }, { "var": "account_id" }, { "lit": "account-updater" }, { "lit": "subscriptions" }, { "var": "subscription_id" }, { "lit": "payconex" }], "t": { "req": "`reqdata.account_updater_token_updates`", "res": "`body`" }, "index$": 1 }, { "a": true, "bf": ["account_updater_shieldconex_updates"], "co": { "id": "POST /api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/shieldconex", "source": "openapi3", "version": 2 }, "g": { "params": [{ "a": true, "ex": 120615523104, "k": "param", "n": "account_id", "or": "account", "r": true, "t": "`$STRING`", "index$": 0 }, { "a": true, "ex": "css_42ffe2fd59e74d719970f1c966430323", "k": "param", "n": "subscription_id", "or": "subscriptionId", "r": true, "t": "`$STRING`", "index$": 1 }] }, "k": "http", "m": "POST", "o": "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/shieldconex", "q": { "$action": "shieldconex", "exist": ["account_id", "account_updater_shieldconex_updates", "subscription_id"] }, "r": { "param": { "account": "account_id", "subscriptionId": "subscription_id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "api" }, { "lit": "v4" }, { "lit": "accounts" }, { "var": "account_id" }, { "lit": "account-updater" }, { "lit": "subscriptions" }, { "var": "subscription_id" }, { "lit": "shieldconex" }], "t": { "req": "`reqdata.account_updater_shieldconex_updates`", "res": "`body`" }, "index$": 2 }], "key$": "create" } }, "relations": { "ancestors": [["$.main.kit.entity.account", "$.main.kit.entity.subscription"]] }, "key$": "account_updater_subscription_with_result", "fact": { "desc": { "cell": "", "code": "", "codecell": "", "flat": "", "inline": "", "label": "", "link": "", "raw": "", "text": "", "vendor": true } }, "name__orig": "account_updater_subscription_with_result", "Name": "AccountUpdaterSubscriptionWithResult", "name_": "account_updater_subscription_with_result", "name-": "account-updater-subscription-with-result", "NAME": "ACCOUNT_UPDATER_SUBSCRIPTION_WITH_RESULT", "index$": 2 }, { "active": true, "entity": "account_updater_subscription_with_result", "key$": "BasicAccountUpdaterSubscriptionWithResultFlow", "kind": "basic", "name": "BasicAccountUpdaterSubscriptionWithResultFlow", "param": {}, "step": [{ "a": true, "d": {}, "i": { "ref": "account_updater_subscription_with_result_ref01" }, "m": { "account_id": "account01", "subscription_id": "subscription01" }, "o": "create", "s": [], "v": [], "index$": 0 }] }, 'AccountUpdaterSubscriptionWithResult', { "POST /api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/pan": { "protocol": "http", "requestBody": { "description": "Details about the subscription to create", "required": true, "content": { "application/json": { "schema": { "type": "array", "items": { "required": ["expiry", "pan"], "type": "object", "properties": { "pan": { "maxLength": 19, "minLength": 13, "type": "string", "description": "The PAN to be submitted to AccountUpdater", "example": "4444333322221111" }, "expiry": { "maxLength": 4, "minLength": 4, "type": "string", "description": "The expiration of the card", "example": "1230" }, "enabled": { "type": "boolean", "description": "Whether this schedule should be sent to AccountUpdater or not" } }, "additionalProperties": false, "x-ref": "#/components/schemas/AccountUpdaterPANUpdate" } } } } }, "parameters": [{ "name": "account", "in": "path", "required": true, "schema": { "type": "string", "example": 120615523104, "pattern": "^\\d{12}$" }, "index$": 0 }, { "name": "subscriptionId", "in": "path", "required": true, "schema": { "type": "string", "example": "css_42ffe2fd59e74d719970f1c966430323", "pattern": "^css_[\\dA-Za-z]{32}$" }, "index$": 1 }] }, "POST /api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/payconex": { "protocol": "http", "requestBody": { "description": "Details about the subscription to create", "required": true, "content": { "application/json": { "schema": { "type": "array", "items": { "required": ["token"], "type": "object", "properties": { "token": { "oneOf": [{ "pattern": "^[0-9]{1,12}$", "type": "string", "description": "The PayConex transaction ID", "example": "100001234567", "x-ref": "#/components/schemas/PayconexTokenString" }, { "maximum": 999999999999, "minimum": 1, "type": "integer", "description": "The PayConex transaction ID", "example": 100001234567, "x-ref": "#/components/schemas/PayconexTokenInt" }] }, "enabled": { "type": "boolean", "description": "Whether this schedule should be sent to AccountUpdater or not" } }, "additionalProperties": false, "x-ref": "#/components/schemas/AccountUpdaterTokenUpdate" } } } } }, "parameters": [{ "name": "account", "in": "path", "required": true, "schema": { "type": "string", "example": 120615523104, "pattern": "^\\d{12}$" }, "index$": 0 }, { "name": "subscriptionId", "in": "path", "required": true, "schema": { "type": "string", "example": "css_42ffe2fd59e74d719970f1c966430323", "pattern": "^css_[\\dA-Za-z]{32}$" }, "index$": 1 }] }, "POST /api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/shieldconex": { "protocol": "http", "requestBody": { "description": "Details about the records to add to the existing subscription", "required": true, "content": { "application/json": { "schema": { "type": "array", "items": { "required": ["bfid", "expiry", "token"], "type": "object", "properties": { "token": { "oneOf": [{ "pattern": "^[0-9]{1,12}$", "type": "string", "description": "The PayConex transaction ID", "example": "100001234567", "x-ref": "#/components/schemas/PayconexTokenString" }, { "maximum": 999999999999, "minimum": 1, "type": "integer", "description": "The PayConex transaction ID", "example": 100001234567, "x-ref": "#/components/schemas/PayconexTokenInt" }] }, "bfid": { "maxLength": 1024, "minLength": 1, "type": "string", "example": "djE6MTIwMjAxMTEzMTE1NTA1MTAzMTAzMDQyMXxhZDhkNDQzNDhjNWVhNzc5NmMxMjVmNjZkY2Q1MDIxNHw2czdyYXp5djIvMD18U1ZUMjAxOTA0MTgxMkRFVg==" }, "enabled": { "type": "boolean", "description": "Whether this schedule should be sent to AccountUpdater or not" }, "expiry": { "pattern": "^\\d{4}$", "type": "string", "description": "The expiration of the card", "example": "1230" } }, "additionalProperties": false, "x-ref": "#/components/schemas/AccountUpdaterShieldconexUpdate" } } } } }, "parameters": [{ "name": "account", "in": "path", "required": true, "schema": { "type": "string", "example": 120615523104, "pattern": "^\\d{12}$" }, "index$": 0 }, { "name": "subscriptionId", "in": "path", "required": true, "schema": { "type": "string", "example": "css_42ffe2fd59e74d719970f1c966430323", "pattern": "^css_[\\dA-Za-z]{32}$" }, "index$": 1 }] } }, { strict: LIVE_STRICT, t }, 'TRUE' === process.env.VOXGIG_GETONLY_GUARD ? { "account_updater_subscription_with_result.create.0": "GET-only live run: needs POST /api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/pan" } : {});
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
    let idmap = transform(['account_updater_subscription_with_result01', 'account_updater_subscription_with_result02', 'account_updater_subscription_with_result03', 'account01', 'account02', 'account03', 'subscription01', 'subscription02', 'subscription03'], {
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