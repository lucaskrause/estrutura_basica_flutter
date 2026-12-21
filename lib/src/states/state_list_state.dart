import 'package:estrutura_basica_flutter/src/models/state_model.dart';

sealed class StateListState {}

class StateLoading extends StateListState {}

class StateLoaded extends StateListState {
  final List<StateModel> states;
  StateLoaded(this.states);
}

class StateError extends StateListState {
  final String message;
  StateError(this.message);
}