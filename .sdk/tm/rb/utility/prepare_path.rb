# BluefinPayconex SDK utility: prepare_path
require_relative 'struct/voxgig_struct'
module BluefinPayconexUtilities
  # @param ctx [BluefinPayconexContext]
  # @return [String]
  PreparePath = ->(ctx) {
    point = ctx.point
    parts = []
    if point
      p = BluefinPayconexStruct.getprop(point, "parts")
      parts = p if p.is_a?(Array)
    end
    BluefinPayconexStruct.join(parts, "/", true)
  }
end
