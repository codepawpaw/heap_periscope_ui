module HeapPeriscopeUi
    module Generators
      class InstallGenerator < Rails::Generators::Base
        source_root File.expand_path("templates", __dir__)
  
        def add_routes
          route_info = "mount HeapPeriscopeUi::Engine => '/heap_periscope', as: 'heap_periscope_ui'"
          action_cable_route_info = "mount ActionCable.server => '/cable'"
          route_file_path = File.join(destination_root, 'config', 'routes.rb')
  
          if File.exist?(route_file_path)
            insert_into_file route_file_path, "\n  #{route_info}\n", after: "Rails.application.routes.draw do"
            insert_into_file route_file_path, "\n  #{action_cable_route_info}\n", after: "Rails.application.routes.draw do"
          else
            say "Please add the following to your config/routes.rb file:"
            say "  #{route_info}"
          end
        end
  
        def show_readme
          readme "README_SETUP" if behavior == :invoke
        end
      end
    end
end
  