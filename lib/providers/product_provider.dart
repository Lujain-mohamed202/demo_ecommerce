import 'package:demo_ecommerce/models/product_model.dart';
import 'package:demo_ecommerce/services/product_service.dart';
import 'package:flutter/cupertino.dart';

class ProductProvider extends ChangeNotifier {
  ProductModel? productModel;
  Future<void> getproducts() async {
    productModel = await ProductService.getproducts();
    notifyListeners();
  }
}
