// BluefinPayconex Ts SDK

import { AccountUpdaterEntity } from './entity/AccountUpdaterEntity'
import { AccountUpdaterScheduleEntity } from './entity/AccountUpdaterScheduleEntity'
import { AccountUpdaterScheduleWithResultEntity } from './entity/AccountUpdaterScheduleWithResultEntity'
import { AccountUpdaterSubscriptionWithResultEntity } from './entity/AccountUpdaterSubscriptionWithResultEntity'
import { AccountUpdaterUpdateEntity } from './entity/AccountUpdaterUpdateEntity'
import { ApiKeyEntity } from './entity/ApiKeyEntity'
import { ApplePayMerchantDetailEntity } from './entity/ApplePayMerchantDetailEntity'
import { ApplePaySessionEntity } from './entity/ApplePaySessionEntity'
import { DynamicDescriptorEntity } from './entity/DynamicDescriptorEntity'
import { IFrameCreateInstanceEntity } from './entity/IFrameCreateInstanceEntity'
import { IFrameInstanceEntity } from './entity/IFrameInstanceEntity'
import { IframeEntity } from './entity/IframeEntity'
import { InitEntity } from './entity/InitEntity'
import { ListApiKeyScopesEntryEntity } from './entity/ListApiKeyScopesEntryEntity'
import { PaymentIframeEntity } from './entity/PaymentIframeEntity'
import { ThreeDSecureAuthEntity } from './entity/ThreeDSecureAuthEntity'
import { ThreeDSecureBrowserInitEntity } from './entity/ThreeDSecureBrowserInitEntity'
import { ThreeDSecureStatusEntity } from './entity/ThreeDSecureStatusEntity'
import { TransactionDetailEntity } from './entity/TransactionDetailEntity'
import { WebhookEntity } from './entity/WebhookEntity'

export type * from './BluefinPayconexTypes'


import { inspect } from 'node:util'

import type { Context, Feature } from './types'

import { config } from './Config'
import { BluefinPayconexEntityBase } from './BluefinPayconexEntityBase'
import { Utility } from './utility/Utility'
import { unreadableBody } from './utility/ResultBodyUtility'
import { abortError } from './utility/MakeRequestUtility'
import { allowed } from './utility/PrepareMethodUtility'


import { BaseFeature } from './feature/base/BaseFeature'



const stdutil = new Utility()


// A request's outcome: ok is false alone on an error with no response, so a
// caller narrowing on it reaches the status and the data.
type DirectResult =
  | { ok: false, err: any, status?: undefined, headers?: undefined, data?: undefined }
  | { ok: boolean, status: number, headers: any, data: any, err?: any }


class BluefinPayconexSDK {
  _mode: string = 'live'
  _options: any
  _utility = new Utility()
  _features: Feature[]
  _rootctx: Context
  

  constructor(options?: any) {

    this._rootctx = this._utility.makeContext({
      client: this,
      utility: this._utility,
      config,
      options,
      shared: new WeakMap()
    })

    this._options = this._utility.makeOptions(this._rootctx)

    for (const key of ['_options', '_rootctx', '_features']) {
      Object.defineProperty(this, key, {
        value: (this as any)[key], enumerable: false, writable: true, configurable: true
      })
    }

    const struct = this._utility.struct
    const getpath = struct.getpath

    if (true === getpath(this._options.feature, 'test.active')) {
      this._mode = 'test'
    }

    this._rootctx.options = this._options

    this._features = []

    const featureAdd = this._utility.featureAdd
    const featureInit = this._utility.featureInit

    // Add features in the resolved order (makeOptions puts an explicit
    // array order first, else defaults to test-first). Ordering matters:
    // the `test` feature installs the base mock transport and the transport
    // features (retry/cache/netsim/proxy/ratelimit) wrap whatever is current,
    // so `test` must be added before them to sit at the base of the chain.
    const extend = this._options.extend || []

    const featureorder = getpath(this._options, '__derived__.featureorder') || []
    for (const fname of featureorder) {
      const fopts = this._options.feature[fname] || {}
      if (fopts.active) {
        // An active name with no generated class is legal when an
        // extend-supplied instance carries that name (station's adopt
        // path): the instance is added below, positioned by its own
        // __after__ entry, so skip it here rather than fail construction.
        if (!this._rootctx.config.hasFeature(fname) &&
          extend.some((f: any) => fname === f.name)) {
          continue
        }
        featureAdd(this._rootctx, this._rootctx.config.makeFeature(fname))
      }
    }

    for (let f of extend) {
      featureAdd(this._rootctx, f)
    }

    for (let f of this._features) {
      featureInit(this._rootctx, f)
    }

    const featureHook = this._utility.featureHook
    featureHook(this._rootctx, 'PostConstruct')
  }


  options() {
    return this._utility.struct.clone(this._options)
  }


  utility() {
    return this._utility.struct.clone(this._utility)
  }

  


  async prepare(fetchargs?: any) {
    const utility = this._utility
    const struct = utility.struct
    const clone = struct.clone

    const {
      makeContext,
      makeFetchDef,
      prepareHeaders,
      prepareAuth,
    } = utility

    fetchargs = fetchargs || {}

    let ctx: Context = makeContext({
      opname: 'prepare',
      ctrl: fetchargs.ctrl || {},
    }, this._rootctx)

    const options = this._options
    const method = String(fetchargs.method || 'GET').toUpperCase()

    if (!allowed(options.allow.method, method)) {
      return ctx.error('spec_method_allow', 'Method "' + method +
        '" not allowed by SDK option allow.method value: "' + options.allow.method + '"')
    }

    const spec: any = {
      base: options.base,
      prefix: options.prefix,
      suffix: options.suffix,
      path: fetchargs.path || '',
      method,
      params: fetchargs.params || {},
      query: fetchargs.query || {},
      headers: prepareHeaders(ctx),
      body: fetchargs.body,
      step: 'start',
    }

    ctx.spec = spec

    if (fetchargs.headers) {
      const uheaders = fetchargs.headers
      for (let key in uheaders) {
        spec.headers[key] = uheaders[key]
      }
    }

    

    const authResult = prepareAuth(ctx)
    if (authResult instanceof Error) {
      return authResult
    }

    return makeFetchDef(ctx)
  }


  // Raw endpoint access is operator-controllable, like every entity op.
  // Blocking it means denying BOTH the 'direct' and 'graphql' tokens, since
  // either one reaches the same endpoint.
  async direct(fetchargs?: any): Promise<DirectResult> {
    if (!allowed(this._options.allow.op, 'direct')) {
      return {
        ok: false,
        err: new Error('BluefinPayconexSDK: direct: operation not allowed by' +
          ' SDK option allow.op value: "' + this._options.allow.op + '"'),
      }
    }

    return this._rawRequest(fetchargs)
  }


  // Ungated request path shared by direct() and graphql(), each of which
  // checks its own allow.op token first. Private, rather than a flag on
  // fetchargs: a caller-supplied marker would let anyone opt straight back
  // out of the gate by passing it.
  async _rawRequest(fetchargs?: any): Promise<DirectResult> {
    const utility = this._utility

    const fetcher = utility.fetcher
    const makeContext = utility.makeContext

    const fetchdef = await this.prepare(fetchargs)
    if (fetchdef instanceof Error) {
      return { ok: false, err: utility.clean(this._rootctx, fetchdef) }
    }

    let ctx: Context = makeContext({
      opname: 'direct',
      ctrl: (fetchargs || {}).ctrl || {},
    }, this._rootctx)

    try {
      if (true === fetchdef.signal?.aborted) {
        throw fetchdef.signal.reason
      }

      const fetched = await fetcher(ctx, fetchdef.url, fetchdef)

      if (null == fetched) {
        return { ok: false, err: ctx.error('direct_no_response', 'response: undefined') }
      }
      else if (fetched instanceof Error) {
        return { ok: false, err: utility.clean(ctx, abortError(ctx, fetched)) }
      }

      const status = fetched.status

      // No body responses (204 No Content, 304 Not Modified) and explicit
      // zero content-length must skip JSON parsing — fetched.json() would
      // throw `Unexpected end of JSON input` on an empty body.
      const headers = fetched.headers
      const contentLength = headers && 'function' === typeof headers.get
        ? headers.get('content-length')
        : (headers || {})['content-length']
      const noBody = 204 === status || 304 === status || '0' === String(contentLength)

      let json: any = undefined
      let err: any = undefined
      if (!noBody) {
        let text: any = undefined
        try {
          const raw: any = fetched
          if ('function' === typeof raw.text) {
            text = await raw.text()
            json = '' === text.trim() ? undefined : JSON.parse(text)
          }
          else {
            json = 'function' === typeof fetched.json ? await fetched.json() : fetched.json
          }
        }
        catch (parseErr: any) {
          if ('SyntaxError' !== parseErr?.name) {
            throw parseErr
          }
          err = unreadableBody(ctx, {
            status, headers, text: text ?? parseErr.text, sent: fetchdef.headers,
            failed: 200 <= status && status < 300 ? undefined :
              ctx.error('request_status', 'request: ' + status + ': ' + fetched.statusText),
          })
        }
      }

      return {
        ok: null == err && status >= 200 && status < 300,
        status,
        headers: fetched.headers,
        data: json,
        ...(null == err ? {} : { err: utility.clean(ctx, err) }),
      }
    }
    catch (err: any) {
      return { ok: false, err: utility.clean(ctx, abortError(ctx, err)) }
    }
  }



  async graphql(query: string, variables?: any, ctrl?: any) {
    const options = this._options

    if (!allowed(options.allow.op, 'graphql')) {
      return {
        ok: false,
        err: new Error('BluefinPayconexSDK: graphql: operation not allowed by' +
          ' SDK option allow.op value: "' + options.allow.op + '"'),
      }
    }

    const res: any = await this._rawRequest({
      method: 'POST',
      headers: { 'content-type': 'application/json' },
      body: { query, variables: variables || {} },
      ctrl,
    })

    // Errors are read BEFORE any status check: a GraphQL parse or validation
    // failure comes back as HTTP 400 carrying the standard { errors: [...] }
    // body, and the raw path represents a non-2xx as { ok: false } with no
    // err — so returning early on status would discard the server's own
    // diagnostics, which are the only useful part of that response.
    const errors = null == res.data ? undefined : res.data.errors

    if (null != errors && Array.isArray(errors) && 0 < errors.length) {
      const first = errors[0] || {}
      const err: any = new Error('BluefinPayconexSDK: graphql: ' +
        (first.message || 'graphql error'))
      err.graphql = errors
      return { ok: false, status: res.status, headers: res.headers, err, data: res.data }
    }

    return res
  }



  // Entity access: `client.AccountUpdater().list()` / `client.AccountUpdater().load({ id })`.
  // The argument is the entity OPTIONS object (passed to the entity
  // constructor as entopts), not initial entity data.
  AccountUpdater(entopts?: Record<string, any>) {
    const self = this
    return new AccountUpdaterEntity(self, entopts)
  }


  // Entity access: `client.AccountUpdaterSchedule().list()` / `client.AccountUpdaterSchedule().load({ id })`.
  // The argument is the entity OPTIONS object (passed to the entity
  // constructor as entopts), not initial entity data.
  AccountUpdaterSchedule(entopts?: Record<string, any>) {
    const self = this
    return new AccountUpdaterScheduleEntity(self, entopts)
  }


  // Entity access: `client.AccountUpdaterScheduleWithResult().list()` / `client.AccountUpdaterScheduleWithResult().load({ id })`.
  // The argument is the entity OPTIONS object (passed to the entity
  // constructor as entopts), not initial entity data.
  AccountUpdaterScheduleWithResult(entopts?: Record<string, any>) {
    const self = this
    return new AccountUpdaterScheduleWithResultEntity(self, entopts)
  }


  // Entity access: `client.AccountUpdaterSubscriptionWithResult().list()` / `client.AccountUpdaterSubscriptionWithResult().load({ id })`.
  // The argument is the entity OPTIONS object (passed to the entity
  // constructor as entopts), not initial entity data.
  AccountUpdaterSubscriptionWithResult(entopts?: Record<string, any>) {
    const self = this
    return new AccountUpdaterSubscriptionWithResultEntity(self, entopts)
  }


  // Entity access: `client.AccountUpdaterUpdate().list()` / `client.AccountUpdaterUpdate().load({ id })`.
  // The argument is the entity OPTIONS object (passed to the entity
  // constructor as entopts), not initial entity data.
  AccountUpdaterUpdate(entopts?: Record<string, any>) {
    const self = this
    return new AccountUpdaterUpdateEntity(self, entopts)
  }


  // Entity access: `client.ApiKey().list()` / `client.ApiKey().load({ id })`.
  // The argument is the entity OPTIONS object (passed to the entity
  // constructor as entopts), not initial entity data.
  ApiKey(entopts?: Record<string, any>) {
    const self = this
    return new ApiKeyEntity(self, entopts)
  }


  // Entity access: `client.ApplePayMerchantDetail().list()` / `client.ApplePayMerchantDetail().load({ id })`.
  // The argument is the entity OPTIONS object (passed to the entity
  // constructor as entopts), not initial entity data.
  ApplePayMerchantDetail(entopts?: Record<string, any>) {
    const self = this
    return new ApplePayMerchantDetailEntity(self, entopts)
  }


  // Entity access: `client.ApplePaySession().list()` / `client.ApplePaySession().load({ id })`.
  // The argument is the entity OPTIONS object (passed to the entity
  // constructor as entopts), not initial entity data.
  ApplePaySession(entopts?: Record<string, any>) {
    const self = this
    return new ApplePaySessionEntity(self, entopts)
  }


  // Entity access: `client.DynamicDescriptor().list()` / `client.DynamicDescriptor().load({ id })`.
  // The argument is the entity OPTIONS object (passed to the entity
  // constructor as entopts), not initial entity data.
  DynamicDescriptor(entopts?: Record<string, any>) {
    const self = this
    return new DynamicDescriptorEntity(self, entopts)
  }


  // Entity access: `client.IFrameCreateInstance().list()` / `client.IFrameCreateInstance().load({ id })`.
  // The argument is the entity OPTIONS object (passed to the entity
  // constructor as entopts), not initial entity data.
  IFrameCreateInstance(entopts?: Record<string, any>) {
    const self = this
    return new IFrameCreateInstanceEntity(self, entopts)
  }


  // Entity access: `client.IFrameInstance().list()` / `client.IFrameInstance().load({ id })`.
  // The argument is the entity OPTIONS object (passed to the entity
  // constructor as entopts), not initial entity data.
  IFrameInstance(entopts?: Record<string, any>) {
    const self = this
    return new IFrameInstanceEntity(self, entopts)
  }


  // Entity access: `client.Iframe().list()` / `client.Iframe().load({ id })`.
  // The argument is the entity OPTIONS object (passed to the entity
  // constructor as entopts), not initial entity data.
  Iframe(entopts?: Record<string, any>) {
    const self = this
    return new IframeEntity(self, entopts)
  }


  // Entity access: `client.Init().list()` / `client.Init().load({ id })`.
  // The argument is the entity OPTIONS object (passed to the entity
  // constructor as entopts), not initial entity data.
  Init(entopts?: Record<string, any>) {
    const self = this
    return new InitEntity(self, entopts)
  }


  // Entity access: `client.ListApiKeyScopesEntry().list()` / `client.ListApiKeyScopesEntry().load({ id })`.
  // The argument is the entity OPTIONS object (passed to the entity
  // constructor as entopts), not initial entity data.
  ListApiKeyScopesEntry(entopts?: Record<string, any>) {
    const self = this
    return new ListApiKeyScopesEntryEntity(self, entopts)
  }


  // Entity access: `client.PaymentIframe().list()` / `client.PaymentIframe().load({ id })`.
  // The argument is the entity OPTIONS object (passed to the entity
  // constructor as entopts), not initial entity data.
  PaymentIframe(entopts?: Record<string, any>) {
    const self = this
    return new PaymentIframeEntity(self, entopts)
  }


  // Entity access: `client.ThreeDSecureAuth().list()` / `client.ThreeDSecureAuth().load({ id })`.
  // The argument is the entity OPTIONS object (passed to the entity
  // constructor as entopts), not initial entity data.
  ThreeDSecureAuth(entopts?: Record<string, any>) {
    const self = this
    return new ThreeDSecureAuthEntity(self, entopts)
  }


  // Entity access: `client.ThreeDSecureBrowserInit().list()` / `client.ThreeDSecureBrowserInit().load({ id })`.
  // The argument is the entity OPTIONS object (passed to the entity
  // constructor as entopts), not initial entity data.
  ThreeDSecureBrowserInit(entopts?: Record<string, any>) {
    const self = this
    return new ThreeDSecureBrowserInitEntity(self, entopts)
  }


  // Entity access: `client.ThreeDSecureStatus().list()` / `client.ThreeDSecureStatus().load({ id })`.
  // The argument is the entity OPTIONS object (passed to the entity
  // constructor as entopts), not initial entity data.
  ThreeDSecureStatus(entopts?: Record<string, any>) {
    const self = this
    return new ThreeDSecureStatusEntity(self, entopts)
  }


  // Entity access: `client.TransactionDetail().list()` / `client.TransactionDetail().load({ id })`.
  // The argument is the entity OPTIONS object (passed to the entity
  // constructor as entopts), not initial entity data.
  TransactionDetail(entopts?: Record<string, any>) {
    const self = this
    return new TransactionDetailEntity(self, entopts)
  }


  // Entity access: `client.Webhook().list()` / `client.Webhook().load({ id })`.
  // The argument is the entity OPTIONS object (passed to the entity
  // constructor as entopts), not initial entity data.
  Webhook(entopts?: Record<string, any>) {
    const self = this
    return new WebhookEntity(self, entopts)
  }




  static test(testoptsarg?: any, sdkoptsarg?: any) {
    const struct = stdutil.struct
    const setpath = struct.setpath
    const getdef = struct.getdef
    const clone = struct.clone
    const setprop = struct.setprop

    const sdkopts = getdef(clone(sdkoptsarg), {})
    const testopts = getdef(clone(testoptsarg), {})
    setprop(testopts, 'active', true)
    setpath(sdkopts, 'feature.test', testopts)

    const testsdk = new BluefinPayconexSDK(sdkopts)
    testsdk._mode = 'test'

    return testsdk
  }


  tester(testopts?: any, sdkopts?: any) {
    return BluefinPayconexSDK.test(testopts, sdkopts)
  }


  toJSON() {
    return { name: 'BluefinPayconex' }
  }

  toString() {
    return 'BluefinPayconex ' + this._utility.struct.jsonify(this.toJSON())
  }

  [inspect.custom]() {
    return this.toString()
  }

}




const SDK = BluefinPayconexSDK


export {
  stdutil,
  config,
  

  BaseFeature,
  BluefinPayconexEntityBase,

  BluefinPayconexSDK,
  SDK,
}


export type { DirectResult }
