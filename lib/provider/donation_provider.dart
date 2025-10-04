import 'package:chp_foundation/models/donate.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class DonationProvider extends ChangeNotifier {
  String donationState = "initial";
  String fetchDonatedItemState = "initial";
  List<Donate>? _donatedItems;
  List<Donate>? get donatedItems => _donatedItems;
  saveDonatedItem(Donate donate) {
    donationState = "loading";
    notifyListeners();
    FirebaseFirestore.instance
        .collection('donations')
        .doc("donations_prod")
        .collection("donation_ids")
        .add(donate.toMap())
        .then((value) {
      donationState = "saved";
      notifyListeners();
    }).onError((error, stackTrace) {
      donationState = "error";
      notifyListeners();
    });
  }

  getDonatedItems(String userId) {
    FirebaseFirestore.instance
        .collection('donations')
        .doc("donations_prod")
        .collection("donation_ids")
        .where("userId", isEqualTo: userId)
        .orderBy("donationDate", descending: true)
        .get()
        .then((snapshot) {
      _donatedItems = [];
      if (snapshot.docs.isNotEmpty) {
        for (var element in snapshot.docs) {
          _donatedItems!.add(Donate.fromJson(element.data()));
        }
      }
      notifyListeners();
    });
  }
}
