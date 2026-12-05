package voxgig.bluefinpayconexsdk.utility

import voxgig.bluefinpayconexsdk.core.Context
import voxgig.bluefinpayconexsdk.core.Feature
import voxgig.bluefinpayconexsdk.core.Helpers
import voxgig.bluefinpayconexsdk.utility.struct.Struct

fun featureInit(ctx: Context, f: Feature) {
  val fname = f.name
  var fopts: MutableMap<String, Any?> = linkedMapOf()

  val options = ctx.options
  if (options != null) {
    val featureOpts = Helpers.toMapAny(Struct.getprop(options, "feature"))
    if (featureOpts != null) {
      val fo = Helpers.toMapAny(Struct.getprop(featureOpts, fname))
      if (fo != null) {
        fopts = fo
      }
    }
  }

  val active = fopts["active"]
  if (active == true) {
    f.init(ctx, fopts)
  }
}
