import 'package:estrutura_basica_flutter/src/models/city_model.dart';
import 'package:estrutura_basica_flutter/src/models/country_model.dart';
import 'package:estrutura_basica_flutter/src/models/state_model.dart';
import 'package:estrutura_basica_flutter/src/repositories/city_repository.dart';
import 'package:estrutura_basica_flutter/src/repositories/country_repository.dart';
import 'package:estrutura_basica_flutter/src/repositories/state_repository.dart';
import 'package:estrutura_basica_flutter/src/utils/ui_helpers.dart';
import 'package:flutter/material.dart';

class CityFormScreen extends StatefulWidget {
  final CityModel? city;
  
  const CityFormScreen({Key? key, this.city}) : super(key: key);

  @override
  State<CityFormScreen> createState() => _CityFormScreenState();
}

class _CityFormScreenState extends State<CityFormScreen> {
  final _repo = CityRepository();
  final _stateRepo = StateRepository();
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;

  List<CountryModel> _countries = [];
  List<StateModel> _states = [];
  int? _countryId;
  int? _stateId;
  bool _loading = true;
  bool _loadingStates = false;
  bool _saving = false;

  bool get _isEditing => widget.city != null;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.city?.name);
    _countryId = widget.city?.countryId;
    _stateId = widget.city?.stateId;
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    final countries = await CountryRepository().getAll();
    final states = _countryId != null
        ? await _stateRepo.getByCountry(_countryId!)
        : <StateModel>[];
    if (!mounted) return;
    setState(() {
      _countries = countries;
      _states = states;
      _loading = false;
    });
  }

  /// Ao trocar o país, limpa o estado e carrega os estados do novo país.
  Future<void> _onCountryChanged(int? countryId) async {
    setState(() {
      _countryId = countryId;
      _stateId = null;
      _states = [];
      _loadingStates = countryId != null;
    });
    if (countryId == null) return;

    final states = await _stateRepo.getByCountry(countryId);
    if (!mounted || _countryId != countryId) return;
    setState(() {
      _states = states;
      _loadingStates = false;
    });
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);

    final city = CityModel(
      id: widget.city?.id,
      stateId: _stateId!,
      name: _nameCtrl.text.trim(),
    );

    try {
      _isEditing ? await _repo.update(city) : await _repo.insert(city);
      if (mounted) Navigator.pop(context, true);
    } catch (e) {
      if (mounted) {
        setState(() => _saving = false);
        showMessage(context, dbErrorMessage(e));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_isEditing ? 'Editar cidade' : 'Nova cidade')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _countries.isEmpty
              ? const EmptyList('Cadastre um país e um estado antes de cadastrar cidades.')
              : Form(
                  key: _formKey,
                  child: ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      DropdownButtonFormField<int>(
                        value: _countryId,
                        decoration: const InputDecoration(
                          labelText: 'País',
                          border: OutlineInputBorder(),
                        ),
                        items: [
                          for (final c in _countries)
                            DropdownMenuItem(value: c.id, child: Text(c.name)),
                        ],
                        onChanged: _onCountryChanged,
                        validator: (v) => v == null ? 'Selecione o país' : null,
                      ),
                      const SizedBox(height: 16),
                      // A key força recriar o campo quando o país muda,
                      // para que o valor inicial (estado) seja zerado.
                      DropdownButtonFormField<int>(
                        key: ValueKey('state-of-$_countryId-${_states.length}'),
                        value: _stateId,
                        decoration: InputDecoration(
                          labelText: 'Estado',
                          border: const OutlineInputBorder(),
                          helperText: _countryId != null &&
                                  !_loadingStates &&
                                  _states.isEmpty
                              ? 'Este país não tem estados cadastrados.'
                              : null,
                        ),
                        items: [
                          for (final s in _states)
                            DropdownMenuItem(
                              value: s.id,
                              child: Text('${s.name} (${s.code})'),
                            ),
                        ],
                        onChanged: _countryId == null || _loadingStates
                            ? null
                            : (v) => setState(() => _stateId = v),
                        validator: (v) => v == null ? 'Selecione o estado' : null,
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _nameCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Nome',
                          border: OutlineInputBorder(),
                        ),
                        textCapitalization: TextCapitalization.words,
                        validator: requiredField,
                      ),
                      const SizedBox(height: 24),
                      FilledButton.icon(
                        onPressed: _saving ? null : _save,
                        icon: const Icon(Icons.save),
                        label: Text(_saving ? 'Salvando...' : 'Salvar'),
                      ),
                    ],
                  ),
                ),
    );
  }
}
