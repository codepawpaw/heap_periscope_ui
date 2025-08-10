require 'socket'
require 'json'
require 'thread'

module HeapPeriscopeUi
    class UdpListener
        BATCH_WRITE_INTERVAL = 5 # seconds
        BATCH_MAX_SIZE = 1000 # records

        def initialize(host: HeapPeriscopeUi.udp_host, port: HeapPeriscopeUi.udp_port)
          @host = host
          @port = port
          @socket = UDPSocket.new
          @gc_report_batch = Queue.new
          @running = false
        end
      
        def run
          @running = true
          puts "[HeapPeriscopeUi::UdpListener] Attempting to bind UDP server to #{@host}:#{@port}..." # Changed to puts
            
          @socket.bind(@host, @port)
          puts "[HeapPeriscopeUi::UdpListener] Successfully listening on UDP #{@host}:#{@port}" # Changed to puts
      
          writer_thread = start_writer_thread
      
          while @running
            begin
              data, addr = @socket.recvfrom(65536)
              Thread.new { process_packet(data, addr) }
            rescue IO::WaitReadable, Errno::EINTR
              # These errors are expected during non-blocking I/O or when the socket is interrupted.
              # Retry if the server is still supposed to be running.
              retry if @running
            rescue => e
              # Using puts for consistency if Rails.logger is problematic in this thread
              puts "[HeapPeriscopeUi::UdpListener] ERROR in receive loop: #{e.message}\n#{e.backtrace.join("\n")}"
            end
          end
      
        rescue Interrupt
          puts "[UDPServer] Shutting down..."
        ensure
          @running = false
          writer_thread&.join(BATCH_WRITE_INTERVAL + 2)
          write_gc_batch
          @socket.close if @socket
          puts "[UDPServer] UDP server stopped."
        end
      
        private
      
        def process_packet(data, addr)
          sender_ip = addr[3]
          puts "[UDPServer] Received data from #{sender_ip}"
          payload = JSON.parse(data)
      
          # Broadcast to the stream name defined in the channel
          ActionCable.server.broadcast("heap_periscope_runtime_stats", payload)
      
          case payload['type']
          when 'gc_profiler_report'
            translate_gc_report(payload)
          when 'snapshot'
            translate_snapshot_report(payload)
          else
            puts "[UDPServer] Received unknown payload type: #{payload['type']}"
          end
      
        rescue JSON::ParserError => e
          puts "[UDPServer] Error parsing JSON: #{e.message}"
        rescue => e
          puts "[UDPServer] An unexpected error occurred: #{e.message}\n#{e.backtrace.join("\n")}"
        end
      
        def translate_gc_report(payload)
          report_data = {
            process_id: payload['process_id'],
            report_type: 'gc_profiler_report',
            reported_at: payload['reported_at'],
            gc_duration_ms: payload['payload']['gc_duration_since_last_check_ms'],
            gc_invocation_count: payload['payload']['gc_invocation_count'],
            created_at: Time.current,
            updated_at: Time.current
          }
          @gc_report_batch << report_data
        end
      
        def translate_snapshot_report(payload)
          snapshot_payload = payload['payload']
          
          ActiveRecord::Base.transaction do
            if snapshot_payload['living_objects_by_class']
              object_counts_data = snapshot_payload['living_objects_by_class'].map do |class_name, count_details|
                {
                  profiler_report_id: SecureRandom.uuid,
                  class_name: class_name,
                  count: count_details['count'],
                  is_platform_class: count_details['is_platform_class'],
                  created_at: Time.current,
                  updated_at: Time.current
                }
              end
            end
          end
          puts "[UDPServer] Stored snapshot report for process #{payload['process_id']}."
        end
      
        def start_writer_thread
          Thread.new do
            while @running
              sleep(BATCH_WRITE_INTERVAL)
              write_gc_batch if @running # Only write if still supposed to be running
            end
          end
        end
      
        def write_gc_batch
          return if @gc_report_batch.empty?
      
          items_to_insert = []
          items_to_insert << @gc_report_batch.pop until @gc_report_batch.empty? || items_to_insert.size >= BATCH_MAX_SIZE
          
          return unless items_to_insert.any?
      
          puts "[UDPServer] Writing batch of #{items_to_insert.size} GC reports to database..."
        rescue => e
          puts "[UDPServer] ERROR during batch insert: #{e.message}"
        end
    end
end
