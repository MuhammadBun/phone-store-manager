class TransactionItemsTable {
  static const create = '''
  CREATE TABLE transaction_items (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    transaction_id INTEGER NOT NULL,
    phone_id INTEGER,
    accessory_id INTEGER,
    quantity INTEGER DEFAULT 1,
    unit_price REAL NOT NULL,
    total_price REAL NOT NULL,
    FOREIGN KEY(transaction_id) REFERENCES transactions(id),
    FOREIGN KEY(phone_id) REFERENCES phones(id),
    FOREIGN KEY(accessory_id) REFERENCES accessories(id)
  );
  ''';
}
