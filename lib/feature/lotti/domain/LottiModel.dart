class Lottimodel {
  Lottimodel({
    required this.id,
    required this.name,
    required this.userName,
    required this.email,
    required this.address,
    required this.lat,
    required this.lng,
  });

  int id;
  String name;
  String userName;
  String email;
  String address;
  double lat;
  double lng;

  factory Lottimodel.fromJson(Map<String, dynamic> json) {
    final addressJson = json['address'] as Map<String, dynamic>? ?? {};
    final geoJson = addressJson['geo'] as Map<String, dynamic>? ?? {};

    return Lottimodel(
      id: json['id'] as int,
      name: json['name'] as String,
      userName: json['username'] as String,
      email: json['email'] as String,
      address: addressJson['street'] as String? ?? '',
      lat: double.tryParse(geoJson['lat'].toString()) ?? 0,
      lng: double.tryParse(geoJson['lng'].toString()) ?? 0,
    );
  }
}
