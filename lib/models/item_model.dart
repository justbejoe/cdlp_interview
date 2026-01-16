class Item {
  final int id;
  final String title;
  final String description;
  final String category;
  final DateTime date;

  Item({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.date,
  });

  factory Item.fromJson(Map<String, dynamic> json) {
    return Item(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      category: json['category'],
      date: DateTime.parse(json['date']),
    );
  }
}
