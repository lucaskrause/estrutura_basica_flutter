
import 'package:estrutura_basica_flutter/src/db/database.dart';
import 'package:estrutura_basica_flutter/src/models/city_model.dart';

class CityRepository {
  static const _table = 'cities';

  Future<List<CityModel>> getAll() async {
    final db = await DB.instance;
    final rows = await db.rawQuery('''
      SELECT ci.*, s.country_id, s.code AS state_code, co.name AS country_name
      FROM cities ci
      JOIN states s     ON s.id  = ci.state_id
      JOIN countries co ON co.id = s.country_id
      ORDER BY ci.name
    ''');
    return rows.map((e) => CityModel.fromMap(e)).toList();
  }

  Future<int> insert(CityModel city) async {
    final db = await DB.instance;
    return db.insert(_table, city.toMap());
  }

  Future<int> update(CityModel city) async {
    final db = await DB.instance;
    return db.update(_table, city.toMap(), where: 'id = ?', whereArgs: [city.id]);
  }

  Future<int> delete(int id) async {
    final db = await DB.instance;
    return db.delete(_table, where: 'id = ?', whereArgs: [id]);
  }
}
