# BluefinPayconex SDK utility: prepare_auth
#
# WHERE THE CREDENTIAL GOES IS A FACT ABOUT THE API, so this module is
# GENERATED from the model rather than copied from tm/. Do not edit by hand.
#
# Extracted from BluefinPayconex.Utility, which still owns the registration
# (`{"prepare_auth", &PrepareAuth.prepare_auth_impl/1}`) and the
# `prepare_auth/1` dispatch wrapper every caller goes through. A feature that
# overrides the utility slot overrides this, exactly as before.

defmodule BluefinPayconex.PrepareAuth do
  alias Voxgig.Struct, as: S
  alias BluefinPayconex.Context

  @cred_name "authorization"
  @option_apikey "apikey"
  @option_secret "secret"
  @not_found "__NOTFOUND__"

  @spec prepare_auth_impl(BluefinPayconex.Utility.vmap()) :: BluefinPayconex.Utility.pair(BluefinPayconex.Utility.vmap())
  def prepare_auth_impl(ctx) do
    spec = S.getprop(ctx, "spec")

    if spec == nil do
      {nil, Context.make_error(ctx, "auth_no_spec", "Expected context spec property to be defined.")}
    else
      headers = S.getprop(spec, "headers")
      options = opts_map(S.getprop(ctx, "client"))

      # A call passing the credential header as an argument its operation
      # declares sends that value, under the declared or the run-time name.
      own = own_header?(ctx, options)

      # Public APIs that need no auth omit the options.auth block entirely,
      # and a signing scheme's credential is the signature the hmac feature
      # writes on each attempt.
      if own or S.getprop(options, "auth") == nil or
           "hmac" == S.getpath(options, "__derived__.scheme.kind") do
        unless own, do: S.delprop(headers, @cred_name)
        if own or S.getprop(options, "auth") == nil, do: credential_mark(ctx, options, own)
        {spec, nil}
      else
        name = auth_name(options)

        # A credential left under the declared name would travel beside the renamed one.
        if name != @cred_name do
          S.delprop(headers, @cred_name)
        end

        apikey = S.getprop(options, @option_apikey, @not_found)

        # True HTTP Basic Auth joins the two credentials, base64-encoded - a
        # single token in the header (the branch below) can never
        # authenticate against an API that actually checks
        # `Authorization: Basic base64(user:pass)`. The password may be
        # empty (RFC 7617): Lob, for one, documents the key as the user with
        # a blank password (`curl -u key:`).
        if S.getpath(options, "auth.basic") == true do
          secret = S.getprop(options, @option_secret, @not_found)
          no_apikey = not is_binary(apikey) or apikey == @not_found or apikey == ""
          no_secret = not is_binary(secret) or secret == @not_found or secret == ""

          if no_apikey do
            S.delprop(headers, name)
          else
            ap = S.getpath(options, "auth.prefix")
            auth_prefix = if is_binary(ap), do: ap, else: ""
            b64 = Base.encode64(apikey <> ":" <> if(no_secret, do: "", else: secret))
            # The joined, encoded pair is a wire form neither credential's
            # own registration covers.
            BluefinPayconex.Utility.clean_add(ctx, b64)
            hv = if auth_prefix != "", do: auth_prefix <> " " <> b64, else: b64
            S.setprop(headers, name, hv)
          end

          credential_mark(ctx, options, not no_apikey)
        else
          sent = not ((is_binary(apikey) and apikey == @not_found) or apikey == nil or apikey == "")

          if sent do
            ap = S.getpath(options, "auth.prefix")
            auth_prefix = if is_binary(ap), do: ap, else: ""
            apikey_val = if is_binary(apikey), do: apikey, else: ""
            # Empty prefix (raw apiKey credential) must not add a leading space.
            hv = if auth_prefix != "", do: auth_prefix <> " " <> apikey_val, else: apikey_val
            S.setprop(headers, name, hv)
          else
            S.delprop(headers, name)
          end

          credential_mark(ctx, options, sent)
        end

        {spec, nil}
      end
    end
  end

  # The client's auth.name option, when set, replaces the name the API declares.
  defp auth_name(options) do
    case S.getpath(options, "auth.name") do
      given when is_binary(given) and given != "" -> String.downcase(given)
      _ -> @cred_name
    end
  end

  # A header the caller set under the scheme's name in another case is not
  # cleared, and goes out.
  defp own_spelled?(headers, options) do
    named = [@cred_name, auth_name(options)]
    S.ismap(headers) and Enum.any?(S.keysof(headers), &(String.downcase(&1) in named))
  end

  # Whether a credential went onto this request under the scheme's name, kept on
  # the call's context for the error of a 401 or 403. None where the secrets
  # feature places the credential, later and perhaps on another thread.
  defp credential_mark(ctx, options, sent) do
    if not BluefinPayconex.MakeOptions.secrets_active(options) and
         (sent or not own_spelled?(S.getpath(ctx, "spec.headers"), options)),
       do: put_mark(ctx, options, sent)
  end

  defp put_mark(ctx, _options, true) do
    S.setprop(S.getprop(ctx, "out"), "credential", S.jm(["sent", true]))
  end

  defp put_mark(ctx, options, false) do
    needs = S.getpath(options, "__derived__.scheme.needs")
    needs = if S.islist(needs), do: needs, else: S.getprop(S.getprop(ctx, "config"), "needs")
    count = if S.islist(needs), do: S.size(needs), else: 0
    names = if count > 0, do: Enum.map(0..(count - 1), &S.getelem(needs, &1)), else: []

    unset =
      Enum.filter(names, fn need ->
        value = S.getprop(options, need)
        not (is_binary(value) and value != "")
      end)

    mark =
      S.jm([
        "sent", false,
        "off", S.getprop(options, "auth") == nil,
        "needs", if(S.islist(needs), do: S.clone(needs), else: S.jt([])),
        "unset", S.jt(unset)
      ])

    S.setprop(S.getprop(ctx, "out"), "credential", mark)
  end

  # The client's options as a MAP, cloned. Same body as
  # BluefinPayconex.Helpers.opts_map/1. The secrets feature
  # never writes these options: it holds the credential it resolves or
  # buys, and its transport wrapper writes that into the request's
  # credential header after prepare_auth has run.
  defp opts_map(client) do
    o = S.clone(S.getprop(client, "options"))
    if S.ismap(o), do: o, else: S.jm([])
  end

  # A call passing the credential header as an argument its operation
  # declares sends that value, under the declared or the run-time name.
  # A redirect to another origin drops what the registry knows.
  defp own_header?(ctx, options) do
    named = [@cred_name, auth_name(options)]

    own =
      Enum.filter(BluefinPayconex.Utility.call_args(ctx, "header"), fn {_name, wire, val} ->
        val != nil and String.downcase(wire) in named
      end)

    Enum.each(own, fn {_name, _wire, val} -> BluefinPayconex.Utility.clean_add(ctx, S.stringify(val)) end)
    own != []
  end
end
