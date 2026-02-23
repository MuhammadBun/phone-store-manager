class ContactsTable {
  static const create = '''
  CREATE TABLE contacts (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    type TEXT DEFAULT 'customer', -- customer / supplier / both
    phone TEXT
  );
  ''';
}
