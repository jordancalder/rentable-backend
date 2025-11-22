class CreateUnits < ActiveRecord::Migration[8.1]
  def change
    create_table :units do |t|
      t.references :property, null: false, foreign_key: true
      t.string :unit_name
      t.integer :bedroom_count
      t.integer :bathroom_count
      t.integer :unit_size

      t.timestamps
    end
  end
end
