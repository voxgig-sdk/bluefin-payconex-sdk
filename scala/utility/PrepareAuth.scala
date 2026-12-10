package voxgig.bluefinpayconexsdk.utility

import java.nio.charset.StandardCharsets
import java.util.Base64

import voxgig.bluefinpayconexsdk.core.{Context, Spec}
import voxgig.bluefinpayconexsdk.utility.struct.Struct

// Places the credential as the `authorization` request header.
// GENERATED from the API's security scheme (main.kit.info.security:
// in: header, name: authorization, http basic).
object PrepareAuth {
  val CRED_NAME = "authorization"
  val OPTION_APIKEY = "apikey"
  val OPTION_SECRET = "secret"
  val NOT_FOUND = "__NOTFOUND__"

  // The client's auth.name option, when set, replaces the name the API declares.
  private def authName(options: Object): String =
    Struct.getpath(options, java.util.List.of("auth", "name")) match {
      case s: String if "" != s => s.toLowerCase(java.util.Locale.ROOT)
      case _ => CRED_NAME
    }

  // A header the caller set under the scheme's name in another case is not
  // cleared, and goes out.
  private def ownSpelled(headers: java.util.Map[String, Object], options: Object): Boolean = {
    val declared = authName(options)
    val named = Set(CRED_NAME.toLowerCase(java.util.Locale.ROOT), declared)
    headers != null && headers.keySet.toArray.exists(key =>
      named.contains(String.valueOf(key).toLowerCase(java.util.Locale.ROOT)))
  }

  // Whether a credential went onto this request under the scheme's name, kept on
  // the call's context for the error a 401 or 403 becomes. None where the secrets
  // feature places the credential, later and perhaps on another thread.
  private def credentialMark(ctx: Context, options: java.util.Map[String, Object], sent: Boolean): Unit = {
    if (ctx.out == null || MakeOptions.secretsActive(options)) return
    if (!sent && ctx.spec != null && ownSpelled(ctx.spec.headers, options)) return
    val mark = new java.util.LinkedHashMap[String, Object]()
    mark.put("sent", java.lang.Boolean.valueOf(sent))
    if (!sent) {
      val needs = Struct.getpath(options, java.util.List.of("__derived__", "scheme", "needs")) match {
        case l: java.util.List[?] => l
        case _ => if (ctx.config == null) null else ctx.config.get("needs") match {
          case l: java.util.List[?] => l
          case _ => null
        }
      }
      val copy = new java.util.ArrayList[Object]()
      if (needs != null) needs.toArray.foreach(one => copy.add(one))
      val unset = new java.util.ArrayList[Object]()
      copy.forEach(one => options.get(String.valueOf(one)) match {
        case value: String if value.nonEmpty => ()
        case _ => { unset.add(one); () }
      })
      mark.put("off", java.lang.Boolean.valueOf(options.get("auth") == null))
      mark.put("needs", copy)
      mark.put("unset", unset)
    }
    ctx.out.put("credential", mark)
  }

  def prepareAuth(ctx: Context): Spec = {
    val spec = ctx.spec
    if (spec == null) throw ctx.makeError("auth_no_spec", "Expected context spec property to be defined.")

    val headers = spec.headers
    val options = ctx.client.optionsMap()

    // A call passing the credential header as an argument its operation
    // declares sends that value, under the declared or the run-time name.
    val declared = authName(options)
    val own = Param.callArgs(ctx, "header").filter { case (_, wire, v) =>
        v != null && { val w = wire.toLowerCase(java.util.Locale.ROOT)
          w == CRED_NAME.toLowerCase(java.util.Locale.ROOT) || w == declared } }
    if (own.nonEmpty) {
      // A redirect to another origin drops what the registry knows.
      if (ctx.utility != null && ctx.utility.cleanAdd != null) {
        own.foreach { case (_, _, v) => ctx.utility.cleanAdd(ctx, Struct.stringify(v)) }
      }
      credentialMark(ctx, options, true)
      return spec
    }

    // Public APIs that need no auth omit the options.auth block entirely.
    if (options.get("auth") == null) {
      headers.remove(CRED_NAME)
      credentialMark(ctx, options, false)
      return spec
    }

    if ("hmac" == Struct.getpath(options, java.util.List.of("__derived__", "scheme", "kind"))) {
      headers.remove(CRED_NAME)
      return spec
    }

    val name = authName(options)

    // A credential left under the declared name would travel beside the renamed one.
    if (name != CRED_NAME) {
      headers.remove(CRED_NAME)
    }

    val apikey = Struct.getprop(options, OPTION_APIKEY, NOT_FOUND)

    // True HTTP Basic Auth joins the two credentials, base64-encoded - a single
    // token in the header (the branch below) can never authenticate against
    // an API that actually checks `Authorization: Basic base64(user:pass)`.
    // The password may be empty (RFC 7617): Lob, for one, documents the key as
    // the user with a blank password (`curl -u key:`).
    if (java.lang.Boolean.TRUE == Struct.getpath(options, java.util.List.of("auth", "basic"))) {
      val secret = Struct.getprop(options, OPTION_SECRET, NOT_FOUND)
      val noApikey = apikey == null || (apikey match { case s: String => NOT_FOUND == s || "" == s; case _ => false })
      val noSecret = secret == null || (secret match { case s: String => NOT_FOUND == s || "" == s; case _ => false })

      if (noApikey) {
        headers.remove(name)
      } else {
        var basicPrefix = ""
        Struct.getpath(options, java.util.List.of("auth", "prefix")) match { case s: String => basicPrefix = s; case _ => }
        val b64 = Base64.getEncoder.encodeToString(
          ((apikey match { case s: String => s; case _ => "" }) + ":" +
            (if (noSecret) "" else secret match { case s: String => s; case _ => "" })).getBytes(StandardCharsets.UTF_8))
        // The joined, encoded pair is a wire form neither credential's own
        // registration covers.
        if (ctx.utility != null && ctx.utility.cleanAdd != null) ctx.utility.cleanAdd(ctx, b64)
        if ("" == basicPrefix) headers.put(name, b64)
        else headers.put(name, basicPrefix + " " + b64)
      }

      credentialMark(ctx, options, !noApikey)
      return spec
    }

    var skip = false
    if (apikey == null) skip = true
    else apikey match {
      case s: String if NOT_FOUND == s || "" == s => skip = true
      case _ =>
    }

    if (skip) {
      headers.remove(name)
    } else {
      var authPrefix = ""
      Struct.getpath(options, java.util.List.of("auth", "prefix")) match { case s: String => authPrefix = s; case _ => }
      val apikeyVal = apikey match { case s: String => s; case _ => "" }
      // A raw credential (empty prefix, e.g. an apiKey scheme) must go in
      // as-is; only a non-empty prefix (Bearer/Basic/OAuth) is space-joined.
      if ("" == authPrefix) headers.put(name, apikeyVal)
      else headers.put(name, authPrefix + " " + apikeyVal)
    }

    credentialMark(ctx, options, !skip)
    spec
  }
}
