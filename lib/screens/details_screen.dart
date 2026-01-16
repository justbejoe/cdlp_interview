import 'package:flutter/material.dart';
import '../models/item_model.dart';

class DetailsScreen extends StatelessWidget {
  final Item item;

  const DetailsScreen({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(item.title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(item.title, style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 8),
            Text(item.description),
            const SizedBox(height: 12),
            Text('Category: ${item.category}'),
            const SizedBox(height: 12),
            Text('Date: ${item.date.toLocal()}'),
          ],
        ),
      ),
    );
  }
}
