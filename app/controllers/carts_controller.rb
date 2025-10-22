class CartsController < ApplicationController
  before_action :require_login

  def show
    @cart = current_cart
  end

  def add_item
    @cart = current_cart

    @cart_item = @cart.cart_items.find_or_initialize_by(menu_item_id: params[:menu_item_id])
    
    @cart_item.quantity ||= 0
    @cart_item.quantity += params[:quantity].to_i
    @cart_item.price ||= @cart_item.menu_item.price

    @cart_item.save
    flash.now[:alert] = "Item added to cart!"
  end

  def remove_item
    @cart_item = current_cart.cart_items.find(params[:id])
    @cart_item.destroy
    redirect_to cart_path, notice: "Item removed from cart."
  end

  def update_item
    @cart_item = current_cart.cart_items.find(params[:id])
    new_quantity = params[:quantity].to_i
    if new_quantity > 0
      @cart_item.update(quantity: new_quantity)
      notice = "Item updated!"
    else
      @cart_item.destroy
      notice = "Item removed because quantity was 0"
    end
    redirect_to cart_path, notice: notice
  end

   def checkout
    cart = current_cart
    return redirect_to cart_path, alert: "Your cart is empty!" if cart.cart_items.empty?

    restaurant = cart.cart_items.first.menu_item.restaurant
    order = current_user.orders.create!(total: cart.total_price, restaurant: restaurant)

    cart.cart_items.each do |item|
      order.order_items.create!(
        menu_item: item.menu_item,
        quantity: item.quantity,
        price: item.price
      )
    end

    cart.cart_items.destroy_all

    redirect_to order_path(order), notice: "Order successfully created!"
  end

  private

  def current_cart
    current_user.cart || current_user.create_cart
  end
  helper_method :current_cart
end
