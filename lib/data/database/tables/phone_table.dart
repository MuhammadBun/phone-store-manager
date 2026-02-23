class PhonesTable {
  static const tableName = 'phones';

  static const create = '''
  CREATE TABLE phones (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    model TEXT,
    serial_number TEXT,
    imei TEXT,
    category_id INTEGER,
    supplier_id INTEGER,
    buyer_id INTEGER,
    cost_price REAL,
    list_price REAL,
    sold_price REAL,
    status TEXT DEFAULT 'in_stock', -- in_stock / sold / reserved / damaged / lost
    color TEXT,
    ram TEXT,
    storage TEXT,
    charger_included INTEGER DEFAULT 0, -- 0 = لا, 1 = نعم
    box_included INTEGER DEFAULT 0,     -- 0 = لا, 1 = نعم
    earphones_included INTEGER DEFAULT 0, -- 0 = لا, 1 = نعم
    screen_saver_included INTEGER DEFAULT 0,
    acquired_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    sold_date TIMESTAMP,
    FOREIGN KEY(category_id) REFERENCES categories(id),
    FOREIGN KEY(supplier_id) REFERENCES contacts(id),
    FOREIGN KEY(buyer_id) REFERENCES contacts(id)
  );
  ''';
}
