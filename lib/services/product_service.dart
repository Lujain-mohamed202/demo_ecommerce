import 'package:demo_ecommerce/models/product_model.dart';
import 'package:dio/dio.dart';

class ProductService {
  static Dio dio = Dio();

  static Future<ProductModel> getproducts() async {
    try {
      Response response = await dio.get(
        "https://e-shoppingapi.runasp.net/api/products",
      );
      return ProductModel.fromJson(response.data);
    } on DioException catch (dioerror) {
      throw Exception(dioerror.message);
    } catch (other) {
      throw Exception(other.toString());
    }
  }
}
