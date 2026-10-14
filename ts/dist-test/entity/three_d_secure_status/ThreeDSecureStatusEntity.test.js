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
(0, node_test_1.describe)('ThreeDSecureStatusEntity', async () => {
    // Per-test live pacing. Delay is read from sdk-test-control.json's
    // `test.live.delayMs`; only sleeps when BLUEFIN_PAYCONEX_TEST_LIVE=TRUE.
    (0, node_test_1.afterEach)((0, utility_1.liveDelay)('BLUEFIN_PAYCONEX_TEST_LIVE'));
    (0, node_test_1.test)('instance', async () => {
        const testsdk = __1.BluefinPayconexSDK.test();
        const ent = testsdk.ThreeDSecureStatus();
        (0, node_assert_1.default)(null != ent);
    });
    (0, node_test_1.test)('validate', async (t) => {
        if (null == __1.config.feature?.validate) {
            t.skip('feature not present in this SDK: validate');
            return;
        }
        const client = __1.BluefinPayconexSDK.test(undefined, { feature: { validate: { active: true } } });
        await node_assert_1.default.rejects(client.ThreeDSecureStatus().load({ "account_id": 1, "resource_id": "x" }), (err) => 'validate_failed' === err.code);
    });
    (0, node_test_1.test)('basic', async (t) => {
        const live = 'TRUE' === process.env.BLUEFIN_PAYCONEX_TEST_LIVE;
        for (const op of []) {
            if (!live && (0, utility_1.maybeSkipControl)(t, 'entityOp', 'three_d_secure_status.' + op, live))
                return;
        }
        const setup = basicSetup();
        if (setup.live) {
            return (0, live_entity_1.runLiveEntity)(setup, { "active": true, "alias": { "field": {} }, "fields": { "error": { "a": true, "h": "Error", "n": "error", "r": false, "t": "`$OBJECT`", "key$": "error", "index$": 0 }, "info": { "a": true, "h": "Info", "n": "info", "r": false, "t": "`$OBJECT`", "key$": "info", "index$": 1 }, "serverTransactionID": { "a": true, "h": "Server Transaction Id", "n": "serverTransactionID", "r": false, "sh": "server transaction id", "t": "`$STRING`", "key$": "serverTransactionID", "index$": 2 }, "status": { "a": true, "h": "Status", "n": "status", "r": false, "sh": "3DS Internal status", "t": "`$STRING`", "key$": "status", "index$": 3 }, "threeDSecure": { "a": true, "h": "Three D Secure", "n": "threeDSecure", "r": false, "t": "`$OBJECT`", "key$": "threeDSecure", "index$": 4 }, "threeDSecureId": { "a": true, "h": "Three D Secure Id", "n": "threeDSecureId", "r": false, "sh": "3DSecure transaction id", "t": "`$STRING`", "key$": "threeDSecureId", "index$": 5 } }, "name": "three_d_secure_status", "op": { "load": { "input": "data", "name": "load", "points": [{ "a": true, "co": { "id": "GET /api/v4/accounts/{accountId}/3DS/{resourceId}/status", "source": "openapi3", "version": 2 }, "g": { "params": [{ "a": true, "ex": "120615523104", "k": "param", "n": "account_id", "or": "accountId", "r": true, "t": "`$STRING`", "index$": 0 }, { "a": true, "ex": "tds_23d0e53de3c64e94887116da65abc8ce", "k": "param", "n": "resource_id", "or": "resourceId", "r": true, "t": "`$STRING`", "index$": 1 }] }, "k": "http", "m": "GET", "o": "/api/v4/accounts/{accountId}/3DS/{resourceId}/status", "q": { "exist": ["account_id", "resource_id"] }, "r": { "param": { "accountId": "account_id", "resourceId": "resource_id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "api" }, { "lit": "v4" }, { "lit": "accounts" }, { "var": "account_id" }, { "lit": "3DS" }, { "var": "resource_id" }, { "lit": "status" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 0 }], "key$": "load" } }, "relations": { "ancestors": [] }, "key$": "three_d_secure_status", "name__orig": "three_d_secure_status", "Name": "ThreeDSecureStatus", "name_": "three_d_secure_status", "name-": "three-d-secure-status", "NAME": "THREE_D_SECURE_STATUS", "index$": 17 }, { "active": true, "entity": "three_d_secure_status", "key$": "BasicThreeDSecureStatusFlow", "kind": "basic", "name": "BasicThreeDSecureStatusFlow", "param": {}, "step": [{ "a": false, "d": {}, "i": { "ref": "three_d_secure_status_ref01", "srcdatavar": "three_d_secure_status_ref01_data", "suffix": "_dt0" }, "m": { "account_id": "account01", "id": "three_d_secure_status01" }, "o": "load", "s": [], "v": [{ "apply": "TextFieldMark", "def": { "mark": "Mark01-three_d_secure_status_ref01" } }], "unreachable": true }] }, 'ThreeDSecureStatus', { "GET /api/v4/accounts/{accountId}/3DS/{resourceId}/status": { "protocol": "http", "parameters": [{ "name": "accountId", "in": "path", "required": true, "schema": { "type": "string", "example": "120615523104", "pattern": "^\\d{12}$" }, "index$": 0 }, { "name": "resourceId", "in": "path", "required": true, "schema": { "type": "string", "example": "tds_23d0e53de3c64e94887116da65abc8ce", "pattern": "^tds_[0-9a-fA-F]{32}$" }, "index$": 1 }] } }, { strict: LIVE_STRICT, t });
        }
        const client = setup.client;
        const struct = setup.struct;
        const isempty = struct.isempty;
        const select = struct.select;
        let three_d_secure_status_ref01_data = Object.values(setup.data.existing.three_d_secure_status)[0];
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
    const entityDataFile = node_path_1.default.resolve(__dirname, '../../../../.sdk/test/entity/three_d_secure_status/ThreeDSecureStatusTestData.json');
    // TODO: file ready util needed?
    const entityDataSource = Fs.readFileSync(entityDataFile).toString('utf8');
    // TODO: need a xlang JSON parse utility in voxgig/struct with better error msgs
    const entityData = JSON.parse(entityDataSource);
    options.entity = entityData.existing;
    let client = __1.BluefinPayconexSDK.test(options, extra);
    const struct = client.utility().struct;
    const merge = struct.merge;
    const transform = struct.transform;
    let idmap = transform(['three_d_secure_status01', 'three_d_secure_status02', 'three_d_secure_status03'], {
        '`$PACK`': ['', {
                '`$KEY`': '`$COPY`',
                '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
            }]
    });
    const env = (0, utility_1.envOverride)({
        'BLUEFIN_PAYCONEX_TEST_THREE_D_SECURE_STATUS_ENTID': idmap,
        'BLUEFIN_PAYCONEX_TEST_LIVE': 'FALSE',
        'BLUEFIN_PAYCONEX_TEST_EXPLAIN': 'FALSE',
        'BLUEFIN_PAYCONEX_APIKEY': '',
        'BLUEFIN_PAYCONEX_SECRET': '',
    });
    idmap = env['BLUEFIN_PAYCONEX_TEST_THREE_D_SECURE_STATUS_ENTID'];
    const live = 'TRUE' === env.BLUEFIN_PAYCONEX_TEST_LIVE;
    const transport = (0, live_runner_1.createLiveTransport)();
    if (live) {
        const rawIds = process.env['BLUEFIN_PAYCONEX_TEST_THREE_D_SECURE_STATUS_ENTID'];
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
//# sourceMappingURL=ThreeDSecureStatusEntity.test.js.map