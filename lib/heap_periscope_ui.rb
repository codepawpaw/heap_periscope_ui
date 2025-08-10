require "heap_periscope_ui/version"
require "heap_periscope_ui/engine"

module HeapPeriscopeUi; end
# frozen_string_literal: true

module HeapPeriscopeUi
  mattr_accessor :udp_host, :udp_port, :default_items_per_page
  self.udp_host = '0.0.0.0' # Listen on all available interfaces by default
  self.udp_port = 52525     # Default port used by heap_periscope_agent
  self.default_items_per_page = 25

  def self.setup
    yield self
  end
end
