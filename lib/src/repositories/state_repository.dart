import 'package:estrutura_basica_flutter/src/db/database.dart';
import 'package:estrutura_basica_flutter/src/models/state_model.dart';

class StateRepository {
  static const _table = 'states';

  Future<List<StateModel>> getAll() async {
    final db = await DB.instance;
    final rows = await db.rawQuery('''
      SELECT s.*, c.name AS country_name
      FROM states s
      JOIN countries c ON c.id = s.country_id
      ORDER BY c.name, s.name
    ''');
    return rows.map((e) => StateModel.fromMap(e)).toList();
  }

  Future<List<StateModel>> getByCountry(int countryId) async {
    final db = await DB.instance;
    final rows = await db.query(_table,
        where: 'country_id = ?', whereArgs: [countryId], orderBy: 'name');
    return rows.map((e) => StateModel.fromMap(e)).toList();
  }

  Future<int> insert(StateModel state) async {
    final db = await DB.instance;
    return db.insert(_table, state.toMap());
  }

  Future<int> update(StateModel state) async {
    final db = await DB.instance;
    return db.update(_table, state.toMap(),
        where: 'id = ?', whereArgs: [state.id]);
  }

  Future<int> delete(int id) async {
    final db = await DB.instance;
    return db.delete(_table, where: 'id = ?', whereArgs: [id]);
  }
}
