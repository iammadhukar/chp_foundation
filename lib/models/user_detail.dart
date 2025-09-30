import 'package:chp_foundation/models/address.dart';

class UserDetail {
  final String userId;
  String? imageUrl;
  final String userName;
  final int phone;
  final String email;
  final int age;
  List<Address>? addresses;

  UserDetail({
    required this.userId,
    this.imageUrl,
    required this.userName,
    required this.phone,
    required this.email,
    required this.age,
    this.addresses,
  });

  factory UserDetail.fromJson(Map<String, dynamic> json, String userId) {
    List<Address> addresses = [];
    addresses.addAll(List<Address>.from(
        json["addresses"].map((element) => Address.fromJson(element))));
    return UserDetail(
      userId: userId,
      imageUrl: json["imageUrl"],
      userName: json["userName"],
      phone: json["phone"],
      email: json["email"],
      age: json["age"],
      addresses: addresses,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "userId": userId,
      "imageUrl": imageUrl,
      "userName": userName,
      "phone": phone,
      "email": email,
      "age": age,
      "addresses": addresses?.map((e) => e.toMap()).toList(),
    };
  }
}
