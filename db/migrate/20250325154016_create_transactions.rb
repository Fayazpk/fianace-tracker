class CreateTransactions < ActiveRecord::Migration[8.0]
  def change
    create_table :transactions do |t|
      t.references :raw_material, null: false, foreign_key: true
      t.decimal :amount
      t.datetime :transaction_date

      t.timestamps
    end
  end
end
