class AccessoriesTable {
  static const create = '''
  CREATE TABLE accessories (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    type TEXT DEFAULT 'other',
    quantity INTEGER DEFAULT 1,
    cost_price REAL,
    list_price REAL,
    sold_price REAL,
    status TEXT DEFAULT 'in_stock',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
  );
  ''';
}
