// BluefinPayconex SDK public API (generated).

#ifndef BLUEFINPAYCONEX_API_H
#define BLUEFINPAYCONEX_API_H

#include "sdk.h"

// Account entity.
Entity* account_entity_new(BluefinPayconexSDK* client, voxgig_value* entopts);
Entity* bluefinpayconex_account(BluefinPayconexSDK* client, voxgig_value* entopts);
voxgig_value* account_stream(Entity* e, const char* action, voxgig_value* args, voxgig_value* callopts, PNError** err);
// AccountUpdaterScheduleWithResult entity.
Entity* account_updater_schedule_with_result_entity_new(BluefinPayconexSDK* client, voxgig_value* entopts);
Entity* bluefinpayconex_account_updater_schedule_with_result(BluefinPayconexSDK* client, voxgig_value* entopts);
voxgig_value* account_updater_schedule_with_result_stream(Entity* e, const char* action, voxgig_value* args, voxgig_value* callopts, PNError** err);
// AccountUpdaterSubscriptionWithResult entity.
Entity* account_updater_subscription_with_result_entity_new(BluefinPayconexSDK* client, voxgig_value* entopts);
Entity* bluefinpayconex_account_updater_subscription_with_result(BluefinPayconexSDK* client, voxgig_value* entopts);
voxgig_value* account_updater_subscription_with_result_stream(Entity* e, const char* action, voxgig_value* args, voxgig_value* callopts, PNError** err);
// AccountUpdaterUpdate entity.
Entity* account_updater_update_entity_new(BluefinPayconexSDK* client, voxgig_value* entopts);
Entity* bluefinpayconex_account_updater_update(BluefinPayconexSDK* client, voxgig_value* entopts);
voxgig_value* account_updater_update_stream(Entity* e, const char* action, voxgig_value* args, voxgig_value* callopts, PNError** err);
// ApiKey entity.
Entity* api_key_entity_new(BluefinPayconexSDK* client, voxgig_value* entopts);
Entity* bluefinpayconex_api_key(BluefinPayconexSDK* client, voxgig_value* entopts);
voxgig_value* api_key_stream(Entity* e, const char* action, voxgig_value* args, voxgig_value* callopts, PNError** err);
// ApiKeyScope entity.
Entity* api_key_scope_entity_new(BluefinPayconexSDK* client, voxgig_value* entopts);
Entity* bluefinpayconex_api_key_scope(BluefinPayconexSDK* client, voxgig_value* entopts);
voxgig_value* api_key_scope_stream(Entity* e, const char* action, voxgig_value* args, voxgig_value* callopts, PNError** err);
// ApplePayMerchantDetail entity.
Entity* apple_pay_merchant_detail_entity_new(BluefinPayconexSDK* client, voxgig_value* entopts);
Entity* bluefinpayconex_apple_pay_merchant_detail(BluefinPayconexSDK* client, voxgig_value* entopts);
voxgig_value* apple_pay_merchant_detail_stream(Entity* e, const char* action, voxgig_value* args, voxgig_value* callopts, PNError** err);
// ApplePaySession entity.
Entity* apple_pay_session_entity_new(BluefinPayconexSDK* client, voxgig_value* entopts);
Entity* bluefinpayconex_apple_pay_session(BluefinPayconexSDK* client, voxgig_value* entopts);
voxgig_value* apple_pay_session_stream(Entity* e, const char* action, voxgig_value* args, voxgig_value* callopts, PNError** err);
// DynamicDescriptor entity.
Entity* dynamic_descriptor_entity_new(BluefinPayconexSDK* client, voxgig_value* entopts);
Entity* bluefinpayconex_dynamic_descriptor(BluefinPayconexSDK* client, voxgig_value* entopts);
voxgig_value* dynamic_descriptor_stream(Entity* e, const char* action, voxgig_value* args, voxgig_value* callopts, PNError** err);
// Iframe entity.
Entity* iframe_entity_new(BluefinPayconexSDK* client, voxgig_value* entopts);
Entity* bluefinpayconex_iframe(BluefinPayconexSDK* client, voxgig_value* entopts);
voxgig_value* iframe_stream(Entity* e, const char* action, voxgig_value* args, voxgig_value* callopts, PNError** err);
// IframeInstance entity.
Entity* iframe_instance_entity_new(BluefinPayconexSDK* client, voxgig_value* entopts);
Entity* bluefinpayconex_iframe_instance(BluefinPayconexSDK* client, voxgig_value* entopts);
voxgig_value* iframe_instance_stream(Entity* e, const char* action, voxgig_value* args, voxgig_value* callopts, PNError** err);
// N3D entity.
Entity* n3_d_entity_new(BluefinPayconexSDK* client, voxgig_value* entopts);
Entity* bluefinpayconex_n3_d(BluefinPayconexSDK* client, voxgig_value* entopts);
voxgig_value* n3_d_stream(Entity* e, const char* action, voxgig_value* args, voxgig_value* callopts, PNError** err);
// Record entity.
Entity* record_entity_new(BluefinPayconexSDK* client, voxgig_value* entopts);
Entity* bluefinpayconex_record(BluefinPayconexSDK* client, voxgig_value* entopts);
voxgig_value* record_stream(Entity* e, const char* action, voxgig_value* args, voxgig_value* callopts, PNError** err);
// Subscription entity.
Entity* subscription_entity_new(BluefinPayconexSDK* client, voxgig_value* entopts);
Entity* bluefinpayconex_subscription(BluefinPayconexSDK* client, voxgig_value* entopts);
voxgig_value* subscription_stream(Entity* e, const char* action, voxgig_value* args, voxgig_value* callopts, PNError** err);
// ThreeDSecureBrowserAuthenticate entity.
Entity* three_d_secure_browser_authenticate_entity_new(BluefinPayconexSDK* client, voxgig_value* entopts);
Entity* bluefinpayconex_three_d_secure_browser_authenticate(BluefinPayconexSDK* client, voxgig_value* entopts);
voxgig_value* three_d_secure_browser_authenticate_stream(Entity* e, const char* action, voxgig_value* args, voxgig_value* callopts, PNError** err);
// ThreeDSecureBrowserInit entity.
Entity* three_d_secure_browser_init_entity_new(BluefinPayconexSDK* client, voxgig_value* entopts);
Entity* bluefinpayconex_three_d_secure_browser_init(BluefinPayconexSDK* client, voxgig_value* entopts);
voxgig_value* three_d_secure_browser_init_stream(Entity* e, const char* action, voxgig_value* args, voxgig_value* callopts, PNError** err);
// TransactionDetail entity.
Entity* transaction_detail_entity_new(BluefinPayconexSDK* client, voxgig_value* entopts);
Entity* bluefinpayconex_transaction_detail(BluefinPayconexSDK* client, voxgig_value* entopts);
voxgig_value* transaction_detail_stream(Entity* e, const char* action, voxgig_value* args, voxgig_value* callopts, PNError** err);
// TransactionMeta entity.
Entity* transaction_meta_entity_new(BluefinPayconexSDK* client, voxgig_value* entopts);
Entity* bluefinpayconex_transaction_meta(BluefinPayconexSDK* client, voxgig_value* entopts);
voxgig_value* transaction_meta_stream(Entity* e, const char* action, voxgig_value* args, voxgig_value* callopts, PNError** err);
// Webhook entity.
Entity* webhook_entity_new(BluefinPayconexSDK* client, voxgig_value* entopts);
Entity* bluefinpayconex_webhook(BluefinPayconexSDK* client, voxgig_value* entopts);
voxgig_value* webhook_stream(Entity* e, const char* action, voxgig_value* args, voxgig_value* callopts, PNError** err);

// The entity named `name` bound to this client, NULL when there is none.
Entity* sdk_entity(BluefinPayconexSDK* client, const char* name, voxgig_value* entopts);

#endif // BLUEFINPAYCONEX_API_H
