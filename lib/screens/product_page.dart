import 'package:flutter/material.dart';

class ProductPage extends StatelessWidget {
  const ProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(),
      body: Column(
        children: [
          Container(
            height: 400,
            decoration: BoxDecoration(
              color: Color(0xfffff8f7),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(36),
                bottomRight: Radius.circular(36),
              ),
              border: BoxBorder.fromLTRB(
                bottom: BorderSide(color: Color(0xffffb2bd), width: 2.0),
              ),
            ),

            child: Column(
              children: [
                Center(
                  child: Text(
                    'Perfume name',
                    style: TextStyle(fontSize: 24, color: Color(0xff72333f)),
                  ),
                ),
                SizedBox(
                  height: 250,
                  width: 250,
                  child: Stack(
                    children: [
                      Container(color: Color(0xfffff8f7)),
                      Image.asset('assets/images/dior-perfume.webp'),
                    ],
                  ),
                ),

                SizedBox(height: 70),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        backgroundColor: Color(0xff72333f),
        foregroundColor: Color(0xffffd9dd),
        icon: Icon(Icons.shopping_cart_checkout_rounded),
        label: Text("Add to shopping cart"),
      ),
    );
  }
}
