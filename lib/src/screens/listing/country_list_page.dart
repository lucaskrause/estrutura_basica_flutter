import 'package:estrutura_basica_flutter/src/cubit/country_cubit.dart';
import 'package:estrutura_basica_flutter/src/states/country_list_state.dart';
import 'package:estrutura_basica_flutter/src/utils/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CountryListScreen extends StatelessWidget {
  const CountryListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Países'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: BlocBuilder<CountryCubit, CountryListState>(
          builder: (context, state) => switch (state) {
            CountryLoading() => const Center(child: CircularProgressIndicator()),
            CountryError(:final message) => EmptyList(message),
            CountryLoaded(:final countries) when countries.isEmpty =>
              const EmptyList('Nenhum país cadastrado.'),
            CountryLoaded(:final countries) => ListView.separated(
              itemCount: countries.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (_, i) {
                final c = countries[i];
                return RecordOption(
                    leading: CircleAvatar(
                      backgroundColor: const Color.fromARGB(255, 148, 202, 150),
                      child: Text(
                        c.isoCode,
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                    title: c.name,
                    subtitle: "",
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () => context.read<CountryCubit>().delete(c.id!),
                    ),
                    onTap: () {
        
                    }
                  );
              },
            )
          }
        ),
      ),
    );
  }
}