-- BluefinPayconex SDK utility: prepare_auth

local vs = require("utility.struct.struct")
local helpers = require("core.helpers")

local HEADER_AUTH = "authorization"
local OPTION_APIKEY = "apikey"
local OPTION_SECRET = "secret"
local NOT_FOUND = "__NOTFOUND__"


-- The client's auth.name option, when set, replaces the name the API declares.
local function auth_name(options)
  local name = vs.getpath(options, "auth.name")
  if type(name) == "string" and name ~= "" then
    -- ASCII rules, as a field name is ASCII: lower-casing in the string library follows the C locale.
    return (string.gsub(name, "[A-Z]", function(c) return string.char(c:byte() + 32) end))
  end
  return HEADER_AUTH
end

-- A header the caller set under the scheme's name in another case is not
-- cleared, and goes out.
local function own_spelled(headers, options)
  if type(headers) ~= "table" then
    return false
  end
  local declared = auth_name(options)
  for key in pairs(headers) do
    local lower = (tostring(key):gsub("[A-Z]", function(c) return string.char(c:byte() + 32) end))
    if lower == HEADER_AUTH or lower == declared then
      return true
    end
  end
  return false
end

local function credential_mark(ctx, options, sent)
  if ctx.out == nil or helpers.secrets_active(options) then
    return
  end
  if not sent and own_spelled(ctx.spec and ctx.spec.headers, options) then
    return
  end
  if sent then
    ctx.out.credential = { sent = true }
    return
  end
  local needs = vs.getpath(options, "__derived__.scheme.needs")
  if not vs.islist(needs) then
    needs = vs.getprop(ctx.config, "needs")
  end
  local copy = {}
  local unset = {}
  if vs.islist(needs) then
    for i, need in ipairs(needs) do
      copy[i] = need
      local value = options[need]
      if type(value) ~= "string" or value == "" then
        unset[#unset + 1] = need
      end
    end
  end
  ctx.out.credential = { sent = false, off = options.auth == nil, needs = copy, unset = unset }
end


local B64_ALPHABET =
  "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"


local function base64(text)
  local out = {}
  local size = #text
  local index = 1

  while index <= size do
    local rest = size - index + 1
    local a = string.byte(text, index)
    local b = string.byte(text, index + 1) or 0
    local c = string.byte(text, index + 2) or 0
    local word = (a << 16) | (b << 8) | c

    local chunk = {}
    for shift = 18, 0, -6 do
      local at = (word >> shift) & 0x3f
      chunk[#chunk + 1] = string.sub(B64_ALPHABET, at + 1, at + 1)
    end

    -- One trailing source byte yields two characters and "==", two yield
    -- three and "=".
    if rest == 1 then
      chunk[3] = "="
      chunk[4] = "="
    elseif rest == 2 then
      chunk[4] = "="
    end

    out[#out + 1] = table.concat(chunk)
    index = index + 3
  end

  return table.concat(out)
end


---@param ctx BluefinPayconexContext
---@return BluefinPayconexSpec?
---@return BluefinPayconexError?
local function prepare_auth_util(ctx)
  local spec = ctx.spec
  if spec == nil then
    return nil, ctx:make_error("auth_no_spec",
      "Expected context spec property to be defined.")
  end

  local headers = spec.headers
  local options = ctx.client:options_map()

  -- A call passing the credential header as an argument its operation
  -- declares sends that value, under the declared or the run-time name.
  local declared = auth_name(options)
  local own = false
  for _, arg in ipairs(helpers.call_args(ctx, "header")) do
    local wire = (arg.wire:gsub("[A-Z]", function(c) return string.char(c:byte() + 32) end))
    if arg.val ~= nil and (wire == HEADER_AUTH or wire == declared) then
      -- A redirect to another origin drops what the registry knows.
      ctx.utility.clean_add(ctx, vs.stringify(arg.val))
      own = true
    end
  end
  if own then
    credential_mark(ctx, options, true)
    return spec, nil
  end

  -- Public APIs that need no auth omit the options.auth block entirely.
  if options.auth == nil then
    headers[HEADER_AUTH] = nil
    credential_mark(ctx, options, false)
    return spec, nil
  end

  -- A signing scheme places no credential: the hmac feature signs each attempt.
  if vs.getpath(options, "__derived__.scheme.kind") == "hmac" then
    headers[HEADER_AUTH] = nil
    return spec, nil
  end

  local name = auth_name(options)

  -- A credential left under the declared name would travel beside the renamed one.
  if name ~= HEADER_AUTH then
    headers[HEADER_AUTH] = nil
  end

  local apikey = vs.getprop(options, OPTION_APIKEY, NOT_FOUND)

  -- True HTTP Basic Auth joins the two credentials, base64-encoded - a single
  -- token in the header (the branch below) can never authenticate against
  -- an API that actually checks "Authorization: Basic base64(user:pass)".
  -- The password may be empty (RFC 7617): Lob, for one, documents the key as
  -- the user with a blank password ("curl -u key:").
  if vs.getpath(options, "auth.basic") == true then
    local secret = vs.getprop(options, OPTION_SECRET, NOT_FOUND)
    if secret == nil or secret == NOT_FOUND then
      secret = ""
    end

    local sent = not (apikey == nil
      or (type(apikey) == "string" and (apikey == NOT_FOUND or apikey == "")))
    if not sent then
      headers[name] = nil
    else
      local auth_prefix = ""
      local ap = vs.getpath(options, "auth.prefix")
      if type(ap) == "string" then
        auth_prefix = ap
      end
      local joined = base64(tostring(apikey) .. ":" .. tostring(secret))
      -- The joined, encoded pair is a wire form neither credential's own
      -- registration covers.
      ctx.utility.clean_add(ctx, joined)
      if auth_prefix == "" then
        headers[name] = joined
      else
        headers[name] = auth_prefix .. " " .. joined
      end
    end

    credential_mark(ctx, options, sent)
    return spec, nil
  end

  local sent = not (apikey == nil
    or (type(apikey) == "string" and (apikey == NOT_FOUND or apikey == "")))
  if sent then
    local auth_prefix = ""
    local ap = vs.getpath(options, "auth.prefix")
    if type(ap) == "string" then
      auth_prefix = ap
    end
    local apikey_val = ""
    if type(apikey) == "string" then
      apikey_val = apikey
    end
    -- Empty prefix (raw apiKey credential) must not add a leading space.
    if auth_prefix == "" then
      headers[name] = apikey_val
    else
      headers[name] = auth_prefix .. " " .. apikey_val
    end
  else
    headers[name] = nil
  end

  credential_mark(ctx, options, sent)
  return spec, nil
end

return prepare_auth_util
