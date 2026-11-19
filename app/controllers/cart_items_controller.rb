
class CartItemsController < ApplicationController
  before_action :set_cart

  def create
    drink = Drink.find(params.expect(:drink_id))

    cart_item = @cart.cart_items.find_or_initialize_by(drink: drink)

    cart_item.quantity = cart_item.quantity.to_i + 1

    if cart_item.save
      redirect_to drinks_path, notice: "Drink added to cart."
    else
      redirect_to drinks_path, alert: cart_item.errors.full_messages.to_sentence
    end
  end

  def destroy
    cart_item = @cart.cart_items.find(params[:id])
    cart_item.destroy!

    redirect_to cart_path, notice: "Drink removed from cart."
  end

  def update
    cart_item = @cart.cart_items.find(params.expect(:id))

    if cart_item.update(quantity: params.expect(:quantity))
      redirect_to cart_path, notice: "Quantity updated."
    else
      redirect_to cart_path, alert: cart_item.errors.full_messages.to_sentence
    end
  end

  private
  def set_cart
    @cart = Current.session.user.cart
  end
end
