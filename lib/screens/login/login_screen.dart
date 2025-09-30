import 'package:chp_foundation/screens/login/otp_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../bloc/login/login_cubit.dart';
import '../../bloc/login/login_state.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _phoneController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<LoginCubit, LoginState>(
        listener: (context, LoginState state) {
          if (state is LoginLoading) {
            showDialog(
              context: context,
              builder: (context) => AlertDialog(
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    CircularProgressIndicator(),
                    Text("Please wait...")
                  ],
                ),
              ),
            );
          } else if (state is OtpSentError) {
            // Navigator.pop(context);
            Navigator.of(context, rootNavigator: true).pop();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text(
                    "Someting went wrong. Check your phone number and try again."),
              ),
            );
          } else if (state is OtpSent) {
            Navigator.of(context, rootNavigator: true).pop();
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => OtpScreen(
                  phone: _phoneController.text.trim(),
                  varificationId: state.verificationCode,
                ),
              ),
            );
          }
        },
        builder: (context, LoginState state) {
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Center(
                child: Image.asset(
                  'assets/images/chp_logo.png',
                  width: 100,
                ),
              ),
              const SizedBox(height: 64.0),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: TextField(
                  controller: _phoneController,
                  keyboardType: TextInputType.number,
                  textCapitalization: TextCapitalization.words,
                  decoration: const InputDecoration(
                    labelText: 'Phone Number',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(
                        Radius.circular(12.0),
                      ),
                    ),
                    prefixIcon: Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Text(
                        "+91",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 32.0),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_phoneController.text.isNotEmpty) {
                        context
                            .read<LoginCubit>()
                            .generateOtp(_phoneController.text.trim());
                      }
                    },
                    child: const Text("Get Otp"),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
