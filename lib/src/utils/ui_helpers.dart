import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';

String dbErrorMessage(Object error) {
  if (error is DatabaseException) {
    if (error.isUniqueConstraintError()) {
      return 'Já existe um registro com esses dados.';
    }
    if (error.toString().contains('FOREIGN KEY')) {
      return 'Não é possível excluir: existem registros vinculados a este.';
    }
  }
  return 'Erro inesperado: $error';
}

void showMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}

Future<bool> confirmDelete(BuildContext context, String itemName) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: const Text('Excluir'),
      content: Text('Deseja excluir "$itemName"?'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx, false),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(ctx, true),
          child: const Text('Excluir'),
        ),
      ],
    ),
  );
  return result ?? false;
}

String? requiredField(String? value) {
  return (value == null || value.trim().isEmpty) ? 'Campo obrigatório' : null;
}

class EmptyList extends StatelessWidget {
  final String message;

  const EmptyList(this.message, {Key? key}) : super(key: key);
  
  @override
  Widget build(BuildContext context) => Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(message, textAlign: TextAlign.center),
        ),
      );
}
