class Accessory {
  int? id;
  String name;
  String type;
  int quantity;
  double? costPrice;
  double? listPrice;
  double? soldPrice;
  String status;

  Accessory({
    this.id,
    required this.name,
    this.type = 'other',
    this.quantity = 1,
    this.costPrice,
    this.listPrice,
    this.soldPrice,
    this.status = 'in_stock',
  });

  factory Accessory.fromMap(Map<String, dynamic> map) => Accessory(
        id: map['id'],
        name: map['name'],
        type: map['type'] ?? 'other',
        quantity: map['quantity'] ?? 1,
        costPrice: map['cost_price'],
        listPrice: map['list_price'],
        soldPrice: map['sold_price'],
        status: map['status'] ?? 'in_stock',
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'type': type,
        'quantity': quantity,
        'cost_price': costPrice,
        'list_price': listPrice,
        'sold_price': soldPrice,
        'status': status,
      };
}
