import 'package:flutter/material.dart';
import '../models/item_model.dart';

class ItemCard extends StatelessWidget {
  final Item item;
  const ItemCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        title: Text(item.title),
        subtitle: Text(item.description),
        trailing: Text(item.category),
        onTap: () {
          // Navigate to details screen (not implemented in this skeleton)
        },
      ),
    );
  }
}
