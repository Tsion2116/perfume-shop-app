import 'package:flutter/material.dart';
import 'package:perfume_shop/styles/constants.dart';

class CategoryChip extends StatelessWidget {
  final String text;
  final bool isSelected;
  final VoidCallback onSelected;

  const CategoryChip({
    super.key,
    required this.text,
    required this.isSelected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onSelected,

      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),

        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),

          border: Border.all(
            style: BorderStyle.solid,
            color: isSelected ? Colors.redAccent : Colors.transparent,
            width: 1.5,
          ),
        ),

        child: Text(
          text,
          style: smallTextStyle.copyWith(
            color: isSelected ? Colors.redAccent : Colors.grey,
          ),
        ),
      ),
    );
  }
}
