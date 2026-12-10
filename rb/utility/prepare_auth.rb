# BluefinPayconex SDK utility: prepare_auth
require_relative 'struct/voxgig_struct'
require_relative 'param'
module BluefinPayconexUtilities
  HEADER_AUTH = "authorization"
  OPTION_APIKEY = "apikey"
  OPTION_SECRET = "secret"
  NOT_FOUND = "__NOTFOUND__"

  # A header the caller set under the scheme's name in another case is not
  # cleared, and goes out.
  def self.own_spelled?(headers, options)
    own_name = BluefinPayconexStruct.getpath(options, "auth.name")
    named = [HEADER_AUTH]
    named << own_name.downcase if own_name.is_a?(String) && !own_name.empty?
    headers.is_a?(Hash) && headers.keys.any? { |key| named.include?(key.to_s.downcase) }
  end

  def self.credential_mark(ctx, options, sent)
    return unless ctx.respond_to?(:out) && ctx.out.is_a?(Hash)
    return if secrets_active?(options)
    return if !sent && own_spelled?(ctx.spec&.headers, options)
    if sent
      ctx.out["credential"] = { "sent" => true }
      return
    end
    needs = BluefinPayconexStruct.getpath(options, "__derived__.scheme.needs")
    needs = BluefinPayconexStruct.getprop(ctx.config, "needs") unless needs.is_a?(Array)
    needs = needs.is_a?(Array) ? needs.dup : []
    unset = needs.reject { |need| options[need].is_a?(String) && !options[need].empty? }
    ctx.out["credential"] = { "sent" => false, "off" => options["auth"].nil?,
                              "needs" => needs, "unset" => unset }
  end

  # @param ctx [BluefinPayconexContext]
  # @return [Array(BluefinPayconexSpec, nil), Array(nil, BluefinPayconexError)]
  PrepareAuth = ->(ctx) {
    spec = ctx.spec
    return nil, ctx.make_error("auth_no_spec", "Expected context spec property to be defined.") unless spec

    headers = spec.headers
    options = ctx.client.options_map

    # A call passing the credential header as an argument its operation
    # declares sends that value, under the declared or the run-time name.
    own_name = BluefinPayconexStruct.getpath(options, "auth.name")
    named = [HEADER_AUTH]
    named << own_name.downcase if own_name.is_a?(String)
    own = BluefinPayconexUtilities.call_args(ctx, "header")
      .select { |a| !a[2].nil? && named.include?(a[1].downcase) }
    unless own.empty?
      # A redirect to another origin drops what the registry knows.
      own.each { |a| ctx.utility.clean_add.call(ctx, BluefinPayconexStruct.stringify(a[2])) }
      BluefinPayconexUtilities.credential_mark(ctx, options, true)
      return spec, nil
    end

    # Public APIs that need no auth omit the options.auth block entirely.
    if options["auth"].nil?
      headers.delete(HEADER_AUTH)
      BluefinPayconexUtilities.credential_mark(ctx, options, false)
      return spec, nil
    end

    if BluefinPayconexStruct.getpath(options, "__derived__.scheme.kind") == "hmac"
      headers.delete(HEADER_AUTH)
      return spec, nil
    end

    # The client's auth.name option, when set, replaces the name the API declares.
    auth_name = BluefinPayconexStruct.getpath(options, "auth.name")
    name = auth_name.is_a?(String) && !auth_name.empty? ? auth_name.downcase : HEADER_AUTH

    # A credential left under the declared name would travel beside the renamed one.
    headers.delete(HEADER_AUTH) unless name == HEADER_AUTH

    apikey = BluefinPayconexStruct.getprop(options, OPTION_APIKEY, NOT_FOUND)

    # True HTTP Basic Auth joins the two credentials, base64-encoded - a single
    # token in the header (the branch below) can never authenticate against
    # an API that actually checks `Authorization: Basic base64(user:pass)`.
    # The password may be empty (RFC 7617): Lob, for one, documents the key as
    # the user with a blank password (`curl -u key:`).
    if BluefinPayconexStruct.getpath(options, "auth.basic") == true
      secret = BluefinPayconexStruct.getprop(options, OPTION_SECRET, NOT_FOUND)
      no_apikey = apikey.nil? || !apikey.is_a?(String) || apikey == NOT_FOUND || apikey == ""
      no_secret = secret.nil? || !secret.is_a?(String) || secret == NOT_FOUND || secret == ""

      if no_apikey
        headers.delete(name)
      else
        auth_prefix = BluefinPayconexStruct.getpath(options, "auth.prefix") || ""
        # `pack("m0")` rather than `Base64.strict_encode64`: base64 left
        # Ruby's default gems in 3.4, and pack is core.
        b64 = ["#{apikey}:#{no_secret ? "" : secret}"].pack("m0")
        # The joined, encoded pair is a wire form neither credential's own
        # registration covers.
        ctx.utility.clean_add.call(ctx, b64)
        headers[name] =
          auth_prefix.empty? ? b64 : "#{auth_prefix} #{b64}"
      end

      BluefinPayconexUtilities.credential_mark(ctx, options, !no_apikey)
      return spec, nil
    end

    sent = !(apikey.nil? || (apikey.is_a?(String) && (apikey == NOT_FOUND || apikey == "")))
    if sent
      auth_prefix = BluefinPayconexStruct.getpath(options, "auth.prefix") || ""
      apikey_val = apikey.is_a?(String) ? apikey : ""
      # Empty prefix (raw apiKey credential) must not add a leading space.
      headers[name] =
        auth_prefix.empty? ? apikey_val : "#{auth_prefix} #{apikey_val}"
    else
      headers.delete(name)
    end

    BluefinPayconexUtilities.credential_mark(ctx, options, sent)
    return spec, nil
  }
end
