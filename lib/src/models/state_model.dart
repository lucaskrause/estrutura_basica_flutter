/// Chamado de StateModel para não conflitar com o `State` do Flutter.
class StateModel {
  final int? id;
  final int countryId;
  final String name;
  final String code;

  /// Preenchido apenas em consultas com JOIN (somente leitura).
  final String? countryName;

  const StateModel({
    this.id,
    required this.countryId,
    required this.name,
    required this.code,
    this.countryName,
  });

  factory StateModel.fromMap(Map<String, Object?> map) => StateModel(
        id: map['id'] as int?,
        countryId: map['country_id'] as int,
        name: map['name'] as String,
        code: map['code'] as String,
        countryName: map['country_name'] as String?,
      );

  Map<String, Object?> toMap() => {
        if (id != null) 'id': id,
        'country_id': countryId,
        'name': name,
        'code': code,
      };
}
