import 'dart:convert';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:crypto/crypto.dart';
import 'package:siddha_diagnostic_app/models/diagnostic_result.dart';
import 'package:siddha_diagnostic_app/models/dosha_scores.dart';
import 'package:siddha_diagnostic_app/models/dosha_type.dart';
import 'package:siddha_diagnostic_app/services/database_helper.dart';

/// Database Service - SQLite local storage with encryption support
/// Offline-first architecture, privacy-focused
class DatabaseService {
  static final DatabaseService instance = DatabaseService._internal();
  static Database? _database;

  DatabaseService._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'siddha_diagnostic.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    // Diagnostic results table
    await db.execute('''
      CREATE TABLE diagnostic_results (
        id TEXT PRIMARY KEY,
        timestamp INTEGER NOT NULL,
        scores_json TEXT NOT NULL,
        dominant_dosha TEXT NOT NULL,
        secondary_dosha TEXT,
        imbalance_level TEXT NOT NULL,
        selected_answers_json TEXT NOT NULL,
        notes TEXT,
        naadi_data_json TEXT,
        encrypted INTEGER DEFAULT 0
      )
    ''');

    // Naadi pulse records table (for history tracking)
    await db.execute('''
      CREATE TABLE naadi_records (
        id TEXT PRIMARY KEY,
        result_id TEXT,
        pulse_data_json TEXT NOT NULL,
        ai_suggested_scores_json TEXT,
        practitioner_confirmed INTEGER DEFAULT 0,
        practitioner_notes TEXT,
        timestamp INTEGER NOT NULL,
        FOREIGN KEY (result_id) REFERENCES diagnostic_results(id)
      )
    ''');

    // Create index for faster queries
    await db.execute('''
      CREATE INDEX idx_diagnostic_timestamp ON diagnostic_results(timestamp)
    ''');
  }

  /// Save diagnostic result
  Future<void> saveDiagnosticResult(DiagnosticResult result) async {
    final db = await database;
    final resultJson = DatabaseHelper.resultToJson(result);
    
    await db.insert(
      'diagnostic_results',
      {
        'id': result.id,
        'timestamp': result.timestamp.millisecondsSinceEpoch,
        'scores_json': jsonEncode(resultJson['scores']),
        'dominant_dosha': result.dominantDosha.name,
        'secondary_dosha': result.secondaryDosha?.name,
        'imbalance_level': result.imbalanceLevel.name,
        'selected_answers_json': jsonEncode(result.selectedAnswers),
        'notes': result.notes,
        'naadi_data_json': result.naadiData != null 
            ? jsonEncode(DatabaseHelper.naadiDataToJson(result.naadiData!)) 
            : null,
        'encrypted': 0, // Placeholder for future encryption
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );

    // Save Naadi data separately if present
    if (result.naadiData != null) {
      await db.insert(
        'naadi_records',
        {
          'id': '${result.id}_naadi',
          'result_id': result.id,
          'pulse_data_json': jsonEncode(DatabaseHelper.naadiDataToJson(result.naadiData!)),
          'ai_suggested_scores_json': result.naadiData!.aiSuggestedScores != null
              ? jsonEncode({
                  'vatham': result.naadiData!.aiSuggestedScores!.vatham,
                  'pitham': result.naadiData!.aiSuggestedScores!.pitham,
                  'kapham': result.naadiData!.aiSuggestedScores!.kapham,
                })
              : null,
          'practitioner_confirmed': result.naadiData!.practitionerConfirmed ? 1 : 0,
          'practitioner_notes': result.naadiData!.practitionerNotes,
          'timestamp': result.naadiData!.observationTime.millisecondsSinceEpoch,
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }
  }

  /// Get all diagnostic results
  Future<List<DiagnosticResult>> getAllResults() async {
    final db = await database;
    final maps = await db.query(
      'diagnostic_results',
      orderBy: 'timestamp DESC',
    );

    return maps.map((map) => _resultFromMap(map)).toList();
  }

  /// Get diagnostic result by ID
  Future<DiagnosticResult?> getResultById(String id) async {
    final db = await database;
    final maps = await db.query(
      'diagnostic_results',
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );

    if (maps.isEmpty) return null;
    return _resultFromMap(maps.first);
  }

  /// Delete diagnostic result
  Future<void> deleteResult(String id) async {
    final db = await database;
    await db.delete('diagnostic_results', where: 'id = ?', whereArgs: [id]);
    await db.delete('naadi_records', where: 'result_id = ?', whereArgs: [id]);
  }

  /// Helper: Convert map to DiagnosticResult
  DiagnosticResult _resultFromMap(Map<String, dynamic> map) {
    final scoresMap = jsonDecode(map['scores_json'] as String) as Map<String, dynamic>;
    final naadiDataJson = map['naadi_data_json'] != null
        ? jsonDecode(map['naadi_data_json'] as String) as Map<String, dynamic>?
        : null;

    return DiagnosticResult(
      id: map['id'] as String,
      timestamp: DateTime.fromMillisecondsSinceEpoch(map['timestamp'] as int),
      scores: DoshaScores(
        vatham: (scoresMap['vatham'] as num).toDouble(),
        pitham: (scoresMap['pitham'] as num).toDouble(),
        kapham: (scoresMap['kapham'] as num).toDouble(),
      ),
      dominantDosha: DoshaType.values.firstWhere(
        (e) => e.name == map['dominant_dosha'],
        orElse: () => DoshaType.balanced,
      ),
      secondaryDosha: map['secondary_dosha'] != null
          ? DoshaType.values.firstWhere(
              (e) => e.name == map['secondary_dosha'],
              orElse: () => DoshaType.balanced,
            )
          : null,
      imbalanceLevel: ImbalanceLevel.values.firstWhere(
        (e) => e.name == map['imbalance_level'],
        orElse: () => ImbalanceLevel.normal,
      ),
      selectedAnswers: Map<int, int>.from(
        jsonDecode(map['selected_answers_json'] as String) as Map,
      ),
      notes: map['notes'] as String?,
      naadiData: naadiDataJson != null
          ? DatabaseHelper.naadiDataFromJson(naadiDataJson)
          : null,
    );
  }

  /// Simple encryption helper (for future enhancement)
  String _encryptData(String data) {
    // Placeholder - implement proper encryption in production
    final bytes = utf8.encode(data);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  /// Close database
  Future<void> close() async {
    final db = await database;
    await db.close();
  }

  /// Initialize database (public method for main.dart)
  Future<void> initDatabase() async {
    await database; // Triggers initialization
  }
}
