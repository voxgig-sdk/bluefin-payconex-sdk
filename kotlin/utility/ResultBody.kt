package voxgig.bluefinpayconexsdk.utility

import voxgig.bluefinpayconexsdk.core.Context
import voxgig.bluefinpayconexsdk.core.RawFn
import voxgig.bluefinpayconexsdk.utility.struct.Struct

fun resultBody(ctx: Context): voxgig.bluefinpayconexsdk.core.Result {
  val response = ctx.response
  val result = ctx.result

  if (result != null) {
    @Suppress("UNCHECKED_CAST")
    val raw = ctx.utility?.codec?.get("raw") as? RawFn
    if (response != null && raw != null &&
      "raw" == Struct.getprop(Struct.getprop(ctx.point, "response", null), "kind", null) &&
      result.err == null && response.err == null && result.status < 400) {
      raw(ctx)
      return result
    }
    if (response != null && response.jsonFunc != null && response.body != null) {
      result.body = response.jsonFunc!!.get()
    }
    (response?.body as? String)?.let { result.text = it }
    if (response != null && response.unreadable) {
      result.err = voxgig.bluefinpayconexsdk.core.Response.unreadableBody(ctx, result.status, result.headers,
        response.body, ctx.spec?.headers, result.err)
    }
  }

  return result!!
}
