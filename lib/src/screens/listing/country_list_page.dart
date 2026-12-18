import 'package:estrutura_basica_flutter/src/models/country_model.dart';
import 'package:estrutura_basica_flutter/src/repositories/country_repository.dart';
import 'package:estrutura_basica_flutter/src/screens/register/country_screens.dart';
import 'package:estrutura_basica_flutter/src/utils/ui_helpers.dart';
import 'package:flutter/material.dart';

class CountryListScreen extends StatefulWidget {
  const CountryListScreen({Key? key}) : super(key: key);

  @override
  State<CountryListScreen> createState() => _CountryListScreenState();
}

class _CountryListScreenState extends State<CountryListScreen> {
  final _repo = CountryRepository();
  late Future<List<CountryModel>> _future;

  @override
  void initState() {
    super.initState();
    _future = _repo.getAll();
  }

  void _reload() => setState(() => _future = _repo.getAll());

  Future<void> _openForm([CountryModel? country]) async {
    final saved = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => CountryFormScreen(country: country)),
    );
    if (saved == true) _reload();
  }

  Future<void> _delete(CountryModel country) async {
    if (!await confirmDelete(context, country.name)) return;
    try {
      await _repo.delete(country.id!);
      _reload();
    } catch (e) {
      if (mounted) showMessage(context, dbErrorMessage(e));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Países')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openForm(),
        child: const Icon(Icons.add),
      ),
      body: FutureBuilder<List<CountryModel>>(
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
            return const EmptyList('Nenhum país cadastrado.\nToque em + para adicionar.');
          }
          return ListView.separated(
            itemCount: items.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (_, i) {
              final c = items[i];
              return ListTile(
                leading: CircleAvatar(child: Text(c.isoCode)),
                title: Text(c.name),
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