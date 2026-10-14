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
(0, node_test_1.describe)('IFrameInstanceEntity', async () => {
    // Per-test live pacing. Delay is read from sdk-test-control.json's
    // `test.live.delayMs`; only sleeps when BLUEFIN_PAYCONEX_TEST_LIVE=TRUE.
    (0, node_test_1.afterEach)((0, utility_1.liveDelay)('BLUEFIN_PAYCONEX_TEST_LIVE'));
    (0, node_test_1.test)('instance', async () => {
        const testsdk = __1.BluefinPayconexSDK.test();
        const ent = testsdk.IFrameInstance();
        (0, node_assert_1.default)(null != ent);
    });
    (0, node_test_1.test)('validate', async (t) => {
        if (null == __1.config.feature?.validate) {
            t.skip('feature not present in this SDK: validate');
            return;
        }
        const client = __1.BluefinPayconexSDK.test(undefined, { feature: { validate: { active: true } } });
        await node_assert_1.default.rejects(client.IFrameInstance().load({ "account_id": 1, "id": "x", "payment_iframe_id": "x" }), (err) => 'validate_failed' === err.code);
    });
    (0, node_test_1.test)('basic', async (t) => {
        const live = 'TRUE' === process.env.BLUEFIN_PAYCONEX_TEST_LIVE;
        for (const op of ['load']) {
            if (!live && (0, utility_1.maybeSkipControl)(t, 'entityOp', 'i_frame_instance.' + op, live))
                return;
        }
        const setup = basicSetup();
        if (setup.live) {
            return (0, live_entity_1.runLiveEntity)(setup, { "active": true, "alias": { "field": {} }, "fields": { "id": { "a": true, "h": "Id", "n": "id", "r": false, "t": "`$STRING`", "key$": "id", "index$": 0 } }, "id": { "field": "id", "name": "id" }, "name": "i_frame_instance", "op": { "load": { "input": "data", "name": "load", "points": [{ "a": true, "co": { "id": "GET /api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/{iframeInstanceId}", "source": "openapi3", "version": 2 }, "g": { "params": [{ "a": true, "ex": 120615523104, "k": "param", "n": "account_id", "or": "accountId", "r": true, "t": "`$STRING`", "index$": 0 }, { "a": true, "ex": "ifri_2a08d8fc30b64a8a9d8b9f0ec37b59c9", "k": "param", "n": "id", "or": "iframeInstanceId", "r": true, "t": "`$STRING`", "index$": 1 }, { "a": true, "ex": "ifr_2a08d8fc30b64a8a9d8b9f0ec37b59c9", "k": "param", "n": "payment_iframe_id", "or": "iframeId", "r": true, "t": "`$STRING`", "index$": 2 }] }, "k": "http", "m": "GET", "o": "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/{iframeInstanceId}", "q": { "exist": ["account_id", "id", "payment_iframe_id"] }, "r": { "param": { "accountId": "account_id", "iframeId": "payment_iframe_id", "iframeInstanceId": "id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "api" }, { "lit": "v4" }, { "lit": "accounts" }, { "var": "account_id" }, { "lit": "payment-iframe" }, { "var": "payment_iframe_id" }, { "lit": "instance" }, { "var": "id" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 0 }], "key$": "load" } }, "relations": { "ancestors": [["$.main.kit.entity.payment_iframe"]] }, "key$": "i_frame_instance", "name__orig": "i_frame_instance", "Name": "IFrameInstance", "name_": "i_frame_instance", "name-": "i-frame-instance", "NAME": "I_FRAME_INSTANCE", "index$": 10 }, { "active": true, "entity": "i_frame_instance", "key$": "BasicIFrameInstanceFlow", "kind": "basic", "name": "BasicIFrameInstanceFlow", "param": {}, "step": [{ "a": true, "d": {}, "i": { "ref": "i_frame_instance_ref01", "srcdatavar": "i_frame_instance_ref01_data", "suffix": "_dt0" }, "m": { "account_id": "account01", "id": "i_frame_instance01", "payment_iframe_id": "payment_iframe01" }, "o": "load", "s": [], "v": [{ "apply": "TextFieldMark", "def": { "mark": "Mark01-i_frame_instance_ref01" } }], "index$": 0 }] }, 'IFrameInstance', { "GET /api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/{iframeInstanceId}": { "protocol": "http", "parameters": [{ "name": "accountId", "in": "path", "required": true, "schema": { "type": "string", "example": 120615523104, "pattern": "^\\d{12}$" }, "index$": 0 }, { "name": "iframeId", "in": "path", "required": true, "schema": { "type": "string", "example": "ifr_2a08d8fc30b64a8a9d8b9f0ec37b59c9", "pattern": "^ifr_[0-9a-fA-F]{32}$" }, "index$": 1 }, { "name": "iframeInstanceId", "in": "path", "required": true, "schema": { "type": "string", "example": "ifri_2a08d8fc30b64a8a9d8b9f0ec37b59c9", "pattern": "^ifri_[0-9a-fA-F]{32}$" }, "index$": 2 }] } }, { strict: LIVE_STRICT, t });
        }
        const client = setup.client;
        const struct = setup.struct;
        const isempty = struct.isempty;
        const select = struct.select;
        let i_frame_instance_ref01_data = Object.values(setup.data.existing.i_frame_instance)[0];
        // LOAD
        const i_frame_instance_ref01_ent = client.IFrameInstance();
        const i_frame_instance_ref01_match_dt0 = {};
        i_frame_instance_ref01_match_dt0.id = i_frame_instance_ref01_data.id;
        i_frame_instance_ref01_match_dt0['account_id'] = setup.idmap['account_id'] ?? setup.idmap['account01'];
        i_frame_instance_ref01_match_dt0['payment_iframe_id'] = setup.idmap['payment_iframe_id'] ?? setup.idmap['payment_iframe01'];
        const i_frame_instance_ref01_data_dt0 = (await i_frame_instance_ref01_ent.load(i_frame_instance_ref01_match_dt0)).data();
        (0, node_assert_1.default)(i_frame_instance_ref01_data_dt0.id === i_frame_instance_ref01_data.id);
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
    const entityDataFile = node_path_1.default.resolve(__dirname, '../../../../.sdk/test/entity/i_frame_instance/IFrameInstanceTestData.json');
    // TODO: file ready util needed?
    const entityDataSource = Fs.readFileSync(entityDataFile).toString('utf8');
    // TODO: need a xlang JSON parse utility in voxgig/struct with better error msgs
    const entityData = JSON.parse(entityDataSource);
    options.entity = entityData.existing;
    let client = __1.BluefinPayconexSDK.test(options, extra);
    const struct = client.utility().struct;
    const merge = struct.merge;
    const transform = struct.transform;
    let idmap = transform(['i_frame_instance01', 'i_frame_instance02', 'i_frame_instance03', 'payment_iframe01', 'payment_iframe02', 'payment_iframe03', 'account01'], {
        '`$PACK`': ['', {
                '`$KEY`': '`$COPY`',
                '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
            }]
    });
    const env = (0, utility_1.envOverride)({
        'BLUEFIN_PAYCONEX_TEST_I_FRAME_INSTANCE_ENTID': idmap,
        'BLUEFIN_PAYCONEX_TEST_LIVE': 'FALSE',
        'BLUEFIN_PAYCONEX_TEST_EXPLAIN': 'FALSE',
        'BLUEFIN_PAYCONEX_APIKEY': '',
        'BLUEFIN_PAYCONEX_SECRET': '',
    });
    idmap = env['BLUEFIN_PAYCONEX_TEST_I_FRAME_INSTANCE_ENTID'];
    const live = 'TRUE' === env.BLUEFIN_PAYCONEX_TEST_LIVE;
    const transport = (0, live_runner_1.createLiveTransport)();
    if (live) {
        const rawIds = process.env['BLUEFIN_PAYCONEX_TEST_I_FRAME_INSTANCE_ENTID'];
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
//# sourceMappingURL=IFrameInstanceEntity.test.js.map