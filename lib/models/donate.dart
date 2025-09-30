import 'package:chp_foundation/core/chp_enum.dart';
import 'package:chp_foundation/models/user_detail.dart';

class Donate {
  final String userId;
  final String donationType;
  final int numberOfItmes;
  final String foodIs;
  final DateTime pickUpDateTime;
  final DateTime donationDate;
  final UserDetail userDetail;
  final Donation donationStatus;

  Donate({
    required this.userId,
    required this.donationType,
    required this.numberOfItmes,
    required this.foodIs,
    required this.pickUpDateTime,
    required this.donationDate,
    required this.userDetail,
    required this.donationStatus,
  });

  factory Donate.fromJson(Map<String, dynamic> json) {
    return Donate(
      userId: json['userId'],
      donationType: json['donationType'],
      numberOfItmes: json['numberOfItmes'],
      foodIs: json['foodIs'],
      pickUpDateTime:
          DateTime.fromMillisecondsSinceEpoch(json['pickUpDateTime']),
      donationDate: DateTime.fromMillisecondsSinceEpoch(json['donationDate']),
      userDetail:
          UserDetail.fromJson(json['userDetail'], json['userDetail']['userId']),
      donationStatus: stringToEnum(json["donationStatus"]),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "userId": userDetail.userId,
      "donationType": donationType,
      "numberOfItmes": numberOfItmes,
      "foodIs": foodIs,
      "pickUpDateTime": pickUpDateTime.millisecondsSinceEpoch,
      "donationDate": donationDate.millisecondsSinceEpoch,
      "userDetail": userDetail.toMap(),
      "donationStatus": enumToString(donationStatus),
    };
  }
}
