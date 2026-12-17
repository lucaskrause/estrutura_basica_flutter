class City {
  final int? id;
  final int stateId;
  final String name;
  final int? ibgeCode;

  City({
    this.id,
    required this.stateId,
    required this.name,
    this.ibgeCode,
  });

  factory City.fromMap(Map<String, dynamic> map) {
    return City(
      id: map['id'],
      stateId: map['state_id'],
      name: map['name'],
      ibgeCode: map['ibge_code'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'state_id': stateId,
      'name': name,
      'ibge_code': ibgeCode,
    };
  }
}