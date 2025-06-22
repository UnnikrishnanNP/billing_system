require 'test_helper'

class BillTest < ActiveSupport::TestCase
  test "should not save bill without customer_email" do
    bill = Bill.new
    assert_not bill.save, "Saved the bill without a customer_email"
  end

  test "should not save bill with invalid email" do
    bill = Bill.new(customer_email: 'invalid', total_amount: 100, paid_amount: 100)
    assert_not bill.save, "Saved the bill with invalid email"
  end

  test "should not save bill with negative total_amount" do
    bill = Bill.new(customer_email: 'test@example.com', total_amount: -1, paid_amount: 0)
    assert_not bill.save, "Saved the bill with negative total_amount"
  end

  test "should not save bill with negative paid_amount" do
    bill = Bill.new(customer_email: 'test@example.com', total_amount: 100, paid_amount: -10)
    assert_not bill.save, "Saved the bill with negative paid_amount"
  end

  test "should calculate balance correctly" do
    bill = Bill.new(total_amount: 100, paid_amount: 150)
    bill.calculate_balance
    assert_equal 50, bill.balance_amount
  end

  test "should return correct denominations" do
    bill = Bill.new(total_amount: 100, paid_amount: 150)
    bill.balance_amount = 50
    bill.denominations_available = {"50" => 1, "20" => 2, "10" => 5}
    result = bill.calculate_return_denominations
    assert_equal({50=>1}, result)
  end

  test "should not return denominations if balance is zero or negative" do
    bill = Bill.new(balance_amount: 0)
    assert_equal({}, bill.calculate_return_denominations)
    bill.balance_amount = -10
    assert_equal({}, bill.calculate_return_denominations)
  end
end
