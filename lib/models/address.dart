class Address {
  final String line1;
  final String line2;
  final String? line3;
  final String city;
  final String state;
  final String country;
  final int pincode;

  Address({
    required this.line1,
    required this.line2,
    this.line3,
    required this.city,
    required this.state,
    required this.country,
    required this.pincode,
  });

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      line1: json["line1"],
      line2: json["line2"],
      line3: json["line3"],
      city: json["city"],
      state: json["state"],
      country: json["country"],
      pincode: json["pincode"],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "line1": line1,
      "line2": line2,
      "line3": line3,
      "city": city,
      "state": state,
      "country": country,
      "pincode": pincode,
    };
  }
}
