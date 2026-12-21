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

class MenuOption extends StatelessWidget {
  final IconData? leading;
  final String title;
  final IconData? trailing;
  final String route;
  final void Function()? onTap;

  const MenuOption({Key? key, this.leading, required this.title, this.trailing, required this.route, this.onTap}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(5),
        side: const BorderSide(color: Colors.grey),
      ),
      contentPadding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
      leading: Icon(leading),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap ?? () => Navigator.of(context).pushNamed(route),
    );
  }
}

class RecordOption extends StatelessWidget {
  final Widget? leading;
  final String title;
  final String subtitle;
  final Widget? trailing;
  final void Function()? onTap;

  const RecordOption({Key? key, this.leading, required this.title, required this.subtitle, this.trailing, this.onTap}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(5),
        side: const BorderSide(color: Colors.grey),
      ),
      contentPadding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
      leading: leading,
      title: Text(title),
      subtitle: Text(subtitle),
      onTap: onTap,
      trailing: trailing,
    );
  }
}