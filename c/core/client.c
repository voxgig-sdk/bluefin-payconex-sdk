// BluefinPayconexSDK client (generated — mirrors the rust Main fragment).

#include "api.h"

#include <ctype.h>
#include <stdio.h>   // snprintf
#include <stdlib.h>
#include <string.h>

BluefinPayconexSDK* bluefinpayconex_sdk_new(voxgig_value* options) {
  BluefinPayconexSDK* sdk = (BluefinPayconexSDK*)calloc(1, sizeof(BluefinPayconexSDK));
  sdk->mode = strdup("live");
  sdk->options = voxgig_new_undef();
  sdk->utility = utility_new();
  sdk->features = NULL;
  sdk->features_len = 0;
  sdk->features_cap = 0;
  sdk->rootctx = NULL;

  /* The process-wide config (sdkgen rung L2): read-only on the request path,
   * so every client shares one rather than rebuilding it. */
  voxgig_value* config = shared_config();

  CtxSpec cs;
  memset(&cs, 0, sizeof(cs));
  cs.client = sdk;
  cs.utility = sdk->utility;
  cs.config = config;
  cs.options = options ? options : voxgig_new_undef();
  cs.shared = voxgig_new_map();
  Context* rootctx = make_context_util(cs, NULL);

  voxgig_value* opts = make_options_util(rootctx);
  sdk->options = v_share(opts);

  voxgig_value* testactive;
  {
    const char* keys[4] = {"feature", "test", "active", NULL};
    testactive = getpath_c(opts, keys);
  }
  if (voxgig_is_bool(testactive) && voxgig_as_bool(testactive)) {
    free(sdk->mode);
    sdk->mode = strdup("test");
  }

  rootctx->options = v_share(opts);
  sdk->rootctx = rootctx;

  // Add features in the resolved order (make_options puts an explicit list
  // order first, else defaults to test-first). Ordering matters: the `test`
  // feature installs the base mock transport and the transport features
  // (retry/cache/netsim/proxy/ratelimit) wrap whatever is current, so `test`
  // must be added before them to sit at the base of the transport chain.
  voxgig_value* feature_opts = to_map(getp(opts, "feature"));
  voxgig_value* feature_order = getpath2(opts, "__derived__", "featureorder");
  if (voxgig_is_map(feature_opts) && v_is_list(feature_order)) {
    voxgig_list* order = voxgig_as_list(feature_order);
    for (size_t i = 0; i < order->len; i++) {
      voxgig_value* fname_v = order->items[i];
      if (!v_is_str(fname_v)) continue;
      const char* fname = voxgig_as_string(fname_v);
      voxgig_value* fopts = getp(feature_opts, fname);
      if (voxgig_is_map(fopts)) {
        bool active = false;
        if (get_bool(fopts, "active", &active) && active) {
          feature_add_util(rootctx, make_feature(fname));
        }
      }
    }
  }

  // Initialize features.
  size_t n = sdk->features_len;
  for (size_t i = 0; i < n; i++) {
    feature_init_util(rootctx, sdk->features[i]);
  }

  feature_hook_util(rootctx, "PostConstruct");

  return sdk;
}

voxgig_value* sdk_prepare(BluefinPayconexSDK* sdk, voxgig_value* fetchargs, PNError** err) {
  *err = NULL;
  Utility* utility = sdk->utility;
  (void)utility;

  fetchargs = voxgig_is_map(fetchargs) ? fetchargs : voxgig_new_map();

  voxgig_value* ctrl = to_map(getp(fetchargs, "ctrl"));
  if (!voxgig_is_map(ctrl)) ctrl = voxgig_new_map();

  CtxSpec cs;
  memset(&cs, 0, sizeof(cs));
  cs.opname = "prepare";
  cs.ctrl = ctrl;
  Context* ctx = make_context_util(cs, sdk_get_root_ctx(sdk));

  voxgig_value* options = v_share(sdk->options);

  const char* path = get_str(fetchargs, "path");
  path = path ? path : "";
  const char* given = get_str(fetchargs, "method");
  if (!given || given[0] == '\0') given = "GET";
  size_t mlen = strlen(given);
  char* upper = (char*)malloc(mlen + 1);
  for (size_t i = 0; i <= mlen; i++) upper[i] = (char)toupper((unsigned char)given[i]);
  voxgig_value* method_v = v_str(upper);
  free(upper);
  const char* method = voxgig_as_string(method_v);

  voxgig_value* allow_method_v = getpath2(options, "allow", "method");
  if (!allow_list_has(allow_method_v, method)) {
    char buf[512];
    snprintf(buf, sizeof(buf),
      "Method \"%s\" not allowed by SDK option allow.method value: \"%s\"", method,
      voxgig_is_string(allow_method_v) ? voxgig_as_string(allow_method_v) : "");
    *err = context_make_error(ctx, "spec_method_allow", buf);
    return NULL;
  }

  voxgig_value* params = to_map(getp(fetchargs, "params"));
  if (!voxgig_is_map(params)) params = voxgig_new_map();
  voxgig_value* query = to_map(getp(fetchargs, "query"));
  if (!voxgig_is_map(query)) query = voxgig_new_map();

  voxgig_value* headers = prepare_headers_util(ctx);

  voxgig_value* specmap = cmap(10,
    "base", getp(options, "base"),
    "prefix", getp(options, "prefix"),
    "suffix", getp(options, "suffix"),
    "path", v_str(path),
    "method", v_str(method),
    "params", params,
    "query", query,
    "headers", headers,
    "body", getp(fetchargs, "body"),
    "step", v_str("start"));
  Spec* spec = spec_new(specmap);
  ctx->spec = spec;

  // Merge user-provided headers.
  voxgig_value* uh = getp(fetchargs, "headers");
  if (voxgig_is_map(uh)) {
    voxgig_map* m = voxgig_as_map(uh);
    for (size_t i = 0; i < m->len; i++) {
      setp(spec->headers, m->entries[i].key, voxgig_retain(m->entries[i].value));
    }
  }

  prepare_auth_util(ctx, err);
  if (*err) return NULL;

  return make_fetch_def_util(ctx, err);
}

static voxgig_value* err_map(const char* msg) {
  return cmap(2, "ok", v_bool(false), "err", v_str(msg));
}

// Is this raw-access op permitted by the SDK's allow.op option?
static bool sdk_op_allowed(BluefinPayconexSDK* sdk, const char* op) {
  return allow_list_has(getpath2(sdk->options, "allow", "op"), op);
}

static voxgig_value* sdk_op_denied(BluefinPayconexSDK* sdk, const char* op) {
  voxgig_value* allow_op = getpath2(sdk->options, "allow", "op");
  const char* allow = voxgig_is_string(allow_op) ? voxgig_as_string(allow_op) : "";
  char msg[512];
  snprintf(msg, sizeof(msg),
    "BluefinPayconexSDK: %s: operation not allowed by"
    " SDK option allow.op value: \"%s\"", op, allow);
  return err_map(msg);
}

// Ungated request path shared by sdk_direct and sdk_graphql, each of which
// checks its own allow.op token first. Static, rather than a flag on
// fetchargs: a caller-supplied marker would let anyone opt straight back out
// of the gate by passing it.
static voxgig_value* sdk_raw_request(
  BluefinPayconexSDK* sdk, voxgig_value* fetchargs, PNError** err) {
  *err = NULL;
  Utility* utility = sdk->utility;

  PNError* perr = NULL;
  voxgig_value* fetchdef = sdk_prepare(sdk, fetchargs, &perr);
  if (perr) {
    return err_map(perr->msg);
  }

  voxgig_value* ctrl = to_map(getp(fetchargs, "ctrl"));
  if (!voxgig_is_map(ctrl)) ctrl = voxgig_new_map();

  CtxSpec cs;
  memset(&cs, 0, sizeof(cs));
  cs.opname = "direct";
  cs.ctrl = ctrl;
  Context* ctx = make_context_util(cs, sdk_get_root_ctx(sdk));

  const char* url = get_str(fetchdef, "url");
  url = url ? url : "";
  PNError* ferr = NULL;
  voxgig_value* fetched = utility_fetch(utility, ctx, url, fetchdef, &ferr);
  if (ferr) {
    return err_map(clean_str(ctx, ferr->msg));
  }

  if (v_is_noval(fetched) || v_is_null(fetched)) {
    return err_map("response: undefined");
  }

  if (voxgig_is_map(fetched)) {
    int64_t status = to_int(getp(fetched, "status"));
    voxgig_value* headers = getp(fetched, "headers");

    voxgig_value* cl = getp(headers, "content-length");
    char clbuf[32];
    clbuf[0] = '\0';
    if (voxgig_is_string(cl)) {
      snprintf(clbuf, sizeof(clbuf), "%s", voxgig_as_string(cl));
    } else if (voxgig_is_number(cl)) {
      snprintf(clbuf, sizeof(clbuf), "%lld", (long long)to_int(cl));
    }
    bool no_body = (status == 204 || status == 304 || strcmp(clbuf, "0") == 0);

    voxgig_value* json_data;
    if (no_body) {
      json_data = voxgig_new_undef();
    } else {
      voxgig_value* jf = getp(fetched, "json");
      json_data = voxgig_is_func(jf) ? call_json(jf) : voxgig_new_undef();
    }

    PNError* body_err = NULL;
    bool unreadable = false;
    if (!no_body && get_bool(fetched, "unreadable", &unreadable) && unreadable) {
      PNError* failed = NULL;
      if (status < 200 || status >= 300) {
        const char* st = get_str(fetched, "statusText");
        char msg[160];
        snprintf(msg, sizeof(msg), "request: %lld: %s", (long long)status, st ? st : "");
        failed = context_make_error(ctx, "request_status", msg);
      }
      body_err = unreadable_body(ctx, status, headers, getp(fetched, "body"),
        getp(fetchdef, "headers"), failed);
    }

    voxgig_value* out = cmap(4,
      "ok", v_bool(NULL == body_err && status >= 200 && status < 300),
      "status", v_num((double)status),
      "headers", v_share(headers),
      "data", json_data);
    if (body_err) {
      setp(out, "err", v_str(clean_str(ctx, body_err->msg)));
    }
    return out;
  }

  return err_map("invalid response type");
}

// Raw endpoint access is operator-controllable, like every entity op.
// Blocking it means denying BOTH the 'direct' and 'graphql' tokens, since
// either one reaches the same endpoint.
voxgig_value* sdk_direct(BluefinPayconexSDK* sdk, voxgig_value* fetchargs, PNError** err) {
  *err = NULL;

  if (!sdk_op_allowed(sdk, "direct")) {
    return sdk_op_denied(sdk, "direct");
  }

  return sdk_raw_request(sdk, fetchargs, err);
}

// Raw GraphQL access: the pressure valve that makes the generated surface's
// deliberate omissions (per-call selection sets, typed filter builders,
// batching, subscriptions) livable — the whole schema stays reachable.
//
// Thin wrapper over the same prepare/fetch path sdk_direct uses, with the one
// thing raw direct cannot do for GraphQL: a GraphQL failure rides HTTP 200 as
// a top-level `errors` array, so status alone would report a failed query as
// ok.
//
// NOTE: like sdk_direct, this bypasses the feature pipeline — no retry,
// ratelimit or paging features apply.
voxgig_value* sdk_graphql(BluefinPayconexSDK* sdk, const char* query,
                          voxgig_value* variables, voxgig_value* ctrl,
                          PNError** err) {
  *err = NULL;

  if (!sdk_op_allowed(sdk, "graphql")) {
    return sdk_op_denied(sdk, "graphql");
  }

  voxgig_value* vars = voxgig_is_map(variables) ? v_share(variables) : voxgig_new_map();
  voxgig_value* ctl = voxgig_is_map(ctrl) ? v_share(ctrl) : voxgig_new_map();

  voxgig_value* fetchargs = cmap(4,
    "method", v_str("POST"),
    "headers", cmap(1, "content-type", v_str(GRAPHQL_CONTENT_TYPE)),
    "body", cmap(2, "query", v_str(query ? query : ""), "variables", vars),
    "ctrl", ctl);

  voxgig_value* res = sdk_raw_request(sdk, fetchargs, err);
  if (*err || !voxgig_is_map(res)) return res;

  // Errors are read BEFORE any status check: a GraphQL parse or validation
  // failure comes back as HTTP 400 carrying the standard { errors: [...] }
  // body, and the raw path represents a non-2xx as ok:false with no err — so
  // returning early on status would discard the server's own diagnostics,
  // which are the only useful part of that response.
  voxgig_value* errors = getp(getp(res, "data"), "errors");

  if (voxgig_is_list(errors) && 0 < voxgig_as_list(errors)->len) {
    voxgig_value* first = voxgig_as_list(errors)->items[0];
    const char* m = get_str(first, "message");
    if (!m || '\0' == m[0]) m = "graphql error";
    char msg[512];
    snprintf(msg, sizeof(msg), "BluefinPayconexSDK: graphql: %s", m);
    setp(res, "ok", v_bool(false));
    setp(res, "err", v_str(msg));
    setp(res, "graphql", v_share(errors));
  }

  return res;
}


// AccountUpdater entity bound to this client.
Entity* bluefinpayconex_account_updater(BluefinPayconexSDK* client, voxgig_value* entopts) {
  return account_updater_entity_new(client, entopts);
}

// AccountUpdaterSchedule entity bound to this client.
Entity* bluefinpayconex_account_updater_schedule(BluefinPayconexSDK* client, voxgig_value* entopts) {
  return account_updater_schedule_entity_new(client, entopts);
}

// AccountUpdaterScheduleWithResult entity bound to this client.
Entity* bluefinpayconex_account_updater_schedule_with_result(BluefinPayconexSDK* client, voxgig_value* entopts) {
  return account_updater_schedule_with_result_entity_new(client, entopts);
}

// AccountUpdaterSubscriptionWithResult entity bound to this client.
Entity* bluefinpayconex_account_updater_subscription_with_result(BluefinPayconexSDK* client, voxgig_value* entopts) {
  return account_updater_subscription_with_result_entity_new(client, entopts);
}

// AccountUpdaterUpdate entity bound to this client.
Entity* bluefinpayconex_account_updater_update(BluefinPayconexSDK* client, voxgig_value* entopts) {
  return account_updater_update_entity_new(client, entopts);
}

// ApiKey entity bound to this client.
Entity* bluefinpayconex_api_key(BluefinPayconexSDK* client, voxgig_value* entopts) {
  return api_key_entity_new(client, entopts);
}

// ApplePayMerchantDetail entity bound to this client.
Entity* bluefinpayconex_apple_pay_merchant_detail(BluefinPayconexSDK* client, voxgig_value* entopts) {
  return apple_pay_merchant_detail_entity_new(client, entopts);
}

// ApplePaySession entity bound to this client.
Entity* bluefinpayconex_apple_pay_session(BluefinPayconexSDK* client, voxgig_value* entopts) {
  return apple_pay_session_entity_new(client, entopts);
}

// DynamicDescriptor entity bound to this client.
Entity* bluefinpayconex_dynamic_descriptor(BluefinPayconexSDK* client, voxgig_value* entopts) {
  return dynamic_descriptor_entity_new(client, entopts);
}

// IFrameCreateInstance entity bound to this client.
Entity* bluefinpayconex_i_frame_create_instance(BluefinPayconexSDK* client, voxgig_value* entopts) {
  return i_frame_create_instance_entity_new(client, entopts);
}

// IFrameInstance entity bound to this client.
Entity* bluefinpayconex_i_frame_instance(BluefinPayconexSDK* client, voxgig_value* entopts) {
  return i_frame_instance_entity_new(client, entopts);
}

// Iframe entity bound to this client.
Entity* bluefinpayconex_iframe(BluefinPayconexSDK* client, voxgig_value* entopts) {
  return iframe_entity_new(client, entopts);
}

// Init entity bound to this client.
Entity* bluefinpayconex_init(BluefinPayconexSDK* client, voxgig_value* entopts) {
  return init_entity_new(client, entopts);
}

// ListApiKeyScopesEntry entity bound to this client.
Entity* bluefinpayconex_list_api_key_scopes_entry(BluefinPayconexSDK* client, voxgig_value* entopts) {
  return list_api_key_scopes_entry_entity_new(client, entopts);
}

// PaymentIframe entity bound to this client.
Entity* bluefinpayconex_payment_iframe(BluefinPayconexSDK* client, voxgig_value* entopts) {
  return payment_iframe_entity_new(client, entopts);
}

// ThreeDSecureAuth entity bound to this client.
Entity* bluefinpayconex_three_d_secure_auth(BluefinPayconexSDK* client, voxgig_value* entopts) {
  return three_d_secure_auth_entity_new(client, entopts);
}

// ThreeDSecureBrowserInit entity bound to this client.
Entity* bluefinpayconex_three_d_secure_browser_init(BluefinPayconexSDK* client, voxgig_value* entopts) {
  return three_d_secure_browser_init_entity_new(client, entopts);
}

// ThreeDSecureStatus entity bound to this client.
Entity* bluefinpayconex_three_d_secure_status(BluefinPayconexSDK* client, voxgig_value* entopts) {
  return three_d_secure_status_entity_new(client, entopts);
}

// TransactionDetail entity bound to this client.
Entity* bluefinpayconex_transaction_detail(BluefinPayconexSDK* client, voxgig_value* entopts) {
  return transaction_detail_entity_new(client, entopts);
}

// Webhook entity bound to this client.
Entity* bluefinpayconex_webhook(BluefinPayconexSDK* client, voxgig_value* entopts) {
  return webhook_entity_new(client, entopts);
}


BluefinPayconexSDK* test_sdk(voxgig_value* testopts, voxgig_value* sdkopts) {
  sdkopts = voxgig_is_map(sdkopts) ? voxgig_clone(sdkopts) : voxgig_new_map();
  testopts = voxgig_is_map(testopts) ? voxgig_clone(testopts) : voxgig_new_map();
  setp(testopts, "active", v_bool(true));

  // set_path mutates sdkopts in place; discard the return (keep the ROOT).
  voxgig_value* path = clist(2, v_str("feature"), v_str("test"));
  voxgig_setpath(sdkopts, path, testopts, NULL);

  BluefinPayconexSDK* sdk = bluefinpayconex_sdk_new(sdkopts);
  free(sdk->mode);
  sdk->mode = strdup("test");
  return sdk;
}
