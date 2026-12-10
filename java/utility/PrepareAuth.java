package voxgig.bluefinpayconexsdk.utility;

import java.nio.charset.StandardCharsets;
import java.util.Base64;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

import voxgig.bluefinpayconexsdk.core.Context;
import voxgig.bluefinpayconexsdk.core.Spec;
import voxgig.bluefinpayconexsdk.utility.struct.Struct;

final class PrepareAuth {

  private PrepareAuth() {}

  static final String CRED_NAME = "authorization";
  static final String OPTION_APIKEY = "apikey";
  static final String OPTION_SECRET = "secret";
  static final String NOT_FOUND = "__NOTFOUND__";

  // The client's auth.name option, when set, replaces the name the API declares.
  static String authName(Map<String, Object> options) {
    Object name = Struct.getpath(options, List.of("auth", "name"));
    return name instanceof String && !"".equals(name)
        ? ((String) name).toLowerCase(java.util.Locale.ROOT) : CRED_NAME;
  }

  // A header the caller set under the scheme's name in another case is not
  // cleared, and goes out.
  static boolean ownSpelled(Map<String, Object> headers, Map<String, Object> options) {
    String declared = authName(options);
    if (null != headers) {
      for (String key : headers.keySet()) {
        String lower = String.valueOf(key).toLowerCase(java.util.Locale.ROOT);
        if (lower.equals(CRED_NAME) || lower.equals(declared)) {
          return true;
        }
      }
    }
    return false;
  }

  // Whether a credential went onto this request under the scheme's name, kept on
  // the call's context for the error a 401 or 403 becomes. None where the secrets
  // feature places the credential, later and perhaps on another thread.
  static void credentialMark(Context ctx, Map<String, Object> options, boolean sent) {
    if (null == ctx.out || MakeOptions.secretsActive(options)) {
      return;
    }
    if (!sent && null != ctx.spec && ownSpelled(ctx.spec.headers, options)) {
      return;
    }
    Map<String, Object> mark = new LinkedHashMap<>();
    mark.put("sent", sent);
    if (!sent) {
      Object needs = Struct.getpath(options, List.of("__derived__", "scheme", "needs"));
      if (!(needs instanceof List)) {
        needs = null == ctx.config ? null : ctx.config.get("needs");
      }
      List<Object> listed = needs instanceof List ? new ArrayList<Object>((List<?>) needs) : new ArrayList<Object>();
      List<Object> unset = new ArrayList<>();
      for (Object need : listed) {
        Object value = options.get(String.valueOf(need));
        if (!(value instanceof String) || ((String) value).isEmpty()) {
          unset.add(need);
        }
      }
      mark.put("off", options.get("auth") == null);
      mark.put("needs", listed);
      mark.put("unset", unset);
    }
    ctx.out.put("credential", mark);
  }

  static Spec prepareAuth(Context ctx) {
    Spec spec = ctx.spec;
    if (spec == null) {
      throw ctx.makeError("auth_no_spec",
          "Expected context spec property to be defined.");
    }

    Map<String, Object> headers = spec.headers;
    Map<String, Object> options = ctx.client.optionsMap();

    // A call passing the credential header as an argument its operation
    // declares sends that value, under the declared or the run-time name.
    String declared = authName(options);
    boolean own = false;
    for (Param.CallArg arg : Param.callArgs(ctx, "header")) {
      String wire = arg.wire().toLowerCase(java.util.Locale.ROOT);
      if (arg.val() != null && (wire.equals(CRED_NAME) || wire.equals(declared))) {
        // A redirect to another origin drops what the registry knows.
        ctx.utility.cleanAdd.apply(ctx, Struct.stringify(arg.val()));
        own = true;
      }
    }
    if (own) {
      credentialMark(ctx, options, true);
      return spec;
    }

    // Public APIs that need no auth omit the options.auth block entirely.
    if (options.get("auth") == null) {
      headers.remove(CRED_NAME);
      credentialMark(ctx, options, false);
      return spec;
    }

    // The hmac feature writes a signing scheme's credential on each attempt.
    if ("hmac".equals(Struct.getpath(options, List.of("__derived__", "scheme", "kind")))) {
      headers.remove(CRED_NAME);
      return spec;
    }

    String name = authName(options);

    // A credential left under the declared name would travel beside the renamed one.
    if (!name.equals(CRED_NAME)) {
      headers.remove(CRED_NAME);
    }

    Object apikey = Struct.getprop(options, OPTION_APIKEY, NOT_FOUND);

    // True HTTP Basic Auth joins the two credentials, base64-encoded - a single
    // token in the header (the branch below) can never authenticate against
    // an API that actually checks `Authorization: Basic base64(user:pass)`.
    // The password may be empty (RFC 7617): Lob, for one, documents the key as
    // the user with a blank password (`curl -u key:`).
    if (Boolean.TRUE.equals(Struct.getpath(options, List.of("auth", "basic")))) {
      Object secret = Struct.getprop(options, OPTION_SECRET, NOT_FOUND);
      boolean noApikey = !(apikey instanceof String)
          || NOT_FOUND.equals(apikey) || "".equals(apikey);
      boolean noSecret = !(secret instanceof String)
          || NOT_FOUND.equals(secret) || "".equals(secret);

      if (noApikey) {
        headers.remove(name);
      }
      else {
        String basicPrefix = "";
        Object bp = Struct.getpath(options, List.of("auth", "prefix"));
        if (bp instanceof String) {
          basicPrefix = (String) bp;
        }
        String b64 = Base64.getEncoder().encodeToString(
            ((String) apikey + ":" + (noSecret ? "" : (String) secret)).getBytes(StandardCharsets.UTF_8));
        // The joined, encoded pair is a wire form neither credential's own
        // registration covers.
        ctx.utility.cleanAdd.apply(ctx, b64);
        if ("".equals(basicPrefix)) {
          headers.put(name, b64);
        }
        else {
          headers.put(name, basicPrefix + " " + b64);
        }
      }

      credentialMark(ctx, options, !noApikey);
      return spec;
    }

    boolean skip = false;
    if (apikey == null) {
      skip = true;
    }
    else if (apikey instanceof String
        && (NOT_FOUND.equals(apikey) || "".equals(apikey))) {
      skip = true;
    }

    if (skip) {
      headers.remove(name);
    }
    else {
      String authPrefix = "";
      Object ap = Struct.getpath(options, List.of("auth", "prefix"));
      if (ap instanceof String) {
        authPrefix = (String) ap;
      }
      String apikeyVal = apikey instanceof String ? (String) apikey : "";
      // Empty prefix (raw apiKey credential) must not add a leading space.
      if ("".equals(authPrefix)) {
        headers.put(name, apikeyVal);
      }
      else {
        headers.put(name, authPrefix + " " + apikeyVal);
      }
    }

    credentialMark(ctx, options, !skip);
    return spec;
  }
}
