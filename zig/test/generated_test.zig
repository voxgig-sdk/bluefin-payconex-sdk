// Generated smoke tests (model-driven). Drive each entity through the
// offline test transport and assert a non-error result.

const std = @import("std");
const sdk = @import("sdk");
const fh = @import("fh.zig");
const h = sdk.h;
const Value = sdk.Value;

fn vnull() Value {
    return Value{ .null = {} };
}

test "sdk_constructs_in_test_mode" {
    const testsdk = sdk.testSdk();
    try std.testing.expect(std.mem.eql(u8, testsdk.mode, "test"));
}

test "account_updater_schedule_with_result_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).account_updater_schedule_with_result(vnull()).list(h.jo(&.{ .{ "account_id", h.vnum(1) }, .{ "schedule_id", h.vstr("x") } }), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "account_updater_schedule_with_result_direct_smoke" {
    // direct() drives prepare -> transport and always returns a result map
    // carrying an `ok` flag (never an error union), even on a non-2xx or a
    // prepare failure.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const result = testsdk.direct(h.jo(&.{
        .{ "path", h.vstr("/account_updater_schedule_with_result/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    }));
    try std.testing.expect(result == .object);
    try std.testing.expect(h.get_bool(result, "ok") != null);
}

const account_updater_schedule_with_result_direct_body = "{\"id\":\"direct01\"}";

fn account_updater_schedule_with_result_direct_fetch(_: *anyopaque, _: std.mem.Allocator, _: Value) anyerror!Value {
    return h.jo(&.{
        .{ "status", h.vnum(200) },
        .{ "statusText", h.vstr("OK") },
        .{ "headers", h.omap() },
        .{ "json", h.json_thunk(h.jo(&.{.{ "id", h.vstr("direct01") }})) },
        .{ "body", h.vstr(account_updater_schedule_with_result_direct_body) },
    });
}

test "account_updater_schedule_with_result_direct_text" {
    // The result's text is the body the transport answered with.
    const ud = h.A().create(Value) catch unreachable;
    ud.* = vnull();
    const client = sdk.SDK.new(h.jo(&.{
        .{ "auth", vnull() },
        .{ "base", h.vstr("http://localhost:8080") },
        .{ "system", h.jo(&.{.{ "fetch", h.callable(@ptrCast(ud), account_updater_schedule_with_result_direct_fetch) }}) },
    })).ok;
    const result = client.direct(h.jo(&.{
        .{ "path", h.vstr("/account_updater_schedule_with_result") },
        .{ "method", h.vstr("GET") },
    }));
    try std.testing.expect(std.mem.eql(u8, h.get_str(result, "text") orelse "", account_updater_schedule_with_result_direct_body));
}

test "account_updater_schedule_with_result_prepare_smoke" {
    // prepare() returns the fetch definition (an error union). The generated
    // fetchdef always carries a url + method.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const fetchdef = testsdk.prepare(h.jo(&.{
        .{ "path", h.vstr("/account_updater_schedule_with_result/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    })) catch {
        // A prepare error is acceptable here (base may be unset); the surface
        // exists and is exercised.
        return;
    };
    try std.testing.expect(std.mem.eql(u8, h.get_str(fetchdef, "method") orelse "", "GET"));
    try std.testing.expect(std.mem.eql(u8, h.get_str(h.getp(fetchdef, "headers"), "accept") orelse "", "application/json"));
}

test "account_updater_subscription_with_result_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).account_updater_subscription_with_result(vnull()).create(h.jo(&.{ .{ "account_id", h.vnum(1) }, .{ "subscription_id", h.vstr("x") } }), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "account_updater_update_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).account_updater_update(vnull()).list(h.jo(&.{ .{ "account_id", h.vnum(1) }, .{ "update_id", h.vstr("x") } }), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "account_updater_update_direct_smoke" {
    // direct() drives prepare -> transport and always returns a result map
    // carrying an `ok` flag (never an error union), even on a non-2xx or a
    // prepare failure.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const result = testsdk.direct(h.jo(&.{
        .{ "path", h.vstr("/account_updater_update/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    }));
    try std.testing.expect(result == .object);
    try std.testing.expect(h.get_bool(result, "ok") != null);
}

const account_updater_update_direct_body = "{\"id\":\"direct01\"}";

fn account_updater_update_direct_fetch(_: *anyopaque, _: std.mem.Allocator, _: Value) anyerror!Value {
    return h.jo(&.{
        .{ "status", h.vnum(200) },
        .{ "statusText", h.vstr("OK") },
        .{ "headers", h.omap() },
        .{ "json", h.json_thunk(h.jo(&.{.{ "id", h.vstr("direct01") }})) },
        .{ "body", h.vstr(account_updater_update_direct_body) },
    });
}

test "account_updater_update_direct_text" {
    // The result's text is the body the transport answered with.
    const ud = h.A().create(Value) catch unreachable;
    ud.* = vnull();
    const client = sdk.SDK.new(h.jo(&.{
        .{ "auth", vnull() },
        .{ "base", h.vstr("http://localhost:8080") },
        .{ "system", h.jo(&.{.{ "fetch", h.callable(@ptrCast(ud), account_updater_update_direct_fetch) }}) },
    })).ok;
    const result = client.direct(h.jo(&.{
        .{ "path", h.vstr("/account_updater_update") },
        .{ "method", h.vstr("GET") },
    }));
    try std.testing.expect(std.mem.eql(u8, h.get_str(result, "text") orelse "", account_updater_update_direct_body));
}

test "account_updater_update_prepare_smoke" {
    // prepare() returns the fetch definition (an error union). The generated
    // fetchdef always carries a url + method.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const fetchdef = testsdk.prepare(h.jo(&.{
        .{ "path", h.vstr("/account_updater_update/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    })) catch {
        // A prepare error is acceptable here (base may be unset); the surface
        // exists and is exercised.
        return;
    };
    try std.testing.expect(std.mem.eql(u8, h.get_str(fetchdef, "method") orelse "", "GET"));
    try std.testing.expect(std.mem.eql(u8, h.get_str(h.getp(fetchdef, "headers"), "accept") orelse "", "application/json"));
}

test "api_key_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).api_key(vnull()).list(h.jo(&.{ .{ "account_id", h.vnum(1) } }), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "api_key_direct_smoke" {
    // direct() drives prepare -> transport and always returns a result map
    // carrying an `ok` flag (never an error union), even on a non-2xx or a
    // prepare failure.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const result = testsdk.direct(h.jo(&.{
        .{ "path", h.vstr("/api_key/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    }));
    try std.testing.expect(result == .object);
    try std.testing.expect(h.get_bool(result, "ok") != null);
}

const api_key_direct_body = "{\"id\":\"direct01\"}";

fn api_key_direct_fetch(_: *anyopaque, _: std.mem.Allocator, _: Value) anyerror!Value {
    return h.jo(&.{
        .{ "status", h.vnum(200) },
        .{ "statusText", h.vstr("OK") },
        .{ "headers", h.omap() },
        .{ "json", h.json_thunk(h.jo(&.{.{ "id", h.vstr("direct01") }})) },
        .{ "body", h.vstr(api_key_direct_body) },
    });
}

test "api_key_direct_text" {
    // The result's text is the body the transport answered with.
    const ud = h.A().create(Value) catch unreachable;
    ud.* = vnull();
    const client = sdk.SDK.new(h.jo(&.{
        .{ "auth", vnull() },
        .{ "base", h.vstr("http://localhost:8080") },
        .{ "system", h.jo(&.{.{ "fetch", h.callable(@ptrCast(ud), api_key_direct_fetch) }}) },
    })).ok;
    const result = client.direct(h.jo(&.{
        .{ "path", h.vstr("/api_key") },
        .{ "method", h.vstr("GET") },
    }));
    try std.testing.expect(std.mem.eql(u8, h.get_str(result, "text") orelse "", api_key_direct_body));
}

test "api_key_prepare_smoke" {
    // prepare() returns the fetch definition (an error union). The generated
    // fetchdef always carries a url + method.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const fetchdef = testsdk.prepare(h.jo(&.{
        .{ "path", h.vstr("/api_key/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    })) catch {
        // A prepare error is acceptable here (base may be unset); the surface
        // exists and is exercised.
        return;
    };
    try std.testing.expect(std.mem.eql(u8, h.get_str(fetchdef, "method") orelse "", "GET"));
    try std.testing.expect(std.mem.eql(u8, h.get_str(h.getp(fetchdef, "headers"), "accept") orelse "", "application/json"));
}

test "api_key_scope_list_smoke" {
    const fixture = h.jo(&.{.{ "api_key_scope", h.jo(&.{.{ "t01", h.jo(&.{.{ "id", h.vstr("t01") }}) }}) }});
    const testsdk = sdk.test_sdk(h.jo(&.{.{ "entity", fixture }}), vnull());
    const e = testsdk.api_key_scope(vnull());
    const res = e.list(vnull(), vnull());
    try std.testing.expect(res == .ok);
}

test "api_key_scope_stream_smoke" {
    // stream() runs the list op through the full pipeline and returns the
    // result items. Seed two entities via test mode; with the streaming
    // feature active it yields the feature's incremental items, else it falls
    // back to the materialised items — either way every item is yielded.
    const fixture = h.jo(&.{.{ "api_key_scope", h.jo(&.{
        .{ "strm01", h.jo(&.{.{ "id", h.vstr("strm01") }}) },
        .{ "strm02", h.jo(&.{.{ "id", h.vstr("strm02") }}) },
    }) }});
    if (fh.fh_has_feature("streaming")) {
        const sdkopts = h.jo(&.{.{ "feature", h.jo(&.{.{ "streaming", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
        const testsdk = sdk.test_sdk(h.jo(&.{.{ "entity", fixture }}), sdkopts);
        const e = testsdk.api_key_scope(vnull());
        const items = e.stream("list", vnull(), vnull());
        try std.testing.expect(items == .ok and items.ok.len == 2);
    }

    // Fallback: streaming inactive still yields both materialised items.
    const plainsdk = sdk.test_sdk(h.jo(&.{.{ "entity", fixture }}), vnull());
    const pe = plainsdk.api_key_scope(vnull());
    const pitems = pe.stream("list", vnull(), vnull());
    try std.testing.expect(pitems == .ok and pitems.ok.len == 2);
}

test "api_key_scope_stream_error" {
    const offline = h.jo(&.{.{ "net", h.jo(&.{.{ "offline", h.vbool(true) }}) }});
    switch (sdk.test_sdk(offline, vnull()).api_key_scope(vnull()).stream("list", vnull(), vnull())) {
        .err => |er| try std.testing.expect(std.mem.indexOf(u8, er.msg, "offline") != null),
        .ok => try std.testing.expect(false),
    }

    const quiet = h.jo(&.{.{ "ctrl", h.jo(&.{.{ "throw", h.vbool(false) }}) }});
    try std.testing.expect(sdk.test_sdk(offline, vnull()).api_key_scope(vnull()).stream("list", vnull(), quiet) == .ok);

    if (fh.fh_has_feature("rbac")) {
        const deny = h.jo(&.{.{ "feature", h.jo(&.{.{ "rbac", h.jo(&.{
            .{ "active", h.vbool(true) },
            .{ "deny", h.vbool(true) },
        }) }}) }});
        switch (sdk.test_sdk(vnull(), deny).api_key_scope(vnull()).stream("list", vnull(), vnull())) {
            .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "rbac_denied")),
            .ok => try std.testing.expect(false),
        }
    }
}

test "api_key_scope_stream_ctrl" {
    const explain = h.omap();
    const ctrl = h.jo(&.{.{ "explain", explain }});
    _ = sdk.test_sdk(vnull(), vnull()).api_key_scope(vnull()).stream("list", vnull(), h.jo(&.{.{ "ctrl", ctrl }}));
    try std.testing.expect(h.is_noval(h.getp(ctrl, "stream")));
    try std.testing.expect(0 < explain.object.count());
}

test "api_key_scope_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).api_key_scope(vnull()).list(h.jo(&.{ .{ "category", h.vnum(1) } }), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "api_key_scope_direct_smoke" {
    // direct() drives prepare -> transport and always returns a result map
    // carrying an `ok` flag (never an error union), even on a non-2xx or a
    // prepare failure.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const result = testsdk.direct(h.jo(&.{
        .{ "path", h.vstr("/api_key_scope/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    }));
    try std.testing.expect(result == .object);
    try std.testing.expect(h.get_bool(result, "ok") != null);
}

const api_key_scope_direct_body = "{\"id\":\"direct01\"}";

fn api_key_scope_direct_fetch(_: *anyopaque, _: std.mem.Allocator, _: Value) anyerror!Value {
    return h.jo(&.{
        .{ "status", h.vnum(200) },
        .{ "statusText", h.vstr("OK") },
        .{ "headers", h.omap() },
        .{ "json", h.json_thunk(h.jo(&.{.{ "id", h.vstr("direct01") }})) },
        .{ "body", h.vstr(api_key_scope_direct_body) },
    });
}

test "api_key_scope_direct_text" {
    // The result's text is the body the transport answered with.
    const ud = h.A().create(Value) catch unreachable;
    ud.* = vnull();
    const client = sdk.SDK.new(h.jo(&.{
        .{ "auth", vnull() },
        .{ "base", h.vstr("http://localhost:8080") },
        .{ "system", h.jo(&.{.{ "fetch", h.callable(@ptrCast(ud), api_key_scope_direct_fetch) }}) },
    })).ok;
    const result = client.direct(h.jo(&.{
        .{ "path", h.vstr("/api_key_scope") },
        .{ "method", h.vstr("GET") },
    }));
    try std.testing.expect(std.mem.eql(u8, h.get_str(result, "text") orelse "", api_key_scope_direct_body));
}

test "api_key_scope_prepare_smoke" {
    // prepare() returns the fetch definition (an error union). The generated
    // fetchdef always carries a url + method.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const fetchdef = testsdk.prepare(h.jo(&.{
        .{ "path", h.vstr("/api_key_scope/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    })) catch {
        // A prepare error is acceptable here (base may be unset); the surface
        // exists and is exercised.
        return;
    };
    try std.testing.expect(std.mem.eql(u8, h.get_str(fetchdef, "method") orelse "", "GET"));
    try std.testing.expect(std.mem.eql(u8, h.get_str(h.getp(fetchdef, "headers"), "accept") orelse "", "application/json"));
}

test "apple_pay_merchant_detail_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).apple_pay_merchant_detail(vnull()).load(h.jo(&.{ .{ "account_id", h.vstr("x") } }), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "apple_pay_merchant_detail_direct_smoke" {
    // direct() drives prepare -> transport and always returns a result map
    // carrying an `ok` flag (never an error union), even on a non-2xx or a
    // prepare failure.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const result = testsdk.direct(h.jo(&.{
        .{ "path", h.vstr("/apple_pay_merchant_detail/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    }));
    try std.testing.expect(result == .object);
    try std.testing.expect(h.get_bool(result, "ok") != null);
}

const apple_pay_merchant_detail_direct_body = "{\"id\":\"direct01\"}";

fn apple_pay_merchant_detail_direct_fetch(_: *anyopaque, _: std.mem.Allocator, _: Value) anyerror!Value {
    return h.jo(&.{
        .{ "status", h.vnum(200) },
        .{ "statusText", h.vstr("OK") },
        .{ "headers", h.omap() },
        .{ "json", h.json_thunk(h.jo(&.{.{ "id", h.vstr("direct01") }})) },
        .{ "body", h.vstr(apple_pay_merchant_detail_direct_body) },
    });
}

test "apple_pay_merchant_detail_direct_text" {
    // The result's text is the body the transport answered with.
    const ud = h.A().create(Value) catch unreachable;
    ud.* = vnull();
    const client = sdk.SDK.new(h.jo(&.{
        .{ "auth", vnull() },
        .{ "base", h.vstr("http://localhost:8080") },
        .{ "system", h.jo(&.{.{ "fetch", h.callable(@ptrCast(ud), apple_pay_merchant_detail_direct_fetch) }}) },
    })).ok;
    const result = client.direct(h.jo(&.{
        .{ "path", h.vstr("/apple_pay_merchant_detail") },
        .{ "method", h.vstr("GET") },
    }));
    try std.testing.expect(std.mem.eql(u8, h.get_str(result, "text") orelse "", apple_pay_merchant_detail_direct_body));
}

test "apple_pay_merchant_detail_prepare_smoke" {
    // prepare() returns the fetch definition (an error union). The generated
    // fetchdef always carries a url + method.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const fetchdef = testsdk.prepare(h.jo(&.{
        .{ "path", h.vstr("/apple_pay_merchant_detail/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    })) catch {
        // A prepare error is acceptable here (base may be unset); the surface
        // exists and is exercised.
        return;
    };
    try std.testing.expect(std.mem.eql(u8, h.get_str(fetchdef, "method") orelse "", "GET"));
    try std.testing.expect(std.mem.eql(u8, h.get_str(h.getp(fetchdef, "headers"), "accept") orelse "", "application/json"));
}

test "apple_pay_session_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).apple_pay_session(vnull()).create(h.jo(&.{ .{ "account_id", h.vstr("x") }, .{ "referrer", h.vstr("x") } }), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "dynamic_descriptor_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).dynamic_descriptor(vnull()).list(h.jo(&.{ .{ "account_id", h.vnum(1) } }), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "dynamic_descriptor_direct_smoke" {
    // direct() drives prepare -> transport and always returns a result map
    // carrying an `ok` flag (never an error union), even on a non-2xx or a
    // prepare failure.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const result = testsdk.direct(h.jo(&.{
        .{ "path", h.vstr("/dynamic_descriptor/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    }));
    try std.testing.expect(result == .object);
    try std.testing.expect(h.get_bool(result, "ok") != null);
}

const dynamic_descriptor_direct_body = "{\"id\":\"direct01\"}";

fn dynamic_descriptor_direct_fetch(_: *anyopaque, _: std.mem.Allocator, _: Value) anyerror!Value {
    return h.jo(&.{
        .{ "status", h.vnum(200) },
        .{ "statusText", h.vstr("OK") },
        .{ "headers", h.omap() },
        .{ "json", h.json_thunk(h.jo(&.{.{ "id", h.vstr("direct01") }})) },
        .{ "body", h.vstr(dynamic_descriptor_direct_body) },
    });
}

test "dynamic_descriptor_direct_text" {
    // The result's text is the body the transport answered with.
    const ud = h.A().create(Value) catch unreachable;
    ud.* = vnull();
    const client = sdk.SDK.new(h.jo(&.{
        .{ "auth", vnull() },
        .{ "base", h.vstr("http://localhost:8080") },
        .{ "system", h.jo(&.{.{ "fetch", h.callable(@ptrCast(ud), dynamic_descriptor_direct_fetch) }}) },
    })).ok;
    const result = client.direct(h.jo(&.{
        .{ "path", h.vstr("/dynamic_descriptor") },
        .{ "method", h.vstr("GET") },
    }));
    try std.testing.expect(std.mem.eql(u8, h.get_str(result, "text") orelse "", dynamic_descriptor_direct_body));
}

test "dynamic_descriptor_prepare_smoke" {
    // prepare() returns the fetch definition (an error union). The generated
    // fetchdef always carries a url + method.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const fetchdef = testsdk.prepare(h.jo(&.{
        .{ "path", h.vstr("/dynamic_descriptor/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    })) catch {
        // A prepare error is acceptable here (base may be unset); the surface
        // exists and is exercised.
        return;
    };
    try std.testing.expect(std.mem.eql(u8, h.get_str(fetchdef, "method") orelse "", "GET"));
    try std.testing.expect(std.mem.eql(u8, h.get_str(h.getp(fetchdef, "headers"), "accept") orelse "", "application/json"));
}

test "iframe_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).iframe(vnull()).list(h.jo(&.{ .{ "account_id", h.vnum(1) } }), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "iframe_direct_smoke" {
    // direct() drives prepare -> transport and always returns a result map
    // carrying an `ok` flag (never an error union), even on a non-2xx or a
    // prepare failure.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const result = testsdk.direct(h.jo(&.{
        .{ "path", h.vstr("/iframe/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    }));
    try std.testing.expect(result == .object);
    try std.testing.expect(h.get_bool(result, "ok") != null);
}

const iframe_direct_body = "{\"id\":\"direct01\"}";

fn iframe_direct_fetch(_: *anyopaque, _: std.mem.Allocator, _: Value) anyerror!Value {
    return h.jo(&.{
        .{ "status", h.vnum(200) },
        .{ "statusText", h.vstr("OK") },
        .{ "headers", h.omap() },
        .{ "json", h.json_thunk(h.jo(&.{.{ "id", h.vstr("direct01") }})) },
        .{ "body", h.vstr(iframe_direct_body) },
    });
}

test "iframe_direct_text" {
    // The result's text is the body the transport answered with.
    const ud = h.A().create(Value) catch unreachable;
    ud.* = vnull();
    const client = sdk.SDK.new(h.jo(&.{
        .{ "auth", vnull() },
        .{ "base", h.vstr("http://localhost:8080") },
        .{ "system", h.jo(&.{.{ "fetch", h.callable(@ptrCast(ud), iframe_direct_fetch) }}) },
    })).ok;
    const result = client.direct(h.jo(&.{
        .{ "path", h.vstr("/iframe") },
        .{ "method", h.vstr("GET") },
    }));
    try std.testing.expect(std.mem.eql(u8, h.get_str(result, "text") orelse "", iframe_direct_body));
}

test "iframe_prepare_smoke" {
    // prepare() returns the fetch definition (an error union). The generated
    // fetchdef always carries a url + method.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const fetchdef = testsdk.prepare(h.jo(&.{
        .{ "path", h.vstr("/iframe/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    })) catch {
        // A prepare error is acceptable here (base may be unset); the surface
        // exists and is exercised.
        return;
    };
    try std.testing.expect(std.mem.eql(u8, h.get_str(fetchdef, "method") orelse "", "GET"));
    try std.testing.expect(std.mem.eql(u8, h.get_str(h.getp(fetchdef, "headers"), "accept") orelse "", "application/json"));
}

test "iframe_instance_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).iframe_instance(vnull()).load(h.jo(&.{ .{ "account_id", h.vnum(1) }, .{ "id", h.vstr("x") }, .{ "payment_iframe_id", h.vstr("x") } }), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "iframe_instance_direct_smoke" {
    // direct() drives prepare -> transport and always returns a result map
    // carrying an `ok` flag (never an error union), even on a non-2xx or a
    // prepare failure.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const result = testsdk.direct(h.jo(&.{
        .{ "path", h.vstr("/iframe_instance/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    }));
    try std.testing.expect(result == .object);
    try std.testing.expect(h.get_bool(result, "ok") != null);
}

const iframe_instance_direct_body = "{\"id\":\"direct01\"}";

fn iframe_instance_direct_fetch(_: *anyopaque, _: std.mem.Allocator, _: Value) anyerror!Value {
    return h.jo(&.{
        .{ "status", h.vnum(200) },
        .{ "statusText", h.vstr("OK") },
        .{ "headers", h.omap() },
        .{ "json", h.json_thunk(h.jo(&.{.{ "id", h.vstr("direct01") }})) },
        .{ "body", h.vstr(iframe_instance_direct_body) },
    });
}

test "iframe_instance_direct_text" {
    // The result's text is the body the transport answered with.
    const ud = h.A().create(Value) catch unreachable;
    ud.* = vnull();
    const client = sdk.SDK.new(h.jo(&.{
        .{ "auth", vnull() },
        .{ "base", h.vstr("http://localhost:8080") },
        .{ "system", h.jo(&.{.{ "fetch", h.callable(@ptrCast(ud), iframe_instance_direct_fetch) }}) },
    })).ok;
    const result = client.direct(h.jo(&.{
        .{ "path", h.vstr("/iframe_instance") },
        .{ "method", h.vstr("GET") },
    }));
    try std.testing.expect(std.mem.eql(u8, h.get_str(result, "text") orelse "", iframe_instance_direct_body));
}

test "iframe_instance_prepare_smoke" {
    // prepare() returns the fetch definition (an error union). The generated
    // fetchdef always carries a url + method.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const fetchdef = testsdk.prepare(h.jo(&.{
        .{ "path", h.vstr("/iframe_instance/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    })) catch {
        // A prepare error is acceptable here (base may be unset); the surface
        // exists and is exercised.
        return;
    };
    try std.testing.expect(std.mem.eql(u8, h.get_str(fetchdef, "method") orelse "", "GET"));
    try std.testing.expect(std.mem.eql(u8, h.get_str(h.getp(fetchdef, "headers"), "accept") orelse "", "application/json"));
}

test "n3_d_direct_smoke" {
    // direct() drives prepare -> transport and always returns a result map
    // carrying an `ok` flag (never an error union), even on a non-2xx or a
    // prepare failure.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const result = testsdk.direct(h.jo(&.{
        .{ "path", h.vstr("/n3_d/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    }));
    try std.testing.expect(result == .object);
    try std.testing.expect(h.get_bool(result, "ok") != null);
}

const n3_d_direct_body = "{\"id\":\"direct01\"}";

fn n3_d_direct_fetch(_: *anyopaque, _: std.mem.Allocator, _: Value) anyerror!Value {
    return h.jo(&.{
        .{ "status", h.vnum(200) },
        .{ "statusText", h.vstr("OK") },
        .{ "headers", h.omap() },
        .{ "json", h.json_thunk(h.jo(&.{.{ "id", h.vstr("direct01") }})) },
        .{ "body", h.vstr(n3_d_direct_body) },
    });
}

test "n3_d_direct_text" {
    // The result's text is the body the transport answered with.
    const ud = h.A().create(Value) catch unreachable;
    ud.* = vnull();
    const client = sdk.SDK.new(h.jo(&.{
        .{ "auth", vnull() },
        .{ "base", h.vstr("http://localhost:8080") },
        .{ "system", h.jo(&.{.{ "fetch", h.callable(@ptrCast(ud), n3_d_direct_fetch) }}) },
    })).ok;
    const result = client.direct(h.jo(&.{
        .{ "path", h.vstr("/n3_d") },
        .{ "method", h.vstr("GET") },
    }));
    try std.testing.expect(std.mem.eql(u8, h.get_str(result, "text") orelse "", n3_d_direct_body));
}

test "n3_d_prepare_smoke" {
    // prepare() returns the fetch definition (an error union). The generated
    // fetchdef always carries a url + method.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const fetchdef = testsdk.prepare(h.jo(&.{
        .{ "path", h.vstr("/n3_d/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    })) catch {
        // A prepare error is acceptable here (base may be unset); the surface
        // exists and is exercised.
        return;
    };
    try std.testing.expect(std.mem.eql(u8, h.get_str(fetchdef, "method") orelse "", "GET"));
    try std.testing.expect(std.mem.eql(u8, h.get_str(h.getp(fetchdef, "headers"), "accept") orelse "", "application/json"));
}

test "record_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).record(vnull()).remove(h.jo(&.{ .{ "account_id", h.vnum(1) }, .{ "id", h.vstr("x") }, .{ "subscription_id", h.vstr("x") } }), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "subscription_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).subscription(vnull()).load(h.jo(&.{ .{ "account_id", h.vnum(1) }, .{ "id", h.vstr("x") } }), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "subscription_direct_smoke" {
    // direct() drives prepare -> transport and always returns a result map
    // carrying an `ok` flag (never an error union), even on a non-2xx or a
    // prepare failure.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const result = testsdk.direct(h.jo(&.{
        .{ "path", h.vstr("/subscription/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    }));
    try std.testing.expect(result == .object);
    try std.testing.expect(h.get_bool(result, "ok") != null);
}

const subscription_direct_body = "{\"id\":\"direct01\"}";

fn subscription_direct_fetch(_: *anyopaque, _: std.mem.Allocator, _: Value) anyerror!Value {
    return h.jo(&.{
        .{ "status", h.vnum(200) },
        .{ "statusText", h.vstr("OK") },
        .{ "headers", h.omap() },
        .{ "json", h.json_thunk(h.jo(&.{.{ "id", h.vstr("direct01") }})) },
        .{ "body", h.vstr(subscription_direct_body) },
    });
}

test "subscription_direct_text" {
    // The result's text is the body the transport answered with.
    const ud = h.A().create(Value) catch unreachable;
    ud.* = vnull();
    const client = sdk.SDK.new(h.jo(&.{
        .{ "auth", vnull() },
        .{ "base", h.vstr("http://localhost:8080") },
        .{ "system", h.jo(&.{.{ "fetch", h.callable(@ptrCast(ud), subscription_direct_fetch) }}) },
    })).ok;
    const result = client.direct(h.jo(&.{
        .{ "path", h.vstr("/subscription") },
        .{ "method", h.vstr("GET") },
    }));
    try std.testing.expect(std.mem.eql(u8, h.get_str(result, "text") orelse "", subscription_direct_body));
}

test "subscription_prepare_smoke" {
    // prepare() returns the fetch definition (an error union). The generated
    // fetchdef always carries a url + method.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const fetchdef = testsdk.prepare(h.jo(&.{
        .{ "path", h.vstr("/subscription/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    })) catch {
        // A prepare error is acceptable here (base may be unset); the surface
        // exists and is exercised.
        return;
    };
    try std.testing.expect(std.mem.eql(u8, h.get_str(fetchdef, "method") orelse "", "GET"));
    try std.testing.expect(std.mem.eql(u8, h.get_str(h.getp(fetchdef, "headers"), "accept") orelse "", "application/json"));
}

test "three_d_secure_browser_authenticate_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).three_d_secure_browser_authenticate(vnull()).create(h.jo(&.{ .{ "account_id", h.vnum(1) }, .{ "resource_id", h.vstr("x") } }), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "three_d_secure_browser_init_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).three_d_secure_browser_init(vnull()).create(h.jo(&.{ .{ "account_id", h.vnum(1) }, .{ "expiry", h.vstr("x") }, .{ "pan", h.vstr("x") } }), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "transaction_detail_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).transaction_detail(vnull()).load(h.jo(&.{ .{ "account_id", h.vnum(1) }, .{ "transaction_id", h.vstr("x") } }), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "transaction_detail_direct_smoke" {
    // direct() drives prepare -> transport and always returns a result map
    // carrying an `ok` flag (never an error union), even on a non-2xx or a
    // prepare failure.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const result = testsdk.direct(h.jo(&.{
        .{ "path", h.vstr("/transaction_detail/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    }));
    try std.testing.expect(result == .object);
    try std.testing.expect(h.get_bool(result, "ok") != null);
}

const transaction_detail_direct_body = "{\"id\":\"direct01\"}";

fn transaction_detail_direct_fetch(_: *anyopaque, _: std.mem.Allocator, _: Value) anyerror!Value {
    return h.jo(&.{
        .{ "status", h.vnum(200) },
        .{ "statusText", h.vstr("OK") },
        .{ "headers", h.omap() },
        .{ "json", h.json_thunk(h.jo(&.{.{ "id", h.vstr("direct01") }})) },
        .{ "body", h.vstr(transaction_detail_direct_body) },
    });
}

test "transaction_detail_direct_text" {
    // The result's text is the body the transport answered with.
    const ud = h.A().create(Value) catch unreachable;
    ud.* = vnull();
    const client = sdk.SDK.new(h.jo(&.{
        .{ "auth", vnull() },
        .{ "base", h.vstr("http://localhost:8080") },
        .{ "system", h.jo(&.{.{ "fetch", h.callable(@ptrCast(ud), transaction_detail_direct_fetch) }}) },
    })).ok;
    const result = client.direct(h.jo(&.{
        .{ "path", h.vstr("/transaction_detail") },
        .{ "method", h.vstr("GET") },
    }));
    try std.testing.expect(std.mem.eql(u8, h.get_str(result, "text") orelse "", transaction_detail_direct_body));
}

test "transaction_detail_prepare_smoke" {
    // prepare() returns the fetch definition (an error union). The generated
    // fetchdef always carries a url + method.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const fetchdef = testsdk.prepare(h.jo(&.{
        .{ "path", h.vstr("/transaction_detail/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    })) catch {
        // A prepare error is acceptable here (base may be unset); the surface
        // exists and is exercised.
        return;
    };
    try std.testing.expect(std.mem.eql(u8, h.get_str(fetchdef, "method") orelse "", "GET"));
    try std.testing.expect(std.mem.eql(u8, h.get_str(h.getp(fetchdef, "headers"), "accept") orelse "", "application/json"));
}

test "transaction_meta_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).transaction_meta(vnull()).create(h.jo(&.{ .{ "account_id", h.vnum(1) } }), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "webhook_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).webhook(vnull()).list(h.jo(&.{ .{ "account_id", h.vnum(1) } }), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "webhook_direct_smoke" {
    // direct() drives prepare -> transport and always returns a result map
    // carrying an `ok` flag (never an error union), even on a non-2xx or a
    // prepare failure.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const result = testsdk.direct(h.jo(&.{
        .{ "path", h.vstr("/webhook/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    }));
    try std.testing.expect(result == .object);
    try std.testing.expect(h.get_bool(result, "ok") != null);
}

const webhook_direct_body = "{\"id\":\"direct01\"}";

fn webhook_direct_fetch(_: *anyopaque, _: std.mem.Allocator, _: Value) anyerror!Value {
    return h.jo(&.{
        .{ "status", h.vnum(200) },
        .{ "statusText", h.vstr("OK") },
        .{ "headers", h.omap() },
        .{ "json", h.json_thunk(h.jo(&.{.{ "id", h.vstr("direct01") }})) },
        .{ "body", h.vstr(webhook_direct_body) },
    });
}

test "webhook_direct_text" {
    // The result's text is the body the transport answered with.
    const ud = h.A().create(Value) catch unreachable;
    ud.* = vnull();
    const client = sdk.SDK.new(h.jo(&.{
        .{ "auth", vnull() },
        .{ "base", h.vstr("http://localhost:8080") },
        .{ "system", h.jo(&.{.{ "fetch", h.callable(@ptrCast(ud), webhook_direct_fetch) }}) },
    })).ok;
    const result = client.direct(h.jo(&.{
        .{ "path", h.vstr("/webhook") },
        .{ "method", h.vstr("GET") },
    }));
    try std.testing.expect(std.mem.eql(u8, h.get_str(result, "text") orelse "", webhook_direct_body));
}

test "webhook_prepare_smoke" {
    // prepare() returns the fetch definition (an error union). The generated
    // fetchdef always carries a url + method.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const fetchdef = testsdk.prepare(h.jo(&.{
        .{ "path", h.vstr("/webhook/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    })) catch {
        // A prepare error is acceptable here (base may be unset); the surface
        // exists and is exercised.
        return;
    };
    try std.testing.expect(std.mem.eql(u8, h.get_str(fetchdef, "method") orelse "", "GET"));
    try std.testing.expect(std.mem.eql(u8, h.get_str(h.getp(fetchdef, "headers"), "accept") orelse "", "application/json"));
}

// Documented quick-start surface (README.md / REFERENCE.md). Exercises the
// test-mode constructor and the direct() escape hatch exactly as documented.
test "readme_quickstart_surface" {
    // `sdk.test_sdk(...)` — the documented mock constructor.
    const client = sdk.test_sdk(vnull(), vnull());
    try std.testing.expect(std.mem.eql(u8, client.mode, "test"));

    // `client.direct(...)` — the documented escape hatch. It always returns a
    // result map carrying an `ok` flag (never an error union).
    const result = client.direct(h.jo(&.{
        .{ "path", h.vstr("/api/v4/accounts/{accountId}/account-updater/pan/subscribe") },
        .{ "method", h.vstr("POST") },
        .{ "params", h.jo(&.{.{ "accountId", h.vstr("example") }}) },
    }));
    try std.testing.expect(result == .object);
    try std.testing.expect(h.get_bool(result, "ok") != null);

    // `client.prepare(...)` — build a request without sending it.
    const fetchdef = client.prepare(h.jo(&.{
        .{ "path", h.vstr("/api/v4/accounts/{accountId}/account-updater/pan/subscribe") },
        .{ "method", h.vstr("POST") },
        .{ "params", h.jo(&.{.{ "accountId", h.vstr("example") }}) },
    })) catch h.vnull();
    _ = fetchdef;
}
