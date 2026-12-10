// prepare_auth utility.
//
// GENERATED, not templated: where the credential goes - header, query or
// cookie, and under what name - is a fact about THIS API, and tm/ can only
// hold one answer. See PrepareAuth_rust.

use std::cell::RefCell;
use std::rc::Rc;

use crate::core::context::Context;
use crate::core::error::BluefinPayconexError;
use crate::core::helpers::{getp, getpath, ja, jo, setp};
use crate::core::spec::Spec;
use crate::core::types::OutVal;
use crate::utility::clean::{base64_encode, clean_add};
use crate::utility::param::call_args;
use crate::utility::make_options::secrets_active;
use crate::utility::voxgigstruct as vs;
use crate::utility::voxgigstruct::Value;

/// The header this API reads the credential from.
const CRED_NAME: &str = "authorization";
const OPTION_APIKEY: &str = "apikey";
const OPTION_SECRET: &str = "secret";
const NOT_FOUND: &str = "__NOTFOUND__";

/// The client's `auth.name` option, when set, replaces the name the API declares.
fn auth_name(options: &Value) -> String {
    match getpath(&["auth", "name"], options) {
        Value::Str(s) if !s.is_empty() => s.to_lowercase(),
        _ => CRED_NAME.to_string(),
    }
}


/// A header the caller set under the scheme's name in another case is not
/// cleared, and goes out.
fn own_spelled(headers: &Value, options: &Value) -> bool {
    let declared = auth_name(options);
    match headers {
        Value::Map(m) => m.borrow().keys().any(|k| {
            let k = k.to_lowercase();
            k == CRED_NAME || k == declared
        }),
        _ => false,
    }
}

/// Whether a credential went onto this request under the scheme's name, kept on
/// the call's context for the error a 401 or 403 becomes. None where the secrets
/// feature places the credential, later and perhaps on another thread.
fn credential_mark(ctx: &Rc<Context>, options: &Value, sent: bool) {
    if secrets_active(options) {
        return;
    }
    if !sent {
        if let Some(spec) = ctx.spec.borrow().clone() {
            if own_spelled(&spec.borrow().headers, options) {
                return;
            }
        }
    }
    let mark = if sent {
        jo(vec![("sent", Value::Bool(true))])
    } else {
        let needs = match getpath(&["__derived__", "scheme", "needs"], options) {
            Value::List(items) => Value::List(items),
            _ => getp(&ctx.config.borrow(), "needs"),
        };
        let needs: Vec<Value> = match needs {
            Value::List(items) => items.borrow().clone(),
            _ => vec![],
        };
        let unset: Vec<Value> = needs
            .iter()
            .filter(|need| match getp(options, &vs::stringify(need, None, false)) {
                Value::Str(s) => s.is_empty(),
                _ => true,
            })
            .cloned()
            .collect();
        let auth = getp(options, "auth");
        jo(vec![
            ("sent", Value::Bool(false)),
            ("off", Value::Bool(auth.is_noval() || auth.is_null())),
            ("needs", ja(needs)),
            ("unset", ja(unset)),
        ])
    };
    ctx.out_set("credential", OutVal::Val(mark));
}

pub fn prepare_auth_util(ctx: &Rc<Context>) -> Result<Rc<RefCell<Spec>>, BluefinPayconexError> {
    let spec = ctx.spec.borrow().clone().ok_or_else(|| {
        ctx.make_error("auth_no_spec", "Expected context spec property to be defined.")
    })?;

    let headers = spec.borrow().headers.clone();
    let options = match ctx.client.borrow().clone() {
        Some(client) => client.options_map(),
        None => ctx.options.borrow().clone(),
    };

    // A call passing the credential header as an argument its operation
    // declares sends that value, under the declared or the run-time name.
    let declared = auth_name(&options);
    let mut own = false;
    for (_, wire, val) in call_args(ctx, "header") {
        let wire = wire.to_lowercase();
        if !(val.is_noval() || val.is_null()) && (wire == CRED_NAME || wire == declared) {
            // A redirect to another origin drops what the registry knows.
            clean_add(ctx, &vs::stringify(&val, None, false));
            own = true;
        }
    }
    if own {
        credential_mark(ctx, &options, true);
        return Ok(spec);
    }

    // Public APIs that need no auth omit the options.auth block entirely.
    let auth = getp(&options, "auth");
    if auth.is_noval() || auth.is_null() {
        vs::del_prop(headers.clone(), &Value::str(CRED_NAME));
        credential_mark(ctx, &options, false);
        return Ok(spec);
    }

    if let Value::Str(kind) = getpath(&["__derived__", "scheme", "kind"], &options) {
        if "hmac" == kind {
            vs::del_prop(headers.clone(), &Value::str(CRED_NAME));
            return Ok(spec);
        }
    }

    let name = auth_name(&options);

    // A credential left under the declared name would travel beside the renamed one.
    if name != CRED_NAME {
        vs::del_prop(headers.clone(), &Value::str(CRED_NAME));
    }

    let apikey = vs::get_prop(&options, &Value::str(OPTION_APIKEY), Value::str(NOT_FOUND));

    let skip = match &apikey {
        Value::Noval | Value::Null => true,
        Value::Str(s) => s == NOT_FOUND || s.is_empty(),
        _ => false,
    };

    // True HTTP Basic Auth joins the two credentials, base64-encoded - a single
    // token in the header (the branch below) can never authenticate against
    // an API that actually checks `Authorization: Basic base64(user:pass)`.
    // The password may be empty (RFC 7617): Lob, for one, documents the key as
    // the user with a blank password (`curl -u key:`).
    if let Value::Bool(true) = getpath(&["auth", "basic"], &options) {
        let secret = vs::get_prop(&options, &Value::str(OPTION_SECRET), Value::str(NOT_FOUND));

        let no_secret = match &secret {
            Value::Noval | Value::Null => true,
            Value::Str(s) => s == NOT_FOUND || s.is_empty(),
            _ => false,
        };

        if skip {
            vs::del_prop(headers.clone(), &Value::str(&name));
        } else {
            let apikey_val = match &apikey {
                Value::Str(s) => s.clone(),
                _ => String::new(),
            };
            let secret_val = match &secret {
                Value::Str(s) if !no_secret => s.clone(),
                _ => String::new(),
            };
            let b64 = base64_encode(format!("{}:{}", apikey_val, secret_val).as_bytes());
            // The joined, encoded pair is a wire form neither credential's own
            // registration covers.
            clean_add(ctx, &b64);

            let auth_prefix = match getpath(&["auth", "prefix"], &options) {
                Value::Str(s) => s,
                _ => String::new(),
            };
            // Empty prefix (raw apiKey credential) must not add a leading space.
            if auth_prefix.is_empty() {
                setp(&headers, &name, Value::str(b64));
            } else {
                setp(
                    &headers,
                    &name,
                    Value::str(format!("{} {}", auth_prefix, b64)),
                );
            }
        }

        credential_mark(ctx, &options, !skip);
        return Ok(spec);
    }

    if skip {
        vs::del_prop(headers.clone(), &Value::str(&name));
    } else {
        let auth_prefix = match getpath(&["auth", "prefix"], &options) {
            Value::Str(s) => s,
            _ => String::new(),
        };
        let apikey_val = match &apikey {
            Value::Str(s) => s.clone(),
            _ => String::new(),
        };
        // Empty prefix (raw apiKey credential) must not add a leading space.
        if auth_prefix.is_empty() {
            setp(&headers, &name, Value::str(apikey_val));
        } else {
            setp(
                &headers,
                &name,
                Value::str(format!("{} {}", auth_prefix, apikey_val)),
            );
        }
    }

    credential_mark(ctx, &options, !skip);
    Ok(spec)
}
