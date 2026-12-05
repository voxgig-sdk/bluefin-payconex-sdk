# BluefinPayconex SDK response

require_relative '../utility/struct/voxgig_struct'

class BluefinPayconexResponse
  attr_accessor :status, :status_text, :headers, :json_func, :body, :err, :unreadable

  def initialize(resmap = {})
    resmap ||= {}
    s = BluefinPayconexStruct.getprop(resmap, "status")
    @status = s.is_a?(Numeric) ? s.to_i : -1
    st = BluefinPayconexStruct.getprop(resmap, "statusText")
    @status_text = st.is_a?(String) ? st : ""
    @headers = BluefinPayconexStruct.getprop(resmap, "headers")
    jf = BluefinPayconexStruct.getprop(resmap, "json")
    @json_func = jf.is_a?(Proc) ? jf : nil
    @body = BluefinPayconexStruct.getprop(resmap, "body")
    @err = BluefinPayconexStruct.getprop(resmap, "err")
    # Set by a transport that could not read a non-blank body as JSON.
    @unreadable = true == BluefinPayconexStruct.getprop(resmap, "unreadable")
  end
end
