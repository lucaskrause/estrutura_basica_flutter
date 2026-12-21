import 'package:estrutura_basica_flutter/src/models/country_model.dart';

sealed class CountryListState {}

class CountryLoading extends CountryListState {}

class CountryLoaded extends CountryListState {
  final List<CountryModel> countries;
  CountryLoaded(this.countries);
}

class CountryError extends CountryListState {
  final String message;
  CountryError(this.message);
}