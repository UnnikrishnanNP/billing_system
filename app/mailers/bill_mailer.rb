class BillMailer < ApplicationMailer
  default from: 'billing@system.com'
  
  def invoice_email(bill)
    @bill = bill
    @bill_items = bill.bill_items.includes(:product)
    
    mail(
      to: bill.customer_email,
      subject: "Invoice ##{bill.id} - Your Purchase Receipt"
    )
  end
end