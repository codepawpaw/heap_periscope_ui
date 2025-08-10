require_relative "lib/heap_periscope_ui/version"

Gem::Specification.new do |spec|
  spec.name        = "heap_periscope_ui"
  spec.version     = HeapPeriscopeUi::VERSION
  spec.authors     = [ "Jonathan Natanael Siahaan" ]
  spec.email       = [ "js.jonathan.n@gmail.com" ]
  spec.homepage    = "https://github.com/codepawpaw/heap_periscope_ui"
  spec.summary     = "A Rails engine providing a UI to visualize heap memory and GC metrics from Ruby applications."
  spec.description = "HeapPeriscopeUi is a Rails engine designed to help developers monitor, visualize, and diagnose memory-related issues within their Ruby applications. It functions by listening for UDP packets containing GC profiler reports and heap snapshots, typically transmitted by a companion agent (like `heap_periscope_agent`). The engine efficiently processes this data: GC reports are batched for optimized database insertion, while comprehensive heap snapshots, including detailed object counts by class, are stored transactionally. Furthermore, HeapPeriscopeUi can broadcast incoming metrics via ActionCable for real-time dashboard updates. Its integrated web interface allows users to browse, filter, and analyze the collected profiler reports, facilitating the identification of memory leaks, excessive object allocations, and opportunities for performance optimization."
  spec.license     = "MIT"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/codepawpaw/heap_periscope_ui"
  spec.metadata["changelog_uri"] = "https://github.com/codepawpaw/heap_periscope_ui/releases"

  spec.files = Dir.chdir(File.expand_path(__dir__)) do
    Dir["{app,config,db,lib}/**/*", "MIT-LICENSE", "Rakefile", "README.md"]
  end

  spec.add_dependency "rails", ">= 8.0.2"
end
