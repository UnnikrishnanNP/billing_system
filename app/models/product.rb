class Product < ApplicationRecord
  validates :name, presence: true
  validates :product_id, presence: true, uniqueness: true
  validates :available_stocks, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :price_per_unit, presence: true, numericality: { greater_than: 0 }
  validates :tax_percentage, presence: true, numericality: { greater_than_or_equal_to: 0 }
  
  has_many :bill_items
  has_many :bills, through: :bill_items
  
  def self.seed_data
    return if Product.count > 0
    
    products_data = [
      { name: "Laptop", product_id: "LAP001", available_stocks: 10, price_per_unit: 50000.00, tax_percentage: 18.0 },
      { name: "Mouse", product_id: "MOU001", available_stocks: 50, price_per_unit: 500.00, tax_percentage: 12.0 },
      { name: "Keyboard", product_id: "KEY001", available_stocks: 30, price_per_unit: 1500.00, tax_percentage: 12.0 },
      { name: "Monitor", product_id: "MON001", available_stocks: 15, price_per_unit: 15000.00, tax_percentage: 18.0 },
      { name: "Headphones", product_id: "HEAD001", available_stocks: 25, price_per_unit: 2000.00, tax_percentage: 12.0 }
    ]
    
    products_data.each { |data| Product.create!(data) }
  end
end
