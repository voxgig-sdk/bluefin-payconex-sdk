// Generated instance test for the iframe entity.

#include "ctest.h"

int main(void) {
  BluefinPayconexSDK* sdk = test_sdk(NULL, NULL);
  CHECK(sdk != NULL, "sdk constructed");

  Entity* e = bluefinpayconex_iframe(sdk, NULL);
  CHECK(e != NULL, "entity instance");
  CHECK_STR_EQ(e->vt->get_name(e), "iframe", "entity get_name");

  if (!v_is_noval(getp(getp(shared_config(), "feature"), "validate"))) {
    PNError* verr = NULL;
    Entity* ve = bluefinpayconex_iframe(test_sdk(NULL, cmap(1, "feature",
      cmap(1, "validate", cmap(1, "active", v_bool(true))))), NULL);
    ve->vt->list(ve, cmap(1, "account_id", v_num(1)), NULL, &verr);
    CHECK(NULL != verr && 0 == strcmp(verr->code, "validate_failed"),
      "an invalid request fails with validate_failed");
  }

  {
    BluefinPayconexSDK* rsdk = test_sdk(NULL, NULL);
    Entity* onent = bluefinpayconex_iframe(rsdk, cmap(1, "account_id", v_str("route101")));
    PNError* oerr = NULL;
    CHECK(onent == onent->vt->create(onent, voxgig_new_map(), NULL, &oerr) && NULL == oerr,
      "create takes its route parameters from the entity");
    Entity* indata = bluefinpayconex_iframe(rsdk, NULL);
    PNError* derr = NULL;
    CHECK(indata == indata->vt->create(indata, cmap(1, "account_id", v_str("route101")), NULL, &derr) && NULL == derr,
      "create takes its route parameters from the data");
    BluefinPayconexSDK* dsdk = test_sdk(NULL, cmap(1, "params", cmap(1, "account_id", v_str("route101"))));
    Entity* byopt = bluefinpayconex_iframe(dsdk, NULL);
    PNError* perr = NULL;
    CHECK(byopt == byopt->vt->create(byopt, voxgig_new_map(), NULL, &perr) && NULL == perr,
      "create takes its route parameters from the params option");
  }

  {
    BluefinPayconexSDK* xsdk = test_sdk(NULL, cmap(1, "params", cmap(1, "account_id", v_str("route101"))));
    PNError* xerr = NULL;
    voxgig_value* fetchdef = sdk_prepare(xsdk, cmap(2, "path", v_str("/api/v4/accounts/{accountId}/payment-iframe"),
      "method", v_str("GET")), &xerr);
    const char* url = NULL == xerr ? get_str(fetchdef, "url") : NULL;
    CHECK(NULL != url && NULL != strstr(url, "route101"), "direct takes its route parameters from the params option");
  }

  TEST_SUMMARY("iframe_entity");
}
