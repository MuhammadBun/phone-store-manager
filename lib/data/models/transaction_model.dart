class TransactionModel {
  int? id;
  int? contactId;
  String type;
  double total;
  String currency;
  String paymentMethod;
  DateTime date;

  TransactionModel({
    this.id,
    this.contactId,
    this.type = 'sale',
    this.total = 0.0,
    this.currency = 'SAR',
    this.paymentMethod = 'cash',
    DateTime? date,
  }) : date = date ?? DateTime.now();

  factory TransactionModel.fromMap(Map<String, dynamic> map) => TransactionModel(
        id: map['id'],
        contactId: map['contact_id'],
        type: map['type'],
        total: map['total'] ?? 0.0,
        currency: map['currency'] ?? 'SAR',
        paymentMethod: map['payment_method'] ?? 'cash',
        date: DateTime.parse(map['date']),
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'contact_id': contactId,
        'type': type,
        'total': total,
        'currency': currency,
        'payment_method': paymentMethod,
        'date': date.toIso8601String(),
      };
}
