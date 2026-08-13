# BluefinPayconex SDK utility: make_context

from bluefinpayconex_sdk.core.context import BluefinPayconexContext


def make_context_util(ctxmap, basectx):
    return BluefinPayconexContext(ctxmap, basectx)
