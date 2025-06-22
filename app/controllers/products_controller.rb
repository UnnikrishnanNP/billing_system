class ProductsController < ApplicationController
  before_action :set_product, only: [:show, :edit, :update, :destroy]
  
  def index
    @products = Product.all
  end
  
  def show
  end
  
  def new
    @product = Product.new
  end
  
  def edit
  end
  
  def create
    @product = Product.new(product_params)
    
    if @product.save
      redirect_to @product, notice: 'Product was successfully created.'
    else
      render :new
    end
  end
  
  def update
    if @product.update(product_params)
      redirect_to @product, notice: 'Product was successfully updated.'
    else
      render :edit
    end
  end
  
  def destroy
    @product.destroy
    redirect_to products_url, notice: 'Product was successfully deleted.'
  end
  
  def search
    product = Product.find_by(product_id: params[:product_id])
    if product
      render json: {
        success: true,
        product: {
          id: product.id,
          name: product.name,
          price_per_unit: product.price_per_unit,
          available_stocks: product.available_stocks,
          tax_percentage: product.tax_percentage
        }
      }
    else
      render json: { success: false, message: 'Product not found' }
    end
  end
  
  private
  
  def set_product
    @product = Product.find(params[:id])
  end
  
  def product_params
    params.require(:product).permit(:name, :product_id, :available_stocks, :price_per_unit, :tax_percentage)
  end
end
