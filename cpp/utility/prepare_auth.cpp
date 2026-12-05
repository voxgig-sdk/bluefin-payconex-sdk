// prepare_auth utility - WHERE THE CREDENTIAL GOES.
//
// GENERATED, not templated: header, query or cookie, and under what name,
// is a fact about THIS API, and tm/ can only hold one answer.
//
// Do not hand-edit: change the model's security scheme (or
// main.kit.config.auth) and regenerate.

#include "prepare_auth.hpp"

#include <algorithm>
#include <string>

#include "clean.hpp"
#include "param.hpp"
#include "../core/sdk.hpp"

namespace sdk {
namespace util {

namespace {

// Whether the call passes a value for a header argument its point declares
// under either lower-cased name, registering each such value: a redirect to
// another origin drops what the registry knows.
bool callCredential(CtxPtr ctx, const std::string& a, const std::string& b) {
  bool own = false;
  for (const auto& arg : callArgs(ctx, "header")) {
    if (is_nullish(arg.val)) continue;
    std::string wire = arg.wire;
    for (auto& c : wire) c = ('A' <= c && c <= 'Z') ? static_cast<char>(c - 'A' + 'a') : c;
    if (wire != a && wire != b) continue;
    cleanAdd(ctx, Value(Struct::stringify(arg.val)));
    own = true;
  }
  return own;
}

}  // namespace

SpecPtr prepareAuth(CtxPtr ctx) {
  SpecPtr spec = ctx->spec;
  if (!spec) throw ctx->makeError("auth_no_spec", "Expected context spec property to be defined.");

  static const std::string CRED_NAME = "authorization";
  static const std::string NOT_FOUND = "__NOTFOUND__";

  Value headers = spec->headers;
  Value options = ctx->client->optionsMap();

  // A call passing the credential header as an argument its operation
  // declares sends that value, under the declared or the run-time name.
  std::string declared = as_str(Struct::getpath(options, {"auth", "name"}));
  std::transform(declared.begin(), declared.end(), declared.begin(),
    [](char c) { return ('A' <= c && c <= 'Z') ? static_cast<char>(c - 'A' + 'a') : c; });
  if (callCredential(ctx, CRED_NAME, declared.empty() ? CRED_NAME : declared)) return spec;

  // Public APIs that need no auth omit the options.auth block entirely, and
  // `auth: null` is the documented way to suppress a credential outright.
  if (is_nullish(getp(options, "auth"))) {
    map_remove(headers, CRED_NAME);
    return spec;
  }

  // A signing scheme places no credential: the hmac feature signs each attempt.
  if ("hmac" == as_str(Struct::getpath(options, {"__derived__", "scheme", "kind"}))) {
    map_remove(headers, CRED_NAME);
    return spec;
  }

  // The client's auth.name option, when set, replaces the name the API declares.
  std::string name = as_str(Struct::getpath(options, {"auth", "name"}));
  if (name.empty()) {
    name = CRED_NAME;
  } else {
    // ASCII rules, as a field name is ASCII: std::tolower follows the C locale.
    std::transform(name.begin(), name.end(), name.begin(),
      [](char c) { return ('A' <= c && c <= 'Z') ? static_cast<char>(c - 'A' + 'a') : c; });
  }

  // A credential left under the declared name would travel beside the renamed one.
  if (name != CRED_NAME) {
    map_remove(headers, CRED_NAME);
  }

  Value apikey = getp(options, "apikey", Value(NOT_FOUND));

  bool skip = false;
  if (is_nullish(apikey)) {
    skip = true;
  } else if (apikey.is_string() && (apikey.as_string() == NOT_FOUND || apikey.as_string().empty())) {
    skip = true;
  }

  // True HTTP Basic Auth joins the two credentials, base64-encoded - a single
  // token in the header (the branch below) can never authenticate against
  // an API that actually checks `Authorization: Basic base64(user:pass)`.
  // The password may be empty (RFC 7617): Lob, for one, documents the key as
  // the user with a blank password (`curl -u key:`).
  if (is_true(Struct::getpath(options, {"auth", "basic"}))) {
    Value secret = getp(options, "secret", Value(NOT_FOUND));

    bool noSecret = false;
    if (is_nullish(secret)) {
      noSecret = true;
    } else if (secret.is_string() && (secret.as_string() == NOT_FOUND || secret.as_string().empty())) {
      noSecret = true;
    }

    if (skip) {
      map_remove(headers, name);
    } else {
      std::string authPrefix = as_str(Struct::getpath(options, {"auth", "prefix"}));
      std::string b64 = cleanBase64(
        (apikey.is_string() ? apikey.as_string() : "") + ":" +
        (!noSecret && secret.is_string() ? secret.as_string() : ""));
      // The joined, encoded pair is a wire form neither credential's own
      // registration covers.
      ctx->utility->cleanAdd(ctx, Value(b64));
      if (authPrefix.empty()) {
        map_put(headers, name, Value(b64));
      } else {
        map_put(headers, name, Value(authPrefix + " " + b64));
      }
    }

    return spec;
  }

  if (skip) {
    map_remove(headers, name);
  } else {
    std::string authPrefix = as_str(Struct::getpath(options, {"auth", "prefix"}));
    std::string apikeyVal = apikey.is_string() ? apikey.as_string() : "";
    // A raw credential (empty prefix, e.g. an apiKey scheme) must go in
    // as-is; only a non-empty prefix (Bearer/Basic/OAuth) is space-joined.
    if (authPrefix.empty()) {
      map_put(headers, name, Value(apikeyVal));
    } else {
      map_put(headers, name, Value(authPrefix + " " + apikeyVal));
    }
  }

  return spec;
}

}  // namespace util
}  // namespace sdk
