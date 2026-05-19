import 'package:flutter/material.dart';
import 'package:perfume_shop/styles/constants.dart';

class CategoryCard extends StatelessWidget {
  const CategoryCard({
    super.key,
    required this.name,
    required this.picture,
    required this.description,
    required this.price,
    required this.onPressed,
    this.containerColor,
  });

  final String name;
  final ImageProvider picture;
  final String description;
  final Color? containerColor;
  final String price;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        decoration: BoxDecoration(
          color: Color(0xffF0EFF2),
          borderRadius: BorderRadius.circular(8),
        ),
        // margin: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(name, style: smallBoldTextStyle),
            SizedBox(width: 200, height: 200, child: Image(image: picture)),
            Text(description, style: smallTextStyle),
            Text(price),
          ],
        ),
      ),
    );
  }
}
