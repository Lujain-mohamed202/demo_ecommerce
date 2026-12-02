import 'package:demo_ecommerce/models/cart_model.dart';
import 'package:demo_ecommerce/models/product_model.dart';
import 'package:demo_ecommerce/providers/cart_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CustomListtile extends StatelessWidget {
  new({super.key, required this.cart});

  Cart cart;

  @override
  Widget build(BuildContext context) {
    final provider = context.read<CartProvider>();
    return Card(
      child: ListTile(
        leading: Image.network(cart.image, height: 50, width: 50),
        title: Text(cart.productName),
        subtitle: Text("\$${cart.price}"),
        trailing: Row(
          mainAxisSize: .min,
         
          children: [
            Container(
              child: Row(
                mainAxisSize: .min,
                children: [
                  IconButton(
                    onPressed: () async {
                      if (cart.quantity > 1) {
                        await provider.updateCart(
                          cartId: cart.id,
                          quantity: cart.quantity - 1,
                        );
                      }
                    },
                    icon: Icon(Icons.remove),
                  ),
                  Text("${cart.quantity}"),
                  IconButton(
                    onPressed: () async {
                      await provider.updateCart(
                        cartId: cart.id,
                        quantity: cart.quantity + 1,
                      );
                    },
                    icon: Icon(Icons.add),
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: () async {
                await provider.deleteCart(cartId: cart.id);
              },
              icon: Icon(Icons.delete),
            ),
          ],
        ),
      ),
    );
  }
}
