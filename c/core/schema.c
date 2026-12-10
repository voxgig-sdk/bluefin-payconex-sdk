// BluefinPayconex SDK: generated schemas. Do not edit.
//
// Built from the model: `main.kit.optspec` and each feature's
// `config.options` for the option spec; entity `fields{}.type` for the
// entity specs.

#include "api.h"

static const char OPTSPEC_DATA[] =
  "{\"allow\":{\"method\":\"GET,PUT,POST,PATCH,DELETE,OPTIONS\",\"op\":\"create,update,patch,load,list,remove,command,direct,graphql\"},\"apikey\":\"\",\"auth\":{\"basic\":false,\"in\":\"\",\"name\":\"\",\"prefix\":\"\",\"scheme\":\"\"},\"base\":\"http://localhost:8000\",\"clean\":{\"active\":true,\"hint\":\"0\",\"keys\":\"key,secret,token,refresh,password,passwd,authorization,cookie,credential,signature\",\"mask\":\"[redacted]\",\"min\":\"4\",\"values\":\"\"},\"entity\":{\"`$CHILD`\":{\"`$OPEN`\":true,\"active\":false,\"alias\":{}}},\"extend\":\"`$ANY`\",\"headers\":{\"`$CHILD`\":\"`$STRING`\"},\"maxBuffer\":[\"`$NOF`\",{\"min\":1},\"`$NUMBER`\",\"`$NIL`\"],\"params\":{\"`$CHILD`\":[\"`$NOF`\",{\"min\":1},\"`$STRING`\",\"`$NUMBER`\"]},\"prefix\":\"\",\"secret\":\"\",\"server\":[\"`$NOF`\",{\"min\":1},\"`$STRING`\",{\"`$CHILD`\":\"\"},\"`$NIL`\"],\"suffix\":\"\",\"system\":{\"fetch\":\"`$ANY`\",\"nonce\":[\"`$NOF`\",{\"min\":1},\"`$STRING`\",\"`$NIL`\"],\"now\":[\"`$NOF`\",{\"min\":1},\"`$NUMBER`\",\"`$NIL`\"]},\"test\":{\"active\":false,\"entity\":{\"`$OPEN`\":true}},\"tls\":{\"ca\":\"\",\"fingerprint\":\"\"},\"utility\":{},\"feature\":{\"`$CHILD`\":{\"`$OPEN`\":true,\"active\":[\"`$NOF`\",{\"min\":1},\"`$BOOLEAN`\",\"`$NIL`\"]},\"audit\":[\"`$NOF`\",{\"min\":1},{\"active\":[\"`$NOF`\",{\"min\":1},\"`$BOOLEAN`\",\"`$NIL`\"],\"actor\":[\"`$NOF`\",{\"min\":1},\"`$STRING`\",[\"`$EXACT`\",\"\"],\"`$NIL`\"],\"max\":[\"`$NOF`\",{\"min\":1},\"`$NUMBER`\",\"`$NIL`\"],\"now\":[\"`$NOF`\",{\"min\":1},\"`$FUNCTION`\",\"`$NIL`\"],\"sink\":[\"`$NOF`\",{\"min\":1},\"`$FUNCTION`\",\"`$NIL`\"]},\"`$NIL`\"],\"clienttrack\":[\"`$NOF`\",{\"min\":1},{\"active\":[\"`$NOF`\",{\"min\":1},\"`$BOOLEAN`\",\"`$NIL`\"],\"clientVersion\":[\"`$NOF`\",{\"min\":1},\"`$STRING`\",\"`$NIL`\"],\"clientName\":[\"`$NOF`\",{\"min\":1},\"`$STRING`\",\"`$NIL`\"],\"headers\":[\"`$NOF`\",{\"min\":1},\"`$MAP`\",\"`$NIL`\"],\"idgen\":[\"`$NOF`\",{\"min\":1},\"`$FUNCTION`\",\"`$NIL`\"],\"sessionId\":[\"`$NOF`\",{\"min\":1},\"`$STRING`\",\"`$NIL`\"]},\"`$NIL`\"],\"debug\":[\"`$NOF`\",{\"min\":1},{\"active\":[\"`$NOF`\",{\"min\":1},\"`$BOOLEAN`\",\"`$NIL`\"],\"max\":[\"`$NOF`\",{\"min\":1},\"`$NUMBER`\",\"`$NIL`\"],\"redact\":[\"`$NOF`\",{\"min\":1},\"`$LIST`\",\"`$NIL`\"],\"trace\":[\"`$NOF`\",{\"min\":1},\"`$BOOLEAN`\",\"`$NIL`\"],\"now\":[\"`$NOF`\",{\"min\":1},\"`$FUNCTION`\",\"`$"
  "NIL`\"],\"onEntry\":[\"`$NOF`\",{\"min\":1},\"`$FUNCTION`\",\"`$NIL`\"]},\"`$NIL`\"],\"hmac\":[\"`$NOF`\",{\"min\":1},{\"active\":[\"`$NOF`\",{\"min\":1},\"`$BOOLEAN`\",\"`$NIL`\"]},\"`$NIL`\"],\"idempotency\":[\"`$NOF`\",{\"min\":1},{\"active\":[\"`$NOF`\",{\"min\":1},\"`$BOOLEAN`\",\"`$NIL`\"],\"header\":[\"`$NOF`\",{\"min\":1},\"`$STRING`\",[\"`$EXACT`\",\"\"],\"`$NIL`\"],\"methods\":[\"`$NOF`\",{\"min\":1},\"`$LIST`\",\"`$NIL`\"],\"ops\":[\"`$NOF`\",{\"min\":1},\"`$LIST`\",\"`$NIL`\"],\"keygen\":[\"`$NOF`\",{\"min\":1},\"`$FUNCTION`\",\"`$NIL`\"]},\"`$NIL`\"],\"log\":[\"`$NOF`\",{\"min\":1},{\"active\":[\"`$NOF`\",{\"min\":1},\"`$BOOLEAN`\",\"`$NIL`\"],\"level\":[\"`$NOF`\",{\"min\":1},\"`$STRING`\",\"`$NIL`\"],\"logger\":\"`$ANY`\"},\"`$NIL`\"],\"metrics\":[\"`$NOF`\",{\"min\":1},{\"active\":[\"`$NOF`\",{\"min\":1},\"`$BOOLEAN`\",\"`$NIL`\"],\"now\":[\"`$NOF`\",{\"min\":1},\"`$FUNCTION`\",\"`$NIL`\"],\"sink\":[\"`$NOF`\",{\"min\":1},\"`$FUNCTION`\",\"`$NIL`\"]},\"`$NIL`\"],\"paging\":[\"`$NOF`\",{\"min\":1},{\"active\":[\"`$NOF`\",{\"min\":1},\"`$BOOLEAN`\",\"`$NIL`\"],\"afterVar\":[\"`$NOF`\",{\"min\":1},\"`$STRING`\",[\"`$EXACT`\",\"\"],\"`$NIL`\"],\"cursorParam\":[\"`$NOF`\",{\"min\":1},\"`$STRING`\",[\"`$EXACT`\",\"\"],\"`$NIL`\"],\"firstVar\":[\"`$NOF`\",{\"min\":1},\"`$STRING`\",[\"`$EXACT`\",\"\"],\"`$NIL`\"],\"limitParam\":[\"`$NOF`\",{\"min\":1},\"`$STRING`\",[\"`$EXACT`\",\"\"],\"`$NIL`\"],\"next\":[\"`$NOF`\",{\"min\":1},\"`$STRING`\",[\"`$EXACT`\",\"\"],\"`$NIL`\"],\"pageParam\":[\"`$NOF`\",{\"min\":1},\"`$STRING`\",[\"`$EXACT`\",\"\"],\"`$NIL`\"],\"startPage\":[\"`$NOF`\",{\"min\":1},\"`$NUMBER`\",\"`$NIL`\"],\"limit\":[\"`$NOF`\",{\"min\":1},\"`$NUMBER`\",\"`$NIL`\"],\"ops\":[\"`$NOF`\",{\"min\":1},\"`$LIST`\",\"`$NIL`\"]},\"`$NIL`\"],\"ratelimit\":[\"`$NOF`\",{\"min\":1},{\"active\":[\"`$NOF`\",{\"min\":1},\"`$BOOLEAN`\",\"`$NIL`\"],\"rate\":[\"`$NOF`\",{\"min\":1},\"`$NUMBER`\",\"`$NIL`\"],\"burst\":[\"`$NOF`\",{\"min\":1},\"`$NUMBER`\",\"`$NIL`\"],\"now\":[\"`$NOF`\",{\"min\":1},\"`$FUNCTION`\",\"`$NIL`\"],\"sleep\":[\"`$NOF`\",{\"min\":1},\"`$FUNCTION`\",\"`$NIL`\"]},\"`$NIL`\"],\"retry\":[\"`$NOF`\",{\"min\":1},{\"active\":[\"`$NOF`\",{\"min\":1},\"`$BOOLEAN`\",\"`$NIL`\"],\"factor\":[\"`$NOF`\",{\"min\":1},\"`$NUMBER`\",\"`$NIL`\"],\"maxDelay\":[\"`$NOF`\",{\"min\":1},\"`$NUMBER`\",\"`$NIL`\"],\"minDelay\":[\"`$NOF`\",{\"min\":1"
  "},\"`$NUMBER`\",\"`$NIL`\"],\"retries\":[\"`$NOF`\",{\"min\":1},\"`$NUMBER`\",\"`$NIL`\"],\"statuses\":[\"`$NOF`\",{\"min\":1},\"`$LIST`\",\"`$NIL`\"],\"jitter\":[\"`$NOF`\",{\"min\":1},\"`$BOOLEAN`\",\"`$NIL`\"],\"sleep\":[\"`$NOF`\",{\"min\":1},\"`$FUNCTION`\",\"`$NIL`\"]},\"`$NIL`\"],\"telemetry\":[\"`$NOF`\",{\"min\":1},{\"active\":[\"`$NOF`\",{\"min\":1},\"`$BOOLEAN`\",\"`$NIL`\"],\"exporter\":[\"`$NOF`\",{\"min\":1},\"`$FUNCTION`\",\"`$NIL`\"],\"headers\":[\"`$NOF`\",{\"min\":1},\"`$MAP`\",\"`$NIL`\"],\"idgen\":[\"`$NOF`\",{\"min\":1},\"`$FUNCTION`\",\"`$NIL`\"],\"now\":[\"`$NOF`\",{\"min\":1},\"`$FUNCTION`\",\"`$NIL`\"]},\"`$NIL`\"],\"test\":[\"`$NOF`\",{\"min\":1},{\"active\":[\"`$NOF`\",{\"min\":1},\"`$BOOLEAN`\",\"`$NIL`\"],\"binary\":[\"`$NOF`\",{\"min\":1},\"`$MAP`\",\"`$NIL`\"],\"entity\":[\"`$NOF`\",{\"min\":1},\"`$MAP`\",\"`$NIL`\"],\"net\":[\"`$NOF`\",{\"min\":1},\"`$MAP`\",\"`$NIL`\"]},\"`$NIL`\"],\"timeout\":[\"`$NOF`\",{\"min\":1},{\"active\":[\"`$NOF`\",{\"min\":1},\"`$BOOLEAN`\",\"`$NIL`\"],\"ms\":[\"`$NOF`\",{\"min\":1},\"`$NUMBER`\",\"`$NIL`\"],\"clearTimer\":[\"`$NOF`\",{\"min\":1},\"`$FUNCTION`\",\"`$NIL`\"],\"now\":[\"`$NOF`\",{\"min\":1},\"`$FUNCTION`\",\"`$NIL`\"],\"setTimer\":[\"`$NOF`\",{\"min\":1},\"`$FUNCTION`\",\"`$NIL`\"]},\"`$NIL`\"]}}";

static const char ENTITYSPEC_DATA[] =
  "{}";

voxgig_value* make_optspec(void) {
  return json_parse(OPTSPEC_DATA);
}

voxgig_value* make_entityspec(void) {
  return json_parse(ENTITYSPEC_DATA);
}

// SHARED SPECS, the shape shared_config uses and for the same reasons: the
// spec is read on every client construction and never mutated, so a per-call
// parse would be pure waste. Deliberately never freed: they live for the life
// of the process, like any other program-lifetime singleton.
//
// The returned values are SHARED: treat them as read-only. make_options
// validates AGAINST the spec and writes into the options, never into the spec.
static voxgig_value* shared_optspec_val = NULL;
static voxgig_value* shared_entityspec_val = NULL;

voxgig_value* shared_optspec(void) {
  if (NULL == shared_optspec_val) {
    shared_optspec_val = make_optspec();
  }
  return shared_optspec_val;
}

voxgig_value* shared_entityspec(void) {
  if (NULL == shared_entityspec_val) {
    shared_entityspec_val = make_entityspec();
  }
  return shared_entityspec_val;
}
