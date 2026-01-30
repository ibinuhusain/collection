import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'api_service.dart';

class DataSyncService {
  Database? _database;
  final ApiService _apiService = ApiService();

  Future<Database> get database async {
    if (_database == null) {
      _database = await _initDatabase();
    }
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'agent_data.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _createTables,
    );
  }

  Future<void> _createTables(Database db, int version) async {
    await db.execute('''
      CREATE TABLE agent_records (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id TEXT,
        action TEXT,
        data TEXT,
        timestamp INTEGER,
        synced INTEGER DEFAULT 0
      )
    ''');
  }

  Future<void> saveAgentRecord(String userId, String action, Map<String, dynamic> data) async {
    final db = await database;
    await db.insert(
      'agent_records',
      {
        'user_id': userId,
        'action': action,
        'data': jsonEncode(data),
        'timestamp': DateTime.now().millisecondsSinceEpoch,
        'synced': 0,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Map<String, dynamic>>> getUnsyncedRecords(String userId) async {
    final db = await database;
    final records = await db.query(
      'agent_records',
      where: 'user_id = ? AND synced = 0',
      whereArgs: [userId],
      orderBy: 'timestamp ASC',
    );
    return records;
  }

  Future<void> markAsSynced(int recordId) async {
    final db = await database;
    await db.update(
      'agent_records',
      {'synced': 1},
      where: 'id = ?',
      whereArgs: [recordId],
    );
  }

  Future<void> syncAgentData(String userId) async {
    final unsyncedRecords = await getUnsyncedRecords(userId);
    
    if (unsyncedRecords.isEmpty) {
      return; // Nothing to sync
    }

    for (var record in unsyncedRecords) {
      try {
        final data = {
          'action': record['action'],
          'data': jsonDecode(record['data']),
          'timestamp': record['timestamp'],
        };

        await _apiService.syncAgentData(userId, data);
        await markAsSynced(record['id']);
      } catch (e) {
        // If sync fails, continue with other records
        print('Failed to sync record ${record['id']}: $e');
      }
    }
  }

  Future<void> clearLocalData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    
    final db = await database;
    await db.delete('agent_records');
  }

  // Method to get agent stats for the dashboard
  Future<Map<String, dynamic>> getAgentStats(String userId) async {
    try {
      return await _apiService.getAgentData(userId);
    } catch (e) {
      // If API call fails, return cached data or default values
      return {
        'tasks_completed': 0,
        'tasks_pending': 0,
        'performance_score': 0,
        'last_updated': DateTime.now().toIso8601String(),
      };
    }
  }
}