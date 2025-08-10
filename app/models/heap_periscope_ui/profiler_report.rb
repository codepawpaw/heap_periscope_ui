module HeapPeriscopeUi
    class ProfilerReport < ApplicationRecord
      self.table_name = 'heap_periscope_ui_profiler_reports'
  
      has_many :object_counts,
               class_name: 'HeapPeriscopeUi::ObjectCount',
               foreign_key: :profiler_report_id,
               inverse_of: :profiler_report
  
      validates :process_id, presence: true
      validates :report_type, presence: true
      validates :reported_at, presence: true
    end
end
  