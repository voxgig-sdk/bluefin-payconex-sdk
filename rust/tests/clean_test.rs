// Generated canary sweep (see TestClean_rust): no credential leaves the
// SDK in any form, and the sweep can see one when clean is switched off.

#![allow(dead_code, unused_imports)]

use std::cell::RefCell;
use std::rc::Rc;

use bluefin_payconex_sdk::core::helpers::{getp, getpath, jo, json_thunk, setp, vfn};
use bluefin_payconex_sdk::core::types::OutVal;
use bluefin_payconex_sdk::utility::clean;
use bluefin_payconex_sdk::utility::voxgigstruct as vs;
use bluefin_payconex_sdk::{
    Context, CtxSpec, Entity, Feature, FeatureRef, BluefinPayconexEntity, BluefinPayconexError, BluefinPayconexSDK, Value,
};

// Generated: the credential's wire placement is fixed when the SDK is built.
const AUTH_SUPPRESSED: bool = false;
const AUTH_WHERE: &str = "header";
const AUTH_NAME: &str = "authorization";
const AUTH_BASIC: bool = true;

// The diagnostic features this SDK ships.
const FEATURES: &[&str] = &["audit", "clienttrack", "debug", "log", "metrics", "telemetry"];

const CANARY_APIKEY: &str = "CANARY-APIKEY-k9x2m7q4p1";
const CANARY_SECRET: &str = "CANARY-SECRET-w3e8r5t2y6";
const CANARY_HEADER: &str = "CANARY-HEADER-z1x4c7v0b3";
const CANARY_VALUE: &str = "CANARY-VALUE-n5m8b2v9c4";

const MASK: &str = "[redacted]";

// The sweep's own encoders: a leak of an encoded form must not hide behind
// the SDK's encoder.
fn b64(input: &str) -> String {
    const ALPHABET: &[u8] = b"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
    let bytes = input.as_bytes();
    let mut out = String::new();
    for chunk in bytes.chunks(3) {
        let b0 = chunk[0] as usize;
        let b1 = *chunk.get(1).unwrap_or(&0) as usize;
        let b2 = *chunk.get(2).unwrap_or(&0) as usize;
        out.push(ALPHABET[b0 >> 2] as char);
        out.push(ALPHABET[((b0 & 0x03) << 4) | (b1 >> 4)] as char);
        out.push(if 1 < chunk.len() { ALPHABET[((b1 & 0x0f) << 2) | (b2 >> 6)] as char } else { '=' });
        out.push(if 2 < chunk.len() { ALPHABET[b2 & 0x3f] as char } else { '=' });
    }
    out
}

fn pct(input: &str) -> String {
    let mut out = String::new();
    for b in input.bytes() {
        let c = b as char;
        if c.is_ascii_alphanumeric() || "-_.!~*'()".contains(c) {
            out.push(c);
        } else {
            out.push_str(&format!("%{:02X}", b));
        }
    }
    out
}

// Every form a canary can travel in.
fn forms() -> Vec<String> {
    let mut out: Vec<String> = Vec::new();
    for v in [CANARY_APIKEY, CANARY_SECRET, CANARY_HEADER, CANARY_VALUE] {
        out.push(v.to_string());
        out.push(b64(v));
        out.push(pct(v));
    }
    out.push(b64(&format!("{}:{}", CANARY_APIKEY, CANARY_SECRET)));
    out
}

struct Sink {
    name: String,
    text: String,
}

type Sinks = Rc<RefCell<Vec<Sink>>>;

fn push(sinks: &Sinks, name: &str, text: String) {
    sinks.borrow_mut().push(Sink { name: name.to_string(), text });
}

fn push_value(sinks: &Sinks, name: &str, val: &Value) {
    push(sinks, &format!("{}:json", name), vs::jsonify(val, None));
    push(sinks, &format!("{}:debug", name), format!("{:?}", val));
    push(sinks, &format!("{}:string", name), vs::stringify(val, None, false));
}

fn push_error(sinks: &Sinks, name: &str, err: &BluefinPayconexError) {
    push(sinks, &format!("{}:message", name), err.to_string());
    push(sinks, &format!("{}:debug", name), format!("{:?}", err));
    push(sinks, &format!("{}:json", name), err.to_json());
}

fn capture(sinks: &Sinks, name: &'static str) -> Value {
    let sinks = sinks.clone();
    vfn(move |rec| {
        push_value(&sinks, name, rec);
        Value::Noval
    })
}

// Captures the serialised context from inside the pipeline: what a hook
// author would hand to a logger.
struct CaptureFeature {
    sinks: Sinks,
}

impl CaptureFeature {
    fn grab(&self, name: &str, ctx: &Rc<Context>) {
        push(&self.sinks, &format!("{}:debug", name), format!("{:?}", ctx));
        push(&self.sinks, &format!("{}:display", name), format!("{}", ctx));
        push_value(&self.sinks, name, &ctx.to_value());
    }
}

impl Feature for CaptureFeature {
    fn name(&self) -> String {
        "capture".to_string()
    }
    fn active(&self) -> bool {
        true
    }
    fn pre_request(&mut self, ctx: &Rc<Context>) {
        self.grab("ctx@PreRequest", ctx);
    }
    fn pre_response(&mut self, ctx: &Rc<Context>) {
        self.grab("ctx@PreResponse", ctx);
    }
    fn pre_unexpected(&mut self, ctx: &Rc<Context>) {
        self.grab("ctx@PreUnexpected", ctx);
    }
}

// A feature that fails the operation from inside the pipeline, quoting the
// request it saw. A rust hook has no error return, so it fails the result:
// an error make_error receives from a hook, not from the pipeline. For the
// same reason there is no variant failing in PreUnexpected: make_error has
// built and cleaned the error it returns before that hook runs.
struct ThrowFeature;

impl Feature for ThrowFeature {
    fn name(&self) -> String {
        "throwhook".to_string()
    }
    fn active(&self) -> bool {
        true
    }
    fn pre_response(&mut self, ctx: &Rc<Context>) {
        let spec = match ctx.spec.borrow().clone() {
            Some(s) => s.borrow().to_value(),
            None => Value::Noval,
        };
        let err = ctx.make_error("hook", &format!("hook saw {}", vs::jsonify(&spec, None)));
        if let Some(res) = ctx.result.borrow().clone() {
            res.borrow_mut().err = Some(err);
        }
    }
}

// A stream that succeeds, so the pipeline's terminal step never runs. A rust
// stream producer has no error channel, so no stream fails.
struct StreamOkFeature;

impl Feature for StreamOkFeature {
    fn name(&self) -> String {
        "streamok".to_string()
    }
    fn active(&self) -> bool {
        true
    }
    fn pre_done(&mut self, ctx: &Rc<Context>) {
        if let Some(res) = ctx.result.borrow().clone() {
            let items: Vec<Value> = match res.borrow().resdata.clone() {
                Value::List(l) => l.borrow().clone(),
                Value::Noval | Value::Null => Vec::new(),
                other => vec![other],
            };
            let stream: bluefin_payconex_sdk::core::result::StreamFn = Rc::new(move || items.clone());
            res.borrow_mut().stream = Some(stream);
        }
    }
}

// A feature that refuses the operation with the SDK's own error, as rbac
// does, whose code quotes a registered value; it records the error
// PreUnexpected hands a hook.
struct DenyFeature {
    sinks: Sinks,
}

impl Feature for DenyFeature {
    fn name(&self) -> String {
        "denyhook".to_string()
    }
    fn active(&self) -> bool {
        true
    }
    fn pre_point(&mut self, ctx: &Rc<Context>) {
        let err = ctx.make_error(&format!("denied:{}", CANARY_VALUE), "denied");
        ctx.out_set("point", OutVal::Err(err));
    }
    fn pre_unexpected(&mut self, ctx: &Rc<Context>) {
        let ctrl = ctx.ctrl.borrow().clone();
        let err = ctrl.borrow().err.clone();
        if let Some(err) = err {
            push_error(&self.sinks, "error", &err);
        }
    }
}

fn response(status: i64, data: Value, headers: &[(&str, &str)]) -> Value {
    let h = jo(vec![("content-type", Value::str("application/json"))]);
    for (k, v) in headers {
        setp(&h, k, Value::str(*v));
    }
    jo(vec![
        ("status", Value::Num(status as f64)),
        ("statusText", Value::str(if status < 400 { "OK" } else { "ERR" })),
        ("headers", h),
        ("body", Value::str(vs::jsonify(&data, None))),
        ("json", json_thunk(data)),
    ])
}

#[derive(Clone, Copy, PartialEq)]
enum Scenario {
    Ok,
    NotFound,
    Server,
    Transport,
    NotJson,
}

const SCENARIOS: [Scenario; 5] = [
    Scenario::Ok,
    Scenario::NotFound,
    Scenario::Server,
    Scenario::Transport,
    Scenario::NotJson,
];

impl Scenario {
    fn name(&self) -> &'static str {
        match self {
            Scenario::Ok => "ok",
            Scenario::NotFound => "notfound",
            Scenario::Server => "server",
            Scenario::Transport => "transport",
            Scenario::NotJson => "notjson",
        }
    }

    fn respond(&self, url: &str) -> Value {
        match self {
            Scenario::Ok => response(
                200,
                jo(vec![("id", Value::str("i1")), ("name", Value::str("n1"))]),
                &[("x-session-token", "RESP-TOKEN-a1b2c3d4e5")],
            ),
            Scenario::NotFound => response(404, jo(vec![("error", Value::str("no such record"))]), &[]),
            Scenario::Server => response(500, jo(vec![("error", Value::str("boom"))]), &[]),
            Scenario::Transport => jo(vec![(
                "__err__",
                Value::str(format!("socket hang up (URL was: \"{}\")", url)),
            )]),
            Scenario::NotJson => jo(vec![
                ("status", Value::Num(200.0)),
                ("statusText", Value::str("OK")),
                ("headers", Value::empty_map()),
                ("body", Value::str("<html>")),
                ("json", json_thunk(Value::Noval)),
            ]),
        }
    }
}

// The transport seam: system.fetch is called with [url, fetchdef].
fn transport(scenario: Scenario) -> Value {
    Value::func(move |_inj, args, _r, _st| {
        let url = match vs::get_elem(args, &Value::Num(0.0), Value::Noval) {
            Value::Str(s) => s,
            _ => String::new(),
        };
        scenario.respond(&url)
    })
}

// Offline, as every generated suite is: the test OPTION resolves a required
// server variable to test-<name>, and installs no transport.
fn offline(opts: Value) -> Value {
    setp(&opts, "test", jo(vec![("active", Value::Bool(true))]));
    opts
}

// A client the sweep cannot build leaves nothing swept: a harness error, not
// a leak.
fn construct(opts: Value) -> Rc<BluefinPayconexSDK> {
    let opts = offline(opts);
    match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| BluefinPayconexSDK::new(opts))) {
        Ok(sdk) => sdk,
        Err(cause) => panic!(
            "clean harness: the client could not be constructed, so nothing was swept: {}",
            cause
                .downcast_ref::<String>()
                .cloned()
                .or_else(|| cause.downcast_ref::<&str>().map(|s| s.to_string()))
                .unwrap_or_default()
        ),
    }
}

fn make_sdk(
    scenario: Scenario,
    sinks: &Sinks,
    cleanopts: Option<Value>,
    extra: Vec<FeatureRef>,
) -> Rc<BluefinPayconexSDK> {
    make_sdk_with(scenario, sinks, cleanopts, extra, None)
}

fn make_sdk_with(
    scenario: Scenario,
    sinks: &Sinks,
    cleanopts: Option<Value>,
    extra: Vec<FeatureRef>,
    auth: Option<Value>,
) -> Rc<BluefinPayconexSDK> {
    let feature = Value::empty_map();
    for name in FEATURES {
        let fopts = jo(vec![("active", Value::Bool(true))]);
        match *name {
            "log" => setp(&fopts, "logger", capture(sinks, "log")),
            "debug" => setp(&fopts, "onEntry", capture(sinks, "debug")),
            "audit" => setp(&fopts, "sink", capture(sinks, "audit")),
            "telemetry" => setp(&fopts, "exporter", capture(sinks, "telemetry")),
            "cost" => setp(&fopts, "sink", capture(sinks, "cost")),
            _ => {}
        }
        setp(&feature, name, fopts);
    }

    let clean = jo(vec![("values", Value::str(CANARY_VALUE))]);
    if let Some(Value::Map(m)) = cleanopts {
        for (k, v) in m.borrow().iter() {
            setp(&clean, k, v.clone());
        }
    }

    let opts = jo(vec![
        ("apikey", Value::str(CANARY_APIKEY)),
        ("secret", Value::str(CANARY_SECRET)),
        ("headers", jo(vec![("X-Custom-Token", Value::str(CANARY_HEADER))])),
        ("clean", clean),
        ("feature", feature),
        ("system", jo(vec![("fetch", transport(scenario))])),
    ]);
    if let Some(auth) = auth {
        setp(&opts, "auth", auth);
    }
    let sdk = construct(opts);

    // Rust options are pure data, so the extension feature is added after
    // construction (the `extend` option of the ts client).
    let f: FeatureRef = Rc::new(RefCell::new(CaptureFeature { sinks: sinks.clone() }));
    sdk.features.borrow_mut().push(f);
    sdk.features.borrow_mut().extend(extra);

    sdk
}

// What the operation returned, and the match its entity then holds.
type Drive = fn(&Rc<BluefinPayconexSDK>, Value, Value) -> (Result<Value, BluefinPayconexError>, Value);
type Stream = fn(&Rc<BluefinPayconexSDK>, Value, Value) -> Result<Vec<Value>, BluefinPayconexError>;

fn drive_account_updater_remove(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, ctrl: Value) -> (Result<Value, BluefinPayconexError>, Value) {
    let ent = sdk.account_updater(Value::Noval);
    let out = ent.remove(mtch, ctrl).map(|e| e.data(None));
    (out, ent.matchv(None))
}

fn drive_account_updater_schedule_create(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, ctrl: Value) -> (Result<Value, BluefinPayconexError>, Value) {
    let ent = sdk.account_updater_schedule(Value::Noval);
    let out = ent.create(mtch, ctrl).map(|e| e.data(None));
    (out, ent.matchv(None))
}

fn drive_account_updater_schedule_with_result_list(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, ctrl: Value) -> (Result<Value, BluefinPayconexError>, Value) {
    let ent = sdk.account_updater_schedule_with_result(Value::Noval);
    let out = ent
        .list(mtch, ctrl)
        .map(|items| Value::list(items.iter().map(|e| e.data(None)).collect()));
    (out, ent.matchv(None))
}

fn drive_account_updater_schedule_with_result_create(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, ctrl: Value) -> (Result<Value, BluefinPayconexError>, Value) {
    let ent = sdk.account_updater_schedule_with_result(Value::Noval);
    let out = ent.create(mtch, ctrl).map(|e| e.data(None));
    (out, ent.matchv(None))
}

fn drive_account_updater_subscription_with_result_load(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, ctrl: Value) -> (Result<Value, BluefinPayconexError>, Value) {
    let ent = sdk.account_updater_subscription_with_result(Value::Noval);
    let out = ent.load(mtch, ctrl).map(|e| e.data(None));
    (out, ent.matchv(None))
}

fn drive_account_updater_subscription_with_result_create(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, ctrl: Value) -> (Result<Value, BluefinPayconexError>, Value) {
    let ent = sdk.account_updater_subscription_with_result(Value::Noval);
    let out = ent.create(mtch, ctrl).map(|e| e.data(None));
    (out, ent.matchv(None))
}

fn drive_account_updater_subscription_with_result_update(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, ctrl: Value) -> (Result<Value, BluefinPayconexError>, Value) {
    let ent = sdk.account_updater_subscription_with_result(Value::Noval);
    let out = ent.update(mtch, ctrl).map(|e| e.data(None));
    (out, ent.matchv(None))
}

fn drive_account_updater_update_load(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, ctrl: Value) -> (Result<Value, BluefinPayconexError>, Value) {
    let ent = sdk.account_updater_update(Value::Noval);
    let out = ent.load(mtch, ctrl).map(|e| e.data(None));
    (out, ent.matchv(None))
}

fn drive_api_key_list(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, ctrl: Value) -> (Result<Value, BluefinPayconexError>, Value) {
    let ent = sdk.api_key(Value::Noval);
    let out = ent
        .list(mtch, ctrl)
        .map(|items| Value::list(items.iter().map(|e| e.data(None)).collect()));
    (out, ent.matchv(None))
}

fn drive_api_key_load(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, ctrl: Value) -> (Result<Value, BluefinPayconexError>, Value) {
    let ent = sdk.api_key(Value::Noval);
    let out = ent.load(mtch, ctrl).map(|e| e.data(None));
    (out, ent.matchv(None))
}

fn drive_api_key_create(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, ctrl: Value) -> (Result<Value, BluefinPayconexError>, Value) {
    let ent = sdk.api_key(Value::Noval);
    let out = ent.create(mtch, ctrl).map(|e| e.data(None));
    (out, ent.matchv(None))
}

fn drive_api_key_update(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, ctrl: Value) -> (Result<Value, BluefinPayconexError>, Value) {
    let ent = sdk.api_key(Value::Noval);
    let out = ent.update(mtch, ctrl).map(|e| e.data(None));
    (out, ent.matchv(None))
}

fn drive_api_key_remove(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, ctrl: Value) -> (Result<Value, BluefinPayconexError>, Value) {
    let ent = sdk.api_key(Value::Noval);
    let out = ent.remove(mtch, ctrl).map(|e| e.data(None));
    (out, ent.matchv(None))
}

fn drive_apple_pay_merchant_detail_list(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, ctrl: Value) -> (Result<Value, BluefinPayconexError>, Value) {
    let ent = sdk.apple_pay_merchant_detail(Value::Noval);
    let out = ent
        .list(mtch, ctrl)
        .map(|items| Value::list(items.iter().map(|e| e.data(None)).collect()));
    (out, ent.matchv(None))
}

fn drive_apple_pay_merchant_detail_create(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, ctrl: Value) -> (Result<Value, BluefinPayconexError>, Value) {
    let ent = sdk.apple_pay_merchant_detail(Value::Noval);
    let out = ent.create(mtch, ctrl).map(|e| e.data(None));
    (out, ent.matchv(None))
}

fn drive_apple_pay_session_create(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, ctrl: Value) -> (Result<Value, BluefinPayconexError>, Value) {
    let ent = sdk.apple_pay_session(Value::Noval);
    let out = ent.create(mtch, ctrl).map(|e| e.data(None));
    (out, ent.matchv(None))
}

fn drive_dynamic_descriptor_list(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, ctrl: Value) -> (Result<Value, BluefinPayconexError>, Value) {
    let ent = sdk.dynamic_descriptor(Value::Noval);
    let out = ent
        .list(mtch, ctrl)
        .map(|items| Value::list(items.iter().map(|e| e.data(None)).collect()));
    (out, ent.matchv(None))
}

fn drive_dynamic_descriptor_load(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, ctrl: Value) -> (Result<Value, BluefinPayconexError>, Value) {
    let ent = sdk.dynamic_descriptor(Value::Noval);
    let out = ent.load(mtch, ctrl).map(|e| e.data(None));
    (out, ent.matchv(None))
}

fn drive_dynamic_descriptor_create(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, ctrl: Value) -> (Result<Value, BluefinPayconexError>, Value) {
    let ent = sdk.dynamic_descriptor(Value::Noval);
    let out = ent.create(mtch, ctrl).map(|e| e.data(None));
    (out, ent.matchv(None))
}

fn drive_dynamic_descriptor_update(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, ctrl: Value) -> (Result<Value, BluefinPayconexError>, Value) {
    let ent = sdk.dynamic_descriptor(Value::Noval);
    let out = ent.update(mtch, ctrl).map(|e| e.data(None));
    (out, ent.matchv(None))
}

fn drive_dynamic_descriptor_remove(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, ctrl: Value) -> (Result<Value, BluefinPayconexError>, Value) {
    let ent = sdk.dynamic_descriptor(Value::Noval);
    let out = ent.remove(mtch, ctrl).map(|e| e.data(None));
    (out, ent.matchv(None))
}

fn drive_i_frame_create_instance_create(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, ctrl: Value) -> (Result<Value, BluefinPayconexError>, Value) {
    let ent = sdk.i_frame_create_instance(Value::Noval);
    let out = ent.create(mtch, ctrl).map(|e| e.data(None));
    (out, ent.matchv(None))
}

fn drive_i_frame_instance_load(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, ctrl: Value) -> (Result<Value, BluefinPayconexError>, Value) {
    let ent = sdk.i_frame_instance(Value::Noval);
    let out = ent.load(mtch, ctrl).map(|e| e.data(None));
    (out, ent.matchv(None))
}

fn drive_iframe_list(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, ctrl: Value) -> (Result<Value, BluefinPayconexError>, Value) {
    let ent = sdk.iframe(Value::Noval);
    let out = ent
        .list(mtch, ctrl)
        .map(|items| Value::list(items.iter().map(|e| e.data(None)).collect()));
    (out, ent.matchv(None))
}

fn drive_iframe_load(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, ctrl: Value) -> (Result<Value, BluefinPayconexError>, Value) {
    let ent = sdk.iframe(Value::Noval);
    let out = ent.load(mtch, ctrl).map(|e| e.data(None));
    (out, ent.matchv(None))
}

fn drive_iframe_create(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, ctrl: Value) -> (Result<Value, BluefinPayconexError>, Value) {
    let ent = sdk.iframe(Value::Noval);
    let out = ent.create(mtch, ctrl).map(|e| e.data(None));
    (out, ent.matchv(None))
}

fn drive_iframe_update(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, ctrl: Value) -> (Result<Value, BluefinPayconexError>, Value) {
    let ent = sdk.iframe(Value::Noval);
    let out = ent.update(mtch, ctrl).map(|e| e.data(None));
    (out, ent.matchv(None))
}

fn drive_init_create(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, ctrl: Value) -> (Result<Value, BluefinPayconexError>, Value) {
    let ent = sdk.init(Value::Noval);
    let out = ent.create(mtch, ctrl).map(|e| e.data(None));
    (out, ent.matchv(None))
}

fn drive_list_api_key_scopes_entry_list(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, ctrl: Value) -> (Result<Value, BluefinPayconexError>, Value) {
    let ent = sdk.list_api_key_scopes_entry(Value::Noval);
    let out = ent
        .list(mtch, ctrl)
        .map(|items| Value::list(items.iter().map(|e| e.data(None)).collect()));
    (out, ent.matchv(None))
}

fn drive_payment_iframe_remove(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, ctrl: Value) -> (Result<Value, BluefinPayconexError>, Value) {
    let ent = sdk.payment_iframe(Value::Noval);
    let out = ent.remove(mtch, ctrl).map(|e| e.data(None));
    (out, ent.matchv(None))
}

fn drive_three_d_secure_auth_create(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, ctrl: Value) -> (Result<Value, BluefinPayconexError>, Value) {
    let ent = sdk.three_d_secure_auth(Value::Noval);
    let out = ent.create(mtch, ctrl).map(|e| e.data(None));
    (out, ent.matchv(None))
}

fn drive_three_d_secure_browser_init_create(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, ctrl: Value) -> (Result<Value, BluefinPayconexError>, Value) {
    let ent = sdk.three_d_secure_browser_init(Value::Noval);
    let out = ent.create(mtch, ctrl).map(|e| e.data(None));
    (out, ent.matchv(None))
}

fn drive_three_d_secure_status_load(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, ctrl: Value) -> (Result<Value, BluefinPayconexError>, Value) {
    let ent = sdk.three_d_secure_status(Value::Noval);
    let out = ent.load(mtch, ctrl).map(|e| e.data(None));
    (out, ent.matchv(None))
}

fn drive_transaction_detail_load(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, ctrl: Value) -> (Result<Value, BluefinPayconexError>, Value) {
    let ent = sdk.transaction_detail(Value::Noval);
    let out = ent.load(mtch, ctrl).map(|e| e.data(None));
    (out, ent.matchv(None))
}

fn drive_transaction_detail_update(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, ctrl: Value) -> (Result<Value, BluefinPayconexError>, Value) {
    let ent = sdk.transaction_detail(Value::Noval);
    let out = ent.update(mtch, ctrl).map(|e| e.data(None));
    (out, ent.matchv(None))
}

fn drive_webhook_list(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, ctrl: Value) -> (Result<Value, BluefinPayconexError>, Value) {
    let ent = sdk.webhook(Value::Noval);
    let out = ent
        .list(mtch, ctrl)
        .map(|items| Value::list(items.iter().map(|e| e.data(None)).collect()));
    (out, ent.matchv(None))
}

fn drive_webhook_load(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, ctrl: Value) -> (Result<Value, BluefinPayconexError>, Value) {
    let ent = sdk.webhook(Value::Noval);
    let out = ent.load(mtch, ctrl).map(|e| e.data(None));
    (out, ent.matchv(None))
}

fn drive_webhook_create(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, ctrl: Value) -> (Result<Value, BluefinPayconexError>, Value) {
    let ent = sdk.webhook(Value::Noval);
    let out = ent.create(mtch, ctrl).map(|e| e.data(None));
    (out, ent.matchv(None))
}

fn drive_webhook_update(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, ctrl: Value) -> (Result<Value, BluefinPayconexError>, Value) {
    let ent = sdk.webhook(Value::Noval);
    let out = ent.update(mtch, ctrl).map(|e| e.data(None));
    (out, ent.matchv(None))
}

fn drive_webhook_remove(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, ctrl: Value) -> (Result<Value, BluefinPayconexError>, Value) {
    let ent = sdk.webhook(Value::Noval);
    let out = ent.remove(mtch, ctrl).map(|e| e.data(None));
    (out, ent.matchv(None))
}

fn stream_account_updater_remove(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, callopts: Value) -> Result<Vec<Value>, BluefinPayconexError> {
    sdk.account_updater(Value::Noval).stream("remove", mtch, callopts).map(|items| items.collect())
}

fn stream_account_updater_schedule_create(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, callopts: Value) -> Result<Vec<Value>, BluefinPayconexError> {
    sdk.account_updater_schedule(Value::Noval).stream("create", mtch, callopts).map(|items| items.collect())
}

fn stream_account_updater_schedule_with_result_list(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, callopts: Value) -> Result<Vec<Value>, BluefinPayconexError> {
    sdk.account_updater_schedule_with_result(Value::Noval).stream("list", mtch, callopts).map(|items| items.collect())
}

fn stream_account_updater_schedule_with_result_create(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, callopts: Value) -> Result<Vec<Value>, BluefinPayconexError> {
    sdk.account_updater_schedule_with_result(Value::Noval).stream("create", mtch, callopts).map(|items| items.collect())
}

fn stream_account_updater_subscription_with_result_load(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, callopts: Value) -> Result<Vec<Value>, BluefinPayconexError> {
    sdk.account_updater_subscription_with_result(Value::Noval).stream("load", mtch, callopts).map(|items| items.collect())
}

fn stream_account_updater_subscription_with_result_create(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, callopts: Value) -> Result<Vec<Value>, BluefinPayconexError> {
    sdk.account_updater_subscription_with_result(Value::Noval).stream("create", mtch, callopts).map(|items| items.collect())
}

fn stream_account_updater_subscription_with_result_update(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, callopts: Value) -> Result<Vec<Value>, BluefinPayconexError> {
    sdk.account_updater_subscription_with_result(Value::Noval).stream("update", mtch, callopts).map(|items| items.collect())
}

fn stream_account_updater_update_load(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, callopts: Value) -> Result<Vec<Value>, BluefinPayconexError> {
    sdk.account_updater_update(Value::Noval).stream("load", mtch, callopts).map(|items| items.collect())
}

fn stream_api_key_list(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, callopts: Value) -> Result<Vec<Value>, BluefinPayconexError> {
    sdk.api_key(Value::Noval).stream("list", mtch, callopts).map(|items| items.collect())
}

fn stream_api_key_load(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, callopts: Value) -> Result<Vec<Value>, BluefinPayconexError> {
    sdk.api_key(Value::Noval).stream("load", mtch, callopts).map(|items| items.collect())
}

fn stream_api_key_create(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, callopts: Value) -> Result<Vec<Value>, BluefinPayconexError> {
    sdk.api_key(Value::Noval).stream("create", mtch, callopts).map(|items| items.collect())
}

fn stream_api_key_update(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, callopts: Value) -> Result<Vec<Value>, BluefinPayconexError> {
    sdk.api_key(Value::Noval).stream("update", mtch, callopts).map(|items| items.collect())
}

fn stream_api_key_remove(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, callopts: Value) -> Result<Vec<Value>, BluefinPayconexError> {
    sdk.api_key(Value::Noval).stream("remove", mtch, callopts).map(|items| items.collect())
}

fn stream_apple_pay_merchant_detail_list(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, callopts: Value) -> Result<Vec<Value>, BluefinPayconexError> {
    sdk.apple_pay_merchant_detail(Value::Noval).stream("list", mtch, callopts).map(|items| items.collect())
}

fn stream_apple_pay_merchant_detail_create(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, callopts: Value) -> Result<Vec<Value>, BluefinPayconexError> {
    sdk.apple_pay_merchant_detail(Value::Noval).stream("create", mtch, callopts).map(|items| items.collect())
}

fn stream_apple_pay_session_create(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, callopts: Value) -> Result<Vec<Value>, BluefinPayconexError> {
    sdk.apple_pay_session(Value::Noval).stream("create", mtch, callopts).map(|items| items.collect())
}

fn stream_dynamic_descriptor_list(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, callopts: Value) -> Result<Vec<Value>, BluefinPayconexError> {
    sdk.dynamic_descriptor(Value::Noval).stream("list", mtch, callopts).map(|items| items.collect())
}

fn stream_dynamic_descriptor_load(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, callopts: Value) -> Result<Vec<Value>, BluefinPayconexError> {
    sdk.dynamic_descriptor(Value::Noval).stream("load", mtch, callopts).map(|items| items.collect())
}

fn stream_dynamic_descriptor_create(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, callopts: Value) -> Result<Vec<Value>, BluefinPayconexError> {
    sdk.dynamic_descriptor(Value::Noval).stream("create", mtch, callopts).map(|items| items.collect())
}

fn stream_dynamic_descriptor_update(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, callopts: Value) -> Result<Vec<Value>, BluefinPayconexError> {
    sdk.dynamic_descriptor(Value::Noval).stream("update", mtch, callopts).map(|items| items.collect())
}

fn stream_dynamic_descriptor_remove(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, callopts: Value) -> Result<Vec<Value>, BluefinPayconexError> {
    sdk.dynamic_descriptor(Value::Noval).stream("remove", mtch, callopts).map(|items| items.collect())
}

fn stream_i_frame_create_instance_create(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, callopts: Value) -> Result<Vec<Value>, BluefinPayconexError> {
    sdk.i_frame_create_instance(Value::Noval).stream("create", mtch, callopts).map(|items| items.collect())
}

fn stream_i_frame_instance_load(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, callopts: Value) -> Result<Vec<Value>, BluefinPayconexError> {
    sdk.i_frame_instance(Value::Noval).stream("load", mtch, callopts).map(|items| items.collect())
}

fn stream_iframe_list(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, callopts: Value) -> Result<Vec<Value>, BluefinPayconexError> {
    sdk.iframe(Value::Noval).stream("list", mtch, callopts).map(|items| items.collect())
}

fn stream_iframe_load(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, callopts: Value) -> Result<Vec<Value>, BluefinPayconexError> {
    sdk.iframe(Value::Noval).stream("load", mtch, callopts).map(|items| items.collect())
}

fn stream_iframe_create(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, callopts: Value) -> Result<Vec<Value>, BluefinPayconexError> {
    sdk.iframe(Value::Noval).stream("create", mtch, callopts).map(|items| items.collect())
}

fn stream_iframe_update(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, callopts: Value) -> Result<Vec<Value>, BluefinPayconexError> {
    sdk.iframe(Value::Noval).stream("update", mtch, callopts).map(|items| items.collect())
}

fn stream_init_create(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, callopts: Value) -> Result<Vec<Value>, BluefinPayconexError> {
    sdk.init(Value::Noval).stream("create", mtch, callopts).map(|items| items.collect())
}

fn stream_list_api_key_scopes_entry_list(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, callopts: Value) -> Result<Vec<Value>, BluefinPayconexError> {
    sdk.list_api_key_scopes_entry(Value::Noval).stream("list", mtch, callopts).map(|items| items.collect())
}

fn stream_payment_iframe_remove(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, callopts: Value) -> Result<Vec<Value>, BluefinPayconexError> {
    sdk.payment_iframe(Value::Noval).stream("remove", mtch, callopts).map(|items| items.collect())
}

fn stream_three_d_secure_auth_create(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, callopts: Value) -> Result<Vec<Value>, BluefinPayconexError> {
    sdk.three_d_secure_auth(Value::Noval).stream("create", mtch, callopts).map(|items| items.collect())
}

fn stream_three_d_secure_browser_init_create(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, callopts: Value) -> Result<Vec<Value>, BluefinPayconexError> {
    sdk.three_d_secure_browser_init(Value::Noval).stream("create", mtch, callopts).map(|items| items.collect())
}

fn stream_three_d_secure_status_load(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, callopts: Value) -> Result<Vec<Value>, BluefinPayconexError> {
    sdk.three_d_secure_status(Value::Noval).stream("load", mtch, callopts).map(|items| items.collect())
}

fn stream_transaction_detail_load(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, callopts: Value) -> Result<Vec<Value>, BluefinPayconexError> {
    sdk.transaction_detail(Value::Noval).stream("load", mtch, callopts).map(|items| items.collect())
}

fn stream_transaction_detail_update(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, callopts: Value) -> Result<Vec<Value>, BluefinPayconexError> {
    sdk.transaction_detail(Value::Noval).stream("update", mtch, callopts).map(|items| items.collect())
}

fn stream_webhook_list(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, callopts: Value) -> Result<Vec<Value>, BluefinPayconexError> {
    sdk.webhook(Value::Noval).stream("list", mtch, callopts).map(|items| items.collect())
}

fn stream_webhook_load(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, callopts: Value) -> Result<Vec<Value>, BluefinPayconexError> {
    sdk.webhook(Value::Noval).stream("load", mtch, callopts).map(|items| items.collect())
}

fn stream_webhook_create(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, callopts: Value) -> Result<Vec<Value>, BluefinPayconexError> {
    sdk.webhook(Value::Noval).stream("create", mtch, callopts).map(|items| items.collect())
}

fn stream_webhook_update(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, callopts: Value) -> Result<Vec<Value>, BluefinPayconexError> {
    sdk.webhook(Value::Noval).stream("update", mtch, callopts).map(|items| items.collect())
}

fn stream_webhook_remove(sdk: &Rc<BluefinPayconexSDK>, mtch: Value, callopts: Value) -> Result<Vec<Value>, BluefinPayconexError> {
    sdk.webhook(Value::Noval).stream("remove", mtch, callopts).map(|items| items.collect())
}

// Generated: every CRUD operation of every active entity, list and load
// first (they need no body), with the path parameters its points declare.
const CANDIDATES: &[(&str, Drive, Stream, &[&str])] = &[
    ("account_updater.remove", drive_account_updater_remove, stream_account_updater_remove, &["account_id", "record_id", "subscription_id"]),
    ("account_updater_schedule.create", drive_account_updater_schedule_create, stream_account_updater_schedule_create, &["account_id"]),
    ("account_updater_schedule_with_result.list", drive_account_updater_schedule_with_result_list, stream_account_updater_schedule_with_result_list, &["account_id", "schedule_id"]),
    ("account_updater_schedule_with_result.create", drive_account_updater_schedule_with_result_create, stream_account_updater_schedule_with_result_create, &["account_id"]),
    ("account_updater_subscription_with_result.load", drive_account_updater_subscription_with_result_load, stream_account_updater_subscription_with_result_load, &["account_id", "subscription_id"]),
    ("account_updater_subscription_with_result.create", drive_account_updater_subscription_with_result_create, stream_account_updater_subscription_with_result_create, &["account_id", "subscription_id"]),
    ("account_updater_subscription_with_result.update", drive_account_updater_subscription_with_result_update, stream_account_updater_subscription_with_result_update, &["account_id", "subscription_id"]),
    ("account_updater_update.load", drive_account_updater_update_load, stream_account_updater_update_load, &["account_id", "id"]),
    ("api_key.list", drive_api_key_list, stream_api_key_list, &["account_id"]),
    ("api_key.load", drive_api_key_load, stream_api_key_load, &["account_id", "id"]),
    ("api_key.create", drive_api_key_create, stream_api_key_create, &["account_id"]),
    ("api_key.update", drive_api_key_update, stream_api_key_update, &["account_id", "id"]),
    ("api_key.remove", drive_api_key_remove, stream_api_key_remove, &["account_id", "id"]),
    ("apple_pay_merchant_detail.list", drive_apple_pay_merchant_detail_list, stream_apple_pay_merchant_detail_list, &["account_id"]),
    ("apple_pay_merchant_detail.create", drive_apple_pay_merchant_detail_create, stream_apple_pay_merchant_detail_create, &["account_id"]),
    ("apple_pay_session.create", drive_apple_pay_session_create, stream_apple_pay_session_create, &["account_id"]),
    ("dynamic_descriptor.list", drive_dynamic_descriptor_list, stream_dynamic_descriptor_list, &["account_id"]),
    ("dynamic_descriptor.load", drive_dynamic_descriptor_load, stream_dynamic_descriptor_load, &["account_id", "id"]),
    ("dynamic_descriptor.create", drive_dynamic_descriptor_create, stream_dynamic_descriptor_create, &["account_id"]),
    ("dynamic_descriptor.update", drive_dynamic_descriptor_update, stream_dynamic_descriptor_update, &["account_id", "id"]),
    ("dynamic_descriptor.remove", drive_dynamic_descriptor_remove, stream_dynamic_descriptor_remove, &["account_id", "id"]),
    ("i_frame_create_instance.create", drive_i_frame_create_instance_create, stream_i_frame_create_instance_create, &["account_id", "payment_iframe_id"]),
    ("i_frame_instance.load", drive_i_frame_instance_load, stream_i_frame_instance_load, &["account_id", "id", "payment_iframe_id"]),
    ("iframe.list", drive_iframe_list, stream_iframe_list, &["account_id"]),
    ("iframe.load", drive_iframe_load, stream_iframe_load, &["account_id", "iframe_id"]),
    ("iframe.create", drive_iframe_create, stream_iframe_create, &["account_id"]),
    ("iframe.update", drive_iframe_update, stream_iframe_update, &["account_id", "iframe_id"]),
    ("init.create", drive_init_create, stream_init_create, &["account_id"]),
    ("list_api_key_scopes_entry.list", drive_list_api_key_scopes_entry_list, stream_list_api_key_scopes_entry_list, &[]),
    ("payment_iframe.remove", drive_payment_iframe_remove, stream_payment_iframe_remove, &["account_id", "id"]),
    ("three_d_secure_auth.create", drive_three_d_secure_auth_create, stream_three_d_secure_auth_create, &["account_id", "resource_id"]),
    ("three_d_secure_browser_init.create", drive_three_d_secure_browser_init_create, stream_three_d_secure_browser_init_create, &["account_id"]),
    ("three_d_secure_status.load", drive_three_d_secure_status_load, stream_three_d_secure_status_load, &["account_id", "resource_id"]),
    ("transaction_detail.load", drive_transaction_detail_load, stream_transaction_detail_load, &["account_id", "transaction_id"]),
    ("transaction_detail.update", drive_transaction_detail_update, stream_transaction_detail_update, &["account_id", "transaction_id"]),
    ("webhook.list", drive_webhook_list, stream_webhook_list, &["account_id"]),
    ("webhook.load", drive_webhook_load, stream_webhook_load, &["account_id", "id"]),
    ("webhook.create", drive_webhook_create, stream_webhook_create, &["account_id"]),
    ("webhook.update", drive_webhook_update, stream_webhook_update, &["account_id", "id"]),
    ("webhook.remove", drive_webhook_remove, stream_webhook_remove, &["account_id", "id"]),
];

#[derive(Clone)]
struct Target {
    drive: Drive,
    stream: Stream,
    mtch: Value,
}

// The first operation that completes against a plain 200: with no
// arguments, else with every path parameter its points declare filled in.
fn usable_op() -> Option<Target> {
    let plain = construct(jo(vec![
        ("apikey", Value::str(CANARY_APIKEY)),
        ("system", jo(vec![("fetch", transport(Scenario::Ok))])),
    ]));
    for (_name, drive, stream, params) in CANDIDATES {
        let filled = Value::empty_map();
        for p in params.iter() {
            setp(&filled, p, Value::str("p1"));
        }
        for mtch in [Value::empty_map(), filled] {
            if drive(&plain, vs::clone(&mtch), Value::Noval).0.is_ok() {
                return Some(Target { drive: *drive, stream: *stream, mtch });
            }
        }
    }
    None
}

const NOTHING_TO_SWEEP: &str =
    "SKIP: no operation of this SDK completes against a plain 200; nothing to sweep";

fn same_node(a: &Value, b: &Value) -> bool {
    match (a, b) {
        (Value::Map(x), Value::Map(y)) => Rc::ptr_eq(x, y),
        _ => false,
    }
}

fn drive(sdk: &Rc<BluefinPayconexSDK>, target: &Target, ctrl: Value, sinks: &Sinks) -> Option<BluefinPayconexError> {
    // A caller may keep the record it passed rather than read ctrl.explain.
    let held = getp(&ctrl, "explain");
    let (res, mtch) = (target.drive)(sdk, vs::clone(&target.mtch), ctrl.clone());
    let out = match res {
        Ok(out) => {
            push_value(sinks, "result", &out);
            None
        }
        Err(err) => {
            push_error(sinks, "error", &err);
            Some(err)
        }
    };
    // Raw, as a caller copying the match into another query reads it.
    push_value(sinks, "match", &mtch);
    let explain = getp(&ctrl, "explain");
    if let Value::Map(_) = explain {
        push_value(sinks, "explain", &explain);
    }
    if let Value::Map(_) = held {
        if !same_node(&held, &explain) {
            push_value(sinks, "explain:held", &held);
        }
    }
    out
}

// Header maps keep the caller's spelling; the assertion should not care.
fn header(map: &Value, name: &str) -> Option<String> {
    if let Value::Map(m) = map {
        for (k, v) in m.borrow().iter() {
            if k.to_lowercase() == name.to_lowercase() {
                return match v {
                    Value::Str(s) => Some(s.clone()),
                    other => Some(vs::stringify(other, None, false)),
                };
            }
        }
    }
    None
}

fn leaks(text: &str) -> Vec<String> {
    forms().into_iter().filter(|f| text.contains(f.as_str())).collect()
}

#[test]
fn clean_no_credential_leaves_the_sdk_in_any_form() {
    let Some(target) = usable_op() else {
        println!("{}", NOTHING_TO_SWEEP);
        return;
    };

    let sinks: Sinks = Rc::new(RefCell::new(Vec::new()));
    let mut errors: Vec<(String, BluefinPayconexError)> = Vec::new();
    let mut explains: Vec<(String, Value)> = Vec::new();

    for scenario in SCENARIOS {
        for variant in ["throw", "explain", "nothrow"] {
            let sdk = make_sdk(scenario, &sinks, None, Vec::new());
            let explain = Value::empty_map();
            let ctrl = match variant {
                "explain" => jo(vec![("explain", explain.clone())]),
                "nothrow" => jo(vec![("throw", Value::Bool(false)), ("explain", explain.clone())]),
                _ => Value::Noval,
            };
            let key = format!("{}/{}", scenario.name(), variant);
            if let Some(err) = drive(&sdk, &target, ctrl, &sinks) {
                errors.push((key.clone(), err));
            }
            if "throw" != variant {
                explains.push((key, explain));
            }
            push(&sinks, "sdk:debug", format!("{:?}", sdk));
            push(&sinks, "sdk:display", format!("{}", sdk));
        }
    }

    // A name given at run time replaces the declared one: the match leaves
    // out whichever name prepare_auth placed.
    let renamed = make_sdk_with(Scenario::Ok, &sinks, None, Vec::new(),
        Some(jo(vec![("name", Value::str("zzcred"))])));
    drive(&renamed, &target, Value::Noval, &sinks);

    // A credential mistyped as a map. The rust validator does not reject it
    // (make_options keeps its input when validation fails), so what the
    // constructor produced is swept instead: the client's prints, and a
    // string quoting the value, cleaned the way a validation message is.
    let mistyped = BluefinPayconexSDK::new(offline(jo(vec![
        ("apikey", jo(vec![("value", Value::str(CANARY_APIKEY))])),
        ("clean", jo(vec![("values", Value::str(CANARY_VALUE))])),
    ])));
    push(&sinks, "mistyped:debug", format!("{:?}", mistyped));
    push(&sinks, "mistyped:display", format!("{}", mistyped));
    push(
        &sinks,
        "mistyped:quoted",
        clean::clean_str(
            &mistyped.get_root_ctx(),
            &format!("apikey: expected string, got {{\"value\":\"{}\"}}", CANARY_APIKEY),
        ),
    );

    // An error a feature hook raises, quoting the request, with explain on.
    let hooked = make_sdk(
        Scenario::Ok,
        &sinks,
        None,
        vec![Rc::new(RefCell::new(ThrowFeature)) as FeatureRef],
    );
    let hookerr = drive(&hooked, &target, jo(vec![("explain", Value::empty_map())]), &sinks);
    assert!(hookerr.is_some(), "the throwing hook should fail the operation");

    // The explain record a stream call is passed is cleaned however the
    // stream ends: from a feature's producer, or materialised by done.
    for (name, extra) in [
        ("stream-ok", vec![Rc::new(RefCell::new(StreamOkFeature)) as FeatureRef]),
        ("stream-plain", Vec::new()),
    ] {
        let streamed = make_sdk(Scenario::Ok, &sinks, None, extra);
        let explain = Value::empty_map();
        let callopts = jo(vec![("ctrl", jo(vec![("explain", explain.clone())]))]);
        let items = (target.stream)(&streamed, vs::clone(&target.mtch), callopts);
        assert!(items.is_ok(), "{}: only a failing stream raises", name);
        assert!(
            matches!(&explain, Value::Map(m) if 0 < m.borrow().len()),
            "{}: the explain record was not filled",
            name
        );
        push_value(&sinks, &format!("{}:explain", name), &explain);
    }

    // A feature's own error keeps its code, which is cleaned like the
    // message: returned, handed to a hook, and cleaned where a step's error
    // skips make_error.
    let denier = make_sdk(
        Scenario::Ok,
        &sinks,
        None,
        vec![Rc::new(RefCell::new(DenyFeature { sinks: sinks.clone() })) as FeatureRef],
    );
    let denied = drive(&denier, &target, Value::Noval, &sinks)
        .expect("the refusing hook should fail the operation");
    let stepped = clean::clean_error(
        &denier.get_root_ctx(),
        BluefinPayconexError::new(&format!("stepped:{}", CANARY_VALUE), "stepped"),
    );
    push_error(&sinks, "stepped", &stepped);

    // A client given no clean block at all masks by the schema defaults.
    let bare = construct(jo(vec![
        ("apikey", Value::str(CANARY_APIKEY)),
        ("secret", Value::str(CANARY_SECRET)),
        ("headers", jo(vec![("X-Custom-Token", Value::str(CANARY_HEADER))])),
        ("system", jo(vec![("fetch", transport(Scenario::NotFound))])),
    ]));
    let barerr = drive(&bare, &target, Value::Noval, &sinks)
        .expect("the 404 scenario must throw without a clean block");

    // The raw path returns its failure rather than an error.
    let raw = make_sdk(Scenario::Transport, &sinks, None, Vec::new())
        .direct(jo(vec![("path", Value::str("raw"))]))
        .expect("direct() returns its failure as data");
    assert_eq!(getp(&raw, "ok"), Value::Bool(false), "a transport failure should fail direct()");
    push_value(&sinks, "direct", &raw);

    let leaked: Vec<String> = sinks
        .borrow()
        .iter()
        .filter_map(|s| {
            let found = leaks(&s.text);
            if found.is_empty() {
                None
            } else {
                Some(format!("{} [{}]", s.name, found.join(", ")))
            }
        })
        .collect();

    println!(
        "clean: swept {} surface(s), {} leak(s)",
        sinks.borrow().len(),
        leaked.len()
    );

    assert!(leaked.is_empty(), "credential leaked through: {}", leaked.join("; "));

    // The positive half: the slot the credential travelled in is masked,
    // and an unregistered token in a response header is masked by name.
    let notfound = errors
        .iter()
        .find(|(k, _)| k == "notfound/throw")
        .map(|(_, e)| e.clone())
        .expect("the 404 scenario must throw");
    assert_eq!(notfound.status, 404);

    let headers = getp(&notfound.spec, "headers");
    if !AUTH_SUPPRESSED {
        if "query" == AUTH_WHERE {
            assert_eq!(header(&getp(&notfound.spec, "query"), AUTH_NAME), Some(MASK.to_string()));
        } else if "cookie" == AUTH_WHERE {
            let cookie = header(&headers, "cookie").unwrap_or_default();
            assert!(cookie.contains(MASK), "cookie: {}", cookie);
        } else {
            let cred = header(&headers, AUTH_NAME).unwrap_or_default();
            assert!(cred.ends_with(MASK), "{}: {}", AUTH_NAME, cred);
        }
    }
    assert_eq!(header(&headers, "x-custom-token"), Some(MASK.to_string()));
    assert_eq!(denied.code, format!("denied:{}", MASK));
    assert_eq!(stepped.code, format!("stepped:{}", MASK));
    assert_eq!(
        header(&getp(&barerr.spec, "headers"), "x-custom-token"),
        Some(MASK.to_string())
    );

    let explained = explains
        .iter()
        .find(|(k, _)| k == "ok/explain")
        .map(|(_, e)| e.clone())
        .unwrap_or(Value::Noval);
    let result = getp(&explained, "result");
    assert!(matches!(result, Value::Map(_)), "the explain record should carry the result");
    assert_eq!(header(&getp(&result, "headers"), "x-session-token"), Some(MASK.to_string()));
}

#[test]
fn clean_the_sweep_can_see_a_leak() {
    let Some(target) = usable_op() else {
        println!("{}", NOTHING_TO_SWEEP);
        return;
    };

    let sinks: Sinks = Rc::new(RefCell::new(Vec::new()));
    let sdk = make_sdk(
        Scenario::NotFound,
        &sinks,
        Some(jo(vec![("active", Value::Bool(false))])),
        Vec::new(),
    );
    let err = drive(&sdk, &target, Value::Noval, &sinks).expect("the 404 scenario must throw");

    // Explaining a failure must not cost it its error.
    let quiet: Sinks = Rc::new(RefCell::new(Vec::new()));
    let explained = drive(
        &make_sdk(Scenario::NotFound, &quiet, Some(jo(vec![("active", Value::Bool(false))])), Vec::new()),
        &target,
        jo(vec![("explain", Value::empty_map())]),
        &quiet,
    );
    assert_eq!(
        explained.map(|e| e.msg),
        Some(err.msg.clone()),
        "with clean off, explain lost the error"
    );

    let leaked = sinks.borrow().iter().filter(|s| !leaks(&s.text).is_empty()).count();
    assert!(0 < leaked, "with clean off, nothing showed the canary: the sweep is blind");

    if !AUTH_SUPPRESSED {
        let text = vs::jsonify(&err.spec, None);
        assert!(
            text.contains(CANARY_APIKEY)
                || text.contains(&b64(&format!("{}:{}", CANARY_APIKEY, CANARY_SECRET))),
            "the raw spec should carry the credential when clean is off"
        );
    }
    let _ = AUTH_BASIC;
}

#[test]
fn clean_masks_a_registered_value_used_as_a_name() {
    let sdk = construct(jo(vec![(
        "clean",
        jo(vec![("values", Value::str("ZZVAL-abc123,ZZVAL-xyz789"))]),
    )]));
    let out = clean::clean_util(
        &sdk.get_root_ctx(),
        &jo(vec![
            ("ZZVAL-abc123", Value::Num(1.0)),
            ("ZZVAL-xyz789", Value::Num(2.0)),
            ("plain", Value::Num(3.0)),
        ]),
    );
    let keys: Vec<String> = match &out {
        Value::Map(m) => m.borrow().iter().map(|(k, _)| k.clone()).collect(),
        _ => Vec::new(),
    };
    assert_eq!(keys, vec![MASK.to_string(), format!("{}#1", MASK), "plain".to_string()]);
}

// A feature's name is not a field name: a feature called secrets does not
// make its settings secret, though a sensitive field inside it still is. An
// entity block, of per-entity settings or seeded records keyed by entity name
// and id, is not read at all, and nor are rbac's rules, keyed by entity and
// operation names.
#[test]
fn clean_reads_a_feature_name_as_a_name() {
    let seeded = jo(vec![(
        "zztoken",
        jo(vec![("ZZTOKEN01", jo(vec![("note", Value::str("PLAINRECORD-t5r3e1w9"))]))]),
    )]);
    let sdk = construct(jo(vec![
        ("apikey", Value::str(CANARY_APIKEY)),
        (
            "feature",
            jo(vec![
                (
                    "secrets",
                    jo(vec![
                        ("active", Value::Bool(false)),
                        ("name", Value::str("ZZNAME-feat123")),
                        ("token", Value::str("ZZTOKEN-feat456")),
                    ]),
                ),
                (
                    "rbac",
                    jo(vec![
                        ("active", Value::Bool(false)),
                        ("rules", jo(vec![("zztoken.load", Value::str("PLAINRULE-k7j5h3g1"))])),
                    ]),
                ),
                ("test", jo(vec![("active", Value::Bool(false)), ("entity", seeded)])),
            ]),
        ),
        (
            "entity",
            jo(vec![(
                "zztoken",
                jo(vec![("alias", jo(vec![("zzkey", Value::str("PLAINALIAS-m2n4b6v8"))]))]),
            )]),
        ),
    ]));
    let ctx = sdk.get_root_ctx();
    assert_eq!(
        clean::clean_str(&ctx, "ZZNAME-feat123 ZZTOKEN-feat456"),
        format!("ZZNAME-feat123 {}", MASK)
    );
    assert_eq!(clean::clean_str(&ctx, "record PLAINRECORD-t5r3e1w9"), "record PLAINRECORD-t5r3e1w9");
    assert_eq!(clean::clean_str(&ctx, "alias PLAINALIAS-m2n4b6v8"), "alias PLAINALIAS-m2n4b6v8");
    assert_eq!(clean::clean_str(&ctx, "rule PLAINRULE-k7j5h3g1"), "rule PLAINRULE-k7j5h3g1");
}

#[test]
fn clean_honours_the_generated_config_clean_block() {
    let utility = construct(Value::empty_map()).get_utility();
    let config = jo(vec![(
        "options",
        jo(vec![(
            "clean",
            jo(vec![("keys", Value::str("zzsens")), ("values", Value::str("CONFIG-SEEDED-1"))]),
        )]),
    )]);
    let ctx = utility.make_context(
        CtxSpec {
            options: Some(jo(vec![(
                "clean",
                jo(vec![("values", Value::str("CALLER-SEEDED-2"))]),
            )])),
            config: Some(config.clone()),
            ..Default::default()
        },
        None,
    );
    let opts = utility.make_options(&ctx);
    *ctx.options.borrow_mut() = opts;
    assert_eq!(
        clean::clean_str(&ctx, "a CONFIG-SEEDED-1 b CALLER-SEEDED-2"),
        format!("a {} b {}", MASK, MASK)
    );
    let out = clean::clean_util(
        &ctx,
        &jo(vec![("my_zzsens", Value::str("x")), ("other", Value::str("y"))]),
    );
    assert_eq!(getp(&out, "my_zzsens"), Value::str(MASK));
    assert_eq!(getp(&out, "other"), Value::str("y"));
    assert_eq!(getpath(&["options", "clean", "keys"], &config), Value::str("zzsens"));
    assert_eq!(getpath(&["options", "clean", "values"], &config), Value::str("CONFIG-SEEDED-1"));
}
