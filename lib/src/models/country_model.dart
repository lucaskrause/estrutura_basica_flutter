class CountryModel {
  final int? id;
  final String name;
  final String isoCode;

  const CountryModel({this.id, required this.name, required this.isoCode});

  factory CountryModel.fromMap(Map<String, Object?> map) => CountryModel(
        id: map['id'] as int?,
        name: map['name'] as String,
        isoCode: map['iso_code'] as String,
      );

  Map<String, Object?> toMap() => {
        if (id != null) 'id': id,
        'name': name,
        'iso_code': isoCode,
      };
}
