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
(0, node_test_1.describe)('IFrameCreateInstanceEntity', async () => {
    // Per-test live pacing. Delay is read from sdk-test-control.json's
    // `test.live.delayMs`; only sleeps when BLUEFIN_PAYCONEX_TEST_LIVE=TRUE.
    (0, node_test_1.afterEach)((0, utility_1.liveDelay)('BLUEFIN_PAYCONEX_TEST_LIVE'));
    (0, node_test_1.test)('instance', async () => {
        const testsdk = __1.BluefinPayconexSDK.test();
        const ent = testsdk.IFrameCreateInstance();
        (0, node_assert_1.default)(null != ent);
    });
    (0, node_test_1.test)('basic', async (t) => {
        const live = 'TRUE' === process.env.BLUEFIN_PAYCONEX_TEST_LIVE;
        for (const op of ['create']) {
            if (!live && (0, utility_1.maybeSkipControl)(t, 'entityOp', 'i_frame_create_instance.' + op, live))
                return;
        }
        const setup = basicSetup();
        if (setup.live) {
            return (0, live_entity_1.runLiveEntity)(setup, { "active": true, "alias": { "field": {} }, "fields": [{ "active": true, "name": "amount", "req": false, "short": "The amount that the payment iFrame is for", "type": "`$STRING`", "index$": 0 }, { "active": true, "name": "currency", "req": false, "type": "`$STRING`", "index$": 1 }, { "active": true, "name": "customer", "req": false, "type": "`$OBJECT`", "index$": 2 }, { "active": true, "name": "initializeTransaction", "req": false, "short": "Make a tranaction init in the background", "type": "`$BOOLEAN`", "index$": 3 }, { "active": true, "name": "label", "req": true, "short": "A word or short phrase that describes the iframe instance.", "type": "`$STRING`", "index$": 4 }, { "active": true, "name": "language", "req": false, "type": "`$STRING`", "index$": 5 }, { "active": true, "name": "reference", "req": false, "short": "Merchant reference.", "type": "`$STRING`", "index$": 6 }, { "active": true, "name": "timeout", "req": false, "short": "timeout in seconds", "type": "`$NUMBER`", "index$": 7 }, { "active": true, "name": "tokens", "req": false, "type": "`$ARRAY`", "index$": 8 }], "name": "i_frame_create_instance", "op": { "create": { "input": "data", "name": "create", "points": [{ "active": true, "args": { "params": [{ "active": true, "example": 120615523104, "kind": "param", "name": "account_id", "orig": "account_id", "reqd": true, "type": "`$STRING`", "index$": 0 }, { "active": true, "example": "ifr_2a08d8fc30b64a8a9d8b9f0ec37b59c9", "kind": "param", "name": "payment_iframe_id", "orig": "iframe_id", "reqd": true, "type": "`$STRING`", "index$": 1 }] }, "contract": { "id": "POST /api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/init", "json": "{\"operationId\":\"createIframeInstance\",\"parameters\":[{\"in\":\"path\",\"name\":\"accountId\",\"required\":true,\"schema\":{\"example\":120615523104,\"pattern\":\"^\\\\d{12}$\",\"type\":\"string\"}},{\"in\":\"path\",\"name\":\"iframeId\",\"required\":true,\"schema\":{\"example\":\"ifr_2a08d8fc30b64a8a9d8b9f0ec37b59c9\",\"pattern\":\"^ifr_[0-9a-fA-F]{32}$\",\"type\":\"string\"}}],\"protocol\":\"http\",\"requestBody\":{\"content\":{\"application/json\":{\"schema\":{\"additionalProperties\":false,\"properties\":{\"amount\":{\"description\":\"The amount that the payment iFrame is for\",\"example\":\"27.98\",\"type\":\"string\"},\"currency\":{\"enum\":[\"USD\"],\"example\":\"USD\",\"type\":\"string\"},\"customer\":{\"properties\":{\"billingAddress\":{\"properties\":{\"address1\":{\"example\":\"123 Plain St\",\"type\":\"string\"},\"address2\":{\"example\":\"West Side\",\"type\":\"string\"},\"city\":{\"example\":\"Atlanta\",\"type\":\"string\"},\"company\":{\"example\":\"Acme Inc.\",\"type\":\"string\"},\"country\":{\"example\":\"USA\",\"type\":\"string\"},\"state\":{\"example\":\"GA\",\"type\":\"string\"},\"zip\":{\"example\":\"90210\",\"type\":\"string\"}},\"required\":[\"address1\",\"city\",\"country\",\"state\"],\"type\":\"object\"},\"email\":{\"example\":\"jsmith@example.com\",\"type\":\"string\"},\"name\":{\"description\":\"The name of the customer\",\"example\":\"Jane Smith\",\"maxLength\":100,\"type\":\"string\"},\"phone\":{\"example\":14441234321,\"pattern\":\"\\\\+\\\\d{6,16}$\",\"type\":\"string\"}},\"type\":\"object\"},\"initializeTransaction\":{\"description\":\"Make a tranaction init in the background\",\"example\":false,\"type\":\"boolean\"},\"label\":{\"description\":\"A word or short phrase that describes the iframe instance.\",\"example\":\"Card only iframe\",\"pattern\":\"^[0-9a-zA-z-_\\\\s]{3,100}$\",\"type\":\"string\"},\"language\":{\"enum\":[\"ENGLISH\",\"SPANISH\",\"GERMAN\",\"FRENCH\",\"ITALIAN\"],\"type\":\"string\"},\"reference\":{\"description\":\"Merchant reference.\",\"example\":\"c73bcdcc-2669-4bf6-81d3-e4ae73fb11fd\",\"pattern\":\"^[0-9a-zA-z-_\\\\s]{1,100}$\",\"type\":\"string\"},\"timeout\":{\"description\":\"timeout in seconds\",\"example\":600,\"maximum\":1800,\"minimum\":60,\"type\":\"number\"},\"tokens\":{\"items\":{\"description\":\"A Bluefin Card or ACH Token\",\"example\":\"ewogICJwYXlsb2FkIiA6ICJjYXJkIiwKICAic291cmNlIiA6ICJpZnJhbWVfdjIiLAogICJzY3hQYXJ0bmVyS2V5IiA6ICIwNzUwZTA4NDA3YTc0NjExOWZjMTNjOTFhZTRlYjgyYSIsCiAgInR5cGUiIDogIm5ldHdvcmsiLAogICJ0b2tlbiIgOiB7CiAgICAibWVzc2FnZUlkIjogIjEyMDIyMTAyMDE1MDgwOTEwMTE5MjQ0OTgiLAogICAgInJlZmVyZW5jZSI6ICJtZXJjaGFudFJlZjEyMyIsCiAgICAiYmZpZCI6ICJkakk2TVRJd01qSXhNREl3TVRVd09EQTVNVEF4TVRreU5EUTVPSHhtTldKaU5XTmxNR1kxWmpJMVptSTRPRE15WlRSaVl6Y3paamcwTXpCbU9YeDhmQT09IiwKICAgICJ2YWx1ZXMiOiBbCiAgICAgIHsKICAgICAgICAibmFtZSI6ICJzY3hfdG9rZW5fY2FyZF9leHBpcmF0aW9uIiwKICAgICAgICAidmFsdWUiOiAiMDY3NyIKICAgICAgfSwKICAgICAgewogICAgICAgICJuYW1lIjogInNjeF90b2tlbl9jYXJkX251bWJlciIsCiAgICAgICAgInZhbHVlIjogIjQxMTExMTIyMzE2MDExMTEiCiAgICAgIH0KICAgIF0KICB9LAogICJjcmVhdGVkQXQiIDogIjIwMjItMTAtMjBUMTU6MTA6MjcuNjMyWiIsCiAgInNpZ25hdHVyZSIgOiAiU09BRVc2WjRIQ0NHU0xaSllaUU1HRlFZMlNZNlpLT1BJQUtVUTVWWlk2Q1cyM1dXWVJOSFRRV1ZPQSIKfQ\",\"type\":\"string\"},\"type\":\"array\"}},\"required\":[\"label\"],\"type\":\"object\"}}},\"description\":\"Create API Key Body\",\"required\":true},\"responses\":{\"201\":{\"content\":{\"application/json\":{\"schema\":{\"additionalProperties\":false,\"properties\":{\"bearerToken\":{\"description\":\"The bearer token that can be used to fetch this iFrame instance\",\"example\":\"eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIxMjM0NTY3ODkwIiwibmFtZSI6IkpvaG4gRG9lIiwiaWF0IjoxNTE2MjM5MDIyfQ.SflKxwRJSMeKKF2QT4fwpMeJf36POk6yJV_adQssw5c\",\"type\":\"string\"},\"id\":{\"format\":\"uuid\",\"type\":\"string\"},\"transactionId\":{\"description\":\"pre-transaction id\",\"example\":\"120615523104\",\"type\":\"string\"}},\"type\":\"object\"}}},\"description\":\"Response Object\"},\"401\":{\"content\":{\"application/json\":{\"example\":{\"details\":[],\"errorCode\":40002,\"errorType\":\"authentication\",\"message\":\"Unauthenticated\",\"source\":\"headers\",\"traceId\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"value\":\"Authorization\"},\"schema\":{\"properties\":{\"details\":{\"description\":\"A list of errors which occurred\",\"items\":{\"description\":\"Details about the current error\\n\",\"properties\":{\"detail\":{\"description\":\"A descriptive message about the error\",\"example\":\"The specified card number\",\"type\":\"string\"},\"source\":{\"description\":\"Where the error came from\",\"example\":\"cards[1].card_number\",\"type\":\"string\"}},\"type\":\"object\"},\"type\":\"array\"},\"errorCode\":{\"description\":\"A code that can be provided to Bluefin to help diagnose the error\",\"example\":\"40001\",\"type\":\"string\"},\"errorType\":{\"description\":\"The type of error that occurred\\n\\n# Allowed Values\\n| **Error Type**        | **Description**                                                 | **HTTP Status Code** |\\n|-----------------------|-----------------------------------------------------------------|:--------------------:|\\n| invalid_request       | There was a problem with the request                            |         422          |\\n| not_found             | The item you were looking for was not found                     |         404          |\\n| internal_server_error | Something went wrong on the server                              |         500          |\\n| authorization         | You do not have sufficient privileges to perform this operation |         403          |\\n| authentication        | The authorization used was invalid                              |         401          |\\n\",\"enum\":[\"invalid_request\",\"not_found\",\"internal_server_error\",\"authorization\",\"authentication\"],\"type\":\"string\"},\"message\":{\"description\":\"The error message\",\"example\":\"Not Found\",\"type\":\"string\"},\"source\":{\"description\":\"The source of the error\",\"example\":\"record\",\"type\":\"string\"},\"traceId\":{\"description\":\"A trace ID that can be provided to Bluefin to diagnose the error,\",\"example\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"format\":\"uuid\",\"type\":\"string\"},\"value\":{\"description\":\"Some detail about the error that occurred\",\"example\":\"The record was not found\",\"type\":\"string\"}},\"readOnly\":true,\"type\":\"object\"}}},\"description\":\"The authorization provided was invalid\"},\"403\":{\"content\":{\"application/json\":{\"example\":{\"details\":[],\"errorCode\":40003,\"errorType\":\"authorization\",\"message\":\"Unauthorized\",\"source\":\"headers\",\"traceId\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"value\":\"Authorization\"},\"schema\":{\"properties\":{\"details\":{\"description\":\"A list of errors which occurred\",\"items\":{\"description\":\"Details about the current error\\n\",\"properties\":{\"detail\":{\"description\":\"A descriptive message about the error\",\"example\":\"The specified card number\",\"type\":\"string\"},\"source\":{\"description\":\"Where the error came from\",\"example\":\"cards[1].card_number\",\"type\":\"string\"}},\"type\":\"object\"},\"type\":\"array\"},\"errorCode\":{\"description\":\"A code that can be provided to Bluefin to help diagnose the error\",\"example\":\"40001\",\"type\":\"string\"},\"errorType\":{\"description\":\"The type of error that occurred\\n\\n# Allowed Values\\n| **Error Type**        | **Description**                                                 | **HTTP Status Code** |\\n|-----------------------|-----------------------------------------------------------------|:--------------------:|\\n| invalid_request       | There was a problem with the request                            |         422          |\\n| not_found             | The item you were looking for was not found                     |         404          |\\n| internal_server_error | Something went wrong on the server                              |         500          |\\n| authorization         | You do not have sufficient privileges to perform this operation |         403          |\\n| authentication        | The authorization used was invalid                              |         401          |\\n\",\"enum\":[\"invalid_request\",\"not_found\",\"internal_server_error\",\"authorization\",\"authentication\"],\"type\":\"string\"},\"message\":{\"description\":\"The error message\",\"example\":\"Not Found\",\"type\":\"string\"},\"source\":{\"description\":\"The source of the error\",\"example\":\"record\",\"type\":\"string\"},\"traceId\":{\"description\":\"A trace ID that can be provided to Bluefin to diagnose the error,\",\"example\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"format\":\"uuid\",\"type\":\"string\"},\"value\":{\"description\":\"Some detail about the error that occurred\",\"example\":\"The record was not found\",\"type\":\"string\"}},\"readOnly\":true,\"type\":\"object\"}}},\"description\":\"The authorization provided is not allowed to perform this operation\"},\"404\":{\"content\":{\"application/json\":{\"example\":{\"details\":[],\"errorCode\":40005,\"errorType\":\"not_found\",\"message\":\"Not Found\",\"source\":null,\"traceId\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"value\":\"000000000001\"},\"schema\":{\"properties\":{\"details\":{\"description\":\"A list of errors which occurred\",\"items\":{\"description\":\"Details about the current error\\n\",\"properties\":{\"detail\":{\"description\":\"A descriptive message about the error\",\"example\":\"The specified card number\",\"type\":\"string\"},\"source\":{\"description\":\"Where the error came from\",\"example\":\"cards[1].card_number\",\"type\":\"string\"}},\"type\":\"object\"},\"type\":\"array\"},\"errorCode\":{\"description\":\"A code that can be provided to Bluefin to help diagnose the error\",\"example\":\"40001\",\"type\":\"string\"},\"errorType\":{\"description\":\"The type of error that occurred\\n\\n# Allowed Values\\n| **Error Type**        | **Description**                                                 | **HTTP Status Code** |\\n|-----------------------|-----------------------------------------------------------------|:--------------------:|\\n| invalid_request       | There was a problem with the request                            |         422          |\\n| not_found             | The item you were looking for was not found                     |         404          |\\n| internal_server_error | Something went wrong on the server                              |         500          |\\n| authorization         | You do not have sufficient privileges to perform this operation |         403          |\\n| authentication        | The authorization used was invalid                              |         401          |\\n\",\"enum\":[\"invalid_request\",\"not_found\",\"internal_server_error\",\"authorization\",\"authentication\"],\"type\":\"string\"},\"message\":{\"description\":\"The error message\",\"example\":\"Not Found\",\"type\":\"string\"},\"source\":{\"description\":\"The source of the error\",\"example\":\"record\",\"type\":\"string\"},\"traceId\":{\"description\":\"A trace ID that can be provided to Bluefin to diagnose the error,\",\"example\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"format\":\"uuid\",\"type\":\"string\"},\"value\":{\"description\":\"Some detail about the error that occurred\",\"example\":\"The record was not found\",\"type\":\"string\"}},\"readOnly\":true,\"type\":\"object\"}}},\"description\":\"The requested resource cannot be found\"},\"422\":{\"content\":{\"application/json\":{\"example\":{\"details\":[{\"detail\":\"The specified card number,\",\"source\":\"cards[ 1 ].card_number\"}],\"errorCode\":40001,\"errorType\":\"invalid_request\",\"message\":\"Invalid Input\",\"source\":\"request\",\"traceId\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"value\":\"The request contained invalid data\"},\"schema\":{\"properties\":{\"details\":{\"description\":\"A list of errors which occurred\",\"items\":{\"description\":\"Details about the current error\\n\",\"properties\":{\"detail\":{\"description\":\"A descriptive message about the error\",\"example\":\"The specified card number\",\"type\":\"string\"},\"source\":{\"description\":\"Where the error came from\",\"example\":\"cards[1].card_number\",\"type\":\"string\"}},\"type\":\"object\"},\"type\":\"array\"},\"errorCode\":{\"description\":\"A code that can be provided to Bluefin to help diagnose the error\",\"example\":\"40001\",\"type\":\"string\"},\"errorType\":{\"description\":\"The type of error that occurred\\n\\n# Allowed Values\\n| **Error Type**        | **Description**                                                 | **HTTP Status Code** |\\n|-----------------------|-----------------------------------------------------------------|:--------------------:|\\n| invalid_request       | There was a problem with the request                            |         422          |\\n| not_found             | The item you were looking for was not found                     |         404          |\\n| internal_server_error | Something went wrong on the server                              |         500          |\\n| authorization         | You do not have sufficient privileges to perform this operation |         403          |\\n| authentication        | The authorization used was invalid                              |         401          |\\n\",\"enum\":[\"invalid_request\",\"not_found\",\"internal_server_error\",\"authorization\",\"authentication\"],\"type\":\"string\"},\"message\":{\"description\":\"The error message\",\"example\":\"Not Found\",\"type\":\"string\"},\"source\":{\"description\":\"The source of the error\",\"example\":\"record\",\"type\":\"string\"},\"traceId\":{\"description\":\"A trace ID that can be provided to Bluefin to diagnose the error,\",\"example\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"format\":\"uuid\",\"type\":\"string\"},\"value\":{\"description\":\"Some detail about the error that occurred\",\"example\":\"The record was not found\",\"type\":\"string\"}},\"readOnly\":true,\"type\":\"object\"}}},\"description\":\"There was a problem validating your request\"},\"500\":{\"content\":{\"application/json\":{\"example\":{\"details\":[],\"errorCode\":40004,\"errorType\":\"internal_server_error\",\"message\":\"Internal Server Error, Retry or call Bluefin support.\",\"source\":null,\"traceId\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"value\":null},\"schema\":{\"properties\":{\"details\":{\"description\":\"A list of errors which occurred\",\"items\":{\"description\":\"Details about the current error\\n\",\"properties\":{\"detail\":{\"description\":\"A descriptive message about the error\",\"example\":\"The specified card number\",\"type\":\"string\"},\"source\":{\"description\":\"Where the error came from\",\"example\":\"cards[1].card_number\",\"type\":\"string\"}},\"type\":\"object\"},\"type\":\"array\"},\"errorCode\":{\"description\":\"A code that can be provided to Bluefin to help diagnose the error\",\"example\":\"40001\",\"type\":\"string\"},\"errorType\":{\"description\":\"The type of error that occurred\\n\\n# Allowed Values\\n| **Error Type**        | **Description**                                                 | **HTTP Status Code** |\\n|-----------------------|-----------------------------------------------------------------|:--------------------:|\\n| invalid_request       | There was a problem with the request                            |         422          |\\n| not_found             | The item you were looking for was not found                     |         404          |\\n| internal_server_error | Something went wrong on the server                              |         500          |\\n| authorization         | You do not have sufficient privileges to perform this operation |         403          |\\n| authentication        | The authorization used was invalid                              |         401          |\\n\",\"enum\":[\"invalid_request\",\"not_found\",\"internal_server_error\",\"authorization\",\"authentication\"],\"type\":\"string\"},\"message\":{\"description\":\"The error message\",\"example\":\"Not Found\",\"type\":\"string\"},\"source\":{\"description\":\"The source of the error\",\"example\":\"record\",\"type\":\"string\"},\"traceId\":{\"description\":\"A trace ID that can be provided to Bluefin to diagnose the error,\",\"example\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"format\":\"uuid\",\"type\":\"string\"},\"value\":{\"description\":\"Some detail about the error that occurred\",\"example\":\"The record was not found\",\"type\":\"string\"}},\"readOnly\":true,\"type\":\"object\"}}},\"description\":\"Something went wrong on the server side\"}},\"security\":[{\"basicAuth\":[]}],\"securitySchemes\":{\"basicAuth\":{\"scheme\":\"basic\",\"type\":\"http\"}},\"securitySource\":\"operation\"}", "source": "openapi3", "version": 1 }, "kind": "http", "method": "POST", "orig": "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/init", "rename": { "param": { "accountId": "account_id", "iframeId": "payment_iframe_id" } }, "segments": [{ "lit": "api" }, { "lit": "v4" }, { "lit": "accounts" }, { "var": "account_id" }, { "lit": "payment-iframe" }, { "var": "payment_iframe_id" }, { "lit": "instance" }, { "lit": "init" }], "select": { "exist": ["account_id", "payment_iframe_id"] }, "transform": { "req": { "amount": "`reqdata.amount`", "currency": "`reqdata.currency`", "customer": "`reqdata.customer`", "initializeTransaction": "`reqdata.initialize_transaction`", "label": "`reqdata.label`", "language": "`reqdata.language`", "reference": "`reqdata.reference`", "timeout": "`reqdata.timeout`", "tokens": "`reqdata.token`" }, "res": "`body`" }, "index$": 0 }], "key$": "create" } }, "relations": { "ancestors": [["account", "payment_iframe"]] }, "key$": "i_frame_create_instance", "name__orig": "i_frame_create_instance", "Name": "IFrameCreateInstance", "name_": "i_frame_create_instance", "name-": "i-frame-create-instance", "NAME": "I_FRAME_CREATE_INSTANCE", "index$": 9 }, { "active": true, "entity": "i_frame_create_instance", "key$": "BasicIFrameCreateInstanceFlow", "kind": "basic", "name": "BasicIFrameCreateInstanceFlow", "param": {}, "step": [{ "active": true, "data": {}, "input": { "ref": "i_frame_create_instance_ref01" }, "match": { "account_id": "account01", "payment_iframe_id": "payment_iframe01" }, "op": "create", "spec": [], "valid": [], "index$": 0 }] }, 'IFrameCreateInstance');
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
    let idmap = transform(['i_frame_create_instance01', 'i_frame_create_instance02', 'i_frame_create_instance03', 'account01', 'account02', 'account03', 'payment_iframe01', 'payment_iframe02', 'payment_iframe03'], {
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