import 'package:flutter/material.dart';

class BinWidget extends StatelessWidget {
  final String category;
  final Color color;
  final VoidCallback onTap;

  const BinWidget({
    Key? key,
    required this.category,
    required this.color,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // ✅ Bin Shape (colored container with trash icon)
          Container(
            height: 100,
            width: 80,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 6,
                  offset: const Offset(2, 2),
                ),
              ],
            ),
            child: const Icon(
              Icons.delete, // trash bin icon
              color: Colors.white,
              size: 50,
            ),
          ),
          const SizedBox(height: 8),

          // ✅ Bin Label
          Text(
            category,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}