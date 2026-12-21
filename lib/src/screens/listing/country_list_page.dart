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
  bool _loading = true;
  late List<CountryModel> _records;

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
      appBar: AppBar(
        title: const Text('Países'),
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
              return const EmptyList('Nenhum país cadastrado.\nToque em + para adicionar.');
            }
        
            return ListView.separated(
              itemCount: _records.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (_, i) {
                final c = _records[i];
                return RecordOption(
                  leading: CircleAvatar(
                    backgroundColor: const Color.fromARGB(255, 148, 202, 150),
                    child: Text(
                      c.isoCode,
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                  title: c.name,
                  subtitle: "",
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () => _delete(c),
                  ),
                  onTap: () => _openForm(c)
                );
              },
            );
          },
        ),
      ),
    );
  }
}