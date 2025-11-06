import 'package:flutter/material.dart';

class ProductCard extends StatelessWidget {
  final String name;
  final double price;
  final VoidCallback? onTap; // <-- add this

  const ProductCard({
    Key? key,
    required this.name,
    required this.price,
    this.onTap, // <-- add this
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector( // <-- wrap with GestureDetector
      onTap: onTap,         // <-- use the onTap callback
      child: Card(
        child: Column(
          children: [
            Text(name),
            Text('\$${price.toString()}'),
          ],
        ),
      ),
    );
  }
}