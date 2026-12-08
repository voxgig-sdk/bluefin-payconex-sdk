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
(0, node_test_1.describe)('ThreeDSecureBrowserAuthenticateEntity', async () => {
    // Per-test live pacing. Delay is read from sdk-test-control.json's
    // `test.live.delayMs`; only sleeps when BLUEFIN_PAYCONEX_TEST_LIVE=TRUE.
    (0, node_test_1.afterEach)((0, utility_1.liveDelay)('BLUEFIN_PAYCONEX_TEST_LIVE'));
    (0, node_test_1.test)('instance', async () => {
        const testsdk = __1.BluefinPayconexSDK.test();
        const ent = testsdk.ThreeDSecureBrowserAuthenticate();
        (0, node_assert_1.default)(null != ent);
    });
    (0, node_test_1.test)('validate', async (t) => {
        if (null == __1.config.feature?.validate) {
            t.skip('feature not present in this SDK: validate');
            return;
        }
        const client = __1.BluefinPayconexSDK.test(undefined, { feature: { validate: { active: true } } });
        await node_assert_1.default.rejects(client.ThreeDSecureBrowserAuthenticate().create({ "account_id": 1, "resource_id": "x" }), (err) => 'validate_failed' === err.code);
    });
    (0, node_test_1.test)('create-route', async () => {
        const client = __1.BluefinPayconexSDK.test();
        const given = { account_id: "route101", resource_id: "route102" };
        const dflt = __1.BluefinPayconexSDK.test(undefined, { params: given });
        for (const [ent, data] of [[client.ThreeDSecureBrowserAuthenticate(given), {}], [client.ThreeDSecureBrowserAuthenticate(), given], [dflt.ThreeDSecureBrowserAuthenticate(), {}]]) {
            const explain = {};
            await ent.create({ ...data }, { explain });
            for (const val of Object.values(given)) {
                (0, node_assert_1.default)(String(explain.fetchdef?.url).includes(String(val)), String(explain.fetchdef?.url));
            }
        }
    });
    (0, node_test_1.test)('direct-route', async () => {
        const given = { account_id: "route101", resource_id: "route102" };
        const fetchdef = await __1.BluefinPayconexSDK.test(undefined, { params: given })
            .prepare({ path: "/api/v4/accounts/{accountId}/3DS/{resourceId}/browser-authenticate", method: 'GET' });
        for (const val of Object.values(given)) {
            (0, node_assert_1.default)(String(fetchdef?.url).includes(String(val)), String(fetchdef?.url ?? fetchdef));
        }
    });
    (0, node_test_1.test)('basic', async (t) => {
        const live = 'TRUE' === process.env.BLUEFIN_PAYCONEX_TEST_LIVE;
        for (const op of ['create']) {
            if (!live && (0, utility_1.maybeSkipControl)(t, 'entityOp', 'three_d_secure_browser_authenticate.' + op, live))
                return;
        }
        const setup = basicSetup();
        if (setup.live) {
            return (0, live_entity_1.runLiveEntity)(setup, { "active": true, "alias": { "field": {} }, "fields": { "browser": { "a": true, "h": "Browser", "n": "browser", "r": false, "t": "`$OBJECT`", "key$": "browser", "index$": 0 }, "card": { "a": true, "h": "Card", "n": "card", "r": false, "t": "`$OBJECT`", "key$": "card", "index$": 1 }, "challenge": { "a": true, "h": "Challenge", "n": "challenge", "r": false, "t": "`$OBJECT`", "key$": "challenge", "index$": 2 }, "customer": { "a": true, "h": "Customer", "n": "customer", "r": false, "t": ["`$ONE`", ["`$OBJECT`", "`$NULL`"]], "key$": "customer", "index$": 3 }, "purchase": { "a": true, "h": "Purchase", "n": "purchase", "r": false, "t": "`$OBJECT`", "key$": "purchase", "index$": 4 }, "serverTransactionID": { "a": true, "h": "Server Transaction Id", "n": "serverTransactionID", "r": false, "sh": "server transaction id", "t": "`$STRING`", "key$": "serverTransactionID", "index$": 5 }, "shipping": { "a": true, "h": "Shipping", "n": "shipping", "r": false, "t": "`$OBJECT`", "key$": "shipping", "index$": 6 }, "status": { "a": true, "h": "Status", "n": "status", "r": false, "sh": "3DS Internal status", "t": "`$STRING`", "key$": "status", "index$": 7 }, "threeDSecureChallengeIndicator": { "a": true, "h": "Three D Secure Challenge Indicator", "n": "threeDSecureChallengeIndicator", "r": false, "t": "`$STRING`", "key$": "threeDSecureChallengeIndicator", "index$": 8 }, "threeDSecureId": { "a": true, "h": "Three D Secure Id", "n": "threeDSecureId", "r": false, "sh": "3DSecure transaction id", "t": "`$STRING`", "key$": "threeDSecureId", "index$": 9 }, "trace": { "a": true, "h": "Trace", "n": "trace", "r": false, "t": "`$OBJECT`", "key$": "trace", "index$": 10 } }, "name": "three_d_secure_browser_authenticate", "op": { "create": { "input": "data", "name": "create", "points": [{ "a": true, "bf": ["browser", "card", "customer", "purchase", "shipping", "threeDSecureChallengeIndicator", "trace"], "co": { "id": "POST /api/v4/accounts/{accountId}/3DS/{resourceId}/browser-authenticate", "source": "openapi3", "version": 2 }, "g": { "params": [{ "a": true, "ex": "120615523104", "k": "param", "n": "account_id", "or": "accountId", "r": true, "t": "`$STRING`", "index$": 0 }, { "a": true, "ex": "tds_23d0e53de3c64e94887116da65abc8ce", "k": "param", "n": "resource_id", "or": "resourceId", "r": true, "t": "`$STRING`", "index$": 1 }] }, "k": "http", "m": "POST", "o": "/api/v4/accounts/{accountId}/3DS/{resourceId}/browser-authenticate", "q": { "exist": ["account_id", "resource_id"] }, "r": { "param": { "accountId": "account_id", "resourceId": "resource_id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "api" }, { "lit": "v4" }, { "lit": "accounts" }, { "var": "account_id" }, { "lit": "3DS" }, { "var": "resource_id" }, { "lit": "browser-authenticate" }], "t": { "req": { "browser": "`reqdata.browser`", "card": "`reqdata.card`", "customer": "`reqdata.customer`", "purchase": "`reqdata.purchase`", "shipping": "`reqdata.shipping`", "threeDSecureChallengeIndicator": "`reqdata.three_d_secure_challenge_indicator`", "trace": "`reqdata.trace`" }, "res": "`body`" }, "index$": 0 }], "key$": "create" } }, "relations": { "ancestors": [["$.main.kit.entity.account"]] }, "key$": "three_d_secure_browser_authenticate", "fact": { "desc": { "cell": "", "code": "", "codecell": "", "flat": "", "inline": "", "label": "", "link": "", "raw": "", "text": "", "vendor": true } }, "name__orig": "three_d_secure_browser_authenticate", "Name": "ThreeDSecureBrowserAuthenticate", "name_": "three_d_secure_browser_authenticate", "name-": "three-d-secure-browser-authenticate", "NAME": "THREE_D_SECURE_BROWSER_AUTHENTICATE", "index$": 14 }, { "active": true, "entity": "three_d_secure_browser_authenticate", "key$": "BasicThreeDSecureBrowserAuthenticateFlow", "kind": "basic", "name": "BasicThreeDSecureBrowserAuthenticateFlow", "param": {}, "step": [{ "a": true, "d": {}, "i": { "ref": "three_d_secure_browser_authenticate_ref01" }, "m": { "account_id": "account01", "resource_id": "resource01" }, "o": "create", "s": [], "v": [], "index$": 0 }] }, 'ThreeDSecureBrowserAuthenticate', { "POST /api/v4/accounts/{accountId}/3DS/{resourceId}/browser-authenticate": { "protocol": "http", "requestBody": { "required": true, "description": "???", "content": { "application/json": { "schema": { "type": "object", "additionalProperties": false, "properties": { "card": { "type": "object", "additionalProperties": false, "required": ["paymentDetailsReference"], "properties": { "paymentDetailsReference": { "type": "string", "description": "This is a reference to your payment details, separate to your Bluefin Payment token reference", "example": "pdd_5249941f13564471b3be9f96a6d532c1", "pattern": "^pdd_[a-z0-9]{32}$" } }, "x-ref": "#/components/schemas/ThreeDSecureBrowserAuthenticateCard", "key$": "card" }, "browser": { "type": "object", "additionalProperties": false, "required": ["acceptHeader", "javaEnabled", "colorDepth", "language", "screenHeight", "screenWidth", "userAgent", "timezone"], "properties": { "acceptHeader": { "type": "string", "example": "*/*", "maxLength": 2048 }, "javaEnabled": { "type": "boolean", "example": true }, "javascriptEnabled": { "type": "boolean", "example": true, "default": true }, "colorDepth": { "type": "integer", "example": 24, "enum": [1, 2, 4, 8, 15, 16, 24, 32, 48] }, "language": { "type": "string", "pattern": "^[a-z]{2}(-[A-Z]{2})?$", "example": "en-IE" }, "screenWidth": { "type": "integer", "example": 900 }, "screenHeight": { "type": "integer", "example": 1200 }, "timezone": { "type": "integer", "example": -120 }, "userAgent": { "type": "string", "example": "Mozilla/5.0 (Windows; U; Windows)", "maxLength": 2048 } }, "x-ref": "#/components/schemas/ThreeDSecureBrowserAuthenticateBrowser", "key$": "browser" }, "purchase": { "type": "object", "additionalProperties": false, "required": ["currency", "date", "amount"], "properties": { "currency": { "type": "string", "example": "USD", "enum": ["USD"], "x-ref": "#/components/schemas/Currency" }, "date": { "type": "string", "example": "20230628111208", "pattern": "\\d{8,14}" }, "amount": { "type": "string", "example": "27.50", "pattern": "(.|\\d){1,48}" }, "reorderIndicator": { "type": "string", "description": "Reorder indicator - Indicates whether the cardholder is reordering previously purchased merchandise. 2 characters. 01=First time ordered; 02=Reordered.", "enum": ["FIRST_TIME_ORDERED", "REORDER"], "example": "FIRST_TIME_ORDERED", "x-ref": "#/components/schemas/ThreeDSecureReorderIndicator" }, "transactionType": { "type": "string", "enum": ["GOODS_SERVICE_PURCHASE", "CHECK_ACCEPTANCE", "ACCOUNT_FUNDING", "QUSAI_CASH_TRANSACTION", "PREPAID_ACTIVATION"], "default": "GOODS_SERVICE_PURCHASE", "x-ref": "#/components/schemas/ThreeDSecureTransactionType" }, "deliveryTimeFrame": { "type": "string", "enum": ["ELECTRONIC_DELIVERY", "SAME_DAY_SHIPPING", "OVERNIGHT_SHIPPING", "TWO_DAYS_OR_MOSRE_SHIPPING"], "default": "ELECTRONIC_DELIVERY", "x-ref": "#/components/schemas/ThreeDSecureDeliveryTimeFrame" } }, "x-ref": "#/components/schemas/ThreeDSecureBrowserAuthenticatePurchase", "key$": "purchase" }, "threeDSecureChallengeIndicator": { "type": "string", "enum": ["NO_PREFERENCE", "PREFER_NO_CHALLENGE", "PREFER_A_CHALLENGE", "REQUIRES_MANDATE_CHALLENGE", "OVERWRITE_NO_CHALLENGE"], "default": "NO_PREFERENCE", "x-ref": "#/components/schemas/ThreeDSecureChallengeIndicator", "key$": "threeDSecureChallengeIndicator" }, "customer": { "type": "object", "additionalProperties": false, "properties": { "name": { "type": "string", "description": "The name of the customer", "example": "Jane Smith", "maxLength": 100 }, "email": { "type": "string", "example": "jsmith@example.com" }, "phone": { "type": "string", "pattern": "\\+\\d{6,16}$", "example": "+14441234321" }, "billingAddress": { "type": "object", "properties": { "address1": {}, "address2": {}, "city": {}, "state": {}, "zip": {}, "country": {}, "company": {} }, "x-ref": "#/components/schemas/AddressUpdate" } }, "nullable": true, "x-ref": "#/components/schemas/CustomerCustom", "key$": "customer" }, "shipping": { "type": "object", "required": ["indicator"], "additionalProperties": false, "properties": { "indicator": { "type": "string", "description": "Indicates shipping method chosen for the transaction. 2 characters. 01=Ship to cardholder’s billing address; 02=Ship to another verified address on file with merchant; 03=Ship to address that is different than the cardholder’s billing address; 04=Ship to Store/Pick-up at local store; 05=Digital goods; 06=Travel and Event tickets, not shipped; 07=Other.", "enum": ["BILLING_ADDRESS", "MERCHANT_VERIFIED_ADDRESS", "NOT_BILLING_ADDRESS", "SHIP_TO_STORE", "DIGITAL_GOODS", "TRAVEL_AND_EVENT_TICKETS", "OTHER", "PICK_UP_AND_GO_DELIVERY", "LOCKER_DELIVERY"], "example": "BILLING_ADDRESS", "x-ref": "#/components/schemas/ThreeDSecureShippingIndicator" }, "address": { "type": "object", "properties": { "address1": {}, "address2": {}, "city": {}, "state": {}, "zip": {}, "country": {}, "company": {} }, "x-ref": "#/components/schemas/AddressUpdate" } }, "key$": "shipping" }, "trace": { "type": "object", "additionalProperties": false, "properties": { "source": { "type": "string", "example": "PCX_IFRAME_V2", "enum": ["PCX_IFRAME_V2"] }, "sourceRef": { "type": "string", "example": "ifr_5249941f13564471b3be9f96a6d532c1", "pattern": "^ifr_[0-9a-fA-F]{32}$" }, "sourceInstanceRef": { "type": "string", "pattern": "^ifri_[0-9a-fA-F]{32}$", "example": "ifri_5249941f13564471b3be9f96a6d532c1" }, "reference": { "type": "string", "example": "c73bcdcc-2669-4bf6-81d3-e4ae73fb11fd", "pattern": "^[0-9a-zA-z-_\\s]{1,100}$" }, "transactionId": { "type": "string", "example": "120615523104-AB", "pattern": "^[0-9a-z-A-Z_\\-\\+]{1,32}$", "description": "Bluefin transaction id" } }, "x-ref": "#/components/schemas/ThreeDSecureBrowserAuthenticateTrace", "key$": "trace" } }, "x-ref": "#/components/schemas/ThreeDSecureBrowserAuthenticate" } } } }, "parameters": [{ "name": "accountId", "in": "path", "required": true, "schema": { "type": "string", "example": "120615523104", "pattern": "^\\d{12}$" }, "index$": 0 }, { "name": "resourceId", "in": "path", "required": true, "schema": { "type": "string", "example": "tds_23d0e53de3c64e94887116da65abc8ce", "pattern": "^tds_[0-9a-fA-F]{32}$" }, "index$": 1 }] } }, { strict: LIVE_STRICT, t }, 'TRUE' === process.env.VOXGIG_GETONLY_GUARD ? { "three_d_secure_browser_authenticate.create.0": "GET-only live run: needs POST /api/v4/accounts/{accountId}/3DS/{resourceId}/browser-authenticate" } : {});
        }
        const client = setup.client;
        const struct = setup.struct;
        const isempty = struct.isempty;
        const select = struct.select;
        // CREATE
        const three_d_secure_browser_authenticate_ref01_ent = client.ThreeDSecureBrowserAuthenticate();
        let three_d_secure_browser_authenticate_ref01_data = setup.data.new.three_d_secure_browser_authenticate['three_d_secure_browser_authenticate_ref01'];
        three_d_secure_browser_authenticate_ref01_data['account_id'] = setup.idmap['account01'];
        three_d_secure_browser_authenticate_ref01_data['resource_id'] = setup.idmap['resource01'];
        three_d_secure_browser_authenticate_ref01_data = (await three_d_secure_browser_authenticate_ref01_ent.create(three_d_secure_browser_authenticate_ref01_data)).data();
        (0, node_assert_1.default)(null != three_d_secure_browser_authenticate_ref01_data);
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
    const entityDataFile = node_path_1.default.resolve(__dirname, '../../../../.sdk/test/entity/three_d_secure_browser_authenticate/ThreeDSecureBrowserAuthenticateTestData.json');
    // TODO: file ready util needed?
    const entityDataSource = Fs.readFileSync(entityDataFile).toString('utf8');
    // TODO: need a xlang JSON parse utility in voxgig/struct with better error msgs
    const entityData = JSON.parse(entityDataSource);
    options.entity = entityData.existing;
    let client = __1.BluefinPayconexSDK.test(options, extra);
    const struct = client.utility().struct;
    const merge = struct.merge;
    const transform = struct.transform;
    let idmap = transform(['three_d_secure_browser_authenticate01', 'three_d_secure_browser_authenticate02', 'three_d_secure_browser_authenticate03', 'account01', 'account02', 'account03', 'resource01'], {
        '`$PACK`': ['', {
                '`$KEY`': '`$COPY`',
                '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
            }]
    });
    const env = (0, utility_1.envOverride)({
        'BLUEFIN_PAYCONEX_TEST_THREE_D_SECURE_BROWSER_AUTHENTICATE_ENTID': idmap,
        'BLUEFIN_PAYCONEX_TEST_LIVE': 'FALSE',
        'BLUEFIN_PAYCONEX_TEST_EXPLAIN': 'FALSE',
        'BLUEFIN_PAYCONEX_APIKEY': '',
        'BLUEFIN_PAYCONEX_SECRET': '',
    });
    idmap = env['BLUEFIN_PAYCONEX_TEST_THREE_D_SECURE_BROWSER_AUTHENTICATE_ENTID'];
    const live = 'TRUE' === env.BLUEFIN_PAYCONEX_TEST_LIVE;
    const transport = (0, live_runner_1.createLiveTransport)();
    if (live) {
        const rawIds = process.env['BLUEFIN_PAYCONEX_TEST_THREE_D_SECURE_BROWSER_AUTHENTICATE_ENTID'];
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
//# sourceMappingURL=ThreeDSecureBrowserAuthenticateEntity.test.js.map