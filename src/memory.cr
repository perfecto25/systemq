
def memory_info()
  memory_size = nil
  swap_size = nil
  {% if flag?(:linux) %}
    File.read_lines("/proc/meminfo").each do |line|
      if line.starts_with?("MemTotal")
        memory_size = (line.split[1].to_u64 * 1024) # Convert kB to bytes
      end
      if line.starts_with?("SwapTotal")
        swap_size = (line.split[1].to_u64 * 1024) # Convert kB to bytes
      end
    end
  {% end %}

  ret = {
    "vendor" => "x",
    "memory_size" => memory_size,
    "swap_size" => swap_size
  }

  return ret
end
