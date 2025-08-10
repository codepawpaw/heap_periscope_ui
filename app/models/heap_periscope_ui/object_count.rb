module HeapPeriscopeUi
    class ObjectCount < ApplicationRecord
      self.table_name = 'heap_periscope_ui_object_counts'
  
      belongs_to :profiler_report,
                 class_name: 'HeapPeriscopeUi::ProfilerReport',
                 foreign_key: :profiler_report_id
  
      validates :class_name, presence: true
      validates :count, presence: true, numericality: { only_integer: true }
    end
end
  