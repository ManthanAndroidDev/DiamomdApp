import 'package:diamondapp/Model/DiamodsModel.dart';

import 'package:diamondapp/Model/DailyWorkModel.dart';
import 'package:diamondapp/Model/SizePriceModel.dart';
import 'package:diamondapp/Model/WorkerWithTypeModel.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseService {
  static final DatabaseService instance = DatabaseService._init();
  static Database? _database;
  DatabaseService._init();

  Future<void> close() async {
    if (_database != null) {
      await _database!.close();
      _database = null;
    }
  }

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('diamondApp.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);
    return await openDatabase(path, version: 1, onCreate: _createCustomerDB);
  }

  Future _createCustomerDB(Database db, int version) async {
    await db.execute(
      "CREATE TABLE diamonds (id INTEGER PRIMARY KEY AUTOINCREMENT,name TEXT)",
    );
    await db.insert('diamonds', {'name': 'CVD VG'});
    await db.insert('diamonds', {'name': 'CVD 3EX'});
    await db.insert('diamonds', {'name': 'Fancy'});

    await db.execute(
      "CREATE TABLE size_prices (id INTEGER PRIMARY KEY AUTOINCREMENT,diamond_id INTEGER NOT NULL, from_size REAL NOT NULL, to_size REAL NOT NULL, taliya INTEGER DEFAULT 0, pel INTEGER DEFAULT 0,mathala INTEGER DEFAULT 0,full INTEGER DEFAULT 0,FOREIGN KEY (diamond_id)REFERENCES diamonds(id)ON DELETE CASCADE ON UPDATE CASCADE)",
    );
    await db.execute(
      "CREATE TABLE workers (id INTEGER PRIMARY KEY AUTOINCREMENT, worker_name TEXT)",
    );
    await db.execute(
      "CREATE TABLE workers_worktype (id INTEGER PRIMARY KEY AUTOINCREMENT, worker_id INTEGER NOT NULL, worktype TEXT NOT NULL)",
    );
    await db.execute(
      "CREATE TABLE dailyworks (id INTEGER PRIMARY KEY AUTOINCREMENT, worker_id INTEGER NOT NULL, date TEXT NOT NULL, diamond_id INTEGER NOT NULL, worktype TEXT NOT NULL, size REAL NOT NULL, price INTEGER NOT NULL, FOREIGN KEY (worker_id)REFERENCES workers(id)ON DELETE CASCADE ON UPDATE CASCADE, FOREIGN KEY (diamond_id)REFERENCES diamonds(id)ON DELETE CASCADE ON UPDATE CASCADE)",
    );
  }

  Future<List<DiamondsModel>> getDiamonds() async {
    final db = await database;
    final result = await db.query('diamonds');

    return result.map((e) => DiamondsModel.fromMap(e)).toList();
  }

  Future<int> insertWorker(String name) async {
    final db = await database;

    return await db.insert('workers', {'worker_name': name});
  }

  Future<void> insertWorkerWorkTypes(
    int workerId,
    List<String> workTypes,
  ) async {
    final db = await database;

    for (final type in workTypes) {
      await db.insert('workers_worktype', {
        'worker_id': workerId,
        'worktype': type,
      });
    }
  }

  Future<List<WorkerWithTypesModel>> getWorkersWithWorkTypes() async {
    final db = await database;

    final result = await db.rawQuery('''
    SELECT 
      w.id as worker_id,
      w.worker_name,
      wt.worktype
    FROM workers w
    LEFT JOIN workers_worktype wt
      ON w.id = wt.worker_id
    ORDER BY w.id DESC
  ''');

    final Map<int, WorkerWithTypesModel> workersMap = {};

    for (final row in result) {
      final int workerId = row['worker_id'] as int;
      final String name = row['worker_name'] as String;
      final String? workType = row['worktype'] as String?;

      if (!workersMap.containsKey(workerId)) {
        workersMap[workerId] = WorkerWithTypesModel(
          workerId: workerId,
          name: name,
          workTypes: [],
        );
      }

      if (workType != null) {
        workersMap[workerId]!.workTypes.add(workType);
      }
    }

    return workersMap.values.toList();
  }

  /// Insert multiple size prices for a diamond category
  Future<void> insertSizePrices(
    int diamondId,
    List<SizePriceModel> prices,
  ) async {
    final db = await database;
    final batch = db.batch();

    for (final price in prices) {
      batch.insert('size_prices', price.toMap());
    }

    await batch.commit(noResult: true);
  }

  /// Get all size prices for a specific diamond
  Future<List<SizePriceModel>> getSizePricesByDiamondId(int diamondId) async {
    final db = await database;
    final result = await db.query(
      'size_prices',
      where: 'diamond_id = ?',
      whereArgs: [diamondId],
      orderBy: 'from_size ASC',
    );

    return result.map((e) => SizePriceModel.fromMap(e)).toList();
  }

  /// Update an existing size price entry
  Future<int> updateSizePrice(SizePriceModel price) async {
    final db = await database;
    return await db.update(
      'size_prices',
      price.toMap(),
      where: 'id = ?',
      whereArgs: [price.id],
    );
  }

  /// Get all size prices for a specific diamond
  Future<List<SizePriceModel>> getSizePricesByDiamond(int diamondId) async {
    final db = await database;
    final result = await db.query(
      'size_prices',
      where: 'diamond_id = ?',
      whereArgs: [diamondId],
      orderBy: 'from_size ASC',
    );

    return result.map((e) => SizePriceModel.fromMap(e)).toList();
  }

  /// Delete a size price entry
  Future<int> deleteSizePrice(int id) async {
    final db = await database;
    return await db.delete('size_prices', where: 'id = ?', whereArgs: [id]);
  }

  // ==================== DAILY WORK METHODS ====================

  /// Insert a new daily work entry
  Future<int> insertDailyWork(DailyWorkModel work) async {
    final db = await database;
    return await db.insert('dailyworks', work.toMap());
  }

  /// Get all daily works for a specific date with worker and diamond names
  Future<List<DailyWorkModel>> getDailyWorksByDate(String date) async {
    final db = await database;
    final result = await db.rawQuery(
      '''
      SELECT 
        dw.id,
        dw.worker_id,
        w.worker_name,
        dw.date,
        dw.diamond_id,
        d.name as diamond_name,
        dw.worktype,
        dw.size,
        dw.price
      FROM dailyworks dw
      INNER JOIN workers w ON dw.worker_id = w.id
      INNER JOIN diamonds d ON dw.diamond_id = d.id
      WHERE dw.date = ?
      ORDER BY w.worker_name, dw.id
    ''',
      [date],
    );

    return result.map((e) => DailyWorkModel.fromMap(e)).toList();
  }

  /// Get all daily works for a specific worker on a specific date
  Future<List<DailyWorkModel>> getDailyWorksByWorkerAndDate(
    int workerId,
    String date,
  ) async {
    final db = await database;
    final result = await db.rawQuery(
      '''
      SELECT 
        dw.id,
        dw.worker_id,
        w.worker_name,
        dw.date,
        dw.diamond_id,
        d.name as diamond_name,
        dw.worktype,
        dw.size,
        dw.price
      FROM dailyworks dw
      INNER JOIN workers w ON dw.worker_id = w.id
      INNER JOIN diamonds d ON dw.diamond_id = d.id
      WHERE dw.worker_id = ? AND dw.date = ?
      ORDER BY dw.id ASC
    ''',
      [workerId, date],
    );

    return result.map((e) => DailyWorkModel.fromMap(e)).toList();
  }

  /// Get worker-wise daily summary (grouped by worker)
  Future<List<Map<String, dynamic>>> getWorkerDailySummary(String date) async {
    final db = await database;
    final result = await db.rawQuery(
      '''
      SELECT 
        w.id as worker_id,
        w.worker_name,
        COUNT(dw.id) as total_nang,
        COALESCE(SUM(dw.size), 0.0) as total_carat,
        COALESCE(SUM(dw.price), 0) as total_amount
      FROM workers w
      INNER JOIN dailyworks dw ON w.id = dw.worker_id
      WHERE dw.date = ?
      GROUP BY w.id, w.worker_name
      ORDER BY w.worker_name
    ''',
      [date],
    );

    return result;
  }

  /// Update an existing daily work entry
  Future<int> updateDailyWork(DailyWorkModel work) async {
    final db = await database;
    return await db.update(
      'dailyworks',
      work.toMap(),
      where: 'id = ?',
      whereArgs: [work.id],
    );
  }

  /// Delete a daily work entry by ID
  Future<int> deleteDailyWork(int id) async {
    final db = await database;
    return await db.delete('dailyworks', where: 'id = ?', whereArgs: [id]);
  }
}
