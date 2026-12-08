"use strict";
// BluefinPayconex TypeScript SDK
Object.defineProperty(exports, "__esModule", { value: true });
exports.SDK = exports.binary = exports.BluefinPayconexSDK = exports.BluefinPayconexEntityBase = exports.BinarySource = exports.BaseFeature = exports.config = exports.stdutil = void 0;
const AccountEntity_1 = require("./entity/AccountEntity");
const AccountUpdaterScheduleWithResultEntity_1 = require("./entity/AccountUpdaterScheduleWithResultEntity");
const AccountUpdaterSubscriptionWithResultEntity_1 = require("./entity/AccountUpdaterSubscriptionWithResultEntity");
const AccountUpdaterUpdateEntity_1 = require("./entity/AccountUpdaterUpdateEntity");
const ApiKeyEntity_1 = require("./entity/ApiKeyEntity");
const ApiKeyScopeEntity_1 = require("./entity/ApiKeyScopeEntity");
const ApplePayMerchantDetailEntity_1 = require("./entity/ApplePayMerchantDetailEntity");
const ApplePaySessionEntity_1 = require("./entity/ApplePaySessionEntity");
const DynamicDescriptorEntity_1 = require("./entity/DynamicDescriptorEntity");
const IframeEntity_1 = require("./entity/IframeEntity");
const IframeInstanceEntity_1 = require("./entity/IframeInstanceEntity");
const N3DEntity_1 = require("./entity/N3DEntity");
const RecordEntity_1 = require("./entity/RecordEntity");
const SubscriptionEntity_1 = require("./entity/SubscriptionEntity");
const ThreeDSecureBrowserAuthenticateEntity_1 = require("./entity/ThreeDSecureBrowserAuthenticateEntity");
const ThreeDSecureBrowserInitEntity_1 = require("./entity/ThreeDSecureBrowserInitEntity");
const TransactionDetailEntity_1 = require("./entity/TransactionDetailEntity");
const TransactionMetaEntity_1 = require("./entity/TransactionMetaEntity");
const WebhookEntity_1 = require("./entity/WebhookEntity");
const node_util_1 = require("node:util");
const Config_1 = require("./Config");
Object.defineProperty(exports, "config", { enumerable: true, get: function () { return Config_1.config; } });
const BluefinPayconexEntityBase_1 = require("./BluefinPayconexEntityBase");
Object.defineProperty(exports, "BluefinPayconexEntityBase", { enumerable: true, get: function () { return BluefinPayconexEntityBase_1.BluefinPayconexEntityBase; } });
const Utility_1 = require("./utility/Utility");
const ResultBodyUtility_1 = require("./utility/ResultBodyUtility");
const MediaUtility_1 = require("./utility/MediaUtility");
const MakeRequestUtility_1 = require("./utility/MakeRequestUtility");
const PrepareMethodUtility_1 = require("./utility/PrepareMethodUtility");
const ParamUtility_1 = require("./utility/ParamUtility");
const BinaryUtility_1 = require("./utility/BinaryUtility");
Object.defineProperty(exports, "BinarySource", { enumerable: true, get: function () { return BinaryUtility_1.BinarySource; } });
Object.defineProperty(exports, "binary", { enumerable: true, get: function () { return BinaryUtility_1.binary; } });
const BaseFeature_1 = require("./feature/base/BaseFeature");
Object.defineProperty(exports, "BaseFeature", { enumerable: true, get: function () { return BaseFeature_1.BaseFeature; } });
const stdutil = new Utility_1.Utility();
exports.stdutil = stdutil;
class BluefinPayconexSDK {
    _mode = 'live';
    _options;
    _utility = new Utility_1.Utility();
    _features;
    _rootctx;
    // Builds the file sources a binary field or a raw body takes.
    binary = (0, BinaryUtility_1.makeBinary)(this);
    constructor(options) {
        this._rootctx = this._utility.makeContext({
            client: this,
            utility: this._utility,
            config: Config_1.config,
            options,
            shared: new WeakMap()
        });
        this._options = this._utility.makeOptions(this._rootctx);
        for (const key of ['_options', '_rootctx', '_features']) {
            Object.defineProperty(this, key, {
                value: this[key], enumerable: false, writable: true, configurable: true
            });
        }
        const struct = this._utility.struct;
        const getpath = struct.getpath;
        if (true === getpath(this._options.feature, 'test.active')) {
            this._mode = 'test';
        }
        this._rootctx.options = this._options;
        this._features = [];
        const featureAdd = this._utility.featureAdd;
        const featureInit = this._utility.featureInit;
        // Add features in the resolved order (makeOptions puts an explicit
        // array order first, else defaults to test-first). Ordering matters:
        // the `test` feature installs the base mock transport and the features
        // whose model declares `transport: 'wrap'` wrap whatever is current,
        // so `test` must be added before them to sit at the base of the chain.
        const extend = this._options.extend || [];
        const featureorder = getpath(this._options, '__derived__.featureorder') || [];
        const placed = new Set();
        for (const fname of featureorder) {
            const fopts = this._options.feature[fname] || {};
            if (fopts.active) {
                // An active name with no generated class is legal when an
                // extend-supplied instance carries that name (station's adopt
                // path): the instance takes the slot the order gives its name.
                const carried = this._rootctx.config.hasFeature(fname) ? undefined :
                    extend.find((f) => fname === f.name);
                if (null != carried) {
                    placed.add(carried);
                    featureAdd(this._rootctx, carried);
                    continue;
                }
                featureAdd(this._rootctx, this._rootctx.config.makeFeature(fname));
            }
        }
        // An extend feature is active by its option, else by its own flag.
        for (let f of extend) {
            const fa = this._options.feature[f.name]?.active;
            if (!placed.has(f) && (true === fa || (null == fa && true === f.active))) {
                featureAdd(this._rootctx, f);
            }
        }
        // A signer wraps the base transport wherever it sits in the order: it
        // inits after the last base feature and before every wrapping one.
        const role = (f) => this._rootctx.config.feature[f.name]?.transport;
        const rest = this._features.filter((f) => 'sign' !== role(f));
        const at = rest.map(role).lastIndexOf('base') + 1;
        const signers = this._features.filter((f) => 'sign' === role(f));
        for (let f of [...rest.slice(0, at), ...signers, ...rest.slice(at)]) {
            featureInit(this._rootctx, f);
        }
        const featureHook = this._utility.featureHook;
        featureHook(this._rootctx, 'PostConstruct');
    }
    options() {
        return this._utility.struct.clone(this._options);
    }
    utility() {
        return this._utility.struct.clone(this._utility);
    }
    async prepare(fetchargs) {
        const utility = this._utility;
        const struct = utility.struct;
        const clone = struct.clone;
        const { makeContext, makeFetchDef, prepareHeaders, prepareAuth, } = utility;
        fetchargs = fetchargs || {};
        let ctx = makeContext({
            opname: 'prepare',
            ctrl: fetchargs.ctrl || {},
        }, this._rootctx);
        const options = this._options;
        const method = String(fetchargs.method || 'GET').toUpperCase();
        if (!(0, PrepareMethodUtility_1.allowed)(options.allow.method, method)) {
            return ctx.error('spec_method_allow', 'Method "' + method +
                '" not allowed by SDK option allow.method value: "' + options.allow.method + '"');
        }
        const spec = {
            base: options.base,
            prefix: options.prefix,
            suffix: options.suffix,
            path: fetchargs.path || '',
            method,
            params: (0, ParamUtility_1.directParams)(ctx, fetchargs.path, fetchargs.params),
            query: fetchargs.query || {},
            headers: prepareHeaders(ctx),
            body: fetchargs.body,
            step: 'start',
        };
        ctx.spec = spec;
        if (fetchargs.headers) {
            const uheaders = fetchargs.headers;
            for (let key in uheaders) {
                spec.headers[key] = uheaders[key];
            }
        }
        // A raw request has no point to declare its response type, so it asks
        // for the JSON it reads: an API that negotiates on Accept otherwise
        // answers in its own default format. A caller's own accept wins.
        if (!Object.keys(spec.headers).some((key) => 'accept' === key.toLowerCase())) {
            spec.headers.accept = 'application/json';
        }
        const authResult = prepareAuth(ctx);
        if (authResult instanceof Error) {
            return authResult;
        }
        return makeFetchDef(ctx);
    }
    // Raw endpoint access is operator-controllable, like every entity op.
    // Blocking it means denying BOTH the 'direct' and 'graphql' tokens, since
    // either one reaches the same endpoint.
    async direct(fetchargs) {
        if (!(0, PrepareMethodUtility_1.allowed)(this._options.allow.op, 'direct')) {
            return {
                ok: false,
                err: new Error('BluefinPayconexSDK: direct: operation not allowed by' +
                    ' SDK option allow.op value: "' + this._options.allow.op + '"'),
            };
        }
        return this._rawRequest(fetchargs);
    }
    // Ungated request path shared by direct() and graphql(), each of which
    // checks its own allow.op token first. Private, rather than a flag on
    // fetchargs: a caller-supplied marker would let anyone opt straight back
    // out of the gate by passing it.
    async _rawRequest(fetchargs) {
        const utility = this._utility;
        const fetcher = utility.fetcher;
        const makeContext = utility.makeContext;
        const fetchdef = await this.prepare(fetchargs);
        if (fetchdef instanceof Error) {
            return { ok: false, err: utility.clean(this._rootctx, fetchdef) };
        }
        let ctx = makeContext({
            opname: 'direct',
            ctrl: (fetchargs || {}).ctrl || {},
        }, this._rootctx);
        try {
            if (true === fetchdef.signal?.aborted) {
                throw fetchdef.signal.reason;
            }
            const fetched = await fetcher(ctx, fetchdef.url, fetchdef);
            if (null == fetched) {
                return { ok: false, err: ctx.error('direct_no_response', 'response: undefined') };
            }
            else if (fetched instanceof Error) {
                return { ok: false, err: utility.clean(ctx, (0, MakeRequestUtility_1.abortError)(ctx, fetched)) };
            }
            const status = fetched.status;
            // No body responses (204 No Content, 304 Not Modified) and explicit
            // zero content-length must skip JSON parsing — fetched.json() would
            // throw `Unexpected end of JSON input` on an empty body.
            const headers = fetched.headers;
            const empty = (0, ResultBodyUtility_1.noBody)(status, headers);
            let json = undefined;
            let text = empty ? '' : undefined;
            let err = undefined;
            if (!empty) {
                try {
                    const raw = fetched;
                    if ('function' === typeof raw.text) {
                        text = await raw.text();
                        json = '' === text.trim() ? undefined : JSON.parse(text);
                    }
                    else {
                        json = 'function' === typeof fetched.json ? await fetched.json() : fetched.json;
                    }
                }
                catch (parseErr) {
                    if ('SyntaxError' !== parseErr?.name) {
                        throw parseErr;
                    }
                    text = text ?? parseErr.text;
                    err = (0, ResultBodyUtility_1.unreadableBody)(ctx, {
                        status, headers, text, sent: fetchdef.headers,
                        failed: 200 <= status && status < 300 ? undefined :
                            ctx.error('request_status', 'request: ' + status + ': ' + fetched.statusText),
                    });
                }
            }
            // Bytes are not text: decoding them would invent characters.
            const verbatim = 'string' === typeof text &&
                !(0, MediaUtility_1.isBinaryResponse)(undefined, (0, MediaUtility_1.headerValue)(headers, 'content-type'));
            return {
                ok: null == err && status >= 200 && status < 300,
                status,
                headers: fetched.headers,
                data: json,
                ...(verbatim ? { text } : {}),
                ...(null == err ? {} : { err: utility.clean(ctx, err) }),
            };
        }
        catch (err) {
            return { ok: false, err: utility.clean(ctx, (0, MakeRequestUtility_1.abortError)(ctx, err)) };
        }
    }
    async graphql(query, variables, ctrl) {
        const options = this._options;
        if (!(0, PrepareMethodUtility_1.allowed)(options.allow.op, 'graphql')) {
            return {
                ok: false,
                err: new Error('BluefinPayconexSDK: graphql: operation not allowed by' +
                    ' SDK option allow.op value: "' + options.allow.op + '"'),
            };
        }
        const res = await this._rawRequest({
            method: 'POST',
            headers: { 'content-type': 'application/json' },
            body: { query, variables: variables || {} },
            ctrl,
        });
        // Errors are read BEFORE any status check: a GraphQL parse or validation
        // failure comes back as HTTP 400 carrying the standard { errors: [...] }
        // body, and the raw path represents a non-2xx as { ok: false } with no
        // err — so returning early on status would discard the server's own
        // diagnostics, which are the only useful part of that response.
        const errors = null == res.data ? undefined : res.data.errors;
        if (null != errors && Array.isArray(errors) && 0 < errors.length) {
            const first = errors[0] || {};
            const err = new Error('BluefinPayconexSDK: graphql: ' +
                (first.message || 'graphql error'));
            err.graphql = errors;
            return {
                ok: false, status: res.status, headers: res.headers, err, data: res.data,
                ...(null == res.text ? {} : { text: res.text }),
            };
        }
        return res;
    }
    // Entity access: `client.Account().list()` / `client.Account().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    Account(entopts) {
        const self = this;
        return new AccountEntity_1.AccountEntity(self, entopts);
    }
    // Entity access: `client.AccountUpdaterScheduleWithResult().list()` / `client.AccountUpdaterScheduleWithResult().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    AccountUpdaterScheduleWithResult(entopts) {
        const self = this;
        return new AccountUpdaterScheduleWithResultEntity_1.AccountUpdaterScheduleWithResultEntity(self, entopts);
    }
    // Entity access: `client.AccountUpdaterSubscriptionWithResult().list()` / `client.AccountUpdaterSubscriptionWithResult().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    AccountUpdaterSubscriptionWithResult(entopts) {
        const self = this;
        return new AccountUpdaterSubscriptionWithResultEntity_1.AccountUpdaterSubscriptionWithResultEntity(self, entopts);
    }
    // Entity access: `client.AccountUpdaterUpdate().list()` / `client.AccountUpdaterUpdate().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    AccountUpdaterUpdate(entopts) {
        const self = this;
        return new AccountUpdaterUpdateEntity_1.AccountUpdaterUpdateEntity(self, entopts);
    }
    // Entity access: `client.ApiKey().list()` / `client.ApiKey().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    ApiKey(entopts) {
        const self = this;
        return new ApiKeyEntity_1.ApiKeyEntity(self, entopts);
    }
    // Entity access: `client.ApiKeyScope().list()` / `client.ApiKeyScope().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    ApiKeyScope(entopts) {
        const self = this;
        return new ApiKeyScopeEntity_1.ApiKeyScopeEntity(self, entopts);
    }
    // Entity access: `client.ApplePayMerchantDetail().list()` / `client.ApplePayMerchantDetail().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    ApplePayMerchantDetail(entopts) {
        const self = this;
        return new ApplePayMerchantDetailEntity_1.ApplePayMerchantDetailEntity(self, entopts);
    }
    // Entity access: `client.ApplePaySession().list()` / `client.ApplePaySession().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    ApplePaySession(entopts) {
        const self = this;
        return new ApplePaySessionEntity_1.ApplePaySessionEntity(self, entopts);
    }
    // Entity access: `client.DynamicDescriptor().list()` / `client.DynamicDescriptor().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    DynamicDescriptor(entopts) {
        const self = this;
        return new DynamicDescriptorEntity_1.DynamicDescriptorEntity(self, entopts);
    }
    // Entity access: `client.Iframe().list()` / `client.Iframe().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    Iframe(entopts) {
        const self = this;
        return new IframeEntity_1.IframeEntity(self, entopts);
    }
    // Entity access: `client.IframeInstance().list()` / `client.IframeInstance().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    IframeInstance(entopts) {
        const self = this;
        return new IframeInstanceEntity_1.IframeInstanceEntity(self, entopts);
    }
    // Entity access: `client.N3D().list()` / `client.N3D().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    N3D(entopts) {
        const self = this;
        return new N3DEntity_1.N3DEntity(self, entopts);
    }
    // Entity access: `client.Record().list()` / `client.Record().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    Record(entopts) {
        const self = this;
        return new RecordEntity_1.RecordEntity(self, entopts);
    }
    // Entity access: `client.Subscription().list()` / `client.Subscription().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    Subscription(entopts) {
        const self = this;
        return new SubscriptionEntity_1.SubscriptionEntity(self, entopts);
    }
    // Entity access: `client.ThreeDSecureBrowserAuthenticate().list()` / `client.ThreeDSecureBrowserAuthenticate().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    ThreeDSecureBrowserAuthenticate(entopts) {
        const self = this;
        return new ThreeDSecureBrowserAuthenticateEntity_1.ThreeDSecureBrowserAuthenticateEntity(self, entopts);
    }
    // Entity access: `client.ThreeDSecureBrowserInit().list()` / `client.ThreeDSecureBrowserInit().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    ThreeDSecureBrowserInit(entopts) {
        const self = this;
        return new ThreeDSecureBrowserInitEntity_1.ThreeDSecureBrowserInitEntity(self, entopts);
    }
    // Entity access: `client.TransactionDetail().list()` / `client.TransactionDetail().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    TransactionDetail(entopts) {
        const self = this;
        return new TransactionDetailEntity_1.TransactionDetailEntity(self, entopts);
    }
    // Entity access: `client.TransactionMeta().list()` / `client.TransactionMeta().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    TransactionMeta(entopts) {
        const self = this;
        return new TransactionMetaEntity_1.TransactionMetaEntity(self, entopts);
    }
    // Entity access: `client.Webhook().list()` / `client.Webhook().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    Webhook(entopts) {
        const self = this;
        return new WebhookEntity_1.WebhookEntity(self, entopts);
    }
    static test(testoptsarg, sdkoptsarg) {
        const struct = stdutil.struct;
        const setpath = struct.setpath;
        const getdef = struct.getdef;
        const clone = struct.clone;
        const setprop = struct.setprop;
        const sdkopts = getdef(clone(sdkoptsarg), {});
        const testopts = getdef(clone(testoptsarg), {});
        setprop(testopts, 'active', true);
        setpath(sdkopts, 'feature.test', testopts);
        const testsdk = new BluefinPayconexSDK(sdkopts);
        testsdk._mode = 'test';
        return testsdk;
    }
    tester(testopts, sdkopts) {
        return BluefinPayconexSDK.test(testopts, sdkopts);
    }
    toJSON() {
        return { name: 'BluefinPayconex' };
    }
    toString() {
        return 'BluefinPayconex ' + this._utility.struct.jsonify(this.toJSON());
    }
    [node_util_1.inspect.custom]() {
        return this.toString();
    }
}
exports.BluefinPayconexSDK = BluefinPayconexSDK;
const SDK = BluefinPayconexSDK;
exports.SDK = SDK;
//# sourceMappingURL=BluefinPayconexSDK.js.map