class CreateBills < ActiveRecord::Migration[8.0]
def change
    create_table :bills do |t|
      t.string :customer_email, null: false
      t.decimal :total_amount, precision: 10, scale: 2
      t.decimal :paid_amount, precision: 10, scale: 2
      t.decimal :balance_amount, precision: 10, scale: 2
      t.json :denominations_available
      t.json :denominations_return
      
      t.timestamps
    end
  end
end
