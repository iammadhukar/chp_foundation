import 'package:chp_foundation/bloc/authentication/authentication_cubit.dart';
import 'package:chp_foundation/bloc/authentication/authentication_state.dart';
import 'package:chp_foundation/provider/user_detail_provider.dart';
import 'package:chp_foundation/screens/home/home_screen.dart';
import 'package:chp_foundation/screens/login/login_screen.dart';
import 'package:chp_foundation/screens/splash/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  late AuthenticationCubit cubit;
  @override
  void initState() {
    cubit = context.read<AuthenticationCubit>();
    context.read<AuthenticationCubit>().checkAuthentication();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthenticationCubit, AuthenticationState>(
      bloc: cubit,
      listenWhen: (prev, next) => true,
      buildWhen: (prev, next) => true,
      listener: (context, AuthenticationState state) {
        if (state is AuthSuccess) {
          Provider.of<UserDetailProvider>(context, listen: false)
              .getUserDetail(state.userId);
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (context) => const HomeScreen(),
            ),
            // (Route<dynamic> route) => false,
          );
        } else if (state is AuthFailure || state is AuthLogout) {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (context) => const LoginScreen(),
            ),
            // (Route<dynamic> route) => false,
          );
        }
      },
      builder: (context, AuthenticationState state) {
        if (state is AuthLoading) {
          return const SplashScreen();
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }
}
