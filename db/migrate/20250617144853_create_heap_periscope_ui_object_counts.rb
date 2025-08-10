class CreateHeapPeriscopeUiObjectCounts < ActiveRecord::Migration[7.0] # Or your target Rails version
  def change
    create_table :heap_periscope_ui_object_counts do |t|
      t.references :profiler_report, null: false, foreign_key: { to_table: :heap_periscope_ui_profiler_reports }, index: true
      t.string :class_name, null: false
      t.integer :count, null: false
      t.boolean :is_platform_class, null: false
      t.timestamps null: false # This adds created_at and updated_at, both null: false

      t.index :class_name
      # The profiler_report_id index is already created by t.references
    end
  end
end
