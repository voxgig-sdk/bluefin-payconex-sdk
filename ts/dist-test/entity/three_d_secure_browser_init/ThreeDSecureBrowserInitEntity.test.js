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
// AFTER the imports on purpose: TypeScript hoists `import` above any
// statement in the emitted CommonJS, so a loader placed above them would
// run only after every imported module had already been evaluated - and
// anything reading process.env at module scope would miss these values.
(0, utility_1.loadEnvLocal)(__dirname + '/../../../.env.local');
(0, node_test_1.describe)('ThreeDSecureBrowserInitEntity', async () => {
    // Per-test live pacing. Delay is read from sdk-test-control.json's
    // `test.live.delayMs`; only sleeps when BLUEFIN_PAYCONEX_TEST_LIVE=TRUE.
    (0, node_test_1.afterEach)((0, utility_1.liveDelay)('BLUEFIN_PAYCONEX_TEST_LIVE'));
    (0, node_test_1.test)('instance', async () => {
        const testsdk = __1.BluefinPayconexSDK.test();
        const ent = testsdk.ThreeDSecureBrowserInit();
        (0, node_assert_1.default)(null != ent);
    });
    (0, node_test_1.test)('basic', async (t) => {
        const live = 'TRUE' === process.env.BLUEFIN_PAYCONEX_TEST_LIVE;
        for (const op of ['create']) {
            if (!live && (0, utility_1.maybeSkipControl)(t, 'entityOp', 'three_d_secure_browser_init.' + op, live))
                return;
        }
        const setup = basicSetup();
        if (setup.live) {
            return (0, live_entity_1.runLiveEntity)(setup, { "active": true, "alias": { "field": {} }, "fields": [{ "active": true, "name": "acsResultUrl", "req": false, "short": "acs result checker url", "type": "`$STRING`", "index$": 0 }, { "active": true, "name": "acsUrl", "req": false, "short": "acs url", "type": "`$STRING`", "index$": 1 }, { "active": true, "format": "number", "name": "cvv", "req": false, "type": "`$STRING`", "index$": 2 }, { "active": true, "name": "expiry", "req": true, "short": "The expiration date of the card", "type": "`$STRING`", "index$": 3 }, { "active": true, "format": "number", "name": "pan", "req": true, "type": "`$STRING`", "index$": 4 }, { "active": true, "name": "paymentDetailsReference", "req": false, "short": "This is a reference to your payment details, separate to your Bluefin Payment token reference", "type": "`$STRING`", "index$": 5 }, { "active": true, "name": "serverTransactionID", "req": false, "short": "server transaction id", "type": "`$STRING`", "index$": 6 }, { "active": true, "name": "status", "req": false, "short": "3DS Internal status", "type": "`$STRING`", "index$": 7 }, { "active": true, "name": "threeDSecureData", "req": false, "short": "Acs method base 64 encoded url and token", "type": "`$STRING`", "index$": 8 }, { "active": true, "name": "threeDSecureId", "req": false, "short": "3DSecure transaction id", "type": "`$STRING`", "index$": 9 }], "name": "three_d_secure_browser_init", "op": { "create": { "input": "data", "name": "create", "points": [{ "active": true, "args": { "params": [{ "active": true, "example": "120615523104", "kind": "param", "name": "account_id", "orig": "account_id", "reqd": true, "type": "`$STRING`", "index$": 0 }] }, "contract": { "id": "POST /api/v4/accounts/{accountId}/3DS/init-card-details", "json": "{\"operationId\":\"threeDSecureBrowserAuthInitWithCardDetailsId\",\"parameters\":[{\"in\":\"path\",\"name\":\"accountId\",\"required\":true,\"schema\":{\"example\":\"120615523104\",\"pattern\":\"^\\\\d{12}$\",\"type\":\"string\"}}],\"protocol\":\"http\",\"requestBody\":{\"content\":{\"application/json\":{\"schema\":{\"additionalProperties\":false,\"properties\":{\"cvv\":{\"example\":\"555\",\"format\":\"number\",\"maxLength\":4,\"minLength\":3,\"type\":\"string\"},\"expiry\":{\"description\":\"The expiration date of the card\",\"example\":\"1233\",\"pattern\":\"^[\\\\d]{3,4}$\",\"type\":\"string\"},\"pan\":{\"example\":\"4444333322221111\",\"format\":\"number\",\"maxLength\":19,\"minLength\":13,\"type\":\"string\"}},\"required\":[\"pan\",\"expiry\"],\"type\":\"object\"}}},\"description\":\"???\",\"required\":true},\"responses\":{\"200\":{\"content\":{\"application/json\":{\"schema\":{\"additionalProperties\":false,\"properties\":{\"acsResultUrl\":{\"description\":\"acs result checker url\",\"example\":\"https://test.tecs.at/mpi-2-visa/requestor/method/notify/result/ajax/b55394ab-eee4-48a5-917a-089801b3f47a\",\"nullable\":true,\"type\":\"string\"},\"acsUrl\":{\"description\":\"acs url\",\"example\":\"https://test.tecs.at/mpi-2-simulators/acs/visa/method/5\",\"nullable\":true,\"type\":\"string\"},\"paymentDetailsReference\":{\"description\":\"This is a reference to your payment details, separate to your Bluefin Payment token reference\",\"example\":\"pdd_5249941f13564471b3be9f96a6d532c1\",\"pattern\":\"^pdd_[a-z0-9]{32}$\",\"type\":\"string\"},\"serverTransactionID\":{\"description\":\"server transaction id\",\"example\":\"809d2199-895e-46b5-8b7e-01ce9ac8703d\",\"type\":\"string\"},\"status\":{\"description\":\"3DS Internal status\",\"enum\":[\"INIT_STARTED\",\"INIT_FAILED\",\"CARDHOLDER_ACCOUNT_ENROLLED\",\"READY_FOR_AUTH_REQUEST\",\"AUTH_REQUEST_FAILED\",\"CHALLENGE_REQUIRED\",\"CHALLENGE_FAILED\",\"CHALLENGE_DONE\",\"PROCESS_DONE\"],\"example\":\"READY_FOR_AUTH_REQUEST\",\"type\":\"string\"},\"threeDSecureData\":{\"description\":\"Acs method base 64 encoded url and token\",\"example\":\"eyJ0aHJlZURTTWV0aG9kTm90aWZpY2F0aW9uVVJMIjoiaHR0cHM6XC9cL3Rlc3QudGVjcy5hdFwvbXBpLTItdmlzYVwvcmVxdWVzdG9yXC9tZXRob2RcL25vdGlmeSIsInRocmVlRFNTZXJ2ZXJUcmFuc0lEIjoiYjU1Mzk0YWItZWVlNC00OGE1LTkxN2EtMDg5ODAxYjNmNDdhIn0=\",\"type\":\"string\"},\"threeDSecureId\":{\"description\":\"3DSecure transaction id\",\"example\":\"tds_facb050d8567583cfaa36f3351cf43b7\",\"type\":\"string\"}},\"type\":\"object\"}}},\"description\":\"browser init call response\"},\"204\":{\"description\":\"Successful operation (not final)\"},\"400\":{\"content\":{\"application/json\":{\"example\":{\"details\":[],\"errorCode\":40001,\"errorType\":\"invalid_request\",\"message\":\"Invalid request. Please check the input parameters and try again.\",\"source\":\"request\",\"traceId\":\"b82f31d2-8a7c-4c5e-934f-17329e57a9b2\",\"value\":\"Invalid Input\"},\"schema\":{\"properties\":{\"details\":{\"description\":\"A list of errors which occurred\",\"items\":{\"description\":\"Details about the current error\\n\",\"properties\":{\"detail\":{\"description\":\"A descriptive message about the error\",\"example\":\"The specified card number\",\"type\":\"string\"},\"source\":{\"description\":\"Where the error came from\",\"example\":\"cards[1].card_number\",\"type\":\"string\"}},\"type\":\"object\"},\"type\":\"array\"},\"errorCode\":{\"description\":\"A code that can be provided to Bluefin to help diagnose the error\",\"example\":\"40001\",\"type\":\"string\"},\"errorType\":{\"description\":\"The type of error that occurred\\n\\n# Allowed Values\\n| **Error Type**        | **Description**                                                 | **HTTP Status Code** |\\n|-----------------------|-----------------------------------------------------------------|:--------------------:|\\n| invalid_request       | There was a problem with the request                            |         422          |\\n| not_found             | The item you were looking for was not found                     |         404          |\\n| internal_server_error | Something went wrong on the server                              |         500          |\\n| authorization         | You do not have sufficient privileges to perform this operation |         403          |\\n| authentication        | The authorization used was invalid                              |         401          |\\n\",\"enum\":[\"invalid_request\",\"not_found\",\"internal_server_error\",\"authorization\",\"authentication\"],\"type\":\"string\"},\"message\":{\"description\":\"The error message\",\"example\":\"Not Found\",\"type\":\"string\"},\"source\":{\"description\":\"The source of the error\",\"example\":\"record\",\"type\":\"string\"},\"traceId\":{\"description\":\"A trace ID that can be provided to Bluefin to diagnose the error,\",\"example\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"format\":\"uuid\",\"type\":\"string\"},\"value\":{\"description\":\"Some detail about the error that occurred\",\"example\":\"The record was not found\",\"type\":\"string\"}},\"readOnly\":true,\"type\":\"object\"}}},\"description\":\"Bad Request\"},\"401\":{\"content\":{\"application/json\":{\"example\":{\"details\":[],\"errorCode\":40002,\"errorType\":\"authentication\",\"message\":\"Unauthenticated\",\"source\":\"headers\",\"traceId\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"value\":\"Authorization\"},\"schema\":{\"properties\":{\"details\":{\"description\":\"A list of errors which occurred\",\"items\":{\"description\":\"Details about the current error\\n\",\"properties\":{\"detail\":{\"description\":\"A descriptive message about the error\",\"example\":\"The specified card number\",\"type\":\"string\"},\"source\":{\"description\":\"Where the error came from\",\"example\":\"cards[1].card_number\",\"type\":\"string\"}},\"type\":\"object\"},\"type\":\"array\"},\"errorCode\":{\"description\":\"A code that can be provided to Bluefin to help diagnose the error\",\"example\":\"40001\",\"type\":\"string\"},\"errorType\":{\"description\":\"The type of error that occurred\\n\\n# Allowed Values\\n| **Error Type**        | **Description**                                                 | **HTTP Status Code** |\\n|-----------------------|-----------------------------------------------------------------|:--------------------:|\\n| invalid_request       | There was a problem with the request                            |         422          |\\n| not_found             | The item you were looking for was not found                     |         404          |\\n| internal_server_error | Something went wrong on the server                              |         500          |\\n| authorization         | You do not have sufficient privileges to perform this operation |         403          |\\n| authentication        | The authorization used was invalid                              |         401          |\\n\",\"enum\":[\"invalid_request\",\"not_found\",\"internal_server_error\",\"authorization\",\"authentication\"],\"type\":\"string\"},\"message\":{\"description\":\"The error message\",\"example\":\"Not Found\",\"type\":\"string\"},\"source\":{\"description\":\"The source of the error\",\"example\":\"record\",\"type\":\"string\"},\"traceId\":{\"description\":\"A trace ID that can be provided to Bluefin to diagnose the error,\",\"example\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"format\":\"uuid\",\"type\":\"string\"},\"value\":{\"description\":\"Some detail about the error that occurred\",\"example\":\"The record was not found\",\"type\":\"string\"}},\"readOnly\":true,\"type\":\"object\"}}},\"description\":\"The authorization provided was invalid\"},\"403\":{\"content\":{\"application/json\":{\"example\":{\"details\":[],\"errorCode\":40003,\"errorType\":\"authorization\",\"message\":\"Unauthorized\",\"source\":\"headers\",\"traceId\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"value\":\"Authorization\"},\"schema\":{\"properties\":{\"details\":{\"description\":\"A list of errors which occurred\",\"items\":{\"description\":\"Details about the current error\\n\",\"properties\":{\"detail\":{\"description\":\"A descriptive message about the error\",\"example\":\"The specified card number\",\"type\":\"string\"},\"source\":{\"description\":\"Where the error came from\",\"example\":\"cards[1].card_number\",\"type\":\"string\"}},\"type\":\"object\"},\"type\":\"array\"},\"errorCode\":{\"description\":\"A code that can be provided to Bluefin to help diagnose the error\",\"example\":\"40001\",\"type\":\"string\"},\"errorType\":{\"description\":\"The type of error that occurred\\n\\n# Allowed Values\\n| **Error Type**        | **Description**                                                 | **HTTP Status Code** |\\n|-----------------------|-----------------------------------------------------------------|:--------------------:|\\n| invalid_request       | There was a problem with the request                            |         422          |\\n| not_found             | The item you were looking for was not found                     |         404          |\\n| internal_server_error | Something went wrong on the server                              |         500          |\\n| authorization         | You do not have sufficient privileges to perform this operation |         403          |\\n| authentication        | The authorization used was invalid                              |         401          |\\n\",\"enum\":[\"invalid_request\",\"not_found\",\"internal_server_error\",\"authorization\",\"authentication\"],\"type\":\"string\"},\"message\":{\"description\":\"The error message\",\"example\":\"Not Found\",\"type\":\"string\"},\"source\":{\"description\":\"The source of the error\",\"example\":\"record\",\"type\":\"string\"},\"traceId\":{\"description\":\"A trace ID that can be provided to Bluefin to diagnose the error,\",\"example\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"format\":\"uuid\",\"type\":\"string\"},\"value\":{\"description\":\"Some detail about the error that occurred\",\"example\":\"The record was not found\",\"type\":\"string\"}},\"readOnly\":true,\"type\":\"object\"}}},\"description\":\"The authorization provided is not allowed to perform this operation\"},\"422\":{\"content\":{\"application/json\":{\"example\":{\"details\":[{\"message\":\"Payload schema violation: property \\\\\\\"random\\\\\\\" is unsupported\",\"source\":\"random\",\"value\":null}],\"errorCode\":40001,\"errorType\":\"invalid_request\",\"message\":\"Invalid Input\",\"source\":\"request\",\"traceId\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"value\":\"The request contained invalid data\"},\"schema\":{\"properties\":{\"details\":{\"description\":\"A list of errors which occurred\",\"items\":{\"description\":\"Details about the current error\\n\",\"properties\":{\"detail\":{\"description\":\"A descriptive message about the error\",\"example\":\"The specified card number\",\"type\":\"string\"},\"source\":{\"description\":\"Where the error came from\",\"example\":\"cards[1].card_number\",\"type\":\"string\"}},\"type\":\"object\"},\"type\":\"array\"},\"errorCode\":{\"description\":\"A code that can be provided to Bluefin to help diagnose the error\",\"example\":\"40001\",\"type\":\"string\"},\"errorType\":{\"description\":\"The type of error that occurred\\n\\n# Allowed Values\\n| **Error Type**        | **Description**                                                 | **HTTP Status Code** |\\n|-----------------------|-----------------------------------------------------------------|:--------------------:|\\n| invalid_request       | There was a problem with the request                            |         422          |\\n| not_found             | The item you were looking for was not found                     |         404          |\\n| internal_server_error | Something went wrong on the server                              |         500          |\\n| authorization         | You do not have sufficient privileges to perform this operation |         403          |\\n| authentication        | The authorization used was invalid                              |         401          |\\n\",\"enum\":[\"invalid_request\",\"not_found\",\"internal_server_error\",\"authorization\",\"authentication\"],\"type\":\"string\"},\"message\":{\"description\":\"The error message\",\"example\":\"Not Found\",\"type\":\"string\"},\"source\":{\"description\":\"The source of the error\",\"example\":\"record\",\"type\":\"string\"},\"traceId\":{\"description\":\"A trace ID that can be provided to Bluefin to diagnose the error,\",\"example\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"format\":\"uuid\",\"type\":\"string\"},\"value\":{\"description\":\"Some detail about the error that occurred\",\"example\":\"The record was not found\",\"type\":\"string\"}},\"readOnly\":true,\"type\":\"object\"}}},\"description\":\"There was a problem validating your request\"},\"500\":{\"content\":{\"application/json\":{\"example\":{\"details\":[],\"errorCode\":40004,\"errorType\":\"internal_server_error\",\"message\":\"Internal Server Error, Retry or call Bluefin support.\",\"source\":\"request\",\"traceId\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"value\":\"Server Error\"},\"schema\":{\"properties\":{\"details\":{\"description\":\"A list of errors which occurred\",\"items\":{\"description\":\"Details about the current error\\n\",\"properties\":{\"detail\":{\"description\":\"A descriptive message about the error\",\"example\":\"The specified card number\",\"type\":\"string\"},\"source\":{\"description\":\"Where the error came from\",\"example\":\"cards[1].card_number\",\"type\":\"string\"}},\"type\":\"object\"},\"type\":\"array\"},\"errorCode\":{\"description\":\"A code that can be provided to Bluefin to help diagnose the error\",\"example\":\"40001\",\"type\":\"string\"},\"errorType\":{\"description\":\"The type of error that occurred\\n\\n# Allowed Values\\n| **Error Type**        | **Description**                                                 | **HTTP Status Code** |\\n|-----------------------|-----------------------------------------------------------------|:--------------------:|\\n| invalid_request       | There was a problem with the request                            |         422          |\\n| not_found             | The item you were looking for was not found                     |         404          |\\n| internal_server_error | Something went wrong on the server                              |         500          |\\n| authorization         | You do not have sufficient privileges to perform this operation |         403          |\\n| authentication        | The authorization used was invalid                              |         401          |\\n\",\"enum\":[\"invalid_request\",\"not_found\",\"internal_server_error\",\"authorization\",\"authentication\"],\"type\":\"string\"},\"message\":{\"description\":\"The error message\",\"example\":\"Not Found\",\"type\":\"string\"},\"source\":{\"description\":\"The source of the error\",\"example\":\"record\",\"type\":\"string\"},\"traceId\":{\"description\":\"A trace ID that can be provided to Bluefin to diagnose the error,\",\"example\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"format\":\"uuid\",\"type\":\"string\"},\"value\":{\"description\":\"Some detail about the error that occurred\",\"example\":\"The record was not found\",\"type\":\"string\"}},\"readOnly\":true,\"type\":\"object\"}}},\"description\":\"An unexpected error occurred on the server, preventing the request from being processed successfully.\"},\"default\":{\"content\":{\"application/json\":{\"schema\":{\"properties\":{\"code\":{\"description\":\"Error HTTP code.\",\"example\":400,\"type\":\"integer\"},\"message\":{\"description\":\"Error message.\",\"example\":\"Invalid Request\",\"type\":\"string\"}},\"readOnly\":true,\"required\":[\"code\",\"message\"],\"type\":\"object\"}}},\"description\":\"Error\"}},\"security\":[{\"basicAuth\":[]}],\"securitySchemes\":{\"basicAuth\":{\"scheme\":\"basic\",\"type\":\"http\"}},\"securitySource\":\"operation\"}", "source": "openapi3", "version": 1 }, "kind": "http", "method": "POST", "orig": "/api/v4/accounts/{accountId}/3DS/init-card-details", "rename": { "param": { "accountId": "account_id" } }, "segments": [{ "lit": "api" }, { "lit": "v4" }, { "lit": "accounts" }, { "var": "account_id" }, { "lit": "3DS" }, { "lit": "init-card-details" }], "select": { "exist": ["account_id"] }, "transform": { "req": { "cvv": "`reqdata.cvv`", "expiry": "`reqdata.expiry`", "pan": "`reqdata.pan`" }, "res": "`body`" }, "index$": 0 }], "key$": "create" } }, "relations": { "ancestors": [["account"]] }, "key$": "three_d_secure_browser_init", "name__orig": "three_d_secure_browser_init", "Name": "ThreeDSecureBrowserInit", "name_": "three_d_secure_browser_init", "name-": "three-d-secure-browser-init", "NAME": "THREE_D_SECURE_BROWSER_INIT", "index$": 16 }, { "active": true, "entity": "three_d_secure_browser_init", "key$": "BasicThreeDSecureBrowserInitFlow", "kind": "basic", "name": "BasicThreeDSecureBrowserInitFlow", "param": {}, "step": [{ "active": true, "data": {}, "input": { "ref": "three_d_secure_browser_init_ref01" }, "match": { "account_id": "account01" }, "op": "create", "spec": [], "valid": [], "index$": 0 }] }, 'ThreeDSecureBrowserInit');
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
});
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