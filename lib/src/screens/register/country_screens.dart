import 'package:estrutura_basica_flutter/src/models/country_model.dart';
import 'package:estrutura_basica_flutter/src/repositories/country_repository.dart';
import 'package:estrutura_basica_flutter/src/utils/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CountryFormScreen extends StatefulWidget {
  final CountryModel? country;

  const CountryFormScreen({Key? key, this.country}) : super(key: key);

  @override
  State<CountryFormScreen> createState() => _CountryFormScreenState();
}

class _CountryFormScreenState extends State<CountryFormScreen> {
  final _repo = CountryRepository();
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;
  late final TextEditingController _isoCtrl;
  bool _saving = false;

  bool get _isEditing => widget.country != null;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.country?.name);
    _isoCtrl = TextEditingController(text: widget.country?.isoCode);
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _isoCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);

    final country = CountryModel(
      id: widget.country?.id,
      name: _nameCtrl.text.trim(),
      isoCode: _isoCtrl.text.trim().toUpperCase(),
    );

    try {
      _isEditing ? await _repo.update(country) : await _repo.insert(country);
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
      appBar: AppBar(title: Text(_isEditing ? 'Editar país' : 'Novo país')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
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
              controller: _isoCtrl,
              decoration: const InputDecoration(
                labelText: 'Código ISO',
                hintText: 'BR, US, AR...',
                border: OutlineInputBorder(),
              ),
              maxLength: 2,
              textCapitalization: TextCapitalization.characters,
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp('[a-zA-Z]')),
              ],
              validator: (v) {
                if (v == null || v.trim().length != 2) {
                  return 'Informe 2 letras';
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
