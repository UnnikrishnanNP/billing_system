class BillItem < ApplicationRecord
  belongs_to :bill
  belongs_to :product
  
  validates :quantity, presence: true, numericality: { greater_than: 0 }
  validates :unit_price, presence: true, numericality: { greater_than: 0 }
  
  before_save :calculate_totals
  
  private
  
  def calculate_totals
    self.unit_price = product.price_per_unit
    subtotal = unit_price * quantity
    self.tax_amount = subtotal * (product.tax_percentage / 100)
    self.total_price = subtotal + tax_amount
  end
end
