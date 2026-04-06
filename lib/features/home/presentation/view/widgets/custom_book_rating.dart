import 'package:flutter/material.dart';

class CustomBookRating extends StatelessWidget {
  const CustomBookRating({super.key, this.alignment = MainAxisAlignment.start});
  final MainAxisAlignment alignment;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(Icons.star, color: Color(0xffffdd4f), size: 25),
        const SizedBox(width: 16),
        Text("4.8", style: TextStyle(fontSize: 18)),
      ],
    );
  }
}
