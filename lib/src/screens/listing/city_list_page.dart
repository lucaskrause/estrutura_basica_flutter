import 'package:estrutura_basica_flutter/src/models/city_model.dart';
import 'package:estrutura_basica_flutter/src/repositories/city_repository.dart';
import 'package:estrutura_basica_flutter/src/screens/register/city_screens.dart';
import 'package:estrutura_basica_flutter/src/utils/ui_helpers.dart';
import 'package:flutter/material.dart';

class CityListScreen extends StatefulWidget {
  const CityListScreen({Key? key}) : super(key: key);

  @override
  State<CityListScreen> createState() => _CityListScreenState();
}

class _CityListScreenState extends State<CityListScreen> {
  final _repo = CityRepository();
  bool _loading = true;
  late List<CityModel> _records;

  @override
  void initState() {
    super.initState();
    _reload();
  }

  void _reload() async {
    setState(() => _loading = true);
    var aux = await _repo.getAll();
    setState(() {
      _records = aux;
      _loading = false;
    });
  }

  Future<void> _openForm([CityModel? city]) async {
    final saved = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => CityFormScreen(city: city)),
    );
    if (saved == true) _reload();
  }

  Future<void> _delete(CityModel city) async {
    if (!await confirmDelete(context, city.name)) return;
    try {
      await _repo.delete(city.id!);
      _reload();
    } catch (e) {
      if (mounted) showMessage(context, dbErrorMessage(e));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cidades'),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green,
        onPressed: () => _openForm(),
        child: const Icon(Icons.add, color: Colors.white, size: 30),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Builder(
          builder: (context) {
            if (_loading) {
              return const Center(child: CircularProgressIndicator());
            }
        
            if (_records.isEmpty) {
              return const EmptyList('Nenhuma cidade cadastrada.\nToque em + para adicionar.');
            }
        
            return ListView.separated(
              itemCount: _records.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (_, i) {
                final c = _records[i];
                return RecordOption(
                  leading: const CircleAvatar(
                    backgroundColor: Color.fromARGB(255, 148, 202, 150),
                    child: Icon(
                      Icons.location_city,
                      color: Colors.white,
                    ),
                  ),
                  title: c.name,
                  subtitle: '${c.stateCode} · ${c.countryName}',
                  onTap: () => _openForm(c),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () => _delete(c),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}