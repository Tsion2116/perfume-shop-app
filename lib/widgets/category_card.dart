import 'package:flutter/material.dart';

class CategoryCard extends StatelessWidget {
  const CategoryCard({
    super.key,
    required this.name,
    required this.picture,
    required this.description,
    required this.price,
    required this.onPressed,
  });

  final String name;
  final ImageProvider picture;
  final String description;
  final String price;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        decoration: BoxDecoration(color: Colors.white),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(name),
            Expanded(child: Image(image: picture)),
            Text(description),
            Text(price),
          ],
        ),
      ),
    );
  }
}
