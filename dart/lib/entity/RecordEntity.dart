
// ignore_for_file: non_constant_identifier_names

import 'dart:async';
import '../utility/ErrUtility.dart';import '../BluefinPayconexEntityBase.dart';

// Typed models: see ../BluefinPayconexTypes.dart (Record and the per-op request/match types).
class RecordEntity extends BluefinPayconexEntityBase {
  RecordEntity(dynamic client, dynamic entopts) : super(client, entopts) {
    name = 'record';
    name_ = 'record';
    Name = 'Record';
  }

  RecordEntity make() {
    return RecordEntity(client, entopts());
  }







  /// Remove a Record by match (see RecordRemoveMatch in
  /// BluefinPayconexTypes.dart). Returns the entity, marked as deleted.
  Future<dynamic> remove([dynamic reqmatch, dynamic ctrl]) async {
    final utility = this.utility;

    final makeContext = utility.makeContext;
    final done = utility.done;
    final error = utility.makeError;
    final featureHook = utility.featureHook;
    final makePoint = utility.makePoint;
    final makeRequest = utility.makeRequest;
    final makeResponse = utility.makeResponse;
    final makeResult = utility.makeResult;
    final makeSpec = utility.makeSpec;

    dynamic fres;
    var predone = false;

    final ctx = makeContext({
      'opname': 'remove',
      'ctrl': ctrl ?? {},
      'match': matchVal,
      'data': dataVal,
      'reqmatch': reqmatch ?? {},
    }, entctx);

    try {

      fres = featureHook(ctx, 'PrePoint');
      if (fres is Future) {
        await fres;
      }

      ctx.out['point'] = makePoint(ctx);
      if (iserr(ctx.out['point'])) {
        return error(ctx, ctx.out['point']);
      }


      fres = featureHook(ctx, 'PreSpec');
      if (fres is Future) {
        await fres;
      }

      ctx.out['spec'] = makeSpec(ctx);
      if (iserr(ctx.out['spec'])) {
        return error(ctx, ctx.out['spec']);
      }


      fres = featureHook(ctx, 'PreRequest');
      if (fres is Future) {
        await fres;
      }

      ctx.out['request'] = await makeRequest(ctx);
      if (iserr(ctx.out['request'])) {
        return error(ctx, ctx.out['request']);
      }


      fres = featureHook(ctx, 'PreResponse');
      if (fres is Future) {
        await fres;
      }

      ctx.out['response'] = await makeResponse(ctx);
      if (iserr(ctx.out['response'])) {
        return error(ctx, ctx.out['response']);
      }


      fres = featureHook(ctx, 'PreResult');
      if (fres is Future) {
        await fres;
      }

      ctx.out['result'] = makeResult(ctx);
      if (iserr(ctx.out['result'])) {
        return error(ctx, ctx.out['result']);
      }

      predone = true;

      fres = featureHook(ctx, 'PreDone');
      if (fres is Future) {
        await fres;
      }

      if (null != ctx.result) {
        if (null != ctx.result.resmatch) {
          matchVal = ctx.result.resmatch;
        }

        if (null != ctx.result.resdata) {
          dataVal = ctx.result.resdata;
        }
      }

      final out = done(ctx);

      // An operation resolves to the ENTITY, not the raw data — the record
      // has just been absorbed into this instance and is reached through
      // data(). `done` still runs: it completes the pipeline and raises on
      // failure, and when throwing is disabled it hands back the error
      // payload, which passes through unchanged.
      if (null != ctx.result && true == ctx.result.ok) {
        // A removed entity keeps its data but is no longer a live record.
        markDeleted();
        return this;
      }

      return out;
    } catch (err) {
      // What a hook throws here must not escape the cleaning below.
      dynamic failure = err;
      try {
        // Once per operation: makeError fires it for its own error.
        if (true != ctx.unexpectedFired) {

          fres = featureHook(ctx, 'PreUnexpected');
          if (fres is Future) {
            await fres;
          }
        }
      } catch (hookerr) {
        failure = hookerr;
      }

      final uerr = unexpected(ctx, failure);

      if (null != uerr) {
        throw uerr;
      } else {
        // Off-happy-path (throw disabled).
        return null;
      }
    } finally {
      // A refusal, a failed step or a throw left before PreDone.
      if (!predone) {
        await lateDone(ctx);
      }
    }
  }

}
