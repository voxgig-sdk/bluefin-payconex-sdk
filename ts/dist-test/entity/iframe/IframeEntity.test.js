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
(0, node_test_1.describe)('IframeEntity', async () => {
    // Per-test live pacing. Delay is read from sdk-test-control.json's
    // `test.live.delayMs`; only sleeps when BLUEFIN_PAYCONEX_TEST_LIVE=TRUE.
    (0, node_test_1.afterEach)((0, utility_1.liveDelay)('BLUEFIN_PAYCONEX_TEST_LIVE'));
    (0, node_test_1.test)('instance', async () => {
        const testsdk = __1.BluefinPayconexSDK.test();
        const ent = testsdk.Iframe();
        (0, node_assert_1.default)(null != ent);
    });
    (0, node_test_1.test)('validate', async (t) => {
        if (null == __1.config.feature?.validate) {
            t.skip('feature not present in this SDK: validate');
            return;
        }
        const client = __1.BluefinPayconexSDK.test(undefined, { feature: { validate: { active: true } } });
        await node_assert_1.default.rejects(client.Iframe().list({ "account_id": 1 }), (err) => 'validate_failed' === err.code);
    });
    (0, node_test_1.test)('create-route', async () => {
        const client = __1.BluefinPayconexSDK.test();
        const given = { account_id: "route101" };
        const dflt = __1.BluefinPayconexSDK.test(undefined, { params: given });
        for (const [ent, data] of [[client.Iframe(given), {}], [client.Iframe(), given], [dflt.Iframe(), {}]]) {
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
            .prepare({ path: "/api/v4/accounts/{accountId}/payment-iframe", method: 'GET' });
        for (const val of Object.values(given)) {
            (0, node_assert_1.default)(String(fetchdef?.url).includes(String(val)), String(fetchdef?.url ?? fetchdef));
        }
    });
    (0, node_test_1.test)('basic', async (t) => {
        const live = 'TRUE' === process.env.BLUEFIN_PAYCONEX_TEST_LIVE;
        for (const op of ['create', 'list']) {
            if (!live && (0, utility_1.maybeSkipControl)(t, 'entityOp', 'iframe.' + op, live))
                return;
        }
        const setup = basicSetup();
        if (setup.live) {
            return (0, live_entity_1.runLiveEntity)(setup, { "active": true, "alias": { "field": {} }, "fields": { "achSettings": { "a": true, "h": "Ach Settings", "n": "achSettings", "r": false, "t": "`$OBJECT`", "key$": "achSettings", "index$": 0 }, "allowedParentDomains": { "a": true, "h": "Allowed Parent Domains", "n": "allowedParentDomains", "op": { "list": { "req": false, "type": "`$ARRAY`" }, "update": { "req": false, "type": "`$ARRAY`" } }, "r": true, "sh": "Only load the iframe if the parent page's domain matches one of the values.", "t": "`$ARRAY`", "key$": "allowedParentDomains", "index$": 1 }, "allowedPaymentMethods": { "a": true, "h": "Allowed Payment Methods", "n": "allowedPaymentMethods", "op": { "list": { "req": false, "type": "`$ARRAY`" }, "update": { "req": false, "type": "`$ARRAY`" } }, "r": true, "t": "`$ARRAY`", "key$": "allowedPaymentMethods", "index$": 2 }, "cardSettings": { "a": true, "h": "Card Settings", "n": "cardSettings", "r": false, "t": "`$OBJECT`", "key$": "cardSettings", "index$": 3 }, "clickToPaySettings": { "a": true, "h": "Click To Pay Settings", "n": "clickToPaySettings", "r": false, "sh": "Settings for Click to Pay", "t": "`$OBJECT`", "key$": "clickToPaySettings", "index$": 4 }, "currency": { "a": true, "h": "Currency", "n": "currency", "r": false, "t": "`$STRING`", "key$": "currency", "index$": 5 }, "id": { "a": true, "fo": "uuid", "h": "Id", "n": "id", "r": false, "t": "`$STRING`", "key$": "id", "index$": 6 }, "label": { "a": true, "h": "Label", "n": "label", "op": { "list": { "req": false, "type": "`$STRING`" }, "update": { "req": false, "type": "`$STRING`" } }, "r": true, "sh": "A word or short phrase that describes the iframe instance.", "t": "`$STRING`", "key$": "label", "index$": 7 }, "language": { "a": true, "h": "Language", "n": "language", "r": false, "sh": "The language to render the payment form in", "t": "`$STRING`", "key$": "language", "index$": 8 }, "timeout": { "a": true, "h": "Timeout", "n": "timeout", "r": false, "sh": "timeout in seconds", "t": "`$NUMBER`", "key$": "timeout", "index$": 9 } }, "id": { "field": "id", "name": "id" }, "name": "iframe", "op": { "create": { "input": "data", "name": "create", "points": [{ "a": true, "bf": ["achSettings", "allowedParentDomains", "allowedPaymentMethods", "cardSettings", "clickToPaySettings", "currency", "label", "language", "timeout"], "co": { "id": "POST /api/v4/accounts/{accountId}/payment-iframe", "source": "openapi3", "version": 2 }, "g": { "params": [{ "a": true, "ex": "120615523104", "k": "param", "n": "account_id", "or": "accountId", "r": true, "t": "`$STRING`", "index$": 0 }] }, "k": "http", "m": "POST", "o": "/api/v4/accounts/{accountId}/payment-iframe", "q": { "exist": ["account_id"] }, "r": { "param": { "accountId": "account_id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "api" }, { "lit": "v4" }, { "lit": "accounts" }, { "var": "account_id" }, { "lit": "payment-iframe" }], "t": { "req": { "achSettings": "`reqdata.ach_setting`", "allowedParentDomains": "`reqdata.allowed_parent_domain`", "allowedPaymentMethods": "`reqdata.allowed_payment_method`", "cardSettings": "`reqdata.card_setting`", "clickToPaySettings": "`reqdata.click_to_pay_setting`", "currency": "`reqdata.currency`", "label": "`reqdata.label`", "language": "`reqdata.language`", "timeout": "`reqdata.timeout`" }, "res": "`body`" }, "index$": 0 }], "key$": "create" }, "list": { "input": "data", "name": "list", "points": [{ "a": true, "co": { "id": "GET /api/v4/accounts/{accountId}/payment-iframe", "source": "openapi3", "version": 2 }, "g": { "params": [{ "a": true, "ex": "120615523104", "k": "param", "n": "account_id", "or": "accountId", "r": true, "t": "`$STRING`", "index$": 0 }] }, "k": "http", "m": "GET", "o": "/api/v4/accounts/{accountId}/payment-iframe", "q": { "exist": ["account_id"] }, "r": { "param": { "accountId": "account_id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "api" }, { "lit": "v4" }, { "lit": "accounts" }, { "var": "account_id" }, { "lit": "payment-iframe" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 0 }], "key$": "list" }, "load": { "input": "data", "name": "load", "points": [{ "a": true, "co": { "id": "GET /api/v4/accounts/{accountId}/payment-iframe/{iframeId}", "source": "openapi3", "version": 2 }, "g": { "params": [{ "a": true, "ex": 120615523104, "k": "param", "n": "account_id", "or": "accountId", "r": true, "t": "`$STRING`", "index$": 0 }, { "a": true, "ex": "ifr_d193148ac2624de7b43a191682a8822f", "k": "param", "n": "iframe_id", "or": "iframeId", "r": true, "t": "`$STRING`", "index$": 1 }] }, "k": "http", "m": "GET", "o": "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}", "q": { "exist": ["account_id", "iframe_id"] }, "r": { "param": { "accountId": "account_id", "iframeId": "iframe_id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "api" }, { "lit": "v4" }, { "lit": "accounts" }, { "var": "account_id" }, { "lit": "payment-iframe" }, { "var": "iframe_id" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 0 }], "key$": "load" }, "remove": { "input": "data", "name": "remove", "points": [{ "a": true, "co": { "id": "DELETE /api/v4/accounts/{accountId}/payment-iframe/{iframeId}", "source": "openapi3", "version": 2 }, "g": { "params": [{ "a": true, "ex": 120615523104, "k": "param", "n": "account_id", "or": "accountId", "r": true, "t": "`$STRING`", "index$": 0 }, { "a": true, "ex": "ifr_d193148ac2624de7b43a191682a8822f", "k": "param", "n": "iframe_id", "or": "iframeId", "r": true, "t": "`$STRING`", "index$": 1 }] }, "k": "http", "m": "DELETE", "o": "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}", "q": { "exist": ["account_id", "iframe_id"] }, "r": { "param": { "accountId": "account_id", "iframeId": "iframe_id" } }, "s": [{ "lit": "api" }, { "lit": "v4" }, { "lit": "accounts" }, { "var": "account_id" }, { "lit": "payment-iframe" }, { "var": "iframe_id" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 0 }], "key$": "remove" }, "update": { "input": "data", "name": "update", "points": [{ "a": true, "bf": ["achSettings", "allowedParentDomains", "allowedPaymentMethods", "cardSettings", "clickToPaySettings", "currency", "label", "language", "timeout"], "co": { "id": "PATCH /api/v4/accounts/{accountId}/payment-iframe/{iframeId}", "source": "openapi3", "version": 2 }, "g": { "params": [{ "a": true, "ex": 120615523104, "k": "param", "n": "account_id", "or": "accountId", "r": true, "t": "`$STRING`", "index$": 0 }, { "a": true, "ex": "ifr_d193148ac2624de7b43a191682a8822f", "k": "param", "n": "iframe_id", "or": "iframeId", "r": true, "t": "`$STRING`", "index$": 1 }] }, "k": "http", "m": "PATCH", "o": "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}", "q": { "exist": ["account_id", "iframe_id"] }, "r": { "param": { "accountId": "account_id", "iframeId": "iframe_id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "api" }, { "lit": "v4" }, { "lit": "accounts" }, { "var": "account_id" }, { "lit": "payment-iframe" }, { "var": "iframe_id" }], "t": { "req": { "achSettings": "`reqdata.ach_setting`", "allowedParentDomains": "`reqdata.allowed_parent_domain`", "allowedPaymentMethods": "`reqdata.allowed_payment_method`", "cardSettings": "`reqdata.card_setting`", "clickToPaySettings": "`reqdata.click_to_pay_setting`", "currency": "`reqdata.currency`", "label": "`reqdata.label`", "language": "`reqdata.language`", "timeout": "`reqdata.timeout`" }, "res": "`body`" }, "index$": 0 }], "key$": "update" } }, "relations": { "ancestors": [["$.main.kit.entity.account"], ["$.main.kit.entity.account"]] }, "key$": "iframe", "fact": { "desc": { "cell": "", "code": "", "codecell": "", "flat": "", "inline": "", "label": "", "link": "", "raw": "", "text": "", "vendor": true } }, "name__orig": "iframe", "Name": "Iframe", "name_": "iframe", "name-": "iframe", "NAME": "IFRAME", "index$": 9 }, { "active": true, "entity": "iframe", "key$": "BasicIframeFlow", "kind": "basic", "name": "BasicIframeFlow", "param": {}, "step": [{ "a": true, "d": {}, "i": { "ref": "iframe_ref01" }, "m": { "account_id": "account01" }, "o": "create", "s": [], "v": [], "index$": 0 }, { "a": true, "d": {}, "i": {}, "m": { "account_id": "account01" }, "o": "list", "s": [], "v": [{ "apply": "ItemExists", "def": { "ref": "iframe_ref01" } }], "index$": 1 }, { "a": false, "d": { "account_id": "account01" }, "i": { "ref": "iframe_ref01", "srcdatavar": "iframe_ref01_data", "suffix": "_up0", "textfield": "currency" }, "m": {}, "o": "update", "s": [{ "apply": "TextFieldMark", "def": { "mark": "Mark01-iframe_ref01" } }], "v": [], "unreachable": true }, { "a": false, "d": {}, "i": { "ref": "iframe_ref01", "srcdatavar": "iframe_ref01_data", "suffix": "_dt0" }, "m": { "account_id": "account01", "id": "iframe01" }, "o": "load", "s": [], "v": [{ "apply": "TextFieldMark", "def": { "mark": "Mark01-iframe_ref01" } }], "unreachable": true }, { "a": false, "d": {}, "i": { "ref": "iframe_ref01", "suffix": "_rm0" }, "m": { "account_id": "account01", "id": "iframe01" }, "o": "remove", "s": [], "v": [], "unreachable": true }, { "a": false, "d": {}, "i": { "suffix": "_rt0" }, "m": { "account_id": "account01" }, "o": "list", "s": [], "v": [{ "apply": "ItemNotExists", "def": { "ref": "iframe_ref01" } }], "unreachable": true }] }, 'Iframe', { "POST /api/v4/accounts/{accountId}/payment-iframe": { "protocol": "http", "requestBody": { "required": true, "description": "Create API Key Body", "content": { "application/json": { "schema": { "required": ["allowedParentDomains", "allowedPaymentMethods", "label"], "type": "object", "properties": { "label": { "pattern": "^[0-9a-zA-z-_\\s]{3,100}$", "type": "string", "description": "A word or short phrase that describes the iframe instance.", "example": "Card only iframe", "key$": "label" }, "language": { "type": "string", "enum": ["ENGLISH", "SPANISH", "GERMAN", "FRENCH", "ITALIAN"], "key$": "language" }, "timeout": { "maximum": 1800, "minimum": 60, "type": "number", "description": "timeout in seconds", "example": 600, "key$": "timeout" }, "allowedPaymentMethods": { "type": "array", "example": ["CARD", "ACH", "APPLE_PAY", "GOOGLE_PAY", "CLICK_TO_PAY"], "items": { "type": "string", "enum": ["CARD", "ACH", "CLICK_TO_PAY"] }, "key$": "allowedPaymentMethods" }, "allowedParentDomains": { "type": "array", "description": "Only load the iframe if the parent page's domain matches one of the values. Can be empty if the iframe is loaded with an iframe instance id. If a value is set and an iframe instance id is specified the parent domain must match the value.", "example": ["tiredwindow.com", "*.payconex.net"], "items": { "type": "string" }, "key$": "allowedParentDomains" }, "cardSettings": { "type": "object", "properties": { "cvv": { "type": "string", "description": "Whether the CVV should be captured\n\n|  option  | description                            |\n|:--------:|:---------------------------------------|\n| required | CVV will always be captured            |\n| optional | Adding a CVV can be skipped            |\n|   omit   | There will be no option to enter a CVV |\n", "default": "required", "enum": ["required", "optional", "omit"] }, "billingAddress": { "type": "string", "description": "Whether the billing address should be captured\n\n|  option  | description                                                                      |\n|:--------:|:---------------------------------------------------------------------------------|\n| required | The screen to enter a billing address will be present, and will not be skippable |\n| optional | The screen to enter a billing address will be present, but may be skipped        |\n|   omit   | The screen to enter a billing address will not be present                        |\n", "enum": ["required", "optional", "omit"] }, "contactInfo": { "type": "string", "description": "Whether contact information should be captured\n\n|  option  | description                                                                        |\n|:--------:|:-----------------------------------------------------------------------------------|\n| required | The screen to enter contact information will be present, and will not be skippable |\n| optional | The screen to enter contact information will be present, but may be skipped        |\n|   omit   | The screen to enter contact information will not be present                        |\n", "enum": ["required", "optional", "omit"] }, "savePaymentOption": { "type": "string", "description": "Whether the user has the option to save the payment option\n\n|  option  | description                                          |\n|:--------:|:-----------------------------------------------------|\n| required | Payment option will always be saved                  |\n| optional | The user has the option to save the payment option   |\n|   omit   | There will be no option to save the payment option   |\n", "default": "required", "enum": ["required", "optional", "omit"] } }, "additionalProperties": false, "x-ref": "#/components/schemas/IframeCardSettings", "key$": "cardSettings" }, "achSettings": { "type": "object", "properties": { "savePaymentOption": { "type": "string", "description": "Whether the user has the option to save the payment option\n\n|  option  | description                                          |\n|:--------:|:-----------------------------------------------------|\n| required | Payment option will always be saved                  |\n| optional | The user has the option to save the payment option   |\n|   omit   | There will be no option to save the payment option   |\n", "default": "required", "enum": ["required", "optional", "omit"] } }, "additionalProperties": false, "x-ref": "#/components/schemas/IframeACHSettings", "key$": "achSettings" }, "clickToPaySettings": { "type": "object", "properties": { "srcDpaId": { "type": "string", "format": "uuid" }, "dpaName": { "type": "string" }, "dpaPresentationName": { "type": "string" }, "allowedCardBrands": { "type": "array", "example": ["VISA", "MASTERCARD", "AMERICAN_EXPRESS", "DISCOVER", "CHINA_UNION_PAY", "ELECTRON"], "items": { "type": "string", "enum": [] } }, "savePaymentOption": { "type": "string", "description": "Whether the user has the option to save the payment option\n\n|  option  | description                                          |\n|:--------:|:-----------------------------------------------------|\n| required | Payment option will always be saved                  |\n| optional | The user has the option to save the payment option   |\n|   omit   | There will be no option to save the payment option   |\n", "default": "required", "enum": ["required", "optional", "omit"] } }, "description": "Settings for Click to Pay", "x-ref": "#/components/schemas/IframeClickToPaySettings", "key$": "clickToPaySettings" }, "currency": { "type": "string", "example": "USD", "enum": ["USD"], "x-ref": "#/components/schemas/Currency", "key$": "currency" } }, "additionalProperties": false, "x-ref": "#/components/schemas/IframeRequest" } } } }, "parameters": [{ "name": "accountId", "in": "path", "required": true, "schema": { "type": "string", "example": "120615523104", "pattern": "^\\d{12}$" }, "index$": 0 }] }, "GET /api/v4/accounts/{accountId}/payment-iframe": { "protocol": "http", "parameters": [{ "name": "accountId", "in": "path", "required": true, "schema": { "type": "string", "example": "120615523104", "pattern": "^\\d{12}$" }, "index$": 0 }] }, "GET /api/v4/accounts/{accountId}/payment-iframe/{iframeId}": { "protocol": "http", "parameters": [{ "name": "accountId", "in": "path", "required": true, "schema": { "type": "string", "example": 120615523104, "pattern": "^\\d{12}$" }, "index$": 0 }, { "name": "iframeId", "in": "path", "required": true, "schema": { "type": "string", "example": "ifr_d193148ac2624de7b43a191682a8822f" }, "index$": 1 }] }, "DELETE /api/v4/accounts/{accountId}/payment-iframe/{iframeId}": { "protocol": "http", "parameters": [{ "name": "accountId", "in": "path", "required": true, "schema": { "type": "string", "example": 120615523104, "pattern": "^\\d{12}$" }, "index$": 0 }, { "name": "iframeId", "in": "path", "required": true, "schema": { "type": "string", "example": "ifr_d193148ac2624de7b43a191682a8822f" }, "index$": 1 }] }, "PATCH /api/v4/accounts/{accountId}/payment-iframe/{iframeId}": { "protocol": "http", "requestBody": { "description": "Update API Key Body", "content": { "application/json": { "schema": { "type": "object", "properties": { "label": { "pattern": "^[0-9a-zA-z-_\\s]{3,100}$", "type": "string", "description": "A word or short phrase that describes the iframe instance.", "example": "Card only iframe", "key$": "label" }, "language": { "type": "string", "description": "The language to render the payment form in", "default": "ENGLISH", "enum": ["ENGLISH", "SPANISH", "GERMAN", "FRENCH", "ITALIAN"], "key$": "language" }, "timeout": { "maximum": 1800, "minimum": 60, "type": "number", "description": "timeout in seconds", "example": 600, "default": 300, "key$": "timeout" }, "allowedPaymentMethods": { "type": "array", "example": ["CARD", "ACH", "APPLE_PAY", "GOOGLE_PAY", "CLICK_TO_PAY"], "items": { "type": "string", "enum": ["CARD", "ACH", "CLICK_TO_PAY"] }, "key$": "allowedPaymentMethods" }, "allowedParentDomains": { "type": "array", "description": "Only load the iframe if the parent page's domain matches one of the values. Can be empty if the iframe is loaded with an iframe instance id. If a value is set and an iframe instance id is specified the parent domain must match the value.", "example": ["tiredwindow.com", "*.payconex.net"], "items": { "type": "string" }, "key$": "allowedParentDomains" }, "cardSettings": { "type": "object", "properties": { "cvv": { "type": "string", "description": "Whether the CVV should be captured\n\n|  option  | description                            |\n|:--------:|:---------------------------------------|\n| required | CVV will always be captured            |\n| optional | Adding a CVV can be skipped            |\n|   omit   | There will be no option to enter a CVV |\n", "default": "required", "enum": ["required", "optional", "omit"] }, "billingAddress": { "type": "string", "description": "Whether the billing address should be captured\n\n|  option  | description                                                                      |\n|:--------:|:---------------------------------------------------------------------------------|\n| required | The screen to enter a billing address will be present, and will not be skippable |\n| optional | The screen to enter a billing address will be present, but may be skipped        |\n|   omit   | The screen to enter a billing address will not be present                        |\n", "enum": ["required", "optional", "omit"] }, "contactInfo": { "type": "string", "description": "Whether contact information should be captured\n\n|  option  | description                                                                        |\n|:--------:|:-----------------------------------------------------------------------------------|\n| required | The screen to enter contact information will be present, and will not be skippable |\n| optional | The screen to enter contact information will be present, but may be skipped        |\n|   omit   | The screen to enter contact information will not be present                        |\n", "enum": ["required", "optional", "omit"] }, "savePaymentOption": { "type": "string", "description": "Whether the user has the option to save the payment option\n\n|  option  | description                                          |\n|:--------:|:-----------------------------------------------------|\n| required | Payment option will always be saved                  |\n| optional | The user has the option to save the payment option   |\n|   omit   | There will be no option to save the payment option   |\n", "default": "required", "enum": ["required", "optional", "omit"] } }, "additionalProperties": false, "x-ref": "#/components/schemas/IframeCardSettings", "key$": "cardSettings" }, "achSettings": { "type": "object", "properties": { "savePaymentOption": { "type": "string", "description": "Whether the user has the option to save the payment option\n\n|  option  | description                                          |\n|:--------:|:-----------------------------------------------------|\n| required | Payment option will always be saved                  |\n| optional | The user has the option to save the payment option   |\n|   omit   | There will be no option to save the payment option   |\n", "default": "required", "enum": ["required", "optional", "omit"] } }, "additionalProperties": false, "x-ref": "#/components/schemas/IframeACHSettings", "key$": "achSettings" }, "clickToPaySettings": { "type": "object", "properties": { "srcDpaId": { "type": "string", "format": "uuid" }, "dpaName": { "type": "string" }, "dpaPresentationName": { "type": "string" }, "allowedCardBrands": { "type": "array", "example": ["VISA", "MASTERCARD", "AMERICAN_EXPRESS", "DISCOVER", "CHINA_UNION_PAY", "ELECTRON"], "items": { "type": "string", "enum": [] } }, "savePaymentOption": { "type": "string", "description": "Whether the user has the option to save the payment option\n\n|  option  | description                                          |\n|:--------:|:-----------------------------------------------------|\n| required | Payment option will always be saved                  |\n| optional | The user has the option to save the payment option   |\n|   omit   | There will be no option to save the payment option   |\n", "default": "required", "enum": ["required", "optional", "omit"] } }, "description": "Settings for Click to Pay", "x-ref": "#/components/schemas/IframeClickToPaySettings", "key$": "clickToPaySettings" }, "currency": { "type": "string", "example": "USD", "enum": ["USD"], "x-ref": "#/components/schemas/Currency", "key$": "currency" } }, "additionalProperties": false, "x-ref": "#/components/schemas/IframeUpdateRequest" } } } }, "parameters": [{ "name": "accountId", "in": "path", "required": true, "schema": { "type": "string", "example": 120615523104, "pattern": "^\\d{12}$" }, "index$": 0 }, { "name": "iframeId", "in": "path", "required": true, "schema": { "type": "string", "example": "ifr_d193148ac2624de7b43a191682a8822f" }, "index$": 1 }] } }, { strict: LIVE_STRICT, t }, 'TRUE' === process.env.VOXGIG_GETONLY_GUARD ? { "iframe.create.0": "GET-only live run: needs POST /api/v4/accounts/{accountId}/payment-iframe", "iframe.update.2": "GET-only live run: needs PATCH /api/v4/accounts/{accountId}/payment-iframe/{iframeId}", "iframe.remove.4": "GET-only live run: needs DELETE /api/v4/accounts/{accountId}/payment-iframe/{iframeId}", "iframe.list.5": "GET-only live run: checks a removal this run does not make" } : {});
        }
        const client = setup.client;
        const struct = setup.struct;
        const isempty = struct.isempty;
        const select = struct.select;
        // CREATE
        const iframe_ref01_ent = client.Iframe();
        let iframe_ref01_data = setup.data.new.iframe['iframe_ref01'];
        iframe_ref01_data['account_id'] = setup.idmap['account01'];
        iframe_ref01_data = (await iframe_ref01_ent.create(iframe_ref01_data)).data();
        (0, node_assert_1.default)(null != iframe_ref01_data.id);
        // LIST
        const iframe_ref01_match = {};
        iframe_ref01_match['account_id'] = setup.idmap['account01'];
        const iframe_ref01_list = (await iframe_ref01_ent.list(iframe_ref01_match)).map((e) => e.data());
        (0, node_assert_1.default)(!isempty(select(iframe_ref01_list, { id: iframe_ref01_data.id })));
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
    const entityDataFile = node_path_1.default.resolve(__dirname, '../../../../.sdk/test/entity/iframe/IframeTestData.json');
    // TODO: file ready util needed?
    const entityDataSource = Fs.readFileSync(entityDataFile).toString('utf8');
    // TODO: need a xlang JSON parse utility in voxgig/struct with better error msgs
    const entityData = JSON.parse(entityDataSource);
    options.entity = entityData.existing;
    let client = __1.BluefinPayconexSDK.test(options, extra);
    const struct = client.utility().struct;
    const merge = struct.merge;
    const transform = struct.transform;
    let idmap = transform(['iframe01', 'iframe02', 'iframe03', 'account01', 'account02', 'account03'], {
        '`$PACK`': ['', {
                '`$KEY`': '`$COPY`',
                '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
            }]
    });
    const env = (0, utility_1.envOverride)({
        'BLUEFIN_PAYCONEX_TEST_IFRAME_ENTID': idmap,
        'BLUEFIN_PAYCONEX_TEST_LIVE': 'FALSE',
        'BLUEFIN_PAYCONEX_TEST_EXPLAIN': 'FALSE',
        'BLUEFIN_PAYCONEX_APIKEY': '',
        'BLUEFIN_PAYCONEX_SECRET': '',
    });
    idmap = env['BLUEFIN_PAYCONEX_TEST_IFRAME_ENTID'];
    const live = 'TRUE' === env.BLUEFIN_PAYCONEX_TEST_LIVE;
    const transport = (0, live_runner_1.createLiveTransport)();
    if (live) {
        const rawIds = process.env['BLUEFIN_PAYCONEX_TEST_IFRAME_ENTID'];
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
//# sourceMappingURL=IframeEntity.test.js.map