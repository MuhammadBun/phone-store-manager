class CategoriesTable {
  static const create = '''
  CREATE TABLE categories (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL UNIQUE,
    icon TEXT DEFAULT '📱',
    type TEXT NOT NULL DEFAULT 'phone' -- phone / accessory
  );
  ''';
}
