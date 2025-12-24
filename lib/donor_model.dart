class Donor {
  int? id;
  String name;
  String bloodGroup;
  String city;
  String phone;

  Donor({
    this.id,
    required this.name,
    required this.bloodGroup,
    required this.city,
    required this.phone,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'bloodGroup': bloodGroup,
      'city': city,
      'phone': phone,
    };
  }
}
