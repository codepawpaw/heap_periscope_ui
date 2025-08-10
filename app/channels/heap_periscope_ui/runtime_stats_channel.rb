module HeapPeriscopeUi
    class RuntimeStatsChannel < ApplicationCable::Channel
      def subscribed
        # stream_from "some_channel" # Or use stream_for for specific models
        stream_from "heap_periscope_runtime_stats" # A general stream name
        # You could also use stream_for if you want to scope stats, e.g., per process_id
      end
  
      def unsubscribed
        # Any cleanup needed when channel is unsubscribed
      end
    end
end
  