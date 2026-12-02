import 'package:demo_ecommerce/models/product_model.dart';
import 'package:demo_ecommerce/providers/cart_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CustomCard extends StatelessWidget {
  final Product product;

  const new({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<CartProvider>();
    return Container(
      width: 500,
      height: 500,
      child: Card(
        child: Column(
          mainAxisAlignment: .center,
          crossAxisAlignment: .center,

          children: [
            SizedBox(
              width: double.infinity,
              height: 100,
              child: Image.network(
                product.image,
                fit: BoxFit.cover,

                errorBuilder: (context, error, stackTrace) {
                  return Icon(Icons.broken_image, color: Colors.black);
                },
              ),
            ),
            Text(
              product.name,
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            ),
            Text(
              product.description,
              style: TextStyle(
                color: const Color.fromARGB(255, 145, 144, 144),
                fontWeight: FontWeight.bold,
                fontSize: 10,
              ),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: .center,
              crossAxisAlignment: .center,
              spacing: 5,
              children: [
                Text(
                  "\$${product.price}",
                  style: TextStyle(
                    color: const Color.fromARGB(255, 29, 66, 152),
                    fontWeight: FontWeight.bold,
                    fontSize: 10,
                  ),
                ),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple,
                  ),
                  onPressed: () async {
                    await provider.addToCart(
                      productId: product.id,
                      quantity: 1,
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Product Added Successfully")),
                    );
                  },
                  child: Row(
                    mainAxisSize: .min,
                    children: [
                      Icon(Icons.shopping_cart, color: Colors.white),
                      Text("Add", style: TextStyle(color: Colors.white)),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
