import 'package:chp_foundation/models/news.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class HomeScreenProvider extends ChangeNotifier {
  FirebaseFirestore firestore = FirebaseFirestore.instance;
  List<String>? _banners;
  List<String>? get banners => _banners;

  List<News>? _news;
  List<News>? get news => _news;

  getBanners() {
    firestore.collection("advertisement").get().then((snapshot) {
      if (snapshot.docs.isNotEmpty) {
        _banners = List.from(snapshot.docs.first.data()["banners"]);
      }
      notifyListeners();
    });
  }

  getLatestNews() {
    firestore
        .collection("news")
        .orderBy("updatedOn", descending: true)
        .limit(3)
        .get()
        .then((snapshot) {
      if (snapshot.docs.isNotEmpty) {
        _news ??= [];
        for (var element in snapshot.docs) {
          _news!.add(News.fromJson(element.data()));
        }
        notifyListeners();
      }
    });
  }
}
