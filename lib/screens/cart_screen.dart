import 'package:demo_ecommerce/providers/cart_provider.dart';
import 'package:demo_ecommerce/widgets/custom_listtile.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CartScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<CartProvider>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 89, 22, 101),
        centerTitle: true,
        title: Text(
          "Cart",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 15,
          ),
        ),
      ),
      body: Consumer<CartProvider>(
        builder: (context, value, child) {
          final data = value.cartModel?.cartModel;
          if (data == null) {
            value.getCart();
            return Center(child: CircularProgressIndicator());
          } else {
            return ListView.builder(
              itemCount: data.length,
              itemBuilder: (context, index) {
                return CustomListtile(cart: data[index]);
              },
            );
          }
        },
      ),
    );
  }
}
