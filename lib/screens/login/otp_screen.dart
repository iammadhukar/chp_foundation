import 'package:chp_foundation/bloc/login/login_cubit.dart';
import 'package:chp_foundation/provider/user_detail_provider.dart';
import 'package:chp_foundation/screens/home/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pinput/pinput.dart';
import 'package:provider/provider.dart';

import '../../bloc/login/login_state.dart';

class OtpScreen extends StatefulWidget {
  final String phone;
  final String varificationId;
  const OtpScreen({Key? key, required this.phone, required this.varificationId})
      : super(key: key);

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Otp Screen"),
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.black,
          ),
          onPressed: () {
            // Navigator.of(context).pop();
            Navigator.pop(context);
          },
        ),
      ),
      body: BlocConsumer<LoginCubit, LoginState>(
        listener: (context, LoginState state) {
          if (state is VarifyingOtp) {
            // showDialog(
            //   context: context,
            //   builder: (context) => AlertDialog(
            //     content: Column(
            //       mainAxisSize: MainAxisSize.min,
            //       children: const [
            //         CircularProgressIndicator(),
            //         Text("Please wait...")
            //       ],
            //     ),
            //   ),
            // );
          } else if (state is LoginFailure) {
            Navigator.of(context).pop();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("Someting went wrong. Please try again later."),
              ),
            );
          } else if (state is LoginSuccess) {
            Provider.of<UserDetailProvider>(context, listen: false)
                .getUserDetail(state.userId);
            Navigator.of(context).pop();
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(
                builder: (context) => const HomeScreen(),
              ),
              (Route<dynamic> route) => false,
            );
          }
        },
        builder: (context, state) {
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("You have recived otp on  ${widget.phone}"),
              const SizedBox(height: 32.0),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Pinput(
                  length: 6,
                  defaultPinTheme: PinTheme(
                    width: 50,
                    height: 60,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.blue),
                      borderRadius: const BorderRadius.all(
                        Radius.circular(12.0),
                      ),
                    ),
                  ),
                  onCompleted: (otp) {
                    if (otp.isNotEmpty) {
                      context
                          .read<LoginCubit>()
                          .signIn(otp, widget.varificationId);
                    }
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
