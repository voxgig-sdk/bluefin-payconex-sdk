# BluefinPayconex SDK utility: make_context

from __future__ import annotations
from typing import Any

from bluefinpayconex_sdk.core.context import BluefinPayconexContext


def make_context_util(ctxmap: dict[str, Any] | None,
                      basectx: BluefinPayconexContext | None) -> BluefinPayconexContext:
    return BluefinPayconexContext(ctxmap, basectx)
