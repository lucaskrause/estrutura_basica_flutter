class CityModel {
  final int? id;
  final int stateId;
  final String name;

  /// Preenchidos apenas em consultas com JOIN (somente leitura).
  final int? countryId;
  final String? stateCode;
  final String? countryName;

  const CityModel({
    this.id,
    required this.stateId,
    required this.name,
    this.countryId,
    this.stateCode,
    this.countryName,
  });

  factory CityModel.fromMap(Map<String, Object?> map) => CityModel(
        id: map['id'] as int?,
        stateId: map['state_id'] as int,
        name: map['name'] as String,
        countryId: map['country_id'] as int?,
        stateCode: map['state_code'] as String?,
        countryName: map['country_name'] as String?,
      );

  Map<String, Object?> toMap() => {
        if (id != null) 'id': id,
        'state_id': stateId,
        'name': name,
      };
}
