class CartModel {
  List<Cart> cartModel;
  CartModel({required this.cartModel});

  factory CartModel.fromJson(Map<String, dynamic> json) {
    final templist = json["data"]
        .map<Cart>(
          (cart) => Cart(
            id: cart["id"],
            productId: cart["productId"],
            productName: cart["productName"]??"",
            quantity: cart["quantity"],
            price: cart["price"],
            image: cart["image"],
            description: cart["description"]??"",
          ),
        )
        .toList();
    return CartModel(cartModel: templist);
  }
}

class Cart {
  final int id;
  final int productId;
  final String productName;
  final int quantity;
  final num price;
  final String image;
  final String description;

  new({
    required this.id,
    required this.productId,
    required this.productName,
    required this.quantity,
    required this.price,
    required this.image,
    required this.description,
  });
}
