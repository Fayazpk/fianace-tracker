class CreateRawMaterials < ActiveRecord::Migration[8.0]
  def change
    create_table :raw_materials do |t|
      t.string :name
      t.string :company
      t.string :quantity
      t.decimal :cost_per_unit
      
      t.timestamps
    end
  end
end
