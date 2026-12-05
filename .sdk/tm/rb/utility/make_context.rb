# BluefinPayconex SDK utility: make_context
require_relative '../core/context'
module BluefinPayconexUtilities
  # @param ctxmap [Hash]
  # @param basectx [BluefinPayconexContext, nil]
  # @return [BluefinPayconexContext]
  MakeContext = ->(ctxmap, basectx) {
    BluefinPayconexContext.new(ctxmap, basectx)
  }
end
