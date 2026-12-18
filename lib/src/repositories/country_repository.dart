import 'package:estrutura_basica_flutter/src/db/database.dart';
import 'package:estrutura_basica_flutter/src/models/country_model.dart';

class CountryRepository {
  static const _table = 'countries';

  Future<List<CountryModel>> getAll() async {
    final db = await DB.instance;
    final rows = await db.query(_table, orderBy: 'name');
    return rows.map((e) => CountryModel.fromMap(e)).toList();
  }

  Future<int> insert(CountryModel country) async {
    final db = await DB.instance;
    return db.insert(_table, country.toMap());
  }

  Future<int> update(CountryModel country) async {
    final db = await DB.instance;
    return db.update(_table, country.toMap(), where: 'id = ?', whereArgs: [country.id]);
  }

  Future<int> delete(int id) async {
    final db = await DB.instance;
    return db.delete(_table, where: 'id = ?', whereArgs: [id]);
  }
}
