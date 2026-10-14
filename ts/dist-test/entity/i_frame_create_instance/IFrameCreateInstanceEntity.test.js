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
(0, node_test_1.describe)('IFrameCreateInstanceEntity', async () => {
    // Per-test live pacing. Delay is read from sdk-test-control.json's
    // `test.live.delayMs`; only sleeps when BLUEFIN_PAYCONEX_TEST_LIVE=TRUE.
    (0, node_test_1.afterEach)((0, utility_1.liveDelay)('BLUEFIN_PAYCONEX_TEST_LIVE'));
    (0, node_test_1.test)('instance', async () => {
        const testsdk = __1.BluefinPayconexSDK.test();
        const ent = testsdk.IFrameCreateInstance();
        (0, node_assert_1.default)(null != ent);
    });
    (0, node_test_1.test)('validate', async (t) => {
        if (null == __1.config.feature?.validate) {
            t.skip('feature not present in this SDK: validate');
            return;
        }
        const client = __1.BluefinPayconexSDK.test(undefined, { feature: { validate: { active: true } } });
        await node_assert_1.default.rejects(client.IFrameCreateInstance().create({ "account_id": 1, "payment_iframe_id": "x", "label": "x" }), (err) => 'validate_failed' === err.code);
    });
    (0, node_test_1.test)('basic', async (t) => {
        const live = 'TRUE' === process.env.BLUEFIN_PAYCONEX_TEST_LIVE;
        for (const op of ['create']) {
            if (!live && (0, utility_1.maybeSkipControl)(t, 'entityOp', 'i_frame_create_instance.' + op, live))
                return;
        }
        const setup = basicSetup();
        if (setup.live) {
            return (0, live_entity_1.runLiveEntity)(setup, { "active": true, "alias": { "field": {} }, "fields": { "amount": { "a": true, "h": "Amount", "n": "amount", "r": false, "sh": "The amount that the payment iFrame is for", "t": "`$STRING`", "key$": "amount", "index$": 0 }, "currency": { "a": true, "h": "Currency", "n": "currency", "r": false, "t": "`$STRING`", "key$": "currency", "index$": 1 }, "customer": { "a": true, "h": "Customer", "n": "customer", "r": false, "t": "`$OBJECT`", "key$": "customer", "index$": 2 }, "initializeTransaction": { "a": true, "h": "Initialize Transaction", "n": "initializeTransaction", "r": false, "sh": "Make a tranaction init in the background", "t": "`$BOOLEAN`", "key$": "initializeTransaction", "index$": 3 }, "label": { "a": true, "h": "Label", "n": "label", "r": true, "sh": "A word or short phrase that describes the iframe instance.", "t": "`$STRING`", "key$": "label", "index$": 4 }, "language": { "a": true, "h": "Language", "n": "language", "r": false, "t": "`$STRING`", "key$": "language", "index$": 5 }, "reference": { "a": true, "h": "Reference", "n": "reference", "r": false, "sh": "Merchant reference.", "t": "`$STRING`", "key$": "reference", "index$": 6 }, "timeout": { "a": true, "h": "Timeout", "n": "timeout", "r": false, "sh": "timeout in seconds", "t": "`$NUMBER`", "key$": "timeout", "index$": 7 }, "tokens": { "a": true, "h": "Tokens", "n": "tokens", "r": false, "t": "`$ARRAY`", "key$": "tokens", "index$": 8 } }, "name": "i_frame_create_instance", "op": { "create": { "input": "data", "name": "create", "points": [{ "a": true, "bf": ["amount", "currency", "customer", "initializeTransaction", "label", "language", "reference", "timeout", "tokens"], "co": { "id": "POST /api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/init", "source": "openapi3", "version": 2 }, "g": { "params": [{ "a": true, "ex": 120615523104, "k": "param", "n": "account_id", "or": "accountId", "r": true, "t": "`$STRING`", "index$": 0 }, { "a": true, "ex": "ifr_2a08d8fc30b64a8a9d8b9f0ec37b59c9", "k": "param", "n": "payment_iframe_id", "or": "iframeId", "r": true, "t": "`$STRING`", "index$": 1 }] }, "k": "http", "m": "POST", "o": "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/init", "q": { "exist": ["account_id", "payment_iframe_id"] }, "r": { "param": { "accountId": "account_id", "iframeId": "payment_iframe_id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "api" }, { "lit": "v4" }, { "lit": "accounts" }, { "var": "account_id" }, { "lit": "payment-iframe" }, { "var": "payment_iframe_id" }, { "lit": "instance" }, { "lit": "init" }], "t": { "req": { "amount": "`reqdata.amount`", "currency": "`reqdata.currency`", "customer": "`reqdata.customer`", "initializeTransaction": "`reqdata.initialize_transaction`", "label": "`reqdata.label`", "language": "`reqdata.language`", "reference": "`reqdata.reference`", "timeout": "`reqdata.timeout`", "tokens": "`reqdata.token`" }, "res": "`body`" }, "index$": 0 }], "key$": "create" } }, "relations": { "ancestors": [["$.main.kit.entity.payment_iframe"]] }, "key$": "i_frame_create_instance", "name__orig": "i_frame_create_instance", "Name": "IFrameCreateInstance", "name_": "i_frame_create_instance", "name-": "i-frame-create-instance", "NAME": "I_FRAME_CREATE_INSTANCE", "index$": 9 }, { "active": true, "entity": "i_frame_create_instance", "key$": "BasicIFrameCreateInstanceFlow", "kind": "basic", "name": "BasicIFrameCreateInstanceFlow", "param": {}, "step": [{ "a": true, "d": {}, "i": { "ref": "i_frame_create_instance_ref01" }, "m": { "account_id": "account01", "payment_iframe_id": "payment_iframe01" }, "o": "create", "s": [], "v": [], "index$": 0 }] }, 'IFrameCreateInstance', { "POST /api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/init": { "protocol": "http", "requestBody": { "required": true, "description": "Create API Key Body", "content": { "application/json": { "schema": { "required": ["label"], "type": "object", "properties": { "label": { "pattern": "^[0-9a-zA-z-_\\s]{3,100}$", "type": "string", "description": "A word or short phrase that describes the iframe instance.", "example": "Card only iframe", "key$": "label" }, "reference": { "pattern": "^[0-9a-zA-z-_\\s]{1,100}$", "type": "string", "description": "Merchant reference.", "example": "c73bcdcc-2669-4bf6-81d3-e4ae73fb11fd", "key$": "reference" }, "tokens": { "type": "array", "items": { "type": "string", "description": "A Bluefin Card or ACH Token", "example": "ewogICJwYXlsb2FkIiA6ICJjYXJkIiwKICAic291cmNlIiA6ICJpZnJhbWVfdjIiLAogICJzY3hQYXJ0bmVyS2V5IiA6ICIwNzUwZTA4NDA3YTc0NjExOWZjMTNjOTFhZTRlYjgyYSIsCiAgInR5cGUiIDogIm5ldHdvcmsiLAogICJ0b2tlbiIgOiB7CiAgICAibWVzc2FnZUlkIjogIjEyMDIyMTAyMDE1MDgwOTEwMTE5MjQ0OTgiLAogICAgInJlZmVyZW5jZSI6ICJtZXJjaGFudFJlZjEyMyIsCiAgICAiYmZpZCI6ICJkakk2TVRJd01qSXhNREl3TVRVd09EQTVNVEF4TVRreU5EUTVPSHhtTldKaU5XTmxNR1kxWmpJMVptSTRPRE15WlRSaVl6Y3paamcwTXpCbU9YeDhmQT09IiwKICAgICJ2YWx1ZXMiOiBbCiAgICAgIHsKICAgICAgICAibmFtZSI6ICJzY3hfdG9rZW5fY2FyZF9leHBpcmF0aW9uIiwKICAgICAgICAidmFsdWUiOiAiMDY3NyIKICAgICAgfSwKICAgICAgewogICAgICAgICJuYW1lIjogInNjeF90b2tlbl9jYXJkX251bWJlciIsCiAgICAgICAgInZhbHVlIjogIjQxMTExMTIyMzE2MDExMTEiCiAgICAgIH0KICAgIF0KICB9LAogICJjcmVhdGVkQXQiIDogIjIwMjItMTAtMjBUMTU6MTA6MjcuNjMyWiIsCiAgInNpZ25hdHVyZSIgOiAiU09BRVc2WjRIQ0NHU0xaSllaUU1HRlFZMlNZNlpLT1BJQUtVUTVWWlk2Q1cyM1dXWVJOSFRRV1ZPQSIKfQ" }, "key$": "tokens" }, "customer": { "type": "object", "properties": { "name": { "maxLength": 100, "type": "string", "description": "The name of the customer", "example": "Jane Smith" }, "email": { "type": "string", "example": "jsmith@example.com" }, "phone": { "pattern": "\\+\\d{6,16}$", "type": "string", "example": 14441234321 }, "billingAddress": { "required": ["address1", "city", "country", "state"], "type": "object", "properties": { "address1": {}, "address2": {}, "city": {}, "state": {}, "zip": {}, "country": {}, "company": {} }, "x-ref": "#/components/schemas/Address" } }, "x-ref": "#/components/schemas/Customer", "key$": "customer" }, "language": { "type": "string", "enum": ["ENGLISH", "SPANISH", "GERMAN", "FRENCH", "ITALIAN"], "key$": "language" }, "timeout": { "maximum": 1800, "minimum": 60, "type": "number", "description": "timeout in seconds", "example": 600, "key$": "timeout" }, "amount": { "type": "string", "description": "The amount that the payment iFrame is for", "example": "27.98", "key$": "amount" }, "currency": { "type": "string", "example": "USD", "enum": ["USD"], "x-ref": "#/components/schemas/Currency", "key$": "currency" }, "initializeTransaction": { "type": "boolean", "description": "Make a tranaction init in the background", "example": false, "key$": "initializeTransaction" } }, "additionalProperties": false, "x-ref": "#/components/schemas/IFrameInstanceRequest", "index$": 1 } } } }, "parameters": [{ "name": "accountId", "in": "path", "required": true, "schema": { "type": "string", "example": 120615523104, "pattern": "^\\d{12}$" }, "index$": 0 }, { "name": "iframeId", "in": "path", "required": true, "schema": { "type": "string", "example": "ifr_2a08d8fc30b64a8a9d8b9f0ec37b59c9", "pattern": "^ifr_[0-9a-fA-F]{32}$" }, "index$": 1 }] } }, { strict: LIVE_STRICT, t });
        }
        const client = setup.client;
        const struct = setup.struct;
        const isempty = struct.isempty;
        const select = struct.select;
        // CREATE
        const i_frame_create_instance_ref01_ent = client.IFrameCreateInstance();
        let i_frame_create_instance_ref01_data = setup.data.new.i_frame_create_instance['i_frame_create_instance_ref01'];
        i_frame_create_instance_ref01_data['account_id'] = setup.idmap['account01'];
        i_frame_create_instance_ref01_data['payment_iframe_id'] = setup.idmap['payment_iframe01'];
        i_frame_create_instance_ref01_data = (await i_frame_create_instance_ref01_ent.create(i_frame_create_instance_ref01_data)).data();
        (0, node_assert_1.default)(null != i_frame_create_instance_ref01_data);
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
    const entityDataFile = node_path_1.default.resolve(__dirname, '../../../../.sdk/test/entity/i_frame_create_instance/IFrameCreateInstanceTestData.json');
    // TODO: file ready util needed?
    const entityDataSource = Fs.readFileSync(entityDataFile).toString('utf8');
    // TODO: need a xlang JSON parse utility in voxgig/struct with better error msgs
    const entityData = JSON.parse(entityDataSource);
    options.entity = entityData.existing;
    let client = __1.BluefinPayconexSDK.test(options, extra);
    const struct = client.utility().struct;
    const merge = struct.merge;
    const transform = struct.transform;
    let idmap = transform(['i_frame_create_instance01', 'i_frame_create_instance02', 'i_frame_create_instance03', 'payment_iframe01', 'payment_iframe02', 'payment_iframe03', 'account01'], {
        '`$PACK`': ['', {
                '`$KEY`': '`$COPY`',
                '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
            }]
    });
    const env = (0, utility_1.envOverride)({
        'BLUEFIN_PAYCONEX_TEST_I_FRAME_CREATE_INSTANCE_ENTID': idmap,
        'BLUEFIN_PAYCONEX_TEST_LIVE': 'FALSE',
        'BLUEFIN_PAYCONEX_TEST_EXPLAIN': 'FALSE',
        'BLUEFIN_PAYCONEX_APIKEY': '',
        'BLUEFIN_PAYCONEX_SECRET': '',
    });
    idmap = env['BLUEFIN_PAYCONEX_TEST_I_FRAME_CREATE_INSTANCE_ENTID'];
    const live = 'TRUE' === env.BLUEFIN_PAYCONEX_TEST_LIVE;
    const transport = (0, live_runner_1.createLiveTransport)();
    if (live) {
        const rawIds = process.env['BLUEFIN_PAYCONEX_TEST_I_FRAME_CREATE_INSTANCE_ENTID'];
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
//# sourceMappingURL=IFrameCreateInstanceEntity.test.js.map