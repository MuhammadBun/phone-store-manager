class Contact {
  int? id;
  String name;
  String type;
  String? phone;

  Contact({
    this.id,
    required this.name,
    this.type = 'customer',
    this.phone,
  });

  factory Contact.fromMap(Map<String, dynamic> map) => Contact(
        id: map['id'],
        name: map['name'],
        type: map['type'] ?? 'customer',
        phone: map['phone'],
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'type': type,
        'phone': phone,
      };
}
