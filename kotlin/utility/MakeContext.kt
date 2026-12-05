package voxgig.bluefinpayconexsdk.utility

import voxgig.bluefinpayconexsdk.core.Context

fun makeContext(ctxmap: MutableMap<String, Any?>?, basectx: Context?): Context {
  return Context(ctxmap, basectx)
}
