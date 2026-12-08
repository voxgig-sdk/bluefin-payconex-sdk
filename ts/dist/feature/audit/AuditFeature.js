"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
exports.AuditFeature = void 0;
const BaseFeature_1 = require("../base/BaseFeature");
const OpKeyUtility_1 = require("../../utility/OpKeyUtility");
const TransferUtility_1 = require("../../utility/TransferUtility");
class AuditFeature extends BaseFeature_1.BaseFeature {
    version = '0.0.1';
    name = 'audit';
    active = true;
    _client;
    _options = {};
    _seq = 0;
    _seen = new WeakSet();
    init(ctx, options) {
        this._client = ctx.client;
        this._options = options || {};
        this.active = options.active;
        this._seq = 0;
        this._seen = new WeakSet();
        const client = this._client;
        if (null == client._audit) {
            client._audit = { records: [] };
        }
    }
    PreDone(ctx) {
        // Outcome reflects the actual result; a non-2xx reaches PreDone before
        // the pipeline throws.
        this._emit(ctx, (ctx.result && false !== ctx.result.ok && null == ctx.result.err) ? 'ok' : 'error');
    }
    PreUnexpected(ctx) {
        this._emit(ctx, 'error');
    }
    _emit(ctx, outcome) {
        // One record per operation (PreDone + a following PreUnexpected on a
        // non-2xx must not double-log).
        if (this._seen.has(ctx)) {
            return;
        }
        this._seen.add(ctx);
        this._seq++;
        const entry = {
            seq: this._seq,
            ts: this._now(),
            actor: (ctx.ctrl && ctx.ctrl.actor) || this._options.actor || 'anonymous',
            entity: (ctx.op && ctx.op.entity) || '_',
            op: (ctx.op && ctx.op.name) || '_',
            outcome,
            status: ctx.result && ctx.result.status,
            correlationId: ctx.id,
        };
        const action = (0, OpKeyUtility_1.opAction)(ctx);
        if (null != action) {
            entry.action = action;
        }
        const moved = (0, TransferUtility_1.transferMoved)(ctx);
        if (null != moved) {
            entry.slot = moved.slot;
            if ('number' === typeof moved.bytes) {
                entry.bytes = moved.bytes;
            }
            if (true === moved.streamed) {
                entry.streamed = true;
            }
        }
        const record = ctx.utility.clean(ctx, entry);
        const client = this._client;
        const recs = client._audit.records;
        recs.push(record);
        const max = null == this._options.max ? 1000 : this._options.max;
        while (recs.length > max) {
            recs.shift();
        }
        const sink = this._options.sink;
        if ('function' === typeof sink) {
            try {
                sink(record);
            }
            catch (_e) { }
        }
    }
    _now() {
        const now = this._options.now;
        if ('function' === typeof now) {
            return now();
        }
        return Date.now();
    }
}
exports.AuditFeature = AuditFeature;
//# sourceMappingURL=AuditFeature.js.map