import 'package:demo_ecommerce/providers/product_provider.dart';
import 'package:demo_ecommerce/screens/cart_screen.dart';
import 'package:demo_ecommerce/widgets/custom_card.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Home extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<ProductProvider>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 89, 22, 101),
        centerTitle: true,
        title: Text(
          "Home",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 15,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: ((context) => CartScreen())),
              );
            },
            icon: Icon(Icons.shopping_cart, color: Colors.white),
          ),
        ],
      ),
      body: Consumer<ProductProvider>(
        builder: ((context, value, child) {
          final data = value.productModel?.products;
          if (data == null) {
            value.getproducts();
            return Center(child: CircularProgressIndicator());
          } else {
            return GridView.builder(
              itemCount: data.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
              ),
              itemBuilder: (context, index) {
                return CustomCard(product: data[index]);
              },
            );
          }
        }),
      ),
    );
  }
}
