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
(0, node_test_1.describe)('ThreeDSecureBrowserInitEntity', async () => {
    // Per-test live pacing. Delay is read from sdk-test-control.json's
    // `test.live.delayMs`; only sleeps when BLUEFIN_PAYCONEX_TEST_LIVE=TRUE.
    (0, node_test_1.afterEach)((0, utility_1.liveDelay)('BLUEFIN_PAYCONEX_TEST_LIVE'));
    (0, node_test_1.test)('instance', async () => {
        const testsdk = __1.BluefinPayconexSDK.test();
        const ent = testsdk.ThreeDSecureBrowserInit();
        (0, node_assert_1.default)(null != ent);
    });
    (0, node_test_1.test)('validate', async (t) => {
        if (null == __1.config.feature?.validate) {
            t.skip('feature not present in this SDK: validate');
            return;
        }
        const client = __1.BluefinPayconexSDK.test(undefined, { feature: { validate: { active: true } } });
        await node_assert_1.default.rejects(client.ThreeDSecureBrowserInit().create({ "account_id": 1, "expiry": "x", "pan": "x" }), (err) => 'validate_failed' === err.code);
    });
    (0, node_test_1.test)('create-route', async () => {
        const client = __1.BluefinPayconexSDK.test();
        const given = { account_id: "route101" };
        const dflt = __1.BluefinPayconexSDK.test(undefined, { params: given });
        for (const [ent, data] of [[client.ThreeDSecureBrowserInit(given), {}], [client.ThreeDSecureBrowserInit(), given], [dflt.ThreeDSecureBrowserInit(), {}]]) {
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
            .prepare({ path: "/api/v4/accounts/{accountId}/3DS/init-card-details", method: 'GET' });
        for (const val of Object.values(given)) {
            (0, node_assert_1.default)(String(fetchdef?.url).includes(String(val)), String(fetchdef?.url ?? fetchdef));
        }
    });
    (0, node_test_1.test)('basic', async (t) => {
        const live = 'TRUE' === process.env.BLUEFIN_PAYCONEX_TEST_LIVE;
        for (const op of ['create']) {
            if (!live && (0, utility_1.maybeSkipControl)(t, 'entityOp', 'three_d_secure_browser_init.' + op, live))
                return;
        }
        const setup = basicSetup();
        if (setup.live) {
            return (0, live_entity_1.runLiveEntity)(setup, { "active": true, "alias": { "field": {} }, "fields": { "acsResultUrl": { "a": true, "h": "Acs Result Url", "n": "acsResultUrl", "r": false, "sh": "acs result checker url", "t": ["`$ONE`", ["`$STRING`", "`$NULL`"]], "key$": "acsResultUrl", "index$": 0 }, "acsUrl": { "a": true, "h": "Acs Url", "n": "acsUrl", "r": false, "sh": "acs url", "t": ["`$ONE`", ["`$STRING`", "`$NULL`"]], "key$": "acsUrl", "index$": 1 }, "cvv": { "a": true, "fo": "number", "h": "Cvv", "n": "cvv", "r": false, "t": "`$STRING`", "key$": "cvv", "index$": 2 }, "expiry": { "a": true, "h": "Expiry", "n": "expiry", "r": true, "sh": "The expiration date of the card", "t": "`$STRING`", "key$": "expiry", "index$": 3 }, "pan": { "a": true, "fo": "number", "h": "Pan", "n": "pan", "r": true, "t": "`$STRING`", "key$": "pan", "index$": 4 }, "paymentDetailsReference": { "a": true, "h": "Payment Details Reference", "n": "paymentDetailsReference", "r": false, "sh": "This is a reference to your payment details, separate to your Bluefin Payment token reference", "t": "`$STRING`", "key$": "paymentDetailsReference", "index$": 5 }, "serverTransactionID": { "a": true, "h": "Server Transaction Id", "n": "serverTransactionID", "r": false, "sh": "server transaction id", "t": "`$STRING`", "key$": "serverTransactionID", "index$": 6 }, "status": { "a": true, "h": "Status", "n": "status", "r": false, "sh": "3DS Internal status", "t": "`$STRING`", "key$": "status", "index$": 7 }, "threeDSecureData": { "a": true, "h": "Three D Secure Data", "n": "threeDSecureData", "r": false, "sh": "Acs method base 64 encoded url and token", "t": "`$STRING`", "key$": "threeDSecureData", "index$": 8 }, "threeDSecureId": { "a": true, "h": "Three D Secure Id", "n": "threeDSecureId", "r": false, "sh": "3DSecure transaction id", "t": "`$STRING`", "key$": "threeDSecureId", "index$": 9 } }, "name": "three_d_secure_browser_init", "op": { "create": { "input": "data", "name": "create", "points": [{ "a": true, "bf": ["cvv", "expiry", "pan"], "co": { "id": "POST /api/v4/accounts/{accountId}/3DS/init-card-details", "source": "openapi3", "version": 2 }, "g": { "params": [{ "a": true, "ex": "120615523104", "k": "param", "n": "account_id", "or": "accountId", "r": true, "t": "`$STRING`", "index$": 0 }] }, "k": "http", "m": "POST", "o": "/api/v4/accounts/{accountId}/3DS/init-card-details", "q": { "exist": ["account_id"] }, "r": { "param": { "accountId": "account_id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "api" }, { "lit": "v4" }, { "lit": "accounts" }, { "var": "account_id" }, { "lit": "3DS" }, { "lit": "init-card-details" }], "t": { "req": { "cvv": "`reqdata.cvv`", "expiry": "`reqdata.expiry`", "pan": "`reqdata.pan`" }, "res": "`body`" }, "index$": 0 }], "key$": "create" } }, "relations": { "ancestors": [["$.main.kit.entity.account"]] }, "key$": "three_d_secure_browser_init", "fact": { "desc": { "cell": "", "code": "", "codecell": "", "flat": "", "inline": "", "label": "", "link": "", "raw": "", "text": "", "vendor": true } }, "name__orig": "three_d_secure_browser_init", "Name": "ThreeDSecureBrowserInit", "name_": "three_d_secure_browser_init", "name-": "three-d-secure-browser-init", "NAME": "THREE_D_SECURE_BROWSER_INIT", "index$": 15 }, { "active": true, "entity": "three_d_secure_browser_init", "key$": "BasicThreeDSecureBrowserInitFlow", "kind": "basic", "name": "BasicThreeDSecureBrowserInitFlow", "param": {}, "step": [{ "a": true, "d": {}, "i": { "ref": "three_d_secure_browser_init_ref01" }, "m": { "account_id": "account01" }, "o": "create", "s": [], "v": [], "index$": 0 }] }, 'ThreeDSecureBrowserInit', { "POST /api/v4/accounts/{accountId}/3DS/init-card-details": { "protocol": "http", "requestBody": { "required": true, "description": "???", "content": { "application/json": { "schema": { "type": "object", "additionalProperties": false, "required": ["pan", "expiry"], "properties": { "pan": { "type": "string", "format": "number", "minLength": 13, "maxLength": 19, "example": "4444333322221111", "key$": "pan" }, "expiry": { "type": "string", "example": "1233", "description": "The expiration date of the card", "pattern": "^[\\d]{3,4}$", "key$": "expiry" }, "cvv": { "type": "string", "format": "number", "minLength": 3, "maxLength": 4, "example": "555", "key$": "cvv" } } } } } }, "parameters": [{ "name": "accountId", "in": "path", "required": true, "schema": { "type": "string", "example": "120615523104", "pattern": "^\\d{12}$" }, "index$": 0 }] } }, { strict: LIVE_STRICT, t }, 'TRUE' === process.env.VOXGIG_GETONLY_GUARD ? { "three_d_secure_browser_init.create.0": "GET-only live run: needs POST /api/v4/accounts/{accountId}/3DS/init-card-details" } : {});
        }
        const client = setup.client;
        const struct = setup.struct;
        const isempty = struct.isempty;
        const select = struct.select;
        // CREATE
        const three_d_secure_browser_init_ref01_ent = client.ThreeDSecureBrowserInit();
        let three_d_secure_browser_init_ref01_data = setup.data.new.three_d_secure_browser_init['three_d_secure_browser_init_ref01'];
        three_d_secure_browser_init_ref01_data['account_id'] = setup.idmap['account01'];
        three_d_secure_browser_init_ref01_data = (await three_d_secure_browser_init_ref01_ent.create(three_d_secure_browser_init_ref01_data)).data();
        (0, node_assert_1.default)(null != three_d_secure_browser_init_ref01_data);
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
    const entityDataFile = node_path_1.default.resolve(__dirname, '../../../../.sdk/test/entity/three_d_secure_browser_init/ThreeDSecureBrowserInitTestData.json');
    // TODO: file ready util needed?
    const entityDataSource = Fs.readFileSync(entityDataFile).toString('utf8');
    // TODO: need a xlang JSON parse utility in voxgig/struct with better error msgs
    const entityData = JSON.parse(entityDataSource);
    options.entity = entityData.existing;
    let client = __1.BluefinPayconexSDK.test(options, extra);
    const struct = client.utility().struct;
    const merge = struct.merge;
    const transform = struct.transform;
    let idmap = transform(['three_d_secure_browser_init01', 'three_d_secure_browser_init02', 'three_d_secure_browser_init03', 'account01', 'account02', 'account03'], {
        '`$PACK`': ['', {
                '`$KEY`': '`$COPY`',
                '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
            }]
    });
    const env = (0, utility_1.envOverride)({
        'BLUEFIN_PAYCONEX_TEST_THREE_D_SECURE_BROWSER_INIT_ENTID': idmap,
        'BLUEFIN_PAYCONEX_TEST_LIVE': 'FALSE',
        'BLUEFIN_PAYCONEX_TEST_EXPLAIN': 'FALSE',
        'BLUEFIN_PAYCONEX_APIKEY': '',
        'BLUEFIN_PAYCONEX_SECRET': '',
    });
    idmap = env['BLUEFIN_PAYCONEX_TEST_THREE_D_SECURE_BROWSER_INIT_ENTID'];
    const live = 'TRUE' === env.BLUEFIN_PAYCONEX_TEST_LIVE;
    const transport = (0, live_runner_1.createLiveTransport)();
    if (live) {
        const rawIds = process.env['BLUEFIN_PAYCONEX_TEST_THREE_D_SECURE_BROWSER_INIT_ENTID'];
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
//# sourceMappingURL=ThreeDSecureBrowserInitEntity.test.js.map