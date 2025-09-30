import 'package:chp_foundation/bloc/authentication/authentication_cubit.dart';
import 'package:chp_foundation/models/user_detail.dart';
import 'package:chp_foundation/provider/home_screen_provider.dart';
import 'package:chp_foundation/provider/user_detail_provider.dart';
import 'package:chp_foundation/screens/donation/donation_history_screen.dart';
import 'package:chp_foundation/screens/login/login_screen.dart';
import 'package:chp_foundation/screens/profile/edit_profile_screen.dart';
import 'package:chp_foundation/screens/profile/profile_screen.dart';
import 'package:chp_foundation/widgets/home_screen/donation_options.dart';
import 'package:chp_foundation/widgets/home_screen/image_carousel.dart';
import 'package:chp_foundation/widgets/home_screen/latest_nesw.dart';
import 'package:chp_foundation/widgets/home_screen/your_donation.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      Provider.of<HomeScreenProvider>(context, listen: false).getBanners();
      Provider.of<UserDetailProvider>(context, listen: false)
          .getUserDetail(FirebaseAuth.instance.currentUser!.uid);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Home",
          style: TextStyle(color: Colors.black),
        ),
        // leading: const Icon(
        //   Icons.menu,
        //   color: Colors.black,
        // ),
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black),
        // trailing: const Icon(Icons.draw_rounded),
      ),
      // drawerScrimColor: Colors.black,
      drawer: Drawer(
        width: MediaQuery.of(context).size.width * 0.6,
        child: ListView(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.white,
              ),
              child: Text('Hi...'),
            ),
            Selector<UserDetailProvider, UserDetail?>(
                shouldRebuild: (prev, next) => prev != next,
                selector: (context, userDeailProvider) =>
                    userDeailProvider.userDetail,
                builder: (context, userDetail, _) {
                  return ListTile(
                    title: const Text("Profile"),
                    onTap: () {
                      Navigator.pop(context);
                      if (userDetail == null) {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) =>
                                    const EditProfileScreen()));
                      } else {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const ProfileScreen()));
                      }
                    },
                  );
                }),
            ListTile(
              title: const Text("Donation History"),
              onTap: () {
                Navigator.pop(context);
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => const DonationHistoryScreen(),
                  ),
                  // (Route<dynamic> route) => false,
                );
                // Navigator.pop(context);
              },
            ),
            ListTile(
              title: const Text("Logout"),
              onTap: () {
                Navigator.pop(context);
                context.read<AuthenticationCubit>().logout();
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(
                    builder: (context) => const LoginScreen(),
                  ),
                  // (Route<dynamic> route) => false,
                );
                // Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 16.0),
        child: Column(
          children: const [
            SizedBox(
              height: 16.0,
            ),
            ImageCarousal(),
            DontationOptions(),
            Padding(
              padding: EdgeInsets.only(left: 16.0, right: 16.0, top: 24.0),
              child: YourDonation(),
            ),
            Padding(
              padding: EdgeInsets.only(top: 24.0),
              child: LatestNews(),
            ),
          ],
        ),
      ),
    );
  }
}
