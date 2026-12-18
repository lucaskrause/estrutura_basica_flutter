import 'package:estrutura_basica_flutter/src/routes/routing_constants.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cadastros'),
      ),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.public),
            title: const Text('Países'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.of(context).pushNamed(countryRoute),
          ),
          ListTile(
            leading: const Icon(Icons.map_outlined),
            title: const Text('Estados'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.of(context).pushNamed(stateRoute),
          ),
          ListTile(
            leading: const Icon(Icons.location_city),
            title: const Text('Cidades'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.of(context).pushNamed(cityRoute),
          ),
        ],
      ),
    );
  }
}