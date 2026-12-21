import 'package:estrutura_basica_flutter/src/models/state_model.dart';
import 'package:estrutura_basica_flutter/src/repositories/state_repository.dart';
import 'package:estrutura_basica_flutter/src/screens/register/state_screens.dart';
import 'package:estrutura_basica_flutter/src/utils/ui_helpers.dart';
import 'package:flutter/material.dart';

class StateListScreen extends StatefulWidget {
  const StateListScreen({Key? key}) : super(key: key);

  @override
  State<StateListScreen> createState() => _StateListScreenState();
}

class _StateListScreenState extends State<StateListScreen> {
  final _repo = StateRepository();
  bool _loading = true;
  late List<StateModel> _records;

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

  Future<void> _openForm([StateModel? state]) async {
    final saved = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => StateFormScreen(state: state)),
    );
    if (saved == true) _reload();
  }

  Future<void> _delete(StateModel state) async {
    if (!await confirmDelete(context, state.name)) return;
    try {
      await _repo.delete(state.id!);
      _reload();
    } catch (e) {
      if (mounted) showMessage(context, dbErrorMessage(e));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Estados'),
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
              return const EmptyList('Nenhum estado cadastrado.\nToque em + para adicionar.');
            }
            
            return ListView.separated(
              itemCount: _records.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (_, i) {
                final s = _records[i];
                return RecordOption(
                  leading: CircleAvatar(
                    backgroundColor: const Color.fromARGB(255, 148, 202, 150),
                    child: Text(
                      s.code,
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                  title: s.name,
                  subtitle: s.countryName ?? '',
                  onTap: () => _openForm(s),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () => _delete(s),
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
