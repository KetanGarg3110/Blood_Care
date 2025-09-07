class DonorModel {
  final String uid;
  final String name;
  final String bloodGroup;
  final String city;
  final String phone;

  DonorModel({
    required this.uid,
    required this.name,
    required this.bloodGroup,
    required this.city,
    required this.phone,
  });

  factory DonorModel.fromJson(Map<String, dynamic> map) {
    return DonorModel(
      uid: map['uid'] ?? '',
      name: map['name'] ?? '',
      bloodGroup: map['bloodGroup'] ?? '',
      city: map['city'] ?? '',
      phone: map['phone'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'name': name,
      'bloodGroup': bloodGroup,
      'city': city,
      'phone': phone,
    };
  }
}
