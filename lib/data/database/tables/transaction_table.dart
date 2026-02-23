class TransactionsTable {
  static const create = '''
  CREATE TABLE transactions (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    contact_id INTEGER,
    type TEXT DEFAULT 'sale', -- sale / purchase
    total REAL DEFAULT 0,
    currency TEXT DEFAULT 'SAR', -- عملة المعاملة
    payment_method TEXT DEFAULT 'cash', -- cash / card / transfer / installment
    date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY(contact_id) REFERENCES contacts(id)
  );
  ''';
}
