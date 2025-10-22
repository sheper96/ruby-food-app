class OrderItemsController < ApplicationController
  before_action :require_login

  def index
    @order_items = OrderItem.all
  end

  def new
    @order_item = OrderItem.new
  end

  def create
    @order_item = OrderItem.new(order_item_params)

    respond_to do |format|
      if @order_item.save
        format.html { redirect_to @order_item }
      else
        format.html { render :new}
      end
    end
  end

  private
    
end
