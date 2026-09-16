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
(0, node_test_1.describe)('AccountUpdaterUpdateEntity', async () => {
    // Per-test live pacing. Delay is read from sdk-test-control.json's
    // `test.live.delayMs`; only sleeps when BLUEFIN_PAYCONEX_TEST_LIVE=TRUE.
    (0, node_test_1.afterEach)((0, utility_1.liveDelay)('BLUEFIN_PAYCONEX_TEST_LIVE'));
    (0, node_test_1.test)('instance', async () => {
        const testsdk = __1.BluefinPayconexSDK.test();
        const ent = testsdk.AccountUpdaterUpdate();
        (0, node_assert_1.default)(null != ent);
    });
    (0, node_test_1.test)('basic', async (t) => {
        const live = 'TRUE' === process.env.BLUEFIN_PAYCONEX_TEST_LIVE;
        for (const op of ['load']) {
            if (!live && (0, utility_1.maybeSkipControl)(t, 'entityOp', 'account_updater_update.' + op, live))
                return;
        }
        const setup = basicSetup();
        if (setup.live) {
            return (0, live_entity_1.runLiveEntity)(setup, { "active": true, "alias": { "field": {} }, "fields": [{ "active": true, "name": "accountUpdaterScheduleRecordId", "req": false, "short": "The Account Updater Schedule record associated with this update", "type": "`$STRING`", "index$": 0 }, { "active": true, "name": "format", "req": false, "short": "The formats that an Account Updater schedule can be created with, and that the values can be returned in.", "type": "`$STRING`", "index$": 1 }, { "active": true, "name": "id", "req": false, "short": "The ID of this specific update", "type": "`$STRING`", "index$": 2 }, { "active": true, "name": "newExpiry", "req": false, "short": "The new expiry that was fetched from the Account Updater", "type": "`$STRING`", "index$": 3 }, { "active": true, "name": "newToken", "req": false, "short": "The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, or a raw PAN, depending on the requested format)", "type": "`$STRING`", "index$": 4 }, { "active": true, "name": "oldExpiry", "req": false, "short": "The old expiry from before the update happened", "type": "`$STRING`", "index$": 5 }, { "active": true, "name": "oldToken", "req": false, "short": "The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, depending on how the schedule was created)", "type": "`$STRING`", "index$": 6 }, { "active": true, "name": "recurringSchedules", "req": false, "short": "The list of PayConex recurring schedules associated with this update", "type": "`$ARRAY`", "index$": 7 }, { "active": true, "name": "status", "req": false, "short": "The status that was returned for a specific update request from the AccountUpdater Service.", "type": "`$STRING`", "index$": 8 }, { "active": true, "name": "updateId", "req": false, "short": "The ID linking updates together", "type": "`$STRING`", "index$": 9 }, { "active": true, "format": "date-time", "name": "updatedAt", "req": false, "short": "The time that the record was updated at", "type": "`$STRING`", "index$": 10 }], "id": { "field": "id", "name": "id" }, "name": "account_updater_update", "op": { "load": { "input": "data", "name": "load", "points": [{ "active": true, "args": { "params": [{ "active": true, "example": 120615523104, "kind": "param", "name": "account_id", "orig": "account", "reqd": true, "type": "`$STRING`", "index$": 0 }, { "active": true, "example": 120615523104, "kind": "param", "name": "id", "orig": "update_id", "reqd": true, "type": "`$STRING`", "index$": 1 }] }, "contract": { "id": "GET /api/v4/accounts/{account}/account-updater/updates/{updateId}", "json": "{\"operationId\":\"getAccountUpdaterUpdatesByUpdateId\",\"parameters\":[{\"in\":\"path\",\"name\":\"account\",\"required\":true,\"schema\":{\"example\":120615523104,\"pattern\":\"^\\\\d{12}$\",\"type\":\"string\"}},{\"in\":\"path\",\"name\":\"updateId\",\"required\":true,\"schema\":{\"example\":120615523104,\"pattern\":\"^aupres_[\\\\dA-Za-z]{32}$\",\"type\":\"string\"}}],\"protocol\":\"http\",\"responses\":{\"200\":{\"content\":{\"application/json\":{\"schema\":{\"items\":{\"properties\":{\"accountUpdaterScheduleRecordId\":{\"description\":\"The Account Updater Schedule record associated with this update\",\"example\":\"cssr_d468d4061ab44c309a46d3c3f4fd96e0\",\"type\":\"string\"},\"format\":{\"description\":\"The formats that an Account Updater schedule can be created with, and that the values can be returned in.\\n\\n\\n# Allowed Values\\n| **Format**  | **Description**                   |\\n|:-----------:|-----------------------------------|\\n|  payconex   | The record is a PayConex token    |\\n| shieldconex | The record is a ShieldConex token |\\n|     pan     | The record is a raw card number   |\\n\",\"enum\":[\"payconex\",\"shieldconex\",\"pan\"],\"type\":\"string\"},\"id\":{\"description\":\"The ID of this specific update\",\"example\":\"auru_2f418b31a4ce4736a54ed7d90126d8fe\",\"type\":\"string\"},\"newExpiry\":{\"description\":\"The new expiry that was fetched from the Account Updater\",\"example\":\"1235\",\"type\":\"string\"},\"newToken\":{\"description\":\"The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, or a raw PAN, depending on the requested format)\",\"example\":\"4444333322221111\",\"type\":\"string\"},\"oldExpiry\":{\"description\":\"The old expiry from before the update happened\",\"example\":\"1230\",\"type\":\"string\"},\"oldToken\":{\"description\":\"The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, depending on how the schedule was created)\",\"example\":\"123456789101\",\"type\":\"string\"},\"recurringSchedules\":{\"description\":\"The list of PayConex recurring schedules associated with this update\",\"items\":{\"type\":\"integer\"},\"type\":\"array\"},\"status\":{\"description\":\"The status that was returned for a specific update request from the AccountUpdater Service.\\n\\n\\n# Allowed Values\\n| **Status**     | **Description**                                     | **Billable** |\\n|----------------|-----------------------------------------------------|:------------:|\\n| valid          | The card that was submitted is valid                |      No      |\\n| contact_closed | Contact the customer as the card is no longer valid |     Yes      |\\n| contact        | Contact the customer as the card is no longer valid |     Yes      |\\n| no_match       | There was no match found for this card              |      No      |\\n| no_change      | There was no change found for this card             |      No      |\\n| updated_card   | The card number for this record was updated         |     Yes      |\\n| updated_expiry | The card expiry for this record was updated         |     Yes      |\\n\",\"enum\":[\"valid\",\"contact\",\"contact_closed\",\"no_match\",\"no_change\",\"updated_card\",\"updated_expiry\"],\"type\":\"string\"},\"updateId\":{\"description\":\"The ID linking updates together\",\"example\":\"aupres_7d7366c9b6564b9abff22829c3b9ce66\",\"type\":\"string\"},\"updatedAt\":{\"description\":\"The time that the record was updated at\",\"format\":\"date-time\",\"type\":\"string\"}},\"type\":\"object\"},\"type\":\"array\"}}},\"description\":\"Response Object\"},\"401\":{\"content\":{\"application/json\":{\"example\":{\"details\":[],\"errorCode\":40002,\"errorType\":\"authentication\",\"message\":\"Unauthenticated\",\"source\":\"headers\",\"traceId\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"value\":\"Authorization\"},\"schema\":{\"properties\":{\"details\":{\"description\":\"A list of errors which occurred\",\"items\":{\"description\":\"Details about the current error\\n\",\"properties\":{\"detail\":{\"description\":\"A descriptive message about the error\",\"example\":\"The specified card number\",\"type\":\"string\"},\"source\":{\"description\":\"Where the error came from\",\"example\":\"cards[1].card_number\",\"type\":\"string\"}},\"type\":\"object\"},\"type\":\"array\"},\"errorCode\":{\"description\":\"A code that can be provided to Bluefin to help diagnose the error\",\"example\":\"40001\",\"type\":\"string\"},\"errorType\":{\"description\":\"The type of error that occurred\\n\\n# Allowed Values\\n| **Error Type**        | **Description**                                                 | **HTTP Status Code** |\\n|-----------------------|-----------------------------------------------------------------|:--------------------:|\\n| invalid_request       | There was a problem with the request                            |         422          |\\n| not_found             | The item you were looking for was not found                     |         404          |\\n| internal_server_error | Something went wrong on the server                              |         500          |\\n| authorization         | You do not have sufficient privileges to perform this operation |         403          |\\n| authentication        | The authorization used was invalid                              |         401          |\\n\",\"enum\":[\"invalid_request\",\"not_found\",\"internal_server_error\",\"authorization\",\"authentication\"],\"type\":\"string\"},\"message\":{\"description\":\"The error message\",\"example\":\"Not Found\",\"type\":\"string\"},\"source\":{\"description\":\"The source of the error\",\"example\":\"record\",\"type\":\"string\"},\"traceId\":{\"description\":\"A trace ID that can be provided to Bluefin to diagnose the error,\",\"example\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"format\":\"uuid\",\"type\":\"string\"},\"value\":{\"description\":\"Some detail about the error that occurred\",\"example\":\"The record was not found\",\"type\":\"string\"}},\"readOnly\":true,\"type\":\"object\"}}},\"description\":\"The authorization provided was invalid\"},\"403\":{\"content\":{\"application/json\":{\"example\":{\"details\":[],\"errorCode\":40003,\"errorType\":\"authorization\",\"message\":\"Unauthorized\",\"source\":\"headers\",\"traceId\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"value\":\"Authorization\"},\"schema\":{\"properties\":{\"details\":{\"description\":\"A list of errors which occurred\",\"items\":{\"description\":\"Details about the current error\\n\",\"properties\":{\"detail\":{\"description\":\"A descriptive message about the error\",\"example\":\"The specified card number\",\"type\":\"string\"},\"source\":{\"description\":\"Where the error came from\",\"example\":\"cards[1].card_number\",\"type\":\"string\"}},\"type\":\"object\"},\"type\":\"array\"},\"errorCode\":{\"description\":\"A code that can be provided to Bluefin to help diagnose the error\",\"example\":\"40001\",\"type\":\"string\"},\"errorType\":{\"description\":\"The type of error that occurred\\n\\n# Allowed Values\\n| **Error Type**        | **Description**                                                 | **HTTP Status Code** |\\n|-----------------------|-----------------------------------------------------------------|:--------------------:|\\n| invalid_request       | There was a problem with the request                            |         422          |\\n| not_found             | The item you were looking for was not found                     |         404          |\\n| internal_server_error | Something went wrong on the server                              |         500          |\\n| authorization         | You do not have sufficient privileges to perform this operation |         403          |\\n| authentication        | The authorization used was invalid                              |         401          |\\n\",\"enum\":[\"invalid_request\",\"not_found\",\"internal_server_error\",\"authorization\",\"authentication\"],\"type\":\"string\"},\"message\":{\"description\":\"The error message\",\"example\":\"Not Found\",\"type\":\"string\"},\"source\":{\"description\":\"The source of the error\",\"example\":\"record\",\"type\":\"string\"},\"traceId\":{\"description\":\"A trace ID that can be provided to Bluefin to diagnose the error,\",\"example\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"format\":\"uuid\",\"type\":\"string\"},\"value\":{\"description\":\"Some detail about the error that occurred\",\"example\":\"The record was not found\",\"type\":\"string\"}},\"readOnly\":true,\"type\":\"object\"}}},\"description\":\"The authorization provided is not allowed to perform this operation\"},\"404\":{\"content\":{\"application/json\":{\"example\":{\"details\":[],\"errorCode\":40005,\"errorType\":\"not_found\",\"message\":\"Not Found\",\"source\":null,\"traceId\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"value\":\"000000000001\"},\"schema\":{\"properties\":{\"details\":{\"description\":\"A list of errors which occurred\",\"items\":{\"description\":\"Details about the current error\\n\",\"properties\":{\"detail\":{\"description\":\"A descriptive message about the error\",\"example\":\"The specified card number\",\"type\":\"string\"},\"source\":{\"description\":\"Where the error came from\",\"example\":\"cards[1].card_number\",\"type\":\"string\"}},\"type\":\"object\"},\"type\":\"array\"},\"errorCode\":{\"description\":\"A code that can be provided to Bluefin to help diagnose the error\",\"example\":\"40001\",\"type\":\"string\"},\"errorType\":{\"description\":\"The type of error that occurred\\n\\n# Allowed Values\\n| **Error Type**        | **Description**                                                 | **HTTP Status Code** |\\n|-----------------------|-----------------------------------------------------------------|:--------------------:|\\n| invalid_request       | There was a problem with the request                            |         422          |\\n| not_found             | The item you were looking for was not found                     |         404          |\\n| internal_server_error | Something went wrong on the server                              |         500          |\\n| authorization         | You do not have sufficient privileges to perform this operation |         403          |\\n| authentication        | The authorization used was invalid                              |         401          |\\n\",\"enum\":[\"invalid_request\",\"not_found\",\"internal_server_error\",\"authorization\",\"authentication\"],\"type\":\"string\"},\"message\":{\"description\":\"The error message\",\"example\":\"Not Found\",\"type\":\"string\"},\"source\":{\"description\":\"The source of the error\",\"example\":\"record\",\"type\":\"string\"},\"traceId\":{\"description\":\"A trace ID that can be provided to Bluefin to diagnose the error,\",\"example\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"format\":\"uuid\",\"type\":\"string\"},\"value\":{\"description\":\"Some detail about the error that occurred\",\"example\":\"The record was not found\",\"type\":\"string\"}},\"readOnly\":true,\"type\":\"object\"}}},\"description\":\"The requested resource cannot be found\"},\"422\":{\"content\":{\"application/json\":{\"example\":{\"details\":[{\"detail\":\"The specified card number,\",\"source\":\"cards[ 1 ].card_number\"}],\"errorCode\":40001,\"errorType\":\"invalid_request\",\"message\":\"Invalid Input\",\"source\":\"request\",\"traceId\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"value\":\"The request contained invalid data\"},\"schema\":{\"properties\":{\"details\":{\"description\":\"A list of errors which occurred\",\"items\":{\"description\":\"Details about the current error\\n\",\"properties\":{\"detail\":{\"description\":\"A descriptive message about the error\",\"example\":\"The specified card number\",\"type\":\"string\"},\"source\":{\"description\":\"Where the error came from\",\"example\":\"cards[1].card_number\",\"type\":\"string\"}},\"type\":\"object\"},\"type\":\"array\"},\"errorCode\":{\"description\":\"A code that can be provided to Bluefin to help diagnose the error\",\"example\":\"40001\",\"type\":\"string\"},\"errorType\":{\"description\":\"The type of error that occurred\\n\\n# Allowed Values\\n| **Error Type**        | **Description**                                                 | **HTTP Status Code** |\\n|-----------------------|-----------------------------------------------------------------|:--------------------:|\\n| invalid_request       | There was a problem with the request                            |         422          |\\n| not_found             | The item you were looking for was not found                     |         404          |\\n| internal_server_error | Something went wrong on the server                              |         500          |\\n| authorization         | You do not have sufficient privileges to perform this operation |         403          |\\n| authentication        | The authorization used was invalid                              |         401          |\\n\",\"enum\":[\"invalid_request\",\"not_found\",\"internal_server_error\",\"authorization\",\"authentication\"],\"type\":\"string\"},\"message\":{\"description\":\"The error message\",\"example\":\"Not Found\",\"type\":\"string\"},\"source\":{\"description\":\"The source of the error\",\"example\":\"record\",\"type\":\"string\"},\"traceId\":{\"description\":\"A trace ID that can be provided to Bluefin to diagnose the error,\",\"example\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"format\":\"uuid\",\"type\":\"string\"},\"value\":{\"description\":\"Some detail about the error that occurred\",\"example\":\"The record was not found\",\"type\":\"string\"}},\"readOnly\":true,\"type\":\"object\"}}},\"description\":\"There was a problem validating your request\"},\"500\":{\"content\":{\"application/json\":{\"example\":{\"details\":[],\"errorCode\":40004,\"errorType\":\"internal_server_error\",\"message\":\"Internal Server Error, Retry or call Bluefin support.\",\"source\":null,\"traceId\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"value\":null},\"schema\":{\"properties\":{\"details\":{\"description\":\"A list of errors which occurred\",\"items\":{\"description\":\"Details about the current error\\n\",\"properties\":{\"detail\":{\"description\":\"A descriptive message about the error\",\"example\":\"The specified card number\",\"type\":\"string\"},\"source\":{\"description\":\"Where the error came from\",\"example\":\"cards[1].card_number\",\"type\":\"string\"}},\"type\":\"object\"},\"type\":\"array\"},\"errorCode\":{\"description\":\"A code that can be provided to Bluefin to help diagnose the error\",\"example\":\"40001\",\"type\":\"string\"},\"errorType\":{\"description\":\"The type of error that occurred\\n\\n# Allowed Values\\n| **Error Type**        | **Description**                                                 | **HTTP Status Code** |\\n|-----------------------|-----------------------------------------------------------------|:--------------------:|\\n| invalid_request       | There was a problem with the request                            |         422          |\\n| not_found             | The item you were looking for was not found                     |         404          |\\n| internal_server_error | Something went wrong on the server                              |         500          |\\n| authorization         | You do not have sufficient privileges to perform this operation |         403          |\\n| authentication        | The authorization used was invalid                              |         401          |\\n\",\"enum\":[\"invalid_request\",\"not_found\",\"internal_server_error\",\"authorization\",\"authentication\"],\"type\":\"string\"},\"message\":{\"description\":\"The error message\",\"example\":\"Not Found\",\"type\":\"string\"},\"source\":{\"description\":\"The source of the error\",\"example\":\"record\",\"type\":\"string\"},\"traceId\":{\"description\":\"A trace ID that can be provided to Bluefin to diagnose the error,\",\"example\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"format\":\"uuid\",\"type\":\"string\"},\"value\":{\"description\":\"Some detail about the error that occurred\",\"example\":\"The record was not found\",\"type\":\"string\"}},\"readOnly\":true,\"type\":\"object\"}}},\"description\":\"Something went wrong on the server side\"}},\"security\":[{\"basicAuth\":[]}],\"securitySchemes\":{\"basicAuth\":{\"scheme\":\"basic\",\"type\":\"http\"}},\"securitySource\":\"operation\"}", "source": "openapi3", "version": 1 }, "kind": "http", "method": "GET", "orig": "/api/v4/accounts/{account}/account-updater/updates/{updateId}", "rename": { "param": { "account": "account_id", "updateId": "id" } }, "segments": [{ "lit": "api" }, { "lit": "v4" }, { "lit": "accounts" }, { "var": "account_id" }, { "lit": "account-updater" }, { "lit": "updates" }, { "var": "id" }], "select": { "exist": ["account_id", "id"] }, "transform": { "req": "`reqdata`", "res": "`body`" }, "index$": 0 }], "key$": "load" } }, "relations": { "ancestors": [["account"]] }, "key$": "account_updater_update", "name__orig": "account_updater_update", "Name": "AccountUpdaterUpdate", "name_": "account_updater_update", "name-": "account-updater-update", "NAME": "ACCOUNT_UPDATER_UPDATE", "index$": 4 }, { "active": true, "entity": "account_updater_update", "key$": "BasicAccountUpdaterUpdateFlow", "kind": "basic", "name": "BasicAccountUpdaterUpdateFlow", "param": {}, "step": [{ "active": true, "data": {}, "input": { "ref": "account_updater_update_ref01", "srcdatavar": "account_updater_update_ref01_data", "suffix": "_dt0" }, "match": { "account_id": "account01", "id": "account_updater_update01" }, "op": "load", "spec": [], "valid": [{ "apply": "TextFieldMark", "def": { "mark": "Mark01-account_updater_update_ref01" } }], "index$": 0 }] }, 'AccountUpdaterUpdate');
        }
        const client = setup.client;
        const struct = setup.struct;
        const isempty = struct.isempty;
        const select = struct.select;
        let account_updater_update_ref01_data = Object.values(setup.data.existing.account_updater_update)[0];
        // LOAD
        const account_updater_update_ref01_ent = client.AccountUpdaterUpdate();
        const account_updater_update_ref01_match_dt0 = {};
        account_updater_update_ref01_match_dt0.id = account_updater_update_ref01_data.id;
        const account_updater_update_ref01_data_dt0 = (await account_updater_update_ref01_ent.load(account_updater_update_ref01_match_dt0)).data();
        (0, node_assert_1.default)(account_updater_update_ref01_data_dt0.id === account_updater_update_ref01_data.id);
    });
});
function basicSetup(extra) {
    // TODO: fix test def options
    const options = {}; // null
    // TODO: needs test utility to resolve path
    const entityDataFile = node_path_1.default.resolve(__dirname, '../../../../.sdk/test/entity/account_updater_update/AccountUpdaterUpdateTestData.json');
    // TODO: file ready util needed?
    const entityDataSource = Fs.readFileSync(entityDataFile).toString('utf8');
    // TODO: need a xlang JSON parse utility in voxgig/struct with better error msgs
    const entityData = JSON.parse(entityDataSource);
    options.entity = entityData.existing;
    let client = __1.BluefinPayconexSDK.test(options, extra);
    const struct = client.utility().struct;
    const merge = struct.merge;
    const transform = struct.transform;
    let idmap = transform(['account_updater_update01', 'account_updater_update02', 'account_updater_update03', 'account01', 'account02', 'account03'], {
        '`$PACK`': ['', {
                '`$KEY`': '`$COPY`',
                '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
            }]
    });
    const env = (0, utility_1.envOverride)({
        'BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_UPDATE_ENTID': idmap,
        'BLUEFIN_PAYCONEX_TEST_LIVE': 'FALSE',
        'BLUEFIN_PAYCONEX_TEST_EXPLAIN': 'FALSE',
        'BLUEFIN_PAYCONEX_APIKEY': '',
        'BLUEFIN_PAYCONEX_SECRET': '',
    });
    idmap = env['BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_UPDATE_ENTID'];
    const live = 'TRUE' === env.BLUEFIN_PAYCONEX_TEST_LIVE;
    const transport = (0, live_runner_1.createLiveTransport)();
    if (live) {
        const rawIds = process.env['BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_UPDATE_ENTID'];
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
//# sourceMappingURL=AccountUpdaterUpdateEntity.test.js.map