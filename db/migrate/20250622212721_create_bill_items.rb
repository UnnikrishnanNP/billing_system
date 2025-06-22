class CreateBillItems < ActiveRecord::Migration[8.0]
  def change
    create_table :bill_items do |t|
      t.references :bill, null: false, foreign_key: true
      t.references :product, null: false, foreign_key: true
      t.integer :quantity
      t.decimal :unit_price, precision: 10, scale: 2
      t.decimal :total_price, precision: 10, scale: 2
      t.decimal :tax_amount, precision: 10, scale: 2
      
      t.timestamps
    end
  end

end
