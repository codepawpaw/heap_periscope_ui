require_relative "../../lib/heap_periscope_ui/udp_listener"

Thread.new do
  puts "[HeapPeriscopeUi] UDP listener thread starting..."
  host = ENV['UDP_HOST'] || '127.0.0.1'
  port = ENV['UDP_PORT'] ? ENV['UDP_PORT'].to_i : 9000
  
  begin
    server = HeapPeriscopeUi::UdpListener.new(host: host, port: port)
    server.run
  rescue => e
    puts "[HeapPeriscopeUi] ERROR in UDP listener thread: #{e.message}" # Changed to puts
    puts e.backtrace.join("\n") # Changed to puts
  end
end