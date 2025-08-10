module HeapPeriscopeUi
    module ApplicationCable
      class Connection < ActionCable::Connection::Base
        # identified_by :current_user # Example if you need authentication
  
        # def connect
        #   # self.current_user = find_verified_user
        # end
      end
    end
end
  