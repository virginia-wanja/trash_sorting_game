class TrashItem {
  final String name;
  final String category; // Organic, Inorganic, Recyclable, Dangerous

  TrashItem({required this.name, required this.category});
}
import 'package:flutter/material.dart';

class TrashItemWidget extends StatelessWidget {
  final String itemName;

  TrashItemWidget({required this.itemName});

  @override
  Widget build(BuildContext context) {
    return Draggable<String>(
      data: itemName,
      child: Container(
        padding: EdgeInsets.all(10),
        color: Colors.orange,
        child: Text(itemName),
      ),
      feedback: Material(
        child: Container(
          padding: EdgeInsets.all(10),
          color: Colors.orange,
          child: Text(itemName),
        ),
      ),
      childWhenDragging: Container(),
    );
  }
}