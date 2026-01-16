import '../models/item_model.dart';

class ApiService {
  final String baseUrl = 'https://mockapi.io/items'; // Replace with real API

  final List<Item> _items = [
    Item(
      id: 1,
      title: 'Interview Task',
      description: 'Complete the Flutter coding interview',
      category: 'Work',
      date: DateTime.now(),
    ),
    Item(
      id: 2,
      title: 'Grocery Shopping',
      description: 'Buy milk, eggs, and bread',
      category: 'Personal',
      date: DateTime.now().subtract(const Duration(days: 1)),
    ),
    Item(
      id: 3,
      title: 'Gym Session',
      description: 'Leg day',
      category: 'Health',
      date: DateTime.now().add(const Duration(days: 1)),
    ),
  ];

  Future<List<Item>> fetchItems() async {
    await Future.delayed(const Duration(seconds: 1));
    return _items;
  }

  Future<void> createItem(Item item) async {
    await Future.delayed(const Duration(seconds: 1));
    _items.add(item);
  }

  Future<void> updateItem(Item item) async {
    await Future.delayed(const Duration(seconds: 1));
    final index = _items.indexWhere((element) => element.id == item.id);
    if (index != -1) {
      _items[index] = item;
    }
  }
}
