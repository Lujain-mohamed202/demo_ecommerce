import 'package:demo_ecommerce/models/cart_model.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CartService {
  static Dio dio = Dio();
  static Future<CartModel> getCart() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString("token");

    Response response = await dio.get(
      "https://e-shoppingapi.runasp.net/api/Cart",
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );
    return CartModel.fromJson(response.data);
  }

  static Future<void> addToCart({
    required int productId,
    required int quantity,
  }) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString("token");

    Response response = await dio.post(
      "https://e-shoppingapi.runasp.net/api/Cart",
      data: {"productId": productId, "quantity": quantity},
      options: Options(headers: {"Authorization": "Bearer $token"})
    );

  }

  static Future<void> updateCart({
    required int cartId,
    required int quantity,
  }) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString("token");

   await dio.put(
      "https://e-shoppingapi.runasp.net/api/Cart/$cartId",
      data: {"quantity": quantity},
      options: Options(headers: {"Authorization": "Bearer $token"})
    );

  }

  static Future<void> deleteCart({
    required int cartId,
   
  }) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString("token");

    await dio.delete(
      "https://e-shoppingapi.runasp.net/api/Cart/$cartId",
     
      options: Options(headers: {"Authorization" : "Bearer $token"})
    );

  }


}
