package entity

import (
	"encoding/json"
	"fmt"

	"github.com/voxgig-sdk/bluefin-payconex-sdk/go/core"

	vs "github.com/voxgig-sdk/bluefin-payconex-sdk/go/utility/struct"
)

type ApplePayMerchantDetailEntity struct {
	name    string
	client  *core.BluefinPayconexSDK
	utility *core.Utility
	entopts map[string]any
	data    any
	match   map[string]any
	entctx  *core.Context
	deleted bool
	// What the last transfer of each binary slot recorded, and the token of
	// its last kept partial.
	binaryInfo  map[string]map[string]any
	binaryToken map[string]map[string]any
}

// `active` is the one entity option; any other member of the accessor's
// argument starts the match, so `client.Moon(map[string]any{"planet_id": ...})`
// names the parent.
func NewApplePayMerchantDetailEntity(client *core.BluefinPayconexSDK, entarg map[string]any) *ApplePayMerchantDetailEntity {
	entopts := map[string]any{}
	match := map[string]any{}
	for k, v := range entarg {
		if k == "active" {
			entopts[k] = v
		} else {
			match[k] = v
		}
	}
	if _, ok := entopts["active"]; !ok {
		entopts["active"] = true
	} else if entopts["active"] == false {
		// keep false
	} else {
		entopts["active"] = true
	}

	e := &ApplePayMerchantDetailEntity{
		name:    "apple_pay_merchant_detail",
		client:  client,
		utility: client.GetUtility(),
		entopts: entopts,
		data:    map[string]any{},
		match:   match,
	}
	if cloned := core.ToMapAny(vs.Clone(match)); cloned != nil {
		e.match = cloned
	}

	e.entctx = e.utility.MakeContext(map[string]any{
		"entity":  e,
		"entopts": entopts,
	}, client.GetRootCtx())

	e.utility.FeatureHook(e.entctx, "PostConstructEntity")

	return e
}

func (e *ApplePayMerchantDetailEntity) GetName() string { return e.name }

// An entity prints and serialises as its data, as ts's toString and toJSON
// do: the client it holds carries the options.
func (e *ApplePayMerchantDetailEntity) String() string {
	return "ApplePayMerchantDetail " + vs.Jsonify(e.data, map[string]any{"indent": 0})
}

func (e *ApplePayMerchantDetailEntity) GoString() string {
	return e.String()
}

func (e *ApplePayMerchantDetailEntity) MarshalJSON() ([]byte, error) {
	data, ok := e.data.(map[string]any)
	if !ok {
		return json.Marshal(e.data)
	}
	out := map[string]any{}
	for k, v := range data {
		out[k] = v
	}
	out["voxgig$entity"] = "ApplePayMerchantDetail"
	return json.Marshal(out)
}

func (e *ApplePayMerchantDetailEntity) MarkDeleted() {
	e.deleted = true
}


func (e *ApplePayMerchantDetailEntity) BinaryInfo(slot string) map[string]any {
	return e.binaryInfo[slot]
}

func (e *ApplePayMerchantDetailEntity) SetBinaryInfo(slot string, info map[string]any) {
	if nil == e.binaryInfo {
		e.binaryInfo = map[string]map[string]any{}
	}
	e.binaryInfo[slot] = info
}

func (e *ApplePayMerchantDetailEntity) BinaryToken(slot string) map[string]any {
	return e.binaryToken[slot]
}

func (e *ApplePayMerchantDetailEntity) SetBinaryToken(slot string, token map[string]any) {
	if nil == token {
		delete(e.binaryToken, slot)
		return
	}
	if nil == e.binaryToken {
		e.binaryToken = map[string]map[string]any{}
	}
	e.binaryToken[slot] = token
}

// Deleted reports whether a remove has marked this instance deleted.
func (e *ApplePayMerchantDetailEntity) Deleted() bool {
	return e.deleted
}


func (e *ApplePayMerchantDetailEntity) Make() core.Entity {
	opts := map[string]any{}
	for k, v := range e.entopts {
		opts[k] = v
	}
	return NewApplePayMerchantDetailEntity(e.client, opts)
}



// A record never holds a binary source: setting one panics with the SDK's
// binary_source_refused, Go's form of the throw, and leaves the record as it was.
func (e *ApplePayMerchantDetailEntity) Data(args ...any) any {
	if len(args) > 0 && args[0] != nil {
		if at, found := core.SourceAt(args[0]); found {
			panic(e.entctx.MakeError("binary_source_refused", "A binary source was passed to "+
				"Data() in \""+at+"\": a record never holds one. Send it with the operation that "+
				"declares the field, or with entity.Binary(slot).Put()."))
		}
		e.data = vs.Clone(args[0])
		e.utility.FeatureHook(e.entctx, "SetData")
	}

	e.utility.FeatureHook(e.entctx, "GetData")
	out := vs.Clone(e.data)
	return out
}

func (e *ApplePayMerchantDetailEntity) Match(args ...any) any {
	if len(args) > 0 && args[0] != nil {
		e.match = core.ToMapAny(vs.Clone(args[0]))
		if e.match == nil {
			e.match = map[string]any{}
		}
		e.utility.FeatureHook(e.entctx, "SetMatch")
	}

	e.utility.FeatureHook(e.entctx, "GetMatch")
	out := vs.Clone(e.match)
	return out
}

// DataTyped is the statically-typed accessor for this entity's data. With no
// argument it returns the current data as an ApplePayMerchantDetail; with an argument it
// sets the data and returns the stored value. It delegates to the untyped Data
// (identical runtime) and converts at the typed boundary.
func (e *ApplePayMerchantDetailEntity) DataTyped(data ...ApplePayMerchantDetail) ApplePayMerchantDetail {
	if len(data) > 0 {
		return typedFrom[ApplePayMerchantDetail](e.Data(asMap(data[0])))
	}
	return typedFrom[ApplePayMerchantDetail](e.Data())
}

// MatchTyped mirrors DataTyped for the entity's match filter. The match is a
// partial of the entity, so it round-trips through ApplePayMerchantDetail (all fields
// optional at the wire level).
func (e *ApplePayMerchantDetailEntity) MatchTyped(match ...ApplePayMerchantDetail) ApplePayMerchantDetail {
	if len(match) > 0 {
		return typedFrom[ApplePayMerchantDetail](e.Match(asMap(match[0])))
	}
	return typedFrom[ApplePayMerchantDetail](e.Match())
}

func (e *ApplePayMerchantDetailEntity) Stream(action string, args map[string]any, callopts map[string]any) <-chan core.StreamItem {
	out := make(chan core.StreamItem)

	if callopts == nil {
		callopts = map[string]any{}
	}

	var signal <-chan struct{}
	switch s := callopts["signal"].(type) {
	case <-chan struct{}:
		signal = s
	case chan struct{}:
		signal = s
	}

	ctrl := map[string]any{}
	if c := core.ToMapAny(callopts["ctrl"]); c != nil {
		for k, v := range c {
			ctrl[k] = v
		}
	}

	ctxmap := map[string]any{
		"opname": action,
		"ctrl":   ctrl,
		"match":  e.match,
		"data":   e.data,
	}
	for k, v := range args {
		ctxmap[k] = v
	}

	utility := e.utility
	ctx := utility.MakeContext(ctxmap, e.entctx)
	ctx.Meta["stream"] = callopts

	send := func(item core.StreamItem) bool {
		select {
		case <-signal:
			return false
		case out <- item:
			return true
		}
	}

	// What MakeError or Done hands back: the error, as the last value, or
	// under `throw: false` the data there is.
	sendData := func(data any, err error) {
		if err != nil {
			send(core.StreamItem{Err: err})
			return
		}
		switch d := data.(type) {
		case []any:
			for _, item := range d {
				if !send(core.StreamItem{Item: item}) {
					return
				}
			}
		case nil:
			// nothing to yield
		default:
			send(core.StreamItem{Item: d})
		}
	}

	go func() {
		defer close(out)

		predone := false

		// A panicking hook or stream function leaves through MakeError, as
		// runOp's does. A goroutine the stream function starts is out of reach.
		defer func() {
			if r := recover(); r != nil {
				sendData(e.recovered(ctx, r))
			}
			if !predone {
				if herr := e.lateDone(ctx); herr != nil {
					send(core.StreamItem{Err: herr})
				}
			}
		}()

		// A failed step leaves through MakeError, as an operation's does.
		if err := e.streamSteps(ctx); err != nil {
			sendData(utility.MakeError(ctx, err))
			return
		}

		predone = true
		utility.FeatureHook(ctx, "PreDone")

		// Inbound: prefer the streaming feature's incremental iterator; else
		// fall back to the materialised items so Stream always yields.
		if ctx.Result != nil && ctx.Result.Stream != nil {
			// Done does not run on this path, so its record is cleaned here.
			utility.CleanExplain(ctx)
			for item := range ctx.Result.Stream() {
				if !send(core.StreamItem{Item: item}) {
					return
				}
			}
			return
		}

		sendData(utility.Done(ctx))
	}()

	return out
}

// The steps before PreDone, with their hooks; the first that fails hands
// back its error.
func (e *ApplePayMerchantDetailEntity) streamSteps(ctx *core.Context) error {
	utility := e.utility

	utility.FeatureHook(ctx, "PrePoint")
	point, err := utility.MakePoint(ctx)
	ctx.Out["point"] = point
	if err != nil {
		return err
	}

	utility.FeatureHook(ctx, "PreSpec")
	spec, err := utility.MakeSpec(ctx)
	ctx.Out["spec"] = spec
	if err != nil {
		return err
	}

	utility.FeatureHook(ctx, "PreRequest")
	req, err := utility.MakeRequest(ctx)
	ctx.Out["request"] = req
	if err != nil {
		return err
	}

	utility.FeatureHook(ctx, "PreResponse")
	resp, err := utility.MakeResponse(ctx)
	ctx.Out["response"] = resp
	if err != nil {
		return err
	}

	utility.FeatureHook(ctx, "PreResult")
	result, err := utility.MakeResult(ctx)
	ctx.Out["result"] = result
	if err != nil {
		return err
	}

	return nil
}


func (e *ApplePayMerchantDetailEntity) Load(reqmatch map[string]any, ctrl map[string]any) (any, error) {
	utility := e.utility
	ctx := utility.MakeContext(map[string]any{
		"opname":   "load",
		"ctrl":     ctrl,
		"match":    e.match,
		"data":     e.data,
		"reqmatch": reqmatch,
	}, e.entctx)

	return e.runOp(ctx, func() {
		if ctx.Result != nil {
			if ctx.Result.Resmatch != nil {
				e.match = ctx.Result.Resmatch
			}
			if ctx.Result.Resdata != nil {
				e.data = map[string]any{}
				if data := core.ToMapAny(vs.Clone(ctx.Result.Resdata)); data != nil {
					e.data = data
				}
			}
		}
	})
}

// LoadTyped is the statically-typed variant of Load: it takes an
// ApplePayMerchantDetailLoadMatch and returns an ApplePayMerchantDetail. It delegates to the untyped
// Load (identical runtime) and converts at the typed boundary.
func (e *ApplePayMerchantDetailEntity) LoadTyped(reqmatch ApplePayMerchantDetailLoadMatch, ctrl map[string]any) (ApplePayMerchantDetail, error) {
	res, err := e.Load(asMap(reqmatch), ctrl)
	if err != nil {
		return ApplePayMerchantDetail{}, err
	}
	return typedFrom[ApplePayMerchantDetail](res), nil
}



func (e *ApplePayMerchantDetailEntity) List(_ map[string]any, _ map[string]any) (any, error) {
	return core.UnsupportedOp("list", e.name)
}



func (e *ApplePayMerchantDetailEntity) Create(reqdata map[string]any, ctrl map[string]any) (any, error) {
	utility := e.utility
	ctx := utility.MakeContext(map[string]any{
		"opname":  "create",
		"ctrl":    ctrl,
		"match":   e.match,
		"data":    e.data,
		"reqdata": reqdata,
	}, e.entctx)

	return e.runOp(ctx, func() {
		if ctx.Result != nil {
			if ctx.Result.Resdata != nil {
				e.data = map[string]any{}
				if data := core.ToMapAny(vs.Clone(ctx.Result.Resdata)); data != nil {
					e.data = data
				}
			}
		}
	})
}

// CreateTyped is the statically-typed variant of Create: it takes an
// ApplePayMerchantDetailCreateData and returns an ApplePayMerchantDetail. It delegates to the untyped
// Create (identical runtime) and converts at the typed boundary.
func (e *ApplePayMerchantDetailEntity) CreateTyped(reqdata ApplePayMerchantDetailCreateData, ctrl map[string]any) (ApplePayMerchantDetail, error) {
	res, err := e.Create(asMap(reqdata), ctrl)
	if err != nil {
		return ApplePayMerchantDetail{}, err
	}
	return typedFrom[ApplePayMerchantDetail](res), nil
}



func (e *ApplePayMerchantDetailEntity) Update(_ map[string]any, _ map[string]any) (any, error) {
	return core.UnsupportedOp("update", e.name)
}


func (e *ApplePayMerchantDetailEntity) Patch(_ map[string]any, _ map[string]any) (any, error) {
	return core.UnsupportedOp("patch", e.name)
}


func (e *ApplePayMerchantDetailEntity) Remove(_ map[string]any, _ map[string]any) (any, error) {
	return core.UnsupportedOp("remove", e.name)
}


func (e *ApplePayMerchantDetailEntity) runOp(ctx *core.Context, postDone func()) (out any, err error) {
	utility := e.utility

	predone := false

	defer func() {
		if r := recover(); r != nil {
			out, err = e.recovered(ctx, r)
		}
		// A refusal, a failed step or a panic left before PreDone.
		if !predone {
			if herr := e.lateDone(ctx); herr != nil {
				out, err = nil, herr
			}
		}
	}()

	utility.FeatureHook(ctx, "PrePoint")
	point, err := utility.MakePoint(ctx)
	ctx.Out["point"] = point
	if err != nil {
		return utility.MakeError(ctx, err)
	}

	utility.FeatureHook(ctx, "PreSpec")
	spec, err := utility.MakeSpec(ctx)
	ctx.Out["spec"] = spec
	if err != nil {
		return utility.MakeError(ctx, err)
	}

	utility.FeatureHook(ctx, "PreRequest")
	resp, err := utility.MakeRequest(ctx)
	ctx.Out["request"] = resp
	if err != nil {
		return utility.MakeError(ctx, err)
	}

	utility.FeatureHook(ctx, "PreResponse")
	resp2, err := utility.MakeResponse(ctx)
	ctx.Out["response"] = resp2
	if err != nil {
		return utility.MakeError(ctx, err)
	}

	utility.FeatureHook(ctx, "PreResult")
	result, err := utility.MakeResult(ctx)
	ctx.Out["result"] = result
	if err != nil {
		return utility.MakeError(ctx, err)
	}

	predone = true
	utility.FeatureHook(ctx, "PreDone")
	postDone()

	out, err = utility.Done(ctx)
	if err != nil {
		return out, err
	}

	opname := ""
	if ctx.Op != nil {
		opname = ctx.Op.Name
	}

	if ctx.Result != nil && ctx.Result.Ok && opname != "list" {
		if opname == "remove" {
			e.MarkDeleted()
		}
		return e, nil
	}

	return out, nil
}

// PreDone on an exit that left before it. What the hook panics with leaves
// cleaned, in place of the error already on its way out; nil under
// `throw: false`.
func (e *ApplePayMerchantDetailEntity) lateDone(ctx *core.Context) (herr error) {
	defer func() {
		if r := recover(); r != nil {
			var ok bool
			if herr, ok = r.(error); !ok {
				herr = fmt.Errorf("%v", r)
			}
			if cerr, ok := e.utility.Clean(ctx, herr).(error); ok {
				herr = cerr
			}
			if ctx.Ctrl.Throw != nil && !*ctx.Ctrl.Throw {
				herr = nil
			}
		}
	}()
	e.utility.FeatureHook(ctx, "PreDone")
	return nil
}

// A hook, fetcher or parser that panics never reached MakeError, and its
// message can quote the request.
func (e *ApplePayMerchantDetailEntity) recovered(ctx *core.Context, r any) (any, error) {
	perr, ok := r.(error)
	if !ok {
		perr = fmt.Errorf("%v", r)
	}
	return e.utility.MakeError(ctx, perr)
}
