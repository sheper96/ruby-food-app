class OrdersController < ApplicationController
  before_action :set_order, only: %i[ show ]
  before_action :require_login

  def index
    @orders = Order.all
    @current_order = current_user.orders
  end

  def show
  end

  def new
    @order = Order.new
  end

  def create
    @order = Order.new(params.expect(order: [ :user_id, :restaurant_id ]))

    respond_to do |format|
      if @order.save
        format.html { redirect_to @order}
      else
        format.html { render :new }
      end
    end
  end

  private
    def set_order
      @order = Order.find(params.expect(:id))
    end
end
