class CreateHeapPeriscopeUiProfilerReports < ActiveRecord::Migration[7.0] # Or your target Rails version
  def change
    create_table :heap_periscope_ui_profiler_reports do |t|
      t.integer :process_id, null: false
      t.string :report_type, null: false
      t.datetime :reported_at, null: false
      t.float :gc_duration_ms
      t.integer :gc_invocation_count
      t.text :raw_snapshot_stats
      t.timestamps null: false # This adds created_at and updated_at, both null: false

      t.index :process_id
      t.index :report_type
      t.index :reported_at
    end
  end
end
