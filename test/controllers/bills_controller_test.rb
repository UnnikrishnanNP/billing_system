require "test_helper"

class BillsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get bills_url
    assert_response :success
  end

  test "should get new" do
    get new_bill_url
    assert_response :success
  end

  test "should get show" do
    bill = Bill.create!(customer_email: 'test@example.com', total_amount: 100, paid_amount: 100)
    get bill_url(bill)
    assert_response :success
  end

  test "should create bill and update stocks" do
    product = Product.create!(name: 'Test', product_id: 'T1', available_stocks: 10, price_per_unit: 100, tax_percentage: 10)
    post bills_url, params: {
      bill: {
        customer_email: 'test@example.com',
        paid_amount: 120,
        bill_items_attributes: {
          "0" => { product_id: product.product_id, quantity: 1 }
        }
      }
    }
    assert_response :redirect
    follow_redirect!
    assert_match /Bill was successfully created/, response.body
    assert_equal 9, product.reload.available_stocks
  end

  test "should not create bill with insufficient stock" do
    product = Product.create!(name: 'Test', product_id: 'T2', available_stocks: 1, price_per_unit: 100, tax_percentage: 10)
    post bills_url, params: {
      bill: {
        customer_email: 'test@example.com',
        paid_amount: 120,
        bill_items_attributes: {
          "0" => { product_id: product.product_id, quantity: 2 }
        }
      }
    }
    assert_response :success
    assert_match /Insufficient stock/, response.body
  end
end
