package voxgig.bluefinpayconexsdk.utility

import java.util.Base64

import voxgig.bluefinpayconexsdk.core.Context
import voxgig.bluefinpayconexsdk.core.Spec
import voxgig.bluefinpayconexsdk.utility.struct.Struct

private const val HEADER_AUTH = "authorization"
private const val OPTION_APIKEY = "apikey"
private const val OPTION_SECRET = "secret"
private const val NOT_FOUND = "__NOTFOUND__"

// The client's auth.name option, when set, replaces the name the API declares.
private fun prepareAuthName(options: Any?): String {
  val name = Struct.getpath(options, listOf("auth", "name"))
  return if (name is String && "" != name) name.lowercase() else HEADER_AUTH
}

// A header the caller set under the scheme's name in another case is not
// cleared, and goes out.
private fun ownSpelled(headers: Map<String, Any?>?, options: Map<String, Any?>): Boolean {
  val declared = prepareAuthName(options)
  return headers?.keys?.any { it.lowercase().let { k -> k == HEADER_AUTH.lowercase() || k == declared } } == true
}

// Whether a credential went onto this request under the scheme's name, kept on
// the call's context for the error a 401 or 403 becomes. None where the secrets
// feature places the credential, later and perhaps on another thread.
private fun credentialMark(ctx: Context, options: Map<String, Any?>, sent: Boolean) {
  if (secretsActive(options)) {
    return
  }
  if (!sent && ownSpelled(ctx.spec?.headers, options)) {
    return
  }
  if (sent) {
    ctx.out["credential"] = linkedMapOf<String, Any?>("sent" to sent)
    return
  }
  val needs = Struct.getpath(options, listOf("__derived__", "scheme", "needs")) as? List<*>
    ?: ctx.config?.get("needs") as? List<*>
  val listed = needs?.toMutableList() ?: mutableListOf<Any?>()
  val unset = listed.filter { (options[it.toString()] as? String).isNullOrEmpty() }.toMutableList()
  ctx.out["credential"] = linkedMapOf<String, Any?>("sent" to sent, "off" to (options["auth"] == null),
    "needs" to listed, "unset" to unset)
}

fun prepareAuth(ctx: Context): Spec {
  val spec = ctx.spec
    ?: throw ctx.makeError("auth_no_spec", "Expected context spec property to be defined.")

  val headers = spec.headers
  val options = ctx.client!!.optionsMap()

  // A call passing the credential header as an argument its operation
  // declares sends that value, under the declared or the run-time name.
  val declared = prepareAuthName(options)
  val own = callArgs(ctx, "header").filter { it.v != null &&
      it.wire.lowercase().let { w -> w == HEADER_AUTH.lowercase() || w == declared } }
  if (own.isNotEmpty()) {
    // A redirect to another origin drops what the registry knows.
    own.forEach { ctx.utility!!.cleanAdd(ctx, Struct.stringify(it.v)) }
    credentialMark(ctx, options, true)
    return spec
  }

  // Public APIs that need no auth omit the options.auth block entirely.
  if (options["auth"] == null) {
    headers.remove(HEADER_AUTH)
    credentialMark(ctx, options, false)
    return spec
  }

  if ("hmac" == Struct.getpath(options, listOf("__derived__", "scheme", "kind"))) {
    headers.remove(HEADER_AUTH)
    return spec
  }

  val name = prepareAuthName(options)

  // A credential left under the declared name would travel beside the renamed one.
  if (name != HEADER_AUTH) {
    headers.remove(HEADER_AUTH)
  }

  val apikey = Struct.getprop(options, OPTION_APIKEY, NOT_FOUND)

  // True HTTP Basic Auth joins the two credentials, base64-encoded - a single
  // token in the header (the branch below) can never authenticate against
  // an API that actually checks `Authorization: Basic base64(user:pass)`.
  // The password may be empty (RFC 7617): Lob, for one, documents the key as
  // the user with a blank password (`curl -u key:`).
  val basicOpt = Struct.getpath(options, listOf("auth", "basic"))
  if (basicOpt is Boolean && basicOpt) {
    val secret = Struct.getprop(options, OPTION_SECRET, NOT_FOUND)
    val noApikey = apikey == null ||
      (apikey is String && (NOT_FOUND == apikey || "" == apikey))
    val noSecret = secret == null ||
      (secret is String && (NOT_FOUND == secret || "" == secret))

    if (noApikey) {
      headers.remove(name)
    } else {
      var basicPrefix = ""
      val bp = Struct.getpath(options, listOf("auth", "prefix"))
      if (bp is String) {
        basicPrefix = bp
      }
      val b64 = Base64.getEncoder().encodeToString(
        (apikey.toString() + ":" + (if (noSecret) "" else secret.toString())).toByteArray(Charsets.UTF_8))
      // The joined, encoded pair is a wire form neither credential's own
      // registration covers.
      ctx.utility!!.cleanAdd(ctx, b64)
      if ("" == basicPrefix) {
        headers[name] = b64
      } else {
        headers[name] = "$basicPrefix $b64"
      }
    }

    credentialMark(ctx, options, !noApikey)
    return spec
  }

  var skip = false
  if (apikey == null) {
    skip = true
  } else if (apikey is String && (NOT_FOUND == apikey || "" == apikey)) {
    skip = true
  }

  if (skip) {
    headers.remove(name)
  } else {
    var authPrefix = ""
    val ap = Struct.getpath(options, listOf("auth", "prefix"))
    if (ap is String) {
      authPrefix = ap
    }
    val apikeyVal = if (apikey is String) apikey else ""
    // Empty prefix (raw apiKey credential) must not add a leading space.
    if ("" == authPrefix) {
      headers[name] = apikeyVal
    } else {
      headers[name] = "$authPrefix $apikeyVal"
    }
  }

  credentialMark(ctx, options, !skip)
  return spec
}
