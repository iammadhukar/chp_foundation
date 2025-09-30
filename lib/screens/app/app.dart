import 'package:chp_foundation/bloc/login/login_cubit.dart';
import 'package:chp_foundation/provider/donation_provider.dart';
import 'package:chp_foundation/provider/home_screen_provider.dart';
import 'package:chp_foundation/provider/user_detail_provider.dart';
import 'package:chp_foundation/screens/dashboard/dashboard_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';

import '../../bloc/authentication/authentication_cubit.dart';
import '../../bloc/authentication/authentication_state.dart';
import '../../bloc/login/login_state.dart';

class AppScreen extends StatelessWidget {
  const AppScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        BlocProvider<AuthenticationCubit>(
          create: (contet) => AuthenticationCubit(AuthInit()),
        ),
        BlocProvider<LoginCubit>(
          create: (contet) => LoginCubit(LoginInit()),
        ),
        ChangeNotifierProvider<UserDetailProvider>(
          lazy: false,
          create: (context) => UserDetailProvider(),
        ),
        ChangeNotifierProvider<HomeScreenProvider>(
          lazy: false,
          create: (context) => HomeScreenProvider(),
        ),
        ChangeNotifierProvider<DonationProvider>(
          lazy: false,
          create: (context) => DonationProvider(),
        ),
      ],
      builder: (context, _) {
        return MaterialApp(
            theme: ThemeData(
              primarySwatch: Colors.blue,
            ),
            home: const DashboardScreen());
      },
    );
  }
}
