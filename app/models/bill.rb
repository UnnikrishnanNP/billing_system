class Bill < ApplicationRecord
  validates :customer_email, presence: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :total_amount, presence: true, numericality: { greater_than: 0 }
  validates :paid_amount, presence: true, numericality: { greater_than_or_equal_to: 0 }
  
  has_many :bill_items, dependent: :destroy
  has_many :products, through: :bill_items

  accepts_nested_attributes_for :bill_items

  
  before_save :calculate_balance
  after_create :send_invoice_email
  
  DENOMINATIONS = [2000, 500, 200, 100, 50, 20, 10, 5, 2, 1].freeze
  
  def calculate_balance
    self.balance_amount = paid_amount - total_amount
  end
  
  def calculate_return_denominations
    return {} if balance_amount.to_f <= 0
    
    remaining_balance = balance_amount.to_i
    return_denominations = {}
    available_denoms = denominations_available || {}
    
    DENOMINATIONS.each do |denom|
      available_count = available_denoms[denom.to_s].to_i
      needed_count = remaining_balance / denom
      return_count = [needed_count, available_count].min
      
      if return_count > 0
        return_denominations[denom] = return_count
        remaining_balance -= (return_count * denom)
      end
      
      break if remaining_balance == 0
    end
    
    self.denominations_return = return_denominations
    return_denominations
  end
  
  private
  
  def send_invoice_email
    BillMailer.invoice_email(self).deliver_later
  end
end