class CartItemsController < ApplicationController
  def create
    product = Product.find(params[:product_id])
    cart = current_cart

    item = cart.cart_items.find_by(product_id: product.id)
    if item
      item.quantity += 1
      item.save
    else
      cart.cart_items.create(product: product, quantity: 1)
    end

    redirect_to products_path, notice: "#{product.name} をカートに追加しました"
  end

  def destroy
    item = CartItem.find(params[:id])
    item.destroy
    redirect_to cart_path(current_cart), notice: "#{item.product.name} をカートから削除しました"
  end
end
