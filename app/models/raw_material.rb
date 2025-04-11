class RawMaterial < ApplicationRecord
  validates :name, presence: true, uniqueness: { scope: :company }
  validates :cost_per_unit, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :quantity, presence: true, numericality: { greater_than_or_equal_to: 0 }
  has_many :transactions, dependent: :destroy
end
