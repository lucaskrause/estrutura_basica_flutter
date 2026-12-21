import 'package:estrutura_basica_flutter/src/routes/routing_constants.dart';
import 'package:estrutura_basica_flutter/src/utils/ui_helpers.dart';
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
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: ListView(
          children: const [
            MenuOption(
              leading: Icons.public,
              title: 'Países',
              trailing: Icons.chevron_right,
              route: countryRoute,
            ),
            SizedBox(height: 10),
            MenuOption(
              leading: Icons.map_outlined,
              title: 'Estados',
              trailing: Icons.chevron_right,
              route: stateRoute,
            ),
            SizedBox(height: 10),
            MenuOption(
              leading: Icons.location_city,
              title: 'Cidades',
              trailing: Icons.chevron_right,
              route: cityRoute,
            ),
          ],
        ),
      ),
    );
  }
}