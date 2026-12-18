import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DB {
  DB._();

  static const _dbName = 'my_db.db';
  static const version = 1;
  static const tableCountries = 'CREATE TABLE countries (id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT NOT NULL, iso_code TEXT NOT NULL UNIQUE)';
  static const tableStates = 'CREATE TABLE states (id INTEGER PRIMARY KEY AUTOINCREMENT, country_id INTEGER NOT NULL, name TEXT NOT NULL, code TEXT NOT NULL, FOREIGN KEY (country_id) REFERENCES countries(id) ON DELETE RESTRICT, UNIQUE (country_id, code))';
  static const tableCities = 'CREATE TABLE cities (id INTEGER PRIMARY KEY AUTOINCREMENT, state_id  INTEGER NOT NULL, name TEXT NOT NULL, FOREIGN KEY (state_id) REFERENCES states(id) ON DELETE RESTRICT, UNIQUE (state_id, name))';
  static const indexStateCountry = 'CREATE INDEX idx_states_country ON states(country_id)';
  static const indexCityState = 'CREATE INDEX idx_cities_state ON cities(state_id)';

  static Database? _instance;

  static Future<String> get path async {
    return join(await getDatabasesPath(), _dbName);
  }

  static Future<Database> get instance async {
    if (_instance != null) return _instance!;

    _instance = await openDatabase(
      await path,
      version: version,
      onConfigure: configureDB,
      onCreate: createDB,
    );

    return _instance!;
  }

  static Future<void> configureDB(Database db) async {
    await db.execute('PRAGMA foreign_keys = ON');
  }

  static Future<void> createDB(Database db, int version) async {
    final batch = db.batch()
      ..execute(tableCountries)
      ..execute(tableStates)
      ..execute(tableCities)
      ..execute(indexStateCountry)
      ..execute(indexCityState);

    await batch.commit(noResult: true);
  }

  static Future<void> closeDB() async {
    final db = _instance;
    _instance = null;

    if (db != null) {
      await db.close();
    }
  }
  
  static Future<void> deleteDB() async {
    await closeDB();
    await deleteDatabase(join(await getDatabasesPath(), _dbName));
  }
}