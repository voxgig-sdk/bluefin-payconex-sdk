package core

import "encoding/json"

type BluefinPayconexError struct {
	IsBluefinPayconexError bool
	Sdk                string
	Code               string
	Msg                string
	// Reachable for a debugger, invisible to a serialiser: the context holds
	// the live spec and options, and an error is what gets logged.
	Ctx    *Context `json:"-"`
	Result any
	Spec   any
	// The HTTP status, -1 when there was no response.
	Status int
	// A file transfer's limit that expired: `{ kind, ms }`.
	Timeout map[string]any `json:"-"`
	// What failed before this error stood in for it, such as the error the
	// caller's own fetcher returned, raw; never serialised.
	Cause  error          `json:"-"`
	Resume map[string]any `json:",omitempty"`
}

func NewBluefinPayconexError(code string, msg string, ctx *Context) *BluefinPayconexError {
	return &BluefinPayconexError{
		IsBluefinPayconexError: true,
		Sdk:                "BluefinPayconex",
		Code:               code,
		Msg:                msg,
		Ctx:                ctx,
		Status:             -1,
	}
}

func (e *BluefinPayconexError) NotFound() bool {
	return 404 == e.Status
}

func (e *BluefinPayconexError) Error() string {
	return e.Msg
}

func (e *BluefinPayconexError) Unwrap() error {
	return e.Cause
}

// What makeError attached is already cleaned; the context is not part of
// the record.
func (e *BluefinPayconexError) Record() map[string]any {
	return map[string]any{
		"sdk":     e.Sdk,
		"code":    e.Code,
		"message": e.Msg,
		"status":  e.Status,
		"result":  e.Result,
		"spec":    e.Spec,
	}
}

func (e *BluefinPayconexError) MarshalJSON() ([]byte, error) {
	return json.Marshal(e.Record())
}
