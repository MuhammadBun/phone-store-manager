class PhoneModel {
  int? id;
  String name;
  String model;
  String serialNumber;
  String? imei;
  String? color;
  String status; // in_stock / sold / damaged / lost / reserved
  String? ram;
  String? storage;
  double costPrice;
  double listPrice;
  double? soldPrice;
  int? categoryId;
  int? supplierId;
  int? buyerId;
  bool chargerIncluded;
  bool boxIncluded;
  bool earphonesIncluded;
  bool screenSaverIncluded;
  DateTime? acquiredDate;
  DateTime? soldDate;

  PhoneModel({
    this.id,
    required this.name,
    required this.model,
    required this.serialNumber,
    this.imei,
    this.color,
    this.status = 'in_stock',
    this.ram,
    this.storage,
    required this.costPrice,
    required this.listPrice,
    this.soldPrice,
    this.categoryId,
    this.supplierId,
    this.buyerId,
    this.chargerIncluded = false,
    this.boxIncluded = false,
    this.earphonesIncluded = false,
    this.screenSaverIncluded = false,
    this.acquiredDate,
    this.soldDate,
  });

  factory PhoneModel.fromMap(Map<String, dynamic> map) => PhoneModel(
    id: map['id'],
    name: map['name'],
    model: map['model'],
    serialNumber: map['serial_number'],
    imei: map['imei'],
    color: map['color'],
    status: map['status'] ?? 'in_stock',
    ram: map['ram'],
    storage: map['storage'],
    costPrice: map['cost_price'],
    listPrice: map['list_price'],
    soldPrice: map['sold_price'],
    categoryId: map['category_id'],
    supplierId: map['supplier_id'],
    buyerId: map['buyer_id'],
    chargerIncluded: (map['charger_included'] ?? 0) == 1,
    boxIncluded: (map['box_included'] ?? 0) == 1,
    earphonesIncluded: (map['earphones_included'] ?? 0) == 1,
    screenSaverIncluded: (map['screen_saver_included'] ?? 0) == 1,
    acquiredDate: map['acquired_date'] != null
        ? DateTime.parse(map['acquired_date'])
        : null,
    soldDate: map['sold_date'] != null
        ? DateTime.parse(map['sold_date'])
        : null,
  );

  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'model': model,
    'serial_number': serialNumber,
    'imei': imei,
    'color': color,
    'status': status,
    'ram': ram,
    'storage': storage,
    'cost_price': costPrice,
    'list_price': listPrice,
    'sold_price': soldPrice,
    'category_id': categoryId,
    'supplier_id': supplierId,
    'buyer_id': buyerId,
    'charger_included': chargerIncluded ? 1 : 0,
    'box_included': boxIncluded ? 1 : 0,
    'earphones_included': earphonesIncluded ? 1 : 0,
    'screen_saver_included': earphonesIncluded ? 1 : 0,
    'acquired_date': acquiredDate?.toIso8601String(),
    'sold_date': soldDate?.toIso8601String(),
  };
}
