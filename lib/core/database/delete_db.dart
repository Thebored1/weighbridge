import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

/// Run this script to delete the old database file
/// Usage: dart run lib/core/database/delete_db.dart
void main() async {
  try {
    final dbFolder = await getApplicationSupportDirectory();
    final file = File(p.join(dbFolder.path, 'weighbridge.db'));

    if (await file.exists()) {
      await file.delete();
      print('✓ Database deleted successfully: ${file.path}');
      print(
        'The app will create a new database with the correct schema on next launch.',
      );
    } else {
      print('ℹ Database file not found at: ${file.path}');
      print('It may have already been deleted or not created yet.');
    }
  } catch (e) {
    print('✗ Error deleting database: $e');
  }
}
