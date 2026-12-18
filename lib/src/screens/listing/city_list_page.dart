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
  late Future<List<CityModel>> _future;

  @override
  void initState() {
    super.initState();
    _future = _repo.getAll();
  }

  void _reload() => setState(() => _future = _repo.getAll());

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
      appBar: AppBar(title: const Text('Cidades')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openForm(),
        child: const Icon(Icons.add),
      ),
      body: FutureBuilder<List<CityModel>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return EmptyList(dbErrorMessage(snapshot.error!));
          }
          final items = snapshot.data!;
          if (items.isEmpty) {
            return const EmptyList('Nenhuma cidade cadastrada.\nToque em + para adicionar.');
          }
          return ListView.separated(
            itemCount: items.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (_, i) {
              final c = items[i];
              return ListTile(
                leading: const CircleAvatar(child: Icon(Icons.location_city)),
                title: Text(c.name),
                subtitle: Text('${c.stateCode} · ${c.countryName}'),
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
    );
  }
}