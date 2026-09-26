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
(0, node_test_1.describe)('TransactionDetailEntity', async () => {
    // Per-test live pacing. Delay is read from sdk-test-control.json's
    // `test.live.delayMs`; only sleeps when BLUEFIN_PAYCONEX_TEST_LIVE=TRUE.
    (0, node_test_1.afterEach)((0, utility_1.liveDelay)('BLUEFIN_PAYCONEX_TEST_LIVE'));
    (0, node_test_1.test)('instance', async () => {
        const testsdk = __1.BluefinPayconexSDK.test();
        const ent = testsdk.TransactionDetail();
        (0, node_assert_1.default)(null != ent);
    });
    (0, node_test_1.test)('basic', async (t) => {
        const live = 'TRUE' === process.env.BLUEFIN_PAYCONEX_TEST_LIVE;
        for (const op of ['update', 'load']) {
            if (!live && (0, utility_1.maybeSkipControl)(t, 'entityOp', 'transaction_detail.' + op, live))
                return;
        }
        const setup = basicSetup();
        if (setup.live) {
            return (0, live_entity_1.runLiveEntity)(setup, { "active": true, "alias": { "field": {} }, "fields": { "amounts": { "a": true, "h": "Amounts", "n": "amounts", "r": true, "t": "`$OBJECT`", "key$": "amounts", "index$": 0 }, "auth": { "a": true, "h": "Auth", "n": "auth", "r": true, "t": "`$OBJECT`", "key$": "auth", "index$": 1 }, "card": { "a": true, "h": "Card", "n": "card", "r": false, "sh": "Details about the card used for the transaction", "t": "`$OBJECT`", "key$": "card", "index$": 2 }, "customer": { "a": true, "h": "Customer", "n": "customer", "r": false, "t": "`$OBJECT`", "key$": "customer", "index$": 3 }, "description": { "a": true, "h": "Description", "n": "description", "r": false, "t": "`$STRING`", "key$": "description", "index$": 4 }, "id": { "a": true, "h": "Id", "n": "id", "r": false, "sh": "Transaction id.", "t": "`$STRING`", "key$": "id", "index$": 5 }, "items": { "a": true, "h": "Items", "n": "items", "r": false, "t": "`$ARRAY`", "key$": "items", "index$": 6 }, "level2": { "a": true, "h": "Level2", "n": "level2", "r": false, "t": "`$OBJECT`", "key$": "level2", "index$": 7 }, "level3": { "a": true, "h": "Level3", "n": "level3", "r": false, "t": "`$OBJECT`", "key$": "level3", "index$": 8 }, "overrides": { "a": true, "h": "Overrides", "n": "overrides", "r": false, "t": "`$OBJECT`", "key$": "overrides", "index$": 9 }, "shippingAddress": { "a": true, "h": "Shipping Address", "n": "shippingAddress", "op": { "update": { "req": false, "type": "`$OBJECT`" } }, "r": true, "t": "`$OBJECT`", "key$": "shippingAddress", "index$": 10 }, "status": { "a": true, "h": "Status", "n": "status", "r": true, "sh": "The status of the transaction | Status | Description | | ------------- | --------------------------------------------- | | `APPROVED` | The transaction was approved | | `DECLINED` | The transaction was declined | | `FAILED` | ???", "t": "`$STRING`", "key$": "status", "index$": 11 }, "timestamp": { "a": true, "fo": "date-time", "h": "Timestamp", "n": "timestamp", "r": false, "t": "`$STRING`", "key$": "timestamp", "index$": 12 }, "trace": { "a": true, "h": "Trace", "n": "trace", "r": false, "t": "`$OBJECT`", "key$": "trace", "index$": 13 } }, "id": { "field": "id", "name": "id" }, "name": "transaction_detail", "op": { "load": { "input": "data", "name": "load", "points": [{ "a": true, "co": { "id": "GET /api/v4/accounts/{accountId}/payments/{transactionId}", "source": "openapi3", "version": 2 }, "g": { "params": [{ "a": true, "ex": "120615523104", "k": "param", "n": "account_id", "or": "account_id", "r": true, "t": "`$STRING`", "index$": 0 }, { "a": true, "ex": 1861, "k": "param", "n": "transaction_id", "or": "transaction_id", "r": true, "t": "`$STRING`", "index$": 1 }] }, "k": "http", "m": "GET", "o": "/api/v4/accounts/{accountId}/payments/{transactionId}", "q": { "exist": ["account_id", "transaction_id"] }, "r": { "param": { "accountId": "account_id", "transactionId": "transaction_id" } }, "s": [{ "lit": "api" }, { "lit": "v4" }, { "lit": "accounts" }, { "var": "account_id" }, { "lit": "payments" }, { "var": "transaction_id" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 0 }], "key$": "load" }, "update": { "input": "data", "name": "update", "points": [{ "a": true, "co": { "id": "PATCH /api/v4/accounts/{accountId}/payments/{transactionId}", "source": "openapi3", "version": 2 }, "g": { "params": [{ "a": true, "ex": "120615523104", "k": "param", "n": "account_id", "or": "account_id", "r": true, "t": "`$STRING`", "index$": 0 }, { "a": true, "ex": 1861, "k": "param", "n": "transaction_id", "or": "transaction_id", "r": true, "t": "`$STRING`", "index$": 1 }] }, "k": "http", "m": "PATCH", "o": "/api/v4/accounts/{accountId}/payments/{transactionId}", "q": { "exist": ["account_id", "transaction_id"] }, "r": { "param": { "accountId": "account_id", "transactionId": "transaction_id" } }, "s": [{ "lit": "api" }, { "lit": "v4" }, { "lit": "accounts" }, { "var": "account_id" }, { "lit": "payments" }, { "var": "transaction_id" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 0 }], "key$": "update" } }, "relations": { "ancestors": [] }, "key$": "transaction_detail", "name__orig": "transaction_detail", "Name": "TransactionDetail", "name_": "transaction_detail", "name-": "transaction-detail", "NAME": "TRANSACTION_DETAIL", "index$": 18 }, { "active": true, "entity": "transaction_detail", "key$": "BasicTransactionDetailFlow", "kind": "basic", "name": "BasicTransactionDetailFlow", "param": {}, "step": [{ "a": true, "d": { "account_id": "account01" }, "i": { "ref": "transaction_detail_ref01", "srcdatavar": "transaction_detail_ref01_data", "suffix": "_up0", "textfield": "description" }, "m": {}, "o": "update", "s": [{ "apply": "TextFieldMark", "def": { "mark": "Mark01-transaction_detail_ref01" } }], "v": [], "index$": 0 }, { "a": true, "d": {}, "i": { "ref": "transaction_detail_ref01", "srcdatavar": "transaction_detail_ref01_data", "suffix": "_dt0" }, "m": { "account_id": "account01", "id": "transaction_detail01" }, "o": "load", "s": [], "v": [{ "apply": "TextFieldMark", "def": { "mark": "Mark01-transaction_detail_ref01" } }], "index$": 1 }] }, 'TransactionDetail', { "GET /api/v4/accounts/{accountId}/payments/{transactionId}": { "protocol": "http", "parameters": [{ "name": "accountId", "in": "path", "required": true, "schema": { "type": "string", "example": "120615523104", "pattern": "^\\d{12}$" }, "index$": 0 }, { "name": "transactionId", "in": "path", "required": true, "schema": { "type": "string", "example": 1861, "pattern": "^\\d{12}$" }, "index$": 1 }] }, "PATCH /api/v4/accounts/{accountId}/payments/{transactionId}": { "protocol": "http", "requestBody": { "description": "Account Details.", "required": true, "content": { "application/json": { "schema": { "type": "object", "properties": { "description": { "type": "string", "example": "my transaction description", "key$": "description" }, "customer": { "type": "object", "properties": { "name": { "maxLength": 100, "type": "string", "description": "The name of the customer", "example": "Jane Smith" }, "email": { "type": "string", "example": "jsmith@example.com" }, "phone": { "pattern": "\\+\\d{6,16}$", "type": "string", "example": 14441234321 }, "billingAddress": { "type": "object", "properties": { "address1": {}, "address2": {}, "city": {}, "state": {}, "zip": {}, "country": {}, "company": {} }, "x-ref": "#/components/schemas/AddressUpdate" } }, "x-ref": "#/components/schemas/CustomerUpdate", "key$": "customer" }, "shippingAddress": { "type": "object", "properties": { "recipient": { "type": "string", "example": "Jane Smith" } }, "allOf": [{ "type": "object", "properties": { "address1": {}, "address2": {}, "city": {}, "state": {}, "zip": {}, "country": {}, "company": {} }, "x-ref": "#/components/schemas/AddressUpdate" }], "x-ref": "#/components/schemas/ShippingAddressUpdate", "key$": "shippingAddress" }, "level3": { "type": "object", "properties": { "merchantVatRegistrationNumber": { "maxLength": 20, "type": "string", "example": "1234567" }, "customerVatRegistrationNumber": { "maxLength": 13, "type": "string", "example": "1234567" }, "summaryCommodityCode": { "maxLength": 4, "type": "string", "example": "ABCD" }, "discountAmount": { "maxLength": 12, "type": "string", "example": "30.00" }, "freightAmount": { "maxLength": 12, "type": "string", "example": "2.00" }, "dutyAmount": { "maxLength": 12, "type": "string", "example": "1.00" }, "destinationZip": { "maxLength": 10, "type": "string", "example": "90210" }, "shipFromZip": { "maxLength": 10, "type": "string", "example": "30350" }, "destinationCountryCode": { "maxLength": 3, "type": "string", "example": "840" }, "vatInvoiceRefNumber": { "maxLength": 15, "type": "string", "example": "ABC123" }, "orderDate": { "maxLength": 8, "type": "string", "description": "Purchase order date in YYYYMMDD format.", "example": "20220125" }, "vatAmount": { "maxLength": 12, "type": "string", "example": "3.00" }, "vatRate": { "maxLength": 4, "type": "string", "example": "1000" }, "alternateTaxAmount": { "maxLength": 12, "type": "string", "example": "0.00" }, "nationalTaxAmount": { "maxLength": 12, "type": "string", "example": "0.00" } }, "additionalProperties": false, "x-ref": "#/components/schemas/Level3", "key$": "level3" }, "items": { "type": "array", "items": { "type": "object", "properties": { "quantity": { "maxLength": 12, "type": "string", "example": "1" }, "brandName": { "maxLength": 15, "type": "string", "example": "ACME" }, "category": { "type": "string", "example": "Electronics" }, "commodityCode": { "maxLength": 12, "type": "string", "example": "123ABC" }, "description": { "maxLength": 35, "type": "string", "example": "Acme Electronics unit" }, "productCode": { "maxLength": 12, "type": "string", "example": "ABC123" }, "unitOfMeasure": { "maxLength": 12, "type": "string", "example": "??" }, "unitCost": { "maxLength": 10, "type": "string", "example": "12.95" }, "vatAmount": { "maxLength": 12, "type": "string", "example": "0.90" }, "vatRate": { "maxLength": 4, "type": "string", "description": "Discount amount for the line item. Decimal implied percentage.", "example": "700" }, "discountAmount": { "maxLength": 12, "type": "string", "example": "0.00" }, "lineItemTotal": { "maxLength": 12, "type": "string", "example": "12.95" }, "alternateTaxId": { "maxLength": 15, "type": "string", "example": "987654321054321" }, "vatType": { "maxLength": 4, "type": "string", "example": "1234" }, "discountCode": { "maxLength": 2, "type": "string", "example": "2" }, "netGrossCode": { "maxLength": 2, "type": "string", "example": "1" }, "extendedItemAmount": { "maxLength": 12, "type": "string", "example": "12.95" }, "debitCreditCode": { "maxLength": 2, "type": "string", "example": "2" }, "discountRate": { "maxLength": 5, "type": "string", "description": "Discount rate for the line item. Decimal implied percentage.", "example": "500" } }, "x-ref": "#/components/schemas/ItemEntry" }, "x-ref": "#/components/schemas/ItemsArray", "key$": "items" }, "overrides": { "type": "object", "properties": { "sendCustomerReceiptEmail": { "type": "boolean", "example": false }, "sendMerchantReceiptEmail": { "type": "boolean", "example": false }, "sendCustomerSMS": { "type": "boolean", "example": false } }, "x-ref": "#/components/schemas/Actions", "key$": "overrides" } }, "x-ref": "#/components/schemas/TransactionUpdate", "index$": 1 } } } }, "parameters": [{ "name": "accountId", "in": "path", "required": true, "schema": { "type": "string", "example": "120615523104", "pattern": "^\\d{12}$" }, "index$": 0 }, { "name": "transactionId", "in": "path", "required": true, "schema": { "type": "string", "example": 1861, "pattern": "^\\d{12}$" }, "index$": 1 }] } });
        }
        const client = setup.client;
        const struct = setup.struct;
        const isempty = struct.isempty;
        const select = struct.select;
        let transaction_detail_ref01_data = Object.values(setup.data.existing.transaction_detail)[0];
        // UPDATE
        const transaction_detail_ref01_ent = client.TransactionDetail();
        const transaction_detail_ref01_data_up0 = {};
        transaction_detail_ref01_data_up0.id = transaction_detail_ref01_data.id;
        transaction_detail_ref01_data_up0['account_id'] = setup.idmap['account_id'];
        const transaction_detail_ref01_markdef_up0 = { name: 'description', value: 'Mark01-transaction_detail_ref01_' + setup.now };
        transaction_detail_ref01_data_up0[transaction_detail_ref01_markdef_up0.name] = transaction_detail_ref01_markdef_up0.value;
        const transaction_detail_ref01_resdata_up0 = (await transaction_detail_ref01_ent.update(transaction_detail_ref01_data_up0)).data();
        (0, node_assert_1.default)(transaction_detail_ref01_resdata_up0.id === transaction_detail_ref01_data_up0.id);
        (0, node_assert_1.default)(transaction_detail_ref01_resdata_up0[transaction_detail_ref01_markdef_up0.name] === transaction_detail_ref01_markdef_up0.value);
        // LOAD
        const transaction_detail_ref01_match_dt0 = {};
        transaction_detail_ref01_match_dt0.id = transaction_detail_ref01_data.id;
        const transaction_detail_ref01_data_dt0 = (await transaction_detail_ref01_ent.load(transaction_detail_ref01_match_dt0)).data();
        (0, node_assert_1.default)(transaction_detail_ref01_data_dt0.id === transaction_detail_ref01_data.id);
    });
});
function basicSetup(extra) {
    // TODO: fix test def options
    const options = {}; // null
    // TODO: needs test utility to resolve path
    const entityDataFile = node_path_1.default.resolve(__dirname, '../../../../.sdk/test/entity/transaction_detail/TransactionDetailTestData.json');
    // TODO: file ready util needed?
    const entityDataSource = Fs.readFileSync(entityDataFile).toString('utf8');
    // TODO: need a xlang JSON parse utility in voxgig/struct with better error msgs
    const entityData = JSON.parse(entityDataSource);
    options.entity = entityData.existing;
    let client = __1.BluefinPayconexSDK.test(options, extra);
    const struct = client.utility().struct;
    const merge = struct.merge;
    const transform = struct.transform;
    let idmap = transform(['transaction_detail01', 'transaction_detail02', 'transaction_detail03', 'account01'], {
        '`$PACK`': ['', {
                '`$KEY`': '`$COPY`',
                '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
            }]
    });
    const env = (0, utility_1.envOverride)({
        'BLUEFIN_PAYCONEX_TEST_TRANSACTION_DETAIL_ENTID': idmap,
        'BLUEFIN_PAYCONEX_TEST_LIVE': 'FALSE',
        'BLUEFIN_PAYCONEX_TEST_EXPLAIN': 'FALSE',
        'BLUEFIN_PAYCONEX_APIKEY': '',
        'BLUEFIN_PAYCONEX_SECRET': '',
    });
    idmap = env['BLUEFIN_PAYCONEX_TEST_TRANSACTION_DETAIL_ENTID'];
    const live = 'TRUE' === env.BLUEFIN_PAYCONEX_TEST_LIVE;
    const transport = (0, live_runner_1.createLiveTransport)();
    if (live) {
        const rawIds = process.env['BLUEFIN_PAYCONEX_TEST_TRANSACTION_DETAIL_ENTID'];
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
//# sourceMappingURL=TransactionDetailEntity.test.js.map