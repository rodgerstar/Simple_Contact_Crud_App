import 'dart:convert';

import 'package:contact_manager/models/contact.dart';
import 'package:sqflite/sqflite.dart';

class ContactRepository {

  static Future<Database> _getDatabase() async {
    final database = await openDatabase(
      'contact_manager.db',
      version: 1,
      onCreate: (Database db, int version) async {
        await db.execute('''
        CREATE TABLE contacts (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        email TEXT,
        phone TEXT,
        address TEXT
        )
        ''');

        //insert some initial rows
        await db.insert('contacts',
        { 'name': "Mercline Shikuku",
          'email': "merciline@gmail.com",
          'phone': "0701235586",
          'address': "Nyalenda"});
        await db.insert('contacts',
            { 'name': "Ozy Ozil",
              'email': "ozyozil@gmail.com",
              'phone': "0719144555",
              'address': "Narok"});
      },
    );

    return database;
  }

  static Future<List<Contact>> getContacts() async {
    final db = await _getDatabase();
    final result = await db.query('contacts');
    return result.map((json) => Contact.fromMap(json)).toList();
  }

  static Future<int> addContact(Contact contact) async {
    final db = await _getDatabase();
    return await db.insert('contacts', contact.toMap());
  }

  static Future<int> updateContact(Contact contact) async {
    final db = await _getDatabase();
    return await db.update(
      'contacts',
      contact.toMap(),
      where: 'id = ?',
      whereArgs: [contact.id]
    );
  }

  static Future<int> deleteContact(int id) async {
    final db = await _getDatabase();
    return await db.delete('contacts', where: 'id = ?', whereArgs: [id]);
  }
}

