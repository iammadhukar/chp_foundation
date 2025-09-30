import 'dart:io';

import 'package:chp_foundation/models/address.dart';
import 'package:chp_foundation/models/user_detail.dart';
import 'package:chp_foundation/provider/user_detail_provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({Key? key}) : super(key: key);

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _line1Controller = TextEditingController();
  final TextEditingController _line2Controller = TextEditingController();
  final TextEditingController _line3Controller = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _stateController = TextEditingController();
  final TextEditingController _pinCodeController = TextEditingController();
  final TextEditingController _countryController = TextEditingController();

  XFile? selectedImage;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      Provider.of<UserDetailProvider>(context, listen: false)
          .getUserDetail(FirebaseAuth.instance.currentUser!.uid);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Profile"),
      ),
      body: Selector<UserDetailProvider, UserDetail?>(
        shouldRebuild: (prev, next) => true,
        selector: (context, userDetailProvider) =>
            userDetailProvider.userDetail,
        builder: (context, userDetail, _) {
          if (userDetail != null) {
            Future.delayed(const Duration(seconds: 1), () {
              _nameController.text = userDetail.userName;
              _emailController.text = userDetail.email;
              _ageController.text = userDetail.age.toString();
              _line1Controller.text = userDetail.addresses!.first.line1;
              _line2Controller.text = userDetail.addresses!.first.line2;
              _line3Controller.text = userDetail.addresses!.first.line3 ?? "";
              _cityController.text = userDetail.addresses!.first.city;
              _stateController.text = userDetail.addresses!.first.state;
              _pinCodeController.text =
                  userDetail.addresses!.first.pincode.toString();
              _countryController.text = userDetail.addresses!.first.country;
            });
          }
          return Form(
            key: _formKey,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () {
                      getImage();
                    },
                    child: Container(
                      height: 100,
                      width: 100,
                      decoration: BoxDecoration(
                          border: Border.all(color: Colors.blue, width: 2),
                          borderRadius:
                              const BorderRadius.all(Radius.circular(50.0))),
                      child: userDetail?.imageUrl != null
                          ? ClipRRect(
                              borderRadius: const BorderRadius.all(
                                Radius.circular(48.0),
                              ),
                              child: Image.network(
                                userDetail!.imageUrl!,
                                fit: BoxFit.cover,
                              ),
                            )
                          : selectedImage != null
                              ? ClipRRect(
                                  borderRadius: const BorderRadius.all(
                                    Radius.circular(48.0),
                                  ),
                                  child: Image.file(
                                    File(selectedImage!.path),
                                    fit: BoxFit.cover,
                                  ),
                                )
                              : const Center(
                                  child: Icon(Icons.camera_alt_rounded),
                                ),
                    ),
                  ),
                  const SizedBox(height: 24.0),
                  TextFormField(
                    controller: _nameController,
                    validator: (value) {
                      if (value?.isEmpty ?? false) {
                        return 'Enter your name';
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      hintText: "Enter your name",
                      labelText: "Name",
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                        borderSide: const BorderSide(
                          color: Colors.blue,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                        borderSide: const BorderSide(
                          color: Colors.blue,
                          width: 2.0,
                        ),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                        borderSide: const BorderSide(
                          color: Colors.red,
                          width: 1.0,
                        ),
                      ),
                      focusedErrorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                        borderSide: const BorderSide(
                          color: Colors.red,
                          width: 1.0,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16.0),
                  TextFormField(
                    controller: _emailController,
                    validator: (value) {
                      if (value != null &&
                          (value.isEmpty ||
                              !RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
                                  .hasMatch(value))) {
                        return 'Enter a valid email!';
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      hintText: "Enter your email",
                      labelText: "Email",
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                        borderSide: const BorderSide(
                          color: Colors.blue,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                        borderSide: const BorderSide(
                          color: Colors.blue,
                          width: 2.0,
                        ),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                        borderSide: const BorderSide(
                          color: Colors.red,
                          width: 1.0,
                        ),
                      ),
                      focusedErrorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                        borderSide: const BorderSide(
                          color: Colors.red,
                          width: 1.0,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16.0),
                  TextFormField(
                    keyboardType: TextInputType.number,
                    controller: _ageController,
                    validator: (value) {
                      if (value?.isEmpty ?? false) {
                        return 'Enter your age';
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      hintText: "Enter your age",
                      labelText: "Age",
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                        borderSide: const BorderSide(
                          color: Colors.blue,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                        borderSide: const BorderSide(
                          color: Colors.blue,
                          width: 2.0,
                        ),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                        borderSide: const BorderSide(
                          color: Colors.red,
                          width: 1.0,
                        ),
                      ),
                      focusedErrorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                        borderSide: const BorderSide(
                          color: Colors.red,
                          width: 1.0,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16.0),
                  Container(
                    padding: const EdgeInsets.all(16.0),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.blue, width: 2),
                      borderRadius: const BorderRadius.all(
                        Radius.circular(12.0),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Enter your address",
                          style: TextStyle(
                              fontWeight: FontWeight.w500, fontSize: 16.0),
                        ),
                        const SizedBox(height: 12.0),
                        TextFormField(
                          controller: _line1Controller,
                          decoration: const InputDecoration(
                            hintText: "Line 1*",
                          ),
                          validator: (value) {
                            if (value?.isEmpty ?? false) {
                              return '*required';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 8.0),
                        TextFormField(
                          controller: _line2Controller,
                          decoration: const InputDecoration(
                            hintText: "Line 2*",
                          ),
                          validator: (value) {
                            if (value?.isEmpty ?? false) {
                              return '*required';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 8.0),
                        TextFormField(
                          controller: _line3Controller,
                          decoration: const InputDecoration(
                            hintText: "Line 3",
                          ),
                        ),
                        const SizedBox(height: 8.0),
                        TextFormField(
                          controller: _cityController,
                          decoration: const InputDecoration(
                            hintText: "City",
                          ),
                          validator: (value) {
                            if (value?.isEmpty ?? false) {
                              return 'Enter city';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 8.0),
                        TextFormField(
                          controller: _stateController,
                          decoration: const InputDecoration(
                            hintText: "State",
                          ),
                          validator: (value) {
                            if (value?.isEmpty ?? false) {
                              return 'Enter state';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 8.0),
                        TextFormField(
                          controller: _countryController,
                          decoration: const InputDecoration(
                            hintText: "Country",
                          ),
                          validator: (value) {
                            if (value?.isEmpty ?? false) {
                              return 'Enter country';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 8.0),
                        TextFormField(
                          controller: _pinCodeController,
                          keyboardType: TextInputType.number,
                          validator: (value) {
                            if ((value?.isEmpty ?? false) &&
                                (value?.length ?? 0) != 6) {
                              return 'Enter pincode';
                            }
                            return null;
                          },
                          decoration: InputDecoration(
                            hintText: "Enter your pincode",
                            labelText: "Pincode",
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.0),
                              borderSide: const BorderSide(
                                color: Colors.grey,
                              ),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.0),
                              borderSide: const BorderSide(
                                color: Colors.grey,
                                width: 1.0,
                              ),
                            ),
                            errorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.0),
                              borderSide: const BorderSide(
                                color: Colors.red,
                                width: 1.0,
                              ),
                            ),
                            focusedErrorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.0),
                              borderSide: const BorderSide(
                                color: Colors.red,
                                width: 1.0,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16.0),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            final isValid = _formKey.currentState!.validate();
                            if (!isValid) {
                              return;
                            } else {
                              Address address = Address(
                                line1: _line1Controller.text,
                                line2: _line2Controller.text,
                                city: _cityController.text,
                                state: _stateController.text,
                                country: _countryController.text,
                                pincode: int.parse(_pinCodeController.text),
                              );

                              UserDetail useDetail = UserDetail(
                                userId: FirebaseAuth.instance.currentUser!.uid,
                                userName: _nameController.text,
                                phone: int.parse(FirebaseAuth
                                    .instance.currentUser!.phoneNumber!),
                                email: _emailController.text,
                                age: int.parse(_ageController.text),
                                addresses: [address],
                              );
                              Provider.of<UserDetailProvider>(context,
                                      listen: false)
                                  .saveUserDetail(useDetail, selectedImage);
                            }
                          },
                          child: const Text("Save"),
                        ),
                      ),
                    ],
                  ),
                  Selector<UserDetailProvider, String>(
                    shouldRebuild: (prev, next) => prev != next,
                    selector: (context, userDetailProvider) =>
                        userDetailProvider.userSaveState,
                    builder: (context, state, _) {
                      if (state == "loading") {
                        Future.delayed(const Duration(milliseconds: 200), () {
                          showDialog(
                            context: context,
                            barrierDismissible: false,
                            builder: (context) => Dialog(
                              insetPadding: const EdgeInsets.symmetric(
                                  vertical: 16.0, horizontal: 32.0),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: const [
                                  Padding(
                                    padding: EdgeInsets.only(top: 16.0),
                                    child: CircularProgressIndicator(),
                                  ),
                                  SizedBox(height: 16.0),
                                  Text("Plese wait.."),
                                  SizedBox(height: 16.0),
                                ],
                              ),
                            ),
                          );
                        });
                      } else if (state == "error") {
                        Navigator.of(context).pop();
                        Future.delayed(const Duration(milliseconds: 200), () {
                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              content: const Text(
                                  "Something went wrong. Please try again later."),
                              actions: [
                                TextButton(
                                  onPressed: () {
                                    Navigator.of(context).pop();
                                  },
                                  child: const Text("Ok"),
                                ),
                              ],
                            ),
                          );
                        });
                      } else if (state == "success") {
                        Navigator.of(context).pop();
                        Future.delayed(const Duration(milliseconds: 200), () {
                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              content:
                                  const Text("User detail saved successfully."),
                              actions: [
                                TextButton(
                                  onPressed: () {
                                    Navigator.of(context).pop();
                                    Navigator.of(context).pop();
                                  },
                                  child: const Text("Continue"),
                                ),
                              ],
                            ),
                          );
                        });
                      }
                      return const SizedBox.shrink();
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  getImage() async {
    ImagePicker().pickImage(source: ImageSource.gallery).then((value) {
      setState(() {
        selectedImage = value;
      });
    });
    // if (selectedImage == null) return;
    // final imageTemp = File(selectedImage!.path);
    // Provider.of<UserDetailProvider>(context, listen: false)
    //     .uploadImage(imageTemp, FirebaseAuth.instance.currentUser!.uid);
  }
}
