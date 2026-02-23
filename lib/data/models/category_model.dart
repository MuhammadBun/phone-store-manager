class Category {
  int? id;
  String name;
  String icon;
  String type; // phone / accessory

  Category({this.id, required this.name, this.icon = '📱', this.type = 'phone'});

  factory Category.fromMap(Map<String, dynamic> map) => Category(
        id: map['id'],
        name: map['name'],
        icon: map['icon'] ?? '📱',
        type: map['type'] ?? 'phone',
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'icon': icon,
        'type': type,
      };
}
