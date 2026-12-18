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
  late Future<List<StateModel>> _future;

  @override
  void initState() {
    super.initState();
    _future = _repo.getAll();
  }

  void _reload() => setState(() => _future = _repo.getAll());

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
      appBar: AppBar(title: const Text('Estados')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openForm(),
        child: const Icon(Icons.add),
      ),
      body: FutureBuilder<List<StateModel>>(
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
            return const EmptyList('Nenhum estado cadastrado.\nToque em + para adicionar.');
          }
          return ListView.separated(
            itemCount: items.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (_, i) {
              final s = items[i];
              return ListTile(
                leading: CircleAvatar(child: Text(s.code)),
                title: Text(s.name),
                subtitle: Text(s.countryName ?? ''),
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
    );
  }
}
