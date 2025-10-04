import 'package:chp_foundation/models/user_detail.dart';
import 'package:chp_foundation/provider/user_detail_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
      ),
      body: Selector<UserDetailProvider, UserDetail?>(
        shouldRebuild: (prev, next) => prev != next,
        selector: (conotext, userDetailProvider) =>
            userDetailProvider.userDetail,
        builder: (context, userDetail, _) {
          if (userDetail != null) {
            return Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    height: 100,
                    width: 100,
                    decoration: BoxDecoration(
                        border: Border.all(color: Colors.blue, width: 2),
                        borderRadius:
                            const BorderRadius.all(Radius.circular(50.0))),
                    child: userDetail.imageUrl != null
                        ? ClipRRect(
                            borderRadius: const BorderRadius.all(
                              Radius.circular(48.0),
                            ),
                            child: Image.network(
                              userDetail.imageUrl!,
                              fit: BoxFit.cover,
                            ),
                          )
                        : const Center(
                            child: Icon(Icons.camera_alt_rounded),
                          ),
                  ),
                  const SizedBox(height: 16.0),
                  Text(
                    "Hello ${userDetail.userName}",
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 18.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16.0),
                  Text(
                    "Phone: +${userDetail.phone}",
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 16.0,
                    ),
                  ),
                  const SizedBox(height: 16.0),
                  Text(
                    "Email: ${userDetail.email}",
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 16.0,
                    ),
                  ),
                  const SizedBox(height: 16.0),
                  Text(
                    "Age: ${userDetail.age}",
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 16.0,
                    ),
                  ),
                  const SizedBox(height: 32.0),
                  const Text(
                    "Address",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16.0,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 16.0),
                  Text(
                    "${userDetail.addresses!.first.line1}, ${userDetail.addresses!.first.line2}, ${userDetail.addresses!.first.line3 ?? ""} ${userDetail.addresses!.first.city}- ${userDetail.addresses!.first.pincode}, ${userDetail.addresses!.first.state}, ${userDetail.addresses!.first.country}",
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 16.0,
                    ),
                  ),
                ],
              ),
            );
          } else {
            return const SizedBox.shrink();
          }
        },
      ),
    );
  }
}
