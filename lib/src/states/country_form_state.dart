enum FormStatus { loading, editing, saving, success, failure }

class CountryFormState {
  final FormStatus status;
  final String? error;

  const CountryFormState({
    this.status = FormStatus.loading,
    this.error,
  });

  CountryFormState copyWith({
    FormStatus? status, String? error,
  }) => CountryFormState(
    status: status ?? this.status,
    error: error,
  );
}