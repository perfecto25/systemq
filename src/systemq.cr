require "./memory"

module Systemq
  {% begin %}
    VERSION = {{ `shards version "#{__DIR__}"`.chomp.stringify.downcase }}
  {% end %}

  def self.new(type : String = "") : Hash(String, Hash(String, String | UInt64 | Nil)) | String

 #   ret = Hash.new(String, String)
    ret = {} of String => Hash(String, String | UInt64 | Nil)

    case type
    when "memory"
      ret["memory"] = {} of String => String | UInt64 | Nil
      ret["memory"] = memory_info()
      return ret
    when ""
      return "getting full"
    else
      return "unknown type"
    end

  end # new



  # TODO: Put your code here
  puts VERSION
end
