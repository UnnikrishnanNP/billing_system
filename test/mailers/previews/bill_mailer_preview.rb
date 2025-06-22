class BillMailerPreview < ActionMailer::Preview
  def invoice_email
    BillMailer.invoice_email(Bill.last)
  end
end
