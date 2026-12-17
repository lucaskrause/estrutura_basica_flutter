class State {
  final int? id;
  final int countryId;
  final String name;
  final String code;
  
  State({
    this.id,
    required this.countryId,
    required this.name,
    required this.code,
  });

  factory State.fromMap(Map<String, dynamic> map) {
    return State(
      id: map['id'],
      countryId: map['country_id'],
      name: map['name'],
      code: map['code'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'country_id': countryId,
      'name': name,
      'code': code,
    };
  }
}