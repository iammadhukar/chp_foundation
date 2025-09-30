import 'dart:io';

import 'package:chp_foundation/models/user_detail.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class UserDetailProvider extends ChangeNotifier {
  String? _userid;
  String? get userid => _userid;
  UserDetail? _userDetail;
  UserDetail? get userDetail => _userDetail;
  String userSaveState = "init";

  getUserDetail(String uId) {
    _userid = uId;
    FirebaseFirestore.instance
        .collection("users")
        .doc("users_prod")
        .collection("user_ids")
        .doc(uId)
        .get()
        .then((snapshot) {
      if (snapshot.exists) {
        _userDetail = UserDetail.fromJson(snapshot.data()!, snapshot.id);
      }
      notifyListeners();
    });
  }

  saveUserDetail(UserDetail userDetail, XFile? imageFile) async {
    userSaveState = "loading";
    notifyListeners();
    try {
      _userDetail = userDetail;
      if (imageFile != null) {
        _userDetail!.imageUrl =
            await uploadImage(File(imageFile.path), userDetail.userId);
      }
      await FirebaseFirestore.instance
          .collection("users")
          .doc("users_prod")
          .collection("user_ids")
          .doc(userDetail.userId)
          .set(userDetail.toMap());
      userSaveState = "success";
      notifyListeners();
    } catch (e) {
      debugPrint("Error----- ${e.toString()}");
      userSaveState = "error";
      notifyListeners();
    }
  }

  Future<String> uploadImage(File image, String userId) async {
    final storage = FirebaseStorage.instance.ref();
    String imageName = image.path.split("/").last.split(".").first;
    final imagesRef = storage.child("users/$userId/profile/$imageName.jpg");
    UploadTask uploadTask = imagesRef.putFile(
        image,
        SettableMetadata(
          contentType: "image/jpeg",
        ));
    String location = await imagesRef.getDownloadURL();
    return location;
  }
}
