import 'package:estrutura_basica_flutter/src/cubit/country_cubit.dart';
import 'package:estrutura_basica_flutter/src/repositories/country_repository.dart';
import 'package:estrutura_basica_flutter/src/routes/routing_constants.dart';
import 'package:estrutura_basica_flutter/src/screens/listing/country_list_page.dart';
import 'package:estrutura_basica_flutter/src/utils/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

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
          children: [
            MenuOption(
              leading: Icons.public,
              title: 'Países',
              trailing: Icons.chevron_right,
              route: '',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => BlocProvider(
                    create: (_) => CountryCubit(CountryRepository())..load(),
                    child: const CountryListScreen(),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            const MenuOption(
              leading: Icons.map_outlined,
              title: 'Estados',
              trailing: Icons.chevron_right,
              route: stateRoute,
            ),
            const SizedBox(height: 10),
            const MenuOption(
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