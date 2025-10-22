class MenuItemsController < ApplicationController
  before_action :require_login

  def index
    @menu_items = MenuItem.all
  end

  def show
  end

  def new
    @menu_item = MenuItem.new
  end

  def create
    @menu_item = MenuItem.new(menu_item_params)

    respond_to do |format|
      if @menu_item.save
        format.html { redirect_to @menu_item }
      else
        format.html { render :new }
      end
    end
  end
end
