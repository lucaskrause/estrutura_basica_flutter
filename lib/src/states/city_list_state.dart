import 'package:estrutura_basica_flutter/src/models/city_model.dart';

sealed class CityListState {}

class CityLoading extends CityListState {}

class CityLoaded extends CityListState {
  final List<CityModel> cities;
  CityLoaded(this.cities);
}

class CityError extends CityListState {
  final String message;
  CityError(this.message);
}