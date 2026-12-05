# BluefinPayconex SDK result

require_relative '../utility/struct/voxgig_struct'

class BluefinPayconexResult
  attr_accessor :ok, :status, :status_text, :headers, :body, :text, :err, :resdata, :resmatch,
                :paging, :streaming, :stream

  def initialize(resmap = {})
    resmap ||= {}
    @ok = BluefinPayconexStruct.getprop(resmap, "ok") == true
    s = BluefinPayconexStruct.getprop(resmap, "status")
    @status = s.is_a?(Numeric) ? s.to_i : -1
    st = BluefinPayconexStruct.getprop(resmap, "statusText")
    @status_text = st.is_a?(String) ? st : ""
    h = BluefinPayconexStruct.getprop(resmap, "headers")
    @headers = h.is_a?(Hash) ? h : {}
    @body = BluefinPayconexStruct.getprop(resmap, "body")
    # The body verbatim, where the transport read it as text.
    @text = BluefinPayconexStruct.getprop(resmap, "text")
    @err = BluefinPayconexStruct.getprop(resmap, "err")
    @resdata = BluefinPayconexStruct.getprop(resmap, "resdata")
    rm = BluefinPayconexStruct.getprop(resmap, "resmatch")
    @resmatch = rm.is_a?(Hash) ? rm : nil
  end
end
