// Generated instance test for the iframe_instance entity.

#include "ctest.h"

int main(void) {
  BluefinPayconexSDK* sdk = test_sdk(NULL, NULL);
  CHECK(sdk != NULL, "sdk constructed");

  Entity* e = bluefinpayconex_iframe_instance(sdk, NULL);
  CHECK(e != NULL, "entity instance");
  CHECK_STR_EQ(e->vt->get_name(e), "iframe_instance", "entity get_name");

  if (!v_is_noval(getp(getp(shared_config(), "feature"), "validate"))) {
    PNError* verr = NULL;
    Entity* ve = bluefinpayconex_iframe_instance(test_sdk(NULL, cmap(1, "feature",
      cmap(1, "validate", cmap(1, "active", v_bool(true))))), NULL);
    ve->vt->load(ve, cmap(3, "account_id", v_num(1), "id", v_str("x"), "payment_iframe_id", v_str("x")), NULL, &verr);
    CHECK(NULL != verr && 0 == strcmp(verr->code, "validate_failed"),
      "an invalid request fails with validate_failed");
  }

  {
    BluefinPayconexSDK* rsdk = test_sdk(NULL, NULL);
    Entity* onent = bluefinpayconex_iframe_instance(rsdk, cmap(2, "account_id", v_str("route101"), "payment_iframe_id", v_str("route102")));
    PNError* oerr = NULL;
    CHECK(onent == onent->vt->create(onent, voxgig_new_map(), NULL, &oerr) && NULL == oerr,
      "create takes its route parameters from the entity");
    Entity* indata = bluefinpayconex_iframe_instance(rsdk, NULL);
    PNError* derr = NULL;
    CHECK(indata == indata->vt->create(indata, cmap(2, "account_id", v_str("route101"), "payment_iframe_id", v_str("route102")), NULL, &derr) && NULL == derr,
      "create takes its route parameters from the data");
    BluefinPayconexSDK* dsdk = test_sdk(NULL, cmap(1, "params", cmap(2, "account_id", v_str("route101"), "payment_iframe_id", v_str("route102"))));
    Entity* byopt = bluefinpayconex_iframe_instance(dsdk, NULL);
    PNError* perr = NULL;
    CHECK(byopt == byopt->vt->create(byopt, voxgig_new_map(), NULL, &perr) && NULL == perr,
      "create takes its route parameters from the params option");
  }

  {
    BluefinPayconexSDK* xsdk = test_sdk(NULL, cmap(1, "params", cmap(2, "account_id", v_str("route101"), "payment_iframe_id", v_str("route102"))));
    PNError* xerr = NULL;
    voxgig_value* fetchdef = sdk_prepare(xsdk, cmap(2, "path", v_str("/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/init"),
      "method", v_str("GET")), &xerr);
    const char* url = NULL == xerr ? get_str(fetchdef, "url") : NULL;
    CHECK(NULL != url && NULL != strstr(url, "route101") && NULL != strstr(url, "route102"), "direct takes its route parameters from the params option");
  }

  TEST_SUMMARY("iframe_instance_entity");
}
