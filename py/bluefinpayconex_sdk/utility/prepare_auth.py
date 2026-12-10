# BluefinPayconex SDK utility: prepare_auth

from __future__ import annotations
from typing import TYPE_CHECKING, Any
import base64
from bluefinpayconex_sdk.utility.voxgig_struct import voxgig_struct as vs
from bluefinpayconex_sdk.utility.make_options import secrets_active
from bluefinpayconex_sdk.utility.param import call_args

if TYPE_CHECKING:
    from bluefinpayconex_sdk.core.context import BluefinPayconexContext
    from bluefinpayconex_sdk.core.spec import BluefinPayconexSpec


HEADER_AUTH = "authorization"
OPTION_APIKEY = "apikey"
OPTION_SECRET = "secret"
NOT_FOUND = "__NOTFOUND__"


def _auth_name(options: dict[str, Any]) -> str:
    name = vs.getpath(options, "auth.name")
    if isinstance(name, str) and name != "":
        return name.lower()
    return HEADER_AUTH


# A header the caller set under the scheme's name in another case is not
# cleared, and goes out.
def _own_spelled(headers: Any, options: dict[str, Any]) -> bool:
    named = (HEADER_AUTH, _auth_name(options))
    return isinstance(headers, dict) and any(str(key).lower() in named for key in headers)


def _credential_mark(ctx: BluefinPayconexContext, options: dict[str, Any], sent: bool) -> None:
    if not isinstance(getattr(ctx, "out", None), dict) or secrets_active(options):
        return
    if not sent and _own_spelled(ctx.spec.headers, options):
        return
    if sent:
        ctx.out["credential"] = {"sent": True}
        return
    needs = vs.getpath(options, "__derived__.scheme.needs")
    if not isinstance(needs, list):
        needs = vs.getprop(ctx.config, "needs")
    needs = list(needs) if isinstance(needs, list) else []
    unset = [need for need in needs if not isinstance(options.get(need), str) or "" == options.get(need)]
    ctx.out["credential"] = {"sent": False, "off": options.get("auth") is None,
                             "needs": needs, "unset": unset}


def prepare_auth_util(ctx: BluefinPayconexContext) -> tuple[BluefinPayconexSpec | None, Any]:
    spec = ctx.spec
    if spec is None:
        return None, ctx.make_error("auth_no_spec",
            "Expected context spec property to be defined.")

    headers = spec.headers
    options = ctx.client.options_map()

    # A call passing the credential header as an argument its operation
    # declares sends that value, under the declared or the run-time name.
    named = (HEADER_AUTH, _auth_name(options))
    own = [val for _name, orig, val in call_args(ctx, "header")
           if val is not None and orig.lower() in named]
    if own:
        # A redirect to another origin drops what the registry knows.
        for val in own:
            ctx.utility.clean_add(ctx, vs.stringify(val))
        _credential_mark(ctx, options, True)
        return spec, None

    # Public APIs that need no auth omit the options.auth block entirely.
    if options.get("auth") is None:
        headers.pop(HEADER_AUTH, None)
        _credential_mark(ctx, options, False)
        return spec, None

    if "hmac" == vs.getpath(options, "__derived__.scheme.kind"):
        headers.pop(HEADER_AUTH, None)
        return spec, None

    name = _auth_name(options)

    # A credential left under the declared name would travel beside the renamed one.
    if name != HEADER_AUTH:
        headers.pop(HEADER_AUTH, None)

    apikey = vs.getprop(options, OPTION_APIKEY, NOT_FOUND)

    # True HTTP Basic Auth joins the two credentials, base64-encoded - a single
    # token in the header (the branch below) can never authenticate against
    # an API that actually checks `Authorization: Basic base64(user:pass)`.
    # The password may be empty (RFC 7617): Lob, for one, documents the key as
    # the user with a blank password (`curl -u key:`).
    if vs.getpath(options, "auth.basic") is True:
        secret = vs.getprop(options, OPTION_SECRET, NOT_FOUND)
        no_apikey = (
            (isinstance(apikey, str) and apikey == NOT_FOUND)
            or apikey is None
            or apikey == ""
        )
        no_secret = (
            (isinstance(secret, str) and secret == NOT_FOUND)
            or secret is None
            or secret == ""
        )

        if no_apikey:
            headers.pop(name, None)
        else:
            auth_prefix = ""
            ap = vs.getpath(options, "auth.prefix")
            if isinstance(ap, str):
                auth_prefix = ap
            b64 = base64.b64encode(
                (str(apikey) + ":" + ("" if no_secret else str(secret))).encode("utf-8")
            ).decode("ascii")
            # The joined, encoded pair is a wire form neither credential's
            # own registration covers.
            ctx.utility.clean_add(ctx, b64)
            headers[name] = (
                auth_prefix + " " + b64 if auth_prefix else b64
            )

        _credential_mark(ctx, options, not no_apikey)
        return spec, None

    sent = not (
        (isinstance(apikey, str) and apikey == NOT_FOUND)
        or apikey is None
        or apikey == ""
    )
    if sent:
        auth_prefix = ""
        ap = vs.getpath(options, "auth.prefix")
        if isinstance(ap, str):
            auth_prefix = ap
        apikey_val = ""
        if isinstance(apikey, str):
            apikey_val = apikey
        # Empty prefix (raw apiKey credential) must not add a leading space.
        headers[name] = (
            auth_prefix + " " + apikey_val if auth_prefix else apikey_val
        )
    else:
        headers.pop(name, None)

    _credential_mark(ctx, options, sent)
    return spec, None
