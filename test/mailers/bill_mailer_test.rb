require 'test_helper'

class BillMailerTest < ActionMailer::TestCase
  test "invoice_email sends to correct recipient" do
    bill = Bill.create!(customer_email: 'test@example.com', total_amount: 100, paid_amount: 100)
    email = BillMailer.invoice_email(bill)
    assert_emails 1 do
      email.deliver_now
    end
    assert_equal ['test@example.com'], email.to
    assert_match /Invoice/, email.subject
  end
end
