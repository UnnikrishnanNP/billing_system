class BillsController < ApplicationController
  before_action :set_bill, only: [:show, :destroy]

  def index
    if params[:customer_email].present?
      @bills = Bill.where(customer_email: params[:customer_email]).order(created_at: :desc)
      @customer_email = params[:customer_email]
    else
      @bills = Bill.all.order(created_at: :desc)
    end
  end

  def show
    @bill_items = @bill.bill_items.includes(:product)
  end

  def new
    @bill = Bill.new
    @products = Product.all
  end

  def create
    @bill = Bill.new(bill_params.except(:bill_items_attributes))

    bill_items_data = params[:bill][:bill_items_attributes]&.values || []

    ActiveRecord::Base.transaction do
      total = 0
      products_to_update = []

      bill_items_data.each do |item_data|
        next if item_data[:product_id].blank? || item_data[:quantity].blank?

        product = Product.find_by(product_id: item_data[:product_id])
        quantity = item_data[:quantity].to_i

        if product.available_stocks < quantity
          @bill.errors.add(:base, "Insufficient stock for #{product.name}")
          raise ActiveRecord::Rollback
        end

        subtotal = product.price_per_unit * quantity
        tax_amount = subtotal * (product.tax_percentage / 100)
        item_total = subtotal + tax_amount
        total += item_total

        @bill.bill_items.build(
          product: product,
          quantity: quantity,
          unit_price: product.price_per_unit,
          total_price: item_total,
          tax_amount: tax_amount
        )

        products_to_update << [product, quantity]
      end

      @bill.total_amount = total
      @bill.denominations_available = extract_denominations_from_params
      @bill.calculate_return_denominations

      if @bill.save
        # Update product stocks only after successful save
        products_to_update.each do |product, quantity|
          product.update!(available_stocks: product.available_stocks - quantity)
        end

        redirect_to @bill, notice: 'Bill was successfully created and invoice sent!'
      else
        raise ActiveRecord::Rollback
      end
    end

    unless @bill.persisted?
      @products = Product.all
      render :new
    end
  end

  def destroy
    @bill.destroy
    redirect_to bills_url, notice: 'Bill was successfully deleted.'
  end

  def customer_purchases
    @customer_email = params[:customer_email]
    @bills = Bill.where(customer_email: @customer_email).order(created_at: :desc) if @customer_email.present?
  end

  private

  def set_bill
    @bill = Bill.find(params[:id])
  end

  def bill_params
    params.require(:bill).permit(
      :customer_email,
      :paid_amount,
      bill_items_attributes: [:product_id, :quantity]
    )
  end

  def extract_denominations_from_params
    Bill::DENOMINATIONS.each_with_object({}) do |denom, hash|
      key = "denomination_#{denom}"
      value = params[:bill][key].to_i
      hash[denom.to_s] = value if value > 0
    end
  end
end
