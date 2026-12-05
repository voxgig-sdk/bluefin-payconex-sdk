# BluefinPayconex SDK utility: prepare_path

from __future__ import annotations
from typing import TYPE_CHECKING, Any, cast
from bluefinpayconex_sdk.utility.voxgig_struct import voxgig_struct as vs

if TYPE_CHECKING:
    from bluefinpayconex_sdk.core.context import BluefinPayconexContext


def prepare_path_util(ctx: BluefinPayconexContext) -> str:
    point = ctx.point

    parts: list[Any] = []
    if point is not None:
        p = vs.getprop(point, "parts")
        if isinstance(p, list):
            parts = p

    return cast(str, vs.join(parts, "/", True))
