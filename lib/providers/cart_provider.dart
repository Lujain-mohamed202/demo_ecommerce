import 'package:demo_ecommerce/models/cart_model.dart';
import 'package:demo_ecommerce/services/cart_service.dart';
import 'package:flutter/cupertino.dart';

class CartProvider extends ChangeNotifier {
  CartModel? cartModel;

  Future<void> getCart() async {
    cartModel = await CartService.getCart();

    notifyListeners();
  }

  Future<void> addToCart({
    required int productId,
    required int quantity,
  }) async {
    await CartService.addToCart(productId: productId, quantity: quantity);
    getCart();
  }

  Future<void> updateCart({required int cartId, required int quantity}) async {
    await CartService.updateCart(cartId: cartId, quantity: quantity);
    getCart();
  }

  Future<void> deleteCart({required int cartId}) async {
    await CartService.deleteCart(cartId: cartId);
    getCart();
  }
}
