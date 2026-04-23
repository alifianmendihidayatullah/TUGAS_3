import 'package:flutter/material.dart';

class CategoryCard extends StatelessWidget {
  final String title;
  final int totalRecipe;

  const CategoryCard({
    super.key,
    required this.title,
    required this.totalRecipe,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 84,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFE6871F),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Container(
            width: 68,
            height: 68,
            color: const Color(0xFFF4EEE7),
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomRight,
            child: Text(
              '$totalRecipe resep',
              style: const TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}