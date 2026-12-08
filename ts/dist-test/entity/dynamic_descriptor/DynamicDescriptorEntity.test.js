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
(0, node_test_1.describe)('DynamicDescriptorEntity', async () => {
    // Per-test live pacing. Delay is read from sdk-test-control.json's
    // `test.live.delayMs`; only sleeps when BLUEFIN_PAYCONEX_TEST_LIVE=TRUE.
    (0, node_test_1.afterEach)((0, utility_1.liveDelay)('BLUEFIN_PAYCONEX_TEST_LIVE'));
    (0, node_test_1.test)('instance', async () => {
        const testsdk = __1.BluefinPayconexSDK.test();
        const ent = testsdk.DynamicDescriptor();
        (0, node_assert_1.default)(null != ent);
    });
    (0, node_test_1.test)('validate', async (t) => {
        if (null == __1.config.feature?.validate) {
            t.skip('feature not present in this SDK: validate');
            return;
        }
        const client = __1.BluefinPayconexSDK.test(undefined, { feature: { validate: { active: true } } });
        await node_assert_1.default.rejects(client.DynamicDescriptor().list({ "account_id": 1 }), (err) => 'validate_failed' === err.code);
    });
    (0, node_test_1.test)('create-route', async () => {
        const client = __1.BluefinPayconexSDK.test();
        const given = { account_id: "route101" };
        const dflt = __1.BluefinPayconexSDK.test(undefined, { params: given });
        for (const [ent, data] of [[client.DynamicDescriptor(given), {}], [client.DynamicDescriptor(), given], [dflt.DynamicDescriptor(), {}]]) {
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
            .prepare({ path: "/api/v4/accounts/{accountId}/dynamic_descriptors", method: 'GET' });
        for (const val of Object.values(given)) {
            (0, node_assert_1.default)(String(fetchdef?.url).includes(String(val)), String(fetchdef?.url ?? fetchdef));
        }
    });
    (0, node_test_1.test)('basic', async (t) => {
        const live = 'TRUE' === process.env.BLUEFIN_PAYCONEX_TEST_LIVE;
        for (const op of ['create', 'list', 'update', 'load', 'remove']) {
            if (!live && (0, utility_1.maybeSkipControl)(t, 'entityOp', 'dynamic_descriptor.' + op, live))
                return;
        }
        const setup = basicSetup();
        if (setup.live) {
            return (0, live_entity_1.runLiveEntity)(setup, { "active": true, "alias": { "field": {} }, "fields": { "city": { "a": true, "h": "City", "n": "city", "op": { "create": { "req": true, "type": "`$STRING`" } }, "r": false, "sh": "City for the dynamic descriptor", "t": "`$STRING`", "key$": "city", "index$": 0 }, "descriptor": { "a": true, "h": "Descriptor", "n": "descriptor", "op": { "create": { "req": true, "type": "`$STRING`" } }, "r": false, "sh": "Descriptor content", "t": "`$STRING`", "key$": "descriptor", "index$": 1 }, "id": { "a": true, "h": "Id", "n": "id", "r": false, "ro": true, "sh": "The Alphanumeric ID of the dynamic descriptor", "t": "`$STRING`", "key$": "id", "index$": 2 }, "name": { "a": true, "h": "Name", "n": "name", "op": { "create": { "req": true, "type": "`$STRING`" } }, "r": false, "sh": "Name of the dynamic descriptor", "t": "`$STRING`", "key$": "name", "index$": 3 }, "state": { "a": true, "h": "State", "n": "state", "op": { "create": { "req": true, "type": "`$STRING`" } }, "r": false, "t": "`$STRING`", "key$": "state", "index$": 4 } }, "id": { "field": "id", "name": "id" }, "name": "dynamic_descriptor", "op": { "create": { "input": "data", "name": "create", "points": [{ "a": true, "bf": ["city", "descriptor", "name", "state"], "co": { "id": "POST /api/v4/accounts/{accountId}/dynamic_descriptors", "source": "openapi3", "version": 2 }, "g": { "params": [{ "a": true, "ex": 180000027666, "k": "param", "n": "account_id", "or": "accountId", "r": true, "t": "`$STRING`", "index$": 0 }] }, "k": "http", "m": "POST", "o": "/api/v4/accounts/{accountId}/dynamic_descriptors", "q": { "exist": ["account_id"] }, "r": { "param": { "accountId": "account_id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "api" }, { "lit": "v4" }, { "lit": "accounts" }, { "var": "account_id" }, { "lit": "dynamic_descriptors" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 0 }], "key$": "create" }, "list": { "input": "data", "name": "list", "points": [{ "a": true, "co": { "id": "GET /api/v4/accounts/{accountId}/dynamic_descriptors", "source": "openapi3", "version": 2 }, "g": { "params": [{ "a": true, "ex": 180000027666, "k": "param", "n": "account_id", "or": "accountId", "r": true, "t": "`$STRING`", "index$": 0 }], "query": [{ "a": true, "ex": 25, "explode": true, "k": "query", "n": "limit", "or": "limit", "r": false, "style": "form", "t": "`$INTEGER`", "index$": 0 }, { "a": true, "ex": 5, "explode": true, "k": "query", "n": "page", "or": "page", "r": false, "style": "form", "t": "`$INTEGER`", "index$": 1 }, { "a": true, "ex": "words to search", "explode": true, "k": "query", "n": "query", "or": "query", "r": false, "style": "form", "t": "`$STRING`", "index$": 2 }] }, "k": "http", "m": "GET", "o": "/api/v4/accounts/{accountId}/dynamic_descriptors", "q": { "exist": ["account_id"] }, "r": { "param": { "accountId": "account_id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "api" }, { "lit": "v4" }, { "lit": "accounts" }, { "var": "account_id" }, { "lit": "dynamic_descriptors" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 0 }], "key$": "list" }, "load": { "input": "data", "name": "load", "points": [{ "a": true, "co": { "id": "GET /api/v4/accounts/{accountId}/dynamic_descriptors/{id}", "source": "openapi3", "version": 2 }, "g": { "params": [{ "a": true, "ex": 180000027666, "k": "param", "n": "account_id", "or": "accountId", "r": true, "t": "`$STRING`", "index$": 0 }, { "a": true, "ex": "ddesc_1669911404412ae74cd5eef8f463495d6b", "k": "param", "n": "id", "or": "id", "r": true, "t": "`$STRING`", "index$": 1 }] }, "k": "http", "m": "GET", "o": "/api/v4/accounts/{accountId}/dynamic_descriptors/{id}", "q": { "exist": ["account_id", "id"] }, "r": { "param": { "accountId": "account_id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "api" }, { "lit": "v4" }, { "lit": "accounts" }, { "var": "account_id" }, { "lit": "dynamic_descriptors" }, { "var": "id" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 0 }], "key$": "load" }, "remove": { "input": "data", "name": "remove", "points": [{ "a": true, "co": { "id": "DELETE /api/v4/accounts/{accountId}/dynamic_descriptors/{id}", "source": "openapi3", "version": 2 }, "g": { "params": [{ "a": true, "ex": 180000027666, "k": "param", "n": "account_id", "or": "accountId", "r": true, "t": "`$STRING`", "index$": 0 }, { "a": true, "ex": "ddesc_1669911404412ae74cd5eef8f463495d6b", "k": "param", "n": "id", "or": "id", "r": true, "t": "`$STRING`", "index$": 1 }] }, "k": "http", "m": "DELETE", "o": "/api/v4/accounts/{accountId}/dynamic_descriptors/{id}", "q": { "exist": ["account_id", "id"] }, "r": { "param": { "accountId": "account_id" } }, "s": [{ "lit": "api" }, { "lit": "v4" }, { "lit": "accounts" }, { "var": "account_id" }, { "lit": "dynamic_descriptors" }, { "var": "id" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 0 }], "key$": "remove" }, "update": { "input": "data", "name": "update", "points": [{ "a": true, "bf": ["city", "descriptor", "name", "state"], "co": { "id": "PATCH /api/v4/accounts/{accountId}/dynamic_descriptors/{id}", "source": "openapi3", "version": 2 }, "g": { "params": [{ "a": true, "ex": 180000027666, "k": "param", "n": "account_id", "or": "accountId", "r": true, "t": "`$STRING`", "index$": 0 }, { "a": true, "ex": "ddesc_1669911404412ae74cd5eef8f463495d6b", "k": "param", "n": "id", "or": "id", "r": true, "t": "`$STRING`", "index$": 1 }] }, "k": "http", "m": "PATCH", "o": "/api/v4/accounts/{accountId}/dynamic_descriptors/{id}", "q": { "exist": ["account_id", "id"] }, "r": { "param": { "accountId": "account_id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "api" }, { "lit": "v4" }, { "lit": "accounts" }, { "var": "account_id" }, { "lit": "dynamic_descriptors" }, { "var": "id" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 0 }], "key$": "update" } }, "relations": { "ancestors": [["$.main.kit.entity.account"]] }, "key$": "dynamic_descriptor", "fact": { "desc": { "cell": "", "code": "", "codecell": "", "flat": "", "inline": "", "label": "", "link": "", "raw": "", "text": "", "vendor": true } }, "name__orig": "dynamic_descriptor", "Name": "DynamicDescriptor", "name_": "dynamic_descriptor", "name-": "dynamic-descriptor", "NAME": "DYNAMIC_DESCRIPTOR", "index$": 8 }, { "active": true, "entity": "dynamic_descriptor", "key$": "BasicDynamicDescriptorFlow", "kind": "basic", "name": "BasicDynamicDescriptorFlow", "param": {}, "step": [{ "a": true, "d": {}, "i": { "ref": "dynamic_descriptor_ref01" }, "m": { "account_id": "account01" }, "o": "create", "s": [], "v": [], "index$": 0 }, { "a": true, "d": {}, "i": {}, "m": { "account_id": "account01" }, "o": "list", "s": [], "v": [{ "apply": "ItemExists", "def": { "ref": "dynamic_descriptor_ref01" } }], "index$": 1 }, { "a": true, "d": { "account_id": "account01" }, "i": { "ref": "dynamic_descriptor_ref01", "srcdatavar": "dynamic_descriptor_ref01_data", "suffix": "_up0", "textfield": "city" }, "m": {}, "o": "update", "s": [{ "apply": "TextFieldMark", "def": { "mark": "Mark01-dynamic_descriptor_ref01" } }], "v": [], "index$": 2 }, { "a": true, "d": {}, "i": { "ref": "dynamic_descriptor_ref01", "srcdatavar": "dynamic_descriptor_ref01_data", "suffix": "_dt0" }, "m": { "account_id": "account01", "id": "dynamic_descriptor01" }, "o": "load", "s": [], "v": [{ "apply": "TextFieldMark", "def": { "mark": "Mark01-dynamic_descriptor_ref01" } }], "index$": 3, "route": "GET /api/v4/accounts/{accountId}/dynamic_descriptors/{id}", "record": {} }, { "a": true, "d": {}, "i": { "ref": "dynamic_descriptor_ref01", "suffix": "_rm0" }, "m": { "account_id": "account01", "id": "dynamic_descriptor01" }, "o": "remove", "s": [], "v": [], "index$": 4 }, { "a": true, "d": {}, "i": { "suffix": "_rt0" }, "m": { "account_id": "account01" }, "o": "list", "s": [], "v": [{ "apply": "ItemNotExists", "def": { "ref": "dynamic_descriptor_ref01" } }], "index$": 5 }] }, 'DynamicDescriptor', { "POST /api/v4/accounts/{accountId}/dynamic_descriptors": { "protocol": "http", "requestBody": { "description": "Create a new Payconex dynamic descriptor for the account", "required": true, "content": { "application/json": { "schema": { "required": ["name", "city", "state", "descriptor"], "allOf": [{ "type": "object", "properties": { "name": { "maxLength": 25, "minLength": 1, "pattern": "^[a-zA-Z0-9]{1,25}$", "type": "string", "description": "Name of the dynamic descriptor", "example": "001DynDesc", "key$": "name" }, "city": { "maxLength": 13, "type": "string", "description": "City for the dynamic descriptor", "example": "Kansas City", "key$": "city" }, "state": { "type": "string", "example": "GA", "enum": ["AL", "AK", "AS", "AZ", "AR", "CA", "CO", "CT", "DE", "DC", "FL", "GA", "GU", "HI", "ID", "IL", "IN", "IA", "KS", "KY", "LA", "ME", "MH", "MD", "MA", "MI", "MN", "MS", "MO", "MT", "NE", "NV", "NH", "NJ", "NM", "NY", "NC", "ND", "MP", "OH", "OK", "OR", "PW", "PA", "PR", "RI", "SC", "SD", "TN", "TX", "UT", "VT", "VI", "VA", "WA", "WV", "WI", "WY", "AE", "AA", "AP", "AB", "BC", "MB", "NB", "NF", "NS", "ON", "PE", "QC", "SK", "NW", "NU", "YT", "OT"], "x-ref": "#/components/schemas/UsCaStates", "key$": "state" }, "descriptor": { "maxLength": 25, "type": "string", "description": "Descriptor content", "example": "PayConex Store 001", "key$": "descriptor" } }, "x-ref": "#/components/schemas/DynamicDescriptorsRequest" }] } } } }, "parameters": [{ "name": "accountId", "in": "path", "description": "Numeric ID of the account", "required": true, "schema": { "pattern": "^\\d{12}$", "type": "string" }, "example": 180000027666, "x-ref": "#/components/parameters/AccountId", "index$": 0 }] }, "GET /api/v4/accounts/{accountId}/dynamic_descriptors": { "protocol": "http", "parameters": [{ "name": "accountId", "in": "path", "description": "Numeric ID of the account", "required": true, "schema": { "pattern": "^\\d{12}$", "type": "string" }, "example": 180000027666, "x-ref": "#/components/parameters/AccountId", "index$": 0 }, { "name": "page", "in": "query", "description": "The page number for the paginator.", "required": false, "schema": { "type": "integer", "default": 1 }, "example": 5, "x-ref": "#/components/parameters/SearchPage", "index$": 1 }, { "name": "limit", "in": "query", "description": "The number of descriptors to return in the response.", "required": false, "schema": { "type": "integer", "default": 100 }, "example": 25, "x-ref": "#/components/parameters/SearchLimit", "index$": 2 }, { "name": "query", "in": "query", "description": "A query parameter that filters the list of accounts. It performs matches against the \"name\" and \"descriptor\" values.", "required": false, "schema": { "type": "string", "nullable": true }, "example": "words to search", "x-ref": "#/components/parameters/SearchQuery", "index$": 3 }] }, "GET /api/v4/accounts/{accountId}/dynamic_descriptors/{id}": { "protocol": "http", "parameters": [{ "name": "accountId", "in": "path", "description": "Numeric ID of the account", "required": true, "schema": { "pattern": "^\\d{12}$", "type": "string" }, "example": 180000027666, "x-ref": "#/components/parameters/AccountId", "index$": 0 }, { "name": "id", "in": "path", "description": "The alphanumeric reference for the specific object", "required": true, "schema": { "maxLength": 40, "type": "string" }, "example": "ddesc_1669911404412ae74cd5eef8f463495d6b", "x-ref": "#/components/parameters/ReferenceId", "index$": 1 }] }, "DELETE /api/v4/accounts/{accountId}/dynamic_descriptors/{id}": { "protocol": "http", "parameters": [{ "name": "accountId", "in": "path", "description": "Numeric ID of the account", "required": true, "schema": { "pattern": "^\\d{12}$", "type": "string" }, "example": 180000027666, "x-ref": "#/components/parameters/AccountId", "index$": 0 }, { "name": "id", "in": "path", "description": "The alphanumeric reference for the specific object", "required": true, "schema": { "maxLength": 40, "type": "string" }, "example": "ddesc_1669911404412ae74cd5eef8f463495d6b", "x-ref": "#/components/parameters/ReferenceId", "index$": 1 }] }, "PATCH /api/v4/accounts/{accountId}/dynamic_descriptors/{id}": { "protocol": "http", "requestBody": { "description": "Edit a specific Payconex dynamic descriptor for the account", "required": true, "content": { "application/json": { "schema": { "type": "object", "properties": { "name": { "maxLength": 25, "minLength": 1, "pattern": "^[a-zA-Z0-9]{1,25}$", "type": "string", "description": "Name of the dynamic descriptor", "example": "001DynDesc", "key$": "name" }, "city": { "maxLength": 13, "type": "string", "description": "City for the dynamic descriptor", "example": "Kansas City", "key$": "city" }, "state": { "type": "string", "example": "GA", "enum": ["AL", "AK", "AS", "AZ", "AR", "CA", "CO", "CT", "DE", "DC", "FL", "GA", "GU", "HI", "ID", "IL", "IN", "IA", "KS", "KY", "LA", "ME", "MH", "MD", "MA", "MI", "MN", "MS", "MO", "MT", "NE", "NV", "NH", "NJ", "NM", "NY", "NC", "ND", "MP", "OH", "OK", "OR", "PW", "PA", "PR", "RI", "SC", "SD", "TN", "TX", "UT", "VT", "VI", "VA", "WA", "WV", "WI", "WY", "AE", "AA", "AP", "AB", "BC", "MB", "NB", "NF", "NS", "ON", "PE", "QC", "SK", "NW", "NU", "YT", "OT"], "x-ref": "#/components/schemas/UsCaStates", "key$": "state" }, "descriptor": { "maxLength": 25, "type": "string", "description": "Descriptor content", "example": "PayConex Store 001", "key$": "descriptor" } }, "x-ref": "#/components/schemas/DynamicDescriptorsRequest" } } } }, "parameters": [{ "name": "accountId", "in": "path", "description": "Numeric ID of the account", "required": true, "schema": { "pattern": "^\\d{12}$", "type": "string" }, "example": 180000027666, "x-ref": "#/components/parameters/AccountId", "index$": 0 }, { "name": "id", "in": "path", "description": "The alphanumeric reference for the specific object", "required": true, "schema": { "maxLength": 40, "type": "string" }, "example": "ddesc_1669911404412ae74cd5eef8f463495d6b", "x-ref": "#/components/parameters/ReferenceId", "index$": 1 }] } }, { strict: LIVE_STRICT, t }, 'TRUE' === process.env.VOXGIG_GETONLY_GUARD ? { "dynamic_descriptor.create.0": "GET-only live run: needs POST /api/v4/accounts/{accountId}/dynamic_descriptors", "dynamic_descriptor.update.2": "GET-only live run: needs PATCH /api/v4/accounts/{accountId}/dynamic_descriptors/{id}", "dynamic_descriptor.remove.4": "GET-only live run: needs DELETE /api/v4/accounts/{accountId}/dynamic_descriptors/{id}", "dynamic_descriptor.list.5": "GET-only live run: checks a removal this run does not make" } : {});
        }
        const client = setup.client;
        const struct = setup.struct;
        const isempty = struct.isempty;
        const select = struct.select;
        // CREATE
        const dynamic_descriptor_ref01_ent = client.DynamicDescriptor();
        let dynamic_descriptor_ref01_data = setup.data.new.dynamic_descriptor['dynamic_descriptor_ref01'];
        dynamic_descriptor_ref01_data['account_id'] = setup.idmap['account01'];
        dynamic_descriptor_ref01_data = (await dynamic_descriptor_ref01_ent.create(dynamic_descriptor_ref01_data)).data();
        (0, node_assert_1.default)(null != dynamic_descriptor_ref01_data.id);
        // LIST
        const dynamic_descriptor_ref01_match = {};
        dynamic_descriptor_ref01_match['account_id'] = setup.idmap['account01'];
        const dynamic_descriptor_ref01_list = (await dynamic_descriptor_ref01_ent.list(dynamic_descriptor_ref01_match)).map((e) => e.data());
        (0, node_assert_1.default)(!isempty(select(dynamic_descriptor_ref01_list, { id: dynamic_descriptor_ref01_data.id })));
        // UPDATE
        const dynamic_descriptor_ref01_data_up0 = {};
        dynamic_descriptor_ref01_data_up0.id = dynamic_descriptor_ref01_data.id;
        dynamic_descriptor_ref01_data_up0['account_id'] = setup.idmap['account_id'] ?? setup.idmap['account01'];
        const dynamic_descriptor_ref01_markdef_up0 = { name: 'city', value: 'Mark01-dynamic_descriptor_ref01_' + setup.now };
        dynamic_descriptor_ref01_data_up0[dynamic_descriptor_ref01_markdef_up0.name] = dynamic_descriptor_ref01_markdef_up0.value;
        const dynamic_descriptor_ref01_resdata_up0 = (await dynamic_descriptor_ref01_ent.update(dynamic_descriptor_ref01_data_up0)).data();
        (0, node_assert_1.default)(dynamic_descriptor_ref01_resdata_up0.id === dynamic_descriptor_ref01_data_up0.id);
        (0, node_assert_1.default)(dynamic_descriptor_ref01_resdata_up0[dynamic_descriptor_ref01_markdef_up0.name] === dynamic_descriptor_ref01_markdef_up0.value);
        // LOAD
        const dynamic_descriptor_ref01_match_dt0 = {};
        dynamic_descriptor_ref01_match_dt0.id = dynamic_descriptor_ref01_data.id;
        dynamic_descriptor_ref01_match_dt0['account_id'] = setup.idmap['account_id'] ?? setup.idmap['account01'];
        const dynamic_descriptor_ref01_data_dt0 = (await dynamic_descriptor_ref01_ent.load(dynamic_descriptor_ref01_match_dt0)).data();
        (0, node_assert_1.default)(dynamic_descriptor_ref01_data_dt0.id === dynamic_descriptor_ref01_data.id);
        // REMOVE
        const dynamic_descriptor_ref01_match_rm0 = { id: dynamic_descriptor_ref01_data.id };
        dynamic_descriptor_ref01_match_rm0['account_id'] = setup.idmap['account_id'] ?? setup.idmap['account01'];
        await dynamic_descriptor_ref01_ent.remove(dynamic_descriptor_ref01_match_rm0);
        // LIST
        const dynamic_descriptor_ref01_match_rt0 = {};
        dynamic_descriptor_ref01_match_rt0['account_id'] = setup.idmap['account01'];
        const dynamic_descriptor_ref01_list_rt0 = (await dynamic_descriptor_ref01_ent.list(dynamic_descriptor_ref01_match_rt0)).map((e) => e.data());
        (0, node_assert_1.default)(isempty(select(dynamic_descriptor_ref01_list_rt0, { id: dynamic_descriptor_ref01_data.id })));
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
    const entityDataFile = node_path_1.default.resolve(__dirname, '../../../../.sdk/test/entity/dynamic_descriptor/DynamicDescriptorTestData.json');
    // TODO: file ready util needed?
    const entityDataSource = Fs.readFileSync(entityDataFile).toString('utf8');
    // TODO: need a xlang JSON parse utility in voxgig/struct with better error msgs
    const entityData = JSON.parse(entityDataSource);
    options.entity = entityData.existing;
    let client = __1.BluefinPayconexSDK.test(options, extra);
    const struct = client.utility().struct;
    const merge = struct.merge;
    const transform = struct.transform;
    let idmap = transform(['dynamic_descriptor01', 'dynamic_descriptor02', 'dynamic_descriptor03', 'account01', 'account02', 'account03'], {
        '`$PACK`': ['', {
                '`$KEY`': '`$COPY`',
                '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
            }]
    });
    const env = (0, utility_1.envOverride)({
        'BLUEFIN_PAYCONEX_TEST_DYNAMIC_DESCRIPTOR_ENTID': idmap,
        'BLUEFIN_PAYCONEX_TEST_LIVE': 'FALSE',
        'BLUEFIN_PAYCONEX_TEST_EXPLAIN': 'FALSE',
        'BLUEFIN_PAYCONEX_APIKEY': '',
        'BLUEFIN_PAYCONEX_SECRET': '',
    });
    idmap = env['BLUEFIN_PAYCONEX_TEST_DYNAMIC_DESCRIPTOR_ENTID'];
    const live = 'TRUE' === env.BLUEFIN_PAYCONEX_TEST_LIVE;
    const transport = (0, live_runner_1.createLiveTransport)();
    if (live) {
        const rawIds = process.env['BLUEFIN_PAYCONEX_TEST_DYNAMIC_DESCRIPTOR_ENTID'];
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
//# sourceMappingURL=DynamicDescriptorEntity.test.js.map