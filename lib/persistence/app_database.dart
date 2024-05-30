import 'dart:async';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class AppDatabase {
  static Future<Database> init() async {
    final database = openDatabase(
      join(await getDatabasesPath(), 'jaanor_database.db'),
      onCreate: (db, version) {
        db.execute(
          'CREATE TABLE users(id TEXT PRIMARY KEY, first_name TEXT, full_name TEXT, invite_code TEXT, referral_count INT, phone_number TEXT, last_name TEXT, auth_token TEXT, is_active INTEGER, avatar TEXT, email TEXT, user_type TEXT)',
        );
        return;
      },
      version: 1,
    );
    return database;
  }
}
