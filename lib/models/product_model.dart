import 'package:demo_ecommerce/models/auth_model.dart';

class ProductModel {
  List<Product> products;

  ProductModel({required this.products});

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    final templist = json["data"]
        .map<Product>(
          (product) => Product(
            id: product["id"],
            name: product["name"] ?? " ",
            price: product["price"],
            image: product["image"] ,
            description: product["description"] ?? "",
          ),
        )
        .toList();
    return ProductModel(products: templist);
  }
}

class Product {
  final int id;
  final String name;
  final num price;
  final String image;
  final String description;

  new({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
    required this.description,
  });
}
