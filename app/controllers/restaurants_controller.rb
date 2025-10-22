class RestaurantsController < ApplicationController
  before_action :set_restaurant, only: %i[ show ]
    before_action :require_login


  def index
    @restaurants = Restaurant.all.order(:name)
  end

  def show
    @menu_items = @restaurant.menu_items.order(:name)
  end



  private
    def set_restaurant
      @restaurant = Restaurant.find(params.expect(:id))
    end

    def restaurant_params
      params.expect(restaurant: [ :name, :address ])
    end
end
