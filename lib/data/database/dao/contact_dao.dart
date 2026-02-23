import 'package:myapp/data/models/contact_model.dart';
import 'package:sqflite/sqflite.dart';

class ContactDao {
  final Database db;
  ContactDao(this.db);

  Future<int> insertContact(Contact contact) async {
    return await db.insert('contacts', contact.toMap());
  }

  Future<List<Contact>> getAllContacts() async {
    final result = await db.query('contacts', orderBy: 'name ASC');
    return result.map((e) => Contact.fromMap(e)).toList();
  }

  Future<int> updateContact(Contact contact) async {
    return await db.update('contacts', contact.toMap(),
        where: 'id = ?', whereArgs: [contact.id]);
  }

  Future<int> deleteContact(int id) async {
    return await db.delete('contacts', where: 'id = ?', whereArgs: [id]);
  }

  // البحث باسم
  Future<List<Contact>> searchContactsByName(String name) async {
    final result = await db.query(
      'contacts',
      where: 'name LIKE ?',
      whereArgs: ['%$name%'],
    );
    return result.map((e) => Contact.fromMap(e)).toList();
  }
}
