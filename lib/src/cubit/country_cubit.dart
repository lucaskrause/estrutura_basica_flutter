import 'package:estrutura_basica_flutter/src/utils/ui_helpers.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:estrutura_basica_flutter/src/repositories/country_repository.dart';
import 'package:estrutura_basica_flutter/src/states/country_list_state.dart';

class CountryCubit extends Cubit<CountryListState> {
  final CountryRepository _repo;
  CountryCubit(this._repo) : super(CountryLoading());

  Future<void> load() async {
    emit(CountryLoading());
    try {
      emit(CountryLoaded(await _repo.getAll()));
    } catch (e) {
      emit(CountryError(dbErrorMessage(e)));
    }
  }

  Future<void> delete(int id) async {
    try {
      await _repo.delete(id);
      await load();
    } catch (e) {
      emit(CountryError(dbErrorMessage(e)));
    }
  }
}