# BluefinPayconex SDK utility: prepare_body
require_relative 'media'
module BluefinPayconexUtilities
  PrepareBody = ->(ctx) {
    return nil unless ctx.op.input == "data"
    return BluefinPayconexUtilities.raw_body(ctx.reqdata) if BluefinPayconexUtilities.raw_request?(ctx.point)
    ctx.utility.transform_request.call(ctx)
  }
end
