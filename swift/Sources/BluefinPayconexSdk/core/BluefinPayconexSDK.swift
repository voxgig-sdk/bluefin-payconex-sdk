// BluefinPayconex SDK client.
//
// SDK TYPES ARE MODULE-QUALIFIED IN THIS FILE (`BluefinPayconexSdk.VMap`, not
// `VMap`), and only in this file. MainEntity_swift emits one accessor PER
// ENTITY into this class body, named after the entity - `Utility()`,
// `Spec()`, `Value()` for an API with entities of those names - and inside
// a class body a METHOD of that name shadows the TYPE for every unqualified
// use: `utility = Utility()` then reads as a call to the accessor, and
// `-> Utility` as a return type that does not exist. The entity TYPE is
// already renamed on such a collision (swiftSafeTypeName), but the accessor
// keeps the entity's own name, which is the public API. Qualifying by
// module - the generated module is <Name>Sdk, so `BluefinPayconexSdk.` lands as
// `<Name>Sdk.` - is the one spelling a method cannot shadow. The shared
// fixture's `utility` entity is what found this; every other swift file is
// outside this class and unaffected.

import Foundation

public final class BluefinPayconexSDK {
  public var mode = "live"
  private var options: BluefinPayconexSdk.VMap = BluefinPayconexSdk.VMap()
  private let utility: BluefinPayconexSdk.Utility
  public var features: [BaseFeature] = []
  private var rootctx: BluefinPayconexSdk.Context!
  // The active binary feature, set by its initFeature.
  var binaryTransfers: BluefinPayconexSdk.BinaryTransfers? = nil
  // A signing feature's signer, which the base transport asks to sign each
  // redirect hop it follows itself.
  public var signer: ((BluefinPayconexSdk.Context, String, BluefinPayconexSdk.VMap) throws -> BluefinPayconexSdk.VMap)?

  public init(_ optionsIn: BluefinPayconexSdk.VMap? = nil) {
    utility = BluefinPayconexSdk.Utility()

    // The process-wide config (sdkgen rung L2): read-only on the request path,
    // so every client shares one rather than rebuilding it.
    let config = SdkConfig.sharedConfig()

    var ctxmap: [String: Any?] = [
      "client": self,
      "utility": utility,
      "config": config,
      "shared": BluefinPayconexSdk.VMap(),
    ]
    if let o = optionsIn { ctxmap["options"] = o }

    rootctx = utility.makeContext(ctxmap, nil)

    options = utility.makeOptions(rootctx)

    if gpath(options, "feature", "test", "active") == .bool(true) {
      mode = "test"
    }

    rootctx.options = options

    // Add features in the resolved order (makeOptions puts an explicit list
    // order first, else defaults to test-first). Ordering matters: the `test`
    // feature installs the base mock transport and the features whose model
    // declares `transport: 'wrap'` wrap whatever is current, so `test`
    // must be added before them to sit at the base of the chain.
    let featureOpts = gp(options, "feature").asMap ?? BluefinPayconexSdk.VMap()
    func active(_ fname: String) -> Bool {
      gp(featureOpts, fname).asMap?.entries["active"]?.asBool == true
    }
    let extend: [BaseFeature] = (gp(options, "extend").asList?.items ?? [])
      .compactMap { $0.asNative as? BaseFeature }
    var placed: [BaseFeature] = []
    if let featureOrder = gpath(options, "__derived__", "featureorder").asList {
      for fnameVal in featureOrder.items {
        let fname = fnameVal.asString ?? ""
        if fname == "" || !active(fname) {
          continue
        }
        let gen = SdkConfig.makeFeature(fname)
        // An active name with no generated class is legal when an
        // extend-supplied instance carries that name (station's adopt
        // path): the instance takes the slot the order gives its name.
        if gen.getName() != fname, let carried = extend.first(where: { $0.getName() == fname }) {
          placed.append(carried)
          utility.featureAdd(rootctx, carried)
        } else {
          utility.featureAdd(rootctx, gen)
        }
      }
    }

    // An extend feature is active by its option, else by its own flag.
    func extActive(_ feat: BaseFeature) -> Bool {
      gp(featureOpts, feat.getName()).asMap?.entries["active"]?.asBool ?? feat.getActive()
    }
    for feat in extend where !placed.contains(where: { $0 === feat }) && extActive(feat) {
      utility.featureAdd(rootctx, feat)
    }

    // A signer wraps the base transport wherever it sits in the order: it
    // inits after the last base feature and before every wrapping one.
    func role(_ f: BaseFeature) -> String {
      gpath(config, "feature", f.getName(), "transport").asString ?? ""
    }
    let rest = features.filter { "sign" != role($0) }
    let at = (rest.lastIndex { "base" == role($0) } ?? -1) + 1
    let signers = features.filter { "sign" == role($0) }
    for f in Array(rest[..<at]) + signers + Array(rest[at...]) {
      utility.featureInit(rootctx, f)
    }

    utility.featureHook(rootctx, "PostConstruct")
  }

  public func optionsMap() -> BluefinPayconexSdk.VMap {
    return clone(.map(options)).asMap ?? BluefinPayconexSdk.VMap()
  }

  public func getUtility() -> BluefinPayconexSdk.Utility {
    return BluefinPayconexSdk.Utility.copy(utility)
  }

  public func getRootCtx() -> BluefinPayconexSdk.Context {
    return rootctx
  }

  public func prepare(_ fetchargsIn: BluefinPayconexSdk.VMap?) throws -> BluefinPayconexSdk.VMap {
    let utility = self.utility

    let fetchargs = fetchargsIn ?? BluefinPayconexSdk.VMap()

    let ctrl = gp(fetchargs, "ctrl").asMap ?? BluefinPayconexSdk.VMap()

    let ctx = utility.makeContext(["opname": "prepare", "ctrl": ctrl], rootctx)

    let options = self.options

    let path = gp(fetchargs, "path").asString ?? ""
    var method = gp(fetchargs, "method").asString ?? ""
    if method == "" { method = "GET" }
    method = method.uppercased()

    if !allowed(gpath(options, "allow", "method"), method) {
      throw ctx.makeError("spec_method_allow",
        "Method \"\(method)\" not allowed by SDK option allow.method value: \""
          + (gpath(options, "allow", "method").asString ?? "") + "\"")
    }

    let pathParams = directParams(ctx, path, gp(fetchargs, "params").asMap)
    let query = gp(fetchargs, "query").asMap ?? BluefinPayconexSdk.VMap()

    let headers = utility.prepareHeaders(ctx)

    let basev = gp(options, "base").asString ?? ""
    let prefix = gp(options, "prefix").asString ?? ""
    let suffix = gp(options, "suffix").asString ?? ""

    let specmap = BluefinPayconexSdk.VMap()
    specmap.entries["base"] = .string(basev)
    specmap.entries["prefix"] = .string(prefix)
    specmap.entries["suffix"] = .string(suffix)
    specmap.entries["path"] = .string(path)
    specmap.entries["method"] = .string(method)
    specmap.entries["params"] = .map(pathParams)
    specmap.entries["query"] = .map(query)
    specmap.entries["headers"] = .map(headers)
    specmap.entries["body"] = gp(fetchargs, "body")
    specmap.entries["step"] = .string("start")
    ctx.spec = BluefinPayconexSdk.Spec(specmap)

    // Merge user-provided headers.
    if let uhm = gp(fetchargs, "headers").asMap {
      for (k, v) in uhm.entries {
        ctx.spec!.headers.entries[k] = v
      }
    }

    // A raw request has no point to declare its response type, so it asks
    // for the JSON it reads: an API that negotiates on Accept otherwise
    // answers in its own default format. A caller's own accept wins.
    if !ctx.spec!.headers.entries.keys.contains(where: { $0.lowercased() == "accept" }) {
      ctx.spec!.headers.entries["accept"] = .string("application/json")
    }

    _ = try utility.prepareAuth(ctx)

    return try utility.makeFetchDef(ctx)
  }

  // Raw endpoint access is operator-controllable, like every entity op.
  // Blocking it means denying BOTH the 'direct' and 'graphql' tokens, since
  // either one reaches the same endpoint.
  public func direct(_ fetchargsIn: BluefinPayconexSdk.VMap?) -> BluefinPayconexSdk.VMap {
    if !opAllowed("direct") {
      return opDenied("direct")
    }

    return rawRequest(fetchargsIn)
  }

  // Is this raw-access op permitted by the SDK's allow.op option?
  private func opAllowed(_ op: String) -> Bool {
    return allowed(gpath(options, "allow", "op"), op)
  }

  private func opDenied(_ op: String) -> BluefinPayconexSdk.VMap {
    let allow = gpath(options, "allow", "op").asString ?? ""
    let r = BluefinPayconexSdk.VMap()
    r.entries["ok"] = .bool(false)
    r.entries["err"] = .nat(BluefinPayconexError(
      op + "_allow",
      "BluefinPayconexSDK: \(op): operation not allowed by SDK option "
        + "allow.op value: \"\(allow)\"", nil))
    return r
  }

  // Ungated request path shared by direct and graphql, each of which checks
  // its own allow.op token first. Private, rather than a flag on fetchargs:
  // a caller-supplied marker would let anyone opt straight back out of the
  // gate by passing it.
  private func rawRequest(_ fetchargsIn: BluefinPayconexSdk.VMap?) -> BluefinPayconexSdk.VMap {
    let utility = self.utility

    // The error is returned rather than passed through makeError, so it is
    // cleaned here.
    let fetchdef: BluefinPayconexSdk.VMap
    do {
      fetchdef = try prepare(fetchargsIn)
    } catch {
      let r = BluefinPayconexSdk.VMap()
      r.entries["ok"] = .bool(false)
      r.entries["err"] = utility.clean(rootctx, .nat(error))
      return r
    }

    let fetchargs = fetchargsIn ?? BluefinPayconexSdk.VMap()
    let ctrl = gp(fetchargs, "ctrl").asMap ?? BluefinPayconexSdk.VMap()

    let ctx = utility.makeContext(["opname": "direct", "ctrl": ctrl], rootctx)

    let url = gp(fetchdef, "url").asString ?? ""

    let fetched: BluefinPayconexSdk.Value
    do {
      fetched = try utility.fetcher(ctx, url, fetchdef)
    } catch {
      let r = BluefinPayconexSdk.VMap()
      r.entries["ok"] = .bool(false)
      r.entries["err"] = utility.clean(ctx, .nat(error))
      return r
    }

    if isNil(fetched) {
      let r = BluefinPayconexSdk.VMap()
      r.entries["ok"] = .bool(false)
      r.entries["err"] = .nat(ctx.makeError("direct_no_response", "response: undefined"))
      return r
    }

    if let fm = fetched.asMap {
      let status = toInt(gp(fm, "status"))
      let headers = gp(fm, "headers")

      // No-body responses (204, 304) and explicit zero content-length must
      // skip JSON parsing.
      var contentLength = ""
      if let hm = headers.asMap, let cl = hm.entries["content-length"], !isNil(cl) {
        contentLength = stringify(cl)
      }
      let noBody = status == 204 || status == 304 || contentLength == "0"

      var jsonData: BluefinPayconexSdk.Value = .noval
      if !noBody, let jf = gp(fm, "json").asNative as? BluefinPayconexSdk.NativeCall0 {
        jsonData = jf()
      }

      var bodyErr: Swift.Error? = nil
      if !noBody, gp(fm, "unreadable") == .bool(true) {
        var failed: Swift.Error? = nil
        if status < 200 || status >= 300 {
          failed = ctx.makeError(
            "request_status", "request: \(status): \(gp(fm, "statusText").asString ?? "")")
        }
        bodyErr = BluefinPayconexSdk.Response.unreadableBody(
          ctx, status, headers, gp(fm, "body"), gp(fetchdef, "headers"), failed)
      }

      let r = BluefinPayconexSdk.VMap()
      r.entries["ok"] = .bool(bodyErr == nil && status >= 200 && status < 300)
      r.entries["status"] = .int(Int64(status))
      r.entries["headers"] = headers
      r.entries["data"] = jsonData
      // Bytes are not text: decoding them would invent characters.
      let textv: String? = noBody ? "" : gp(fm, "body").asString
      if let text = textv,
        !BluefinPayconexSdk.Response.isBinary(nil, BluefinPayconexSdk.Response.headerValue(headers, "content-type"))
      {
        r.entries["text"] = .string(text)
      }
      if let bodyErr = bodyErr {
        r.entries["err"] = utility.clean(ctx, .nat(bodyErr))
      }
      return r
    }

    let r = BluefinPayconexSdk.VMap()
    r.entries["ok"] = .bool(false)
    r.entries["err"] = .nat(ctx.makeError("direct_invalid", "invalid response type"))
    return r
  }

  // Raw GraphQL access: the pressure valve that makes the generated surface's
  // deliberate omissions (per-call selection sets, typed filter builders,
  // batching, subscriptions) livable — the whole schema stays reachable.
  //
  // Thin wrapper over the same prepare/fetch path direct uses, with the one
  // thing raw direct cannot do for GraphQL: a GraphQL failure rides HTTP 200
  // as a top-level `errors` array, so status alone would report a failed
  // query as ok.
  //
  // NOTE: like direct, this bypasses the feature pipeline: no feature
  // hook runs on this path.
  public func graphql(
    _ query: String, _ variables: BluefinPayconexSdk.VMap? = nil, _ ctrl: BluefinPayconexSdk.VMap? = nil
  ) -> BluefinPayconexSdk.VMap {
    if !opAllowed("graphql") {
      return opDenied("graphql")
    }

    let headers = BluefinPayconexSdk.VMap()
    headers.entries["content-type"] = .string("application/json")

    let body = BluefinPayconexSdk.VMap()
    body.entries["query"] = .string(query)
    body.entries["variables"] = .map(variables ?? BluefinPayconexSdk.VMap())

    let fetchargs = BluefinPayconexSdk.VMap()
    fetchargs.entries["method"] = .string("POST")
    fetchargs.entries["headers"] = .map(headers)
    fetchargs.entries["body"] = .map(body)
    fetchargs.entries["ctrl"] = .map(ctrl ?? BluefinPayconexSdk.VMap())

    let res = rawRequest(fetchargs)

    // Errors are read BEFORE any status check: a GraphQL parse or validation
    // failure comes back as HTTP 400 carrying the standard { errors: [...] }
    // body, and the raw path represents a non-2xx as ok:false with no err —
    // so returning early on status would discard the server's own
    // diagnostics, which are the only useful part of that response.
    guard let errors = gp(gp(.map(res), "data"), "errors").asList,
          !errors.items.isEmpty else {
      return res
    }

    var msg = gp(errors.items[0], "message").asString ?? ""
    if msg.isEmpty { msg = "graphql error" }

    res.entries["ok"] = .bool(false)
    res.entries["err"] = .nat(BluefinPayconexError(
      "graphql_error", "BluefinPayconexSDK: graphql: " + msg, nil))
    res.entries["graphql"] = .list(errors)

    return res
  }


  // Account returns a Account entity bound to this client.
  // Idiomatic usage: try client.Account().list(nil) or
  // try client.Account().load(vm(("id", .string("..."))), nil).
  public func Account(_ entopts: VMap? = nil) -> BluefinPayconexEntityBase {
    return AccountEntity(self, entopts)
  }

  // AccountUpdaterScheduleWithResult returns a AccountUpdaterScheduleWithResult entity bound to this client.
  // Idiomatic usage: try client.AccountUpdaterScheduleWithResult().list(nil) or
  // try client.AccountUpdaterScheduleWithResult().load(vm(("id", .string("..."))), nil).
  public func AccountUpdaterScheduleWithResult(_ entopts: VMap? = nil) -> BluefinPayconexEntityBase {
    return AccountUpdaterScheduleWithResultEntity(self, entopts)
  }

  // AccountUpdaterSubscriptionWithResult returns a AccountUpdaterSubscriptionWithResult entity bound to this client.
  // Idiomatic usage: try client.AccountUpdaterSubscriptionWithResult().list(nil) or
  // try client.AccountUpdaterSubscriptionWithResult().load(vm(("id", .string("..."))), nil).
  public func AccountUpdaterSubscriptionWithResult(_ entopts: VMap? = nil) -> BluefinPayconexEntityBase {
    return AccountUpdaterSubscriptionWithResultEntity(self, entopts)
  }

  // AccountUpdaterUpdate returns a AccountUpdaterUpdate entity bound to this client.
  // Idiomatic usage: try client.AccountUpdaterUpdate().list(nil) or
  // try client.AccountUpdaterUpdate().load(vm(("id", .string("..."))), nil).
  public func AccountUpdaterUpdate(_ entopts: VMap? = nil) -> BluefinPayconexEntityBase {
    return AccountUpdaterUpdateEntity(self, entopts)
  }

  // ApiKey returns a ApiKey entity bound to this client.
  // Idiomatic usage: try client.ApiKey().list(nil) or
  // try client.ApiKey().load(vm(("id", .string("..."))), nil).
  public func ApiKey(_ entopts: VMap? = nil) -> BluefinPayconexEntityBase {
    return ApiKeyEntity(self, entopts)
  }

  // ApiKeyScope returns a ApiKeyScope entity bound to this client.
  // Idiomatic usage: try client.ApiKeyScope().list(nil) or
  // try client.ApiKeyScope().load(vm(("id", .string("..."))), nil).
  public func ApiKeyScope(_ entopts: VMap? = nil) -> BluefinPayconexEntityBase {
    return ApiKeyScopeEntity(self, entopts)
  }

  // ApplePayMerchantDetail returns a ApplePayMerchantDetail entity bound to this client.
  // Idiomatic usage: try client.ApplePayMerchantDetail().list(nil) or
  // try client.ApplePayMerchantDetail().load(vm(("id", .string("..."))), nil).
  public func ApplePayMerchantDetail(_ entopts: VMap? = nil) -> BluefinPayconexEntityBase {
    return ApplePayMerchantDetailEntity(self, entopts)
  }

  // ApplePaySession returns a ApplePaySession entity bound to this client.
  // Idiomatic usage: try client.ApplePaySession().list(nil) or
  // try client.ApplePaySession().load(vm(("id", .string("..."))), nil).
  public func ApplePaySession(_ entopts: VMap? = nil) -> BluefinPayconexEntityBase {
    return ApplePaySessionEntity(self, entopts)
  }

  // DynamicDescriptor returns a DynamicDescriptor entity bound to this client.
  // Idiomatic usage: try client.DynamicDescriptor().list(nil) or
  // try client.DynamicDescriptor().load(vm(("id", .string("..."))), nil).
  public func DynamicDescriptor(_ entopts: VMap? = nil) -> BluefinPayconexEntityBase {
    return DynamicDescriptorEntity(self, entopts)
  }

  // Iframe returns a Iframe entity bound to this client.
  // Idiomatic usage: try client.Iframe().list(nil) or
  // try client.Iframe().load(vm(("id", .string("..."))), nil).
  public func Iframe(_ entopts: VMap? = nil) -> BluefinPayconexEntityBase {
    return IframeEntity(self, entopts)
  }

  // IframeInstance returns a IframeInstance entity bound to this client.
  // Idiomatic usage: try client.IframeInstance().list(nil) or
  // try client.IframeInstance().load(vm(("id", .string("..."))), nil).
  public func IframeInstance(_ entopts: VMap? = nil) -> BluefinPayconexEntityBase {
    return IframeInstanceEntity(self, entopts)
  }

  // N3D returns a N3D entity bound to this client.
  // Idiomatic usage: try client.N3D().list(nil) or
  // try client.N3D().load(vm(("id", .string("..."))), nil).
  public func N3D(_ entopts: VMap? = nil) -> BluefinPayconexEntityBase {
    return N3DEntity(self, entopts)
  }

  // Record returns a Record entity bound to this client.
  // Idiomatic usage: try client.Record().list(nil) or
  // try client.Record().load(vm(("id", .string("..."))), nil).
  public func Record(_ entopts: VMap? = nil) -> BluefinPayconexEntityBase {
    return RecordEntity(self, entopts)
  }

  // Subscription returns a Subscription entity bound to this client.
  // Idiomatic usage: try client.Subscription().list(nil) or
  // try client.Subscription().load(vm(("id", .string("..."))), nil).
  public func Subscription(_ entopts: VMap? = nil) -> BluefinPayconexEntityBase {
    return SubscriptionEntity(self, entopts)
  }

  // ThreeDSecureBrowserAuthenticate returns a ThreeDSecureBrowserAuthenticate entity bound to this client.
  // Idiomatic usage: try client.ThreeDSecureBrowserAuthenticate().list(nil) or
  // try client.ThreeDSecureBrowserAuthenticate().load(vm(("id", .string("..."))), nil).
  public func ThreeDSecureBrowserAuthenticate(_ entopts: VMap? = nil) -> BluefinPayconexEntityBase {
    return ThreeDSecureBrowserAuthenticateEntity(self, entopts)
  }

  // ThreeDSecureBrowserInit returns a ThreeDSecureBrowserInit entity bound to this client.
  // Idiomatic usage: try client.ThreeDSecureBrowserInit().list(nil) or
  // try client.ThreeDSecureBrowserInit().load(vm(("id", .string("..."))), nil).
  public func ThreeDSecureBrowserInit(_ entopts: VMap? = nil) -> BluefinPayconexEntityBase {
    return ThreeDSecureBrowserInitEntity(self, entopts)
  }

  // TransactionDetail returns a TransactionDetail entity bound to this client.
  // Idiomatic usage: try client.TransactionDetail().list(nil) or
  // try client.TransactionDetail().load(vm(("id", .string("..."))), nil).
  public func TransactionDetail(_ entopts: VMap? = nil) -> BluefinPayconexEntityBase {
    return TransactionDetailEntity(self, entopts)
  }

  // TransactionMeta returns a TransactionMeta entity bound to this client.
  // Idiomatic usage: try client.TransactionMeta().list(nil) or
  // try client.TransactionMeta().load(vm(("id", .string("..."))), nil).
  public func TransactionMeta(_ entopts: VMap? = nil) -> BluefinPayconexEntityBase {
    return TransactionMetaEntity(self, entopts)
  }

  // Webhook returns a Webhook entity bound to this client.
  // Idiomatic usage: try client.Webhook().list(nil) or
  // try client.Webhook().load(vm(("id", .string("..."))), nil).
  public func Webhook(_ entopts: VMap? = nil) -> BluefinPayconexEntityBase {
    return WebhookEntity(self, entopts)
  }


  public static func testSDK(_ testoptsIn: BluefinPayconexSdk.VMap?, _ sdkoptsIn: BluefinPayconexSdk.VMap?) -> BluefinPayconexSDK {
    let sdkopts = clone(.map(sdkoptsIn ?? BluefinPayconexSdk.VMap())).asMap ?? BluefinPayconexSdk.VMap()

    let testopts = clone(.map(testoptsIn ?? BluefinPayconexSdk.VMap())).asMap ?? BluefinPayconexSdk.VMap()
    testopts.entries["active"] = .bool(true)

    _ = try? setpath(.map(sdkopts), jtp("feature", "test"), .map(testopts))

    let sdk = BluefinPayconexSDK(sdkopts)
    sdk.mode = "test"
    return sdk
  }
}

// The client holds the credential in its options. Its default prints name
// it and nothing more, and its mirror - which `dump` and a structured
// logger walk, private stored properties included - shows only the mode
// and the feature names.
extension BluefinPayconexSDK: CustomStringConvertible, CustomDebugStringConvertible, CustomReflectable {
  public var description: Swift.String { "BluefinPayconexSDK" }
  public var debugDescription: Swift.String { "BluefinPayconexSDK(mode: " + mode + ")" }
  public var customMirror: Swift.Mirror {
    Swift.Mirror(self, children: ["mode": mode, "features": features.map { $0.getName() }])
  }
}
