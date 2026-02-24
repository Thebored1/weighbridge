import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'database.dart';
import 'seeder.dart';

/// Singleton provider for database access
class DatabaseProvider {
  static final DatabaseProvider _instance = DatabaseProvider._internal();
  static AppDatabase? _database;
  static bool _isSeeded = false;

  factory DatabaseProvider() {
    return _instance;
  }

  DatabaseProvider._internal();

  /// Get the database instance (synchronous)
  AppDatabase get database {
    _database ??= AppDatabase();
    return _database!;
  }

  /// Initialize database and seed data (call this once at app startup)
  Future<void> initialize() async {
    _database ??= AppDatabase();
    if (!_isSeeded) {
      await Seeder(_database!).seed();
      _isSeeded = true;
    }
  }

  /// Reset database - deletes the database file and recreates it
  Future<void> resetDatabase() async {
    await close();
    final dbFolder = await getApplicationSupportDirectory();
    final file = File(p.join(dbFolder.path, 'weighbridge.db'));
    if (await file.exists()) {
      await file.delete();
    }
    _isSeeded = false;
    await initialize();
  }

  /// Close the database connection
  Future<void> close() async {
    await _database?.close();
    _database = null;
    _isSeeded = false;
  }
}
