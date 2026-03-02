import 'package:flutter/material.dart';

class ItemWidget extends StatelessWidget {
  final String itemName;
  final String imagePath;

  const ItemWidget({
    Key? key,
    required this.itemName,
    required this.imagePath,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // ✅ Item Image
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 6,
                offset: const Offset(2, 2),
              ),
            ],
          ),
          child: Image.asset(
            imagePath,
            height: 80,
            fit: BoxFit.contain,
          ),
        ),
        const SizedBox(height: 8),

        // ✅ Item Label
        Text(
          itemName,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}