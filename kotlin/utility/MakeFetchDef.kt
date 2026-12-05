package voxgig.bluefinpayconexsdk.utility

import voxgig.bluefinpayconexsdk.core.Context
import voxgig.bluefinpayconexsdk.core.Result

fun makeFetchDef(ctx: Context): MutableMap<String, Any?> {
  val spec = ctx.spec
    ?: throw ctx.makeError("fetchdef_no_spec", "Expected context spec property to be defined.")

  if (ctx.result == null) {
    ctx.result = Result(linkedMapOf())
  }

  spec.step = "prepare"

  val url = ctx.utility!!.makeUrl(ctx)

  spec.url = url

  val fetchdef = linkedMapOf<String, Any?>()
  fetchdef["url"] = url
  fetchdef["method"] = spec.method
  fetchdef["headers"] = spec.headers
  ctx.ctrl.signal?.let { fetchdef["signal"] = it }

  val body = spec.body
  if (body != null) {
    fetchdef["body"] = Media.requestBody(ctx.point, body)
  }

  return fetchdef
}
