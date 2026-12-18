import 'package:estrutura_basica_flutter/src/models/country_model.dart';
import 'package:estrutura_basica_flutter/src/models/state_model.dart';
import 'package:estrutura_basica_flutter/src/repositories/country_repository.dart';
import 'package:estrutura_basica_flutter/src/repositories/state_repository.dart';
import 'package:estrutura_basica_flutter/src/utils/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class StateFormScreen extends StatefulWidget {
  final StateModel? state;

  const StateFormScreen({Key? key, this.state}) : super(key: key);

  @override
  State<StateFormScreen> createState() => _StateFormScreenState();
}

class _StateFormScreenState extends State<StateFormScreen> {
  final _repo = StateRepository();
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;
  late final TextEditingController _codeCtrl;

  List<CountryModel> _countries = [];
  int? _countryId;
  bool _loading = true;
  bool _saving = false;

  bool get _isEditing => widget.state != null;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.state?.name);
    _codeCtrl = TextEditingController(text: widget.state?.code);
    _countryId = widget.state?.countryId;
    _loadCountries();
  }

  Future<void> _loadCountries() async {
    final countries = await CountryRepository().getAll();
    if (!mounted) return;
    setState(() {
      _countries = countries;
      _loading = false;
    });
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _codeCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);

    final state = StateModel(
      id: widget.state?.id,
      countryId: _countryId!,
      name: _nameCtrl.text.trim(),
      code: _codeCtrl.text.trim().toUpperCase(),
    );

    try {
      _isEditing ? await _repo.update(state) : await _repo.insert(state);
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
      appBar: AppBar(title: Text(_isEditing ? 'Editar estado' : 'Novo estado')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _countries.isEmpty
              ? const EmptyList('Cadastre um país antes de cadastrar estados.')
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
                        onChanged: (v) => setState(() => _countryId = v),
                        validator: (v) => v == null ? 'Selecione o país' : null,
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
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _codeCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Sigla',
                          hintText: 'SP, RJ, MG...',
                          border: OutlineInputBorder(),
                        ),
                        maxLength: 3,
                        textCapitalization: TextCapitalization.characters,
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(RegExp('[a-zA-Z]')),
                        ],
                        validator: (v) {
                          if (v == null || v.trim().length < 2) {
                            return 'Informe 2 ou 3 letras';
                          }
                          return null;
                        },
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
