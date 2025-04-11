class Transaction < ApplicationRecord
  belongs_to :raw_material
  validates :amount, presence: true, numericality: { greater_than: 0 }
  validates :transaction_date, presence: true

  after_save  :update_raw_material_quantity

  private

  def update_raw_material_quantity
    if transaction_type == "purchase"
      raw_material.increment!(:quantity, (amount / raw_material.cost_per_unit).to_i)
    elseif transaction_type == "sale"
      raw_material.decrement!(:quantity, (amount / raw_material.cost_per_unit).to_i)
    end
  end
end
