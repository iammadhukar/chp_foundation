import 'package:chp_foundation/core/chp_assets.dart';
import 'package:chp_foundation/models/user_detail.dart';
import 'package:chp_foundation/provider/user_detail_provider.dart';
import 'package:chp_foundation/screens/profile/edit_profile_screen.dart';
import 'package:chp_foundation/screens/donation/donation_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DontationOptions extends StatefulWidget {
  const DontationOptions({Key? key}) : super(key: key);

  @override
  State<DontationOptions> createState() => _DontationOptionsState();
}

class _DontationOptionsState extends State<DontationOptions> {
  late var userDetailProvider;
  final List<Map<String, String>> _images = [
    {
      'image': ChpAssets.cash,
      "title": "Cash",
    },
    {
      'image': ChpAssets.study,
      "title": "Stationary",
    },
    {
      'image': ChpAssets.cloth,
      "title": "Cloth",
    },
    {
      'image': ChpAssets.food,
      "title": "Food",
    },
    {
      'image': ChpAssets.electronic,
      "title": "Electronic",
    },
    {
      'image': ChpAssets.others,
      "title": "Others",
    },
  ];

  @override
  void initState() {
    userDetailProvider =
        Provider.of<UserDetailProvider>(context, listen: false);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16.0, left: 16.0, right: 16.0),
      child: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          color: Colors.blue,
          borderRadius: BorderRadius.all(
            Radius.circular(12.0),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Donate",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 18.0,
                ),
              ),
              const SizedBox(height: 12.0),
              GridView.count(
                  crossAxisCount: 3,
                  mainAxisSpacing: 8.0,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  children: List.generate(_images.length, (index) {
                    return Selector<UserDetailProvider, UserDetail?>(
                        shouldRebuild: ((previous, next) => previous != next),
                        selector: (context, userDetailProvider) =>
                            userDetailProvider.userDetail,
                        builder: (context, userDetail, _) {
                          return GestureDetector(
                            onTap: () {
                              if (userDetail != null) {
                                if (index == 0) {
                                  showDialog(
                                    context: context,
                                    builder: (context) => AlertDialog(
                                      content: const Text("Comming soon..."),
                                      actions: [
                                        TextButton(
                                            onPressed: () {
                                              Navigator.of(context).pop();
                                            },
                                            child: const Text("OK"))
                                      ],
                                    ),
                                  );
                                } else {
                                  Navigator.of(context).push(MaterialPageRoute(
                                      builder: (context) => Donationscreen(
                                            donationType: _images[index]
                                                ["title"]!,
                                          )));
                                }
                              } else {
                                showProfileMessage(context).then((value) {
                                  if (value ?? false) {
                                    Navigator.of(context).push(
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                const EditProfileScreen()));
                                  }
                                });
                              }
                            },
                            child: Column(
                              children: [
                                Container(
                                  height: 70,
                                  width: 70,
                                  decoration: const BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Colors.white),
                                  child: ClipRRect(
                                    borderRadius: const BorderRadius.all(
                                        Radius.circular(35)),
                                    child:
                                        Image.asset(_images[index]['image']!),
                                  ),
                                ),
                                const SizedBox(height: 8.0),
                                Text(
                                  _images[index]['title']!,
                                  style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600),
                                ),
                              ],
                            ),
                          );
                        });
                  })),
            ],
          ),
        ),
      ),
    );
  }

  Future<bool?> showProfileMessage(BuildContext context) {
    return showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("User profile is not available."),
        content: const Text("Need to complete your profile to go further."),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context, false);
            },
            child: const Text(
              "Cancel",
              style: TextStyle(color: Colors.red),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(true);
              // Navigator.of(context).push(MaterialPageRoute(
              //     builder: (context) => const ProfileScreen()));
            },
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }
}
