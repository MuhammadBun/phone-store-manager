class TransactionItemModel {
  int? id;
  int transactionId;
  int? phoneId;
  int? accessoryId;
  int quantity;
  double unitPrice;
  double totalPrice;

  TransactionItemModel({
    this.id,
    required this.transactionId,
    this.phoneId,
    this.accessoryId,
    this.quantity = 1,
    required this.unitPrice,
    required this.totalPrice,
  });

  factory TransactionItemModel.fromMap(Map<String, dynamic> map) =>
      TransactionItemModel(
        id: map['id'],
        transactionId: map['transaction_id'],
        phoneId: map['phone_id'],
        accessoryId: map['accessory_id'],
        quantity: map['quantity'] ?? 1,
        unitPrice: map['unit_price'],
        totalPrice: map['total_price'],
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'transaction_id': transactionId,
        'phone_id': phoneId,
        'accessory_id': accessoryId,
        'quantity': quantity,
        'unit_price': unitPrice,
        'total_price': totalPrice,
      };
}
