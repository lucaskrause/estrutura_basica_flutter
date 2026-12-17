class Country {
  final int? id;
  final String name;
  final String isoCode;

  Country({
    this.id,
    required this.name,
    required this.isoCode,
  });

  factory Country.fromMap(Map<String, dynamic> map) {
    return Country(
      id: map['id'],
      name: map['name'],
      isoCode: map['iso_code'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'iso_code': isoCode,
    };
  }
}