require 'test_helper'

class BillItemTest < ActiveSupport::TestCase
  test "should not save bill_item without quantity" do
    item = BillItem.new
    assert_not item.save, "Saved the bill_item without quantity"
  end

  test "should not save bill_item with zero or negative quantity" do
    product = Product.create!(name: 'Test', product_id: 'T1', available_stocks: 10, price_per_unit: 100, tax_percentage: 10)
    bill = Bill.create!(customer_email: 'test@example.com', total_amount: 100, paid_amount: 100)
    item = BillItem.new(product: product, bill: bill, quantity: 0, unit_price: product.price_per_unit)
    assert_not item.save, "Saved the bill_item with zero quantity"
    item = BillItem.new(product: product, bill: bill, quantity: -1)
    assert_not item.save, "Saved the bill_item with negative quantity"
  end

  test "should calculate totals before save" do
    product = Product.create!(name: 'Test', product_id: 'T2', available_stocks: 10, price_per_unit: 100, tax_percentage: 10)
    bill = Bill.create!(customer_email: 'test@example.com', total_amount: 100, paid_amount: 100)
    item = BillItem.new(product: product, bill: bill, quantity: 2, unit_price: product.price_per_unit)
    assert item.valid?, item.errors.full_messages.join(", ")
    assert item.save, item.errors.full_messages.join(", ")
    assert_equal 100, item.unit_price
    assert_in_delta 20, item.tax_amount, 0.01
    assert_in_delta 220, item.total_price, 0.01
  end
end
