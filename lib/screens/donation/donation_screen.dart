import 'package:chp_foundation/core/chp_enum.dart';
import 'package:chp_foundation/models/donate.dart';
import 'package:chp_foundation/models/user_detail.dart';
import 'package:chp_foundation/provider/donation_provider.dart';
import 'package:chp_foundation/provider/user_detail_provider.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class Donationscreen extends StatefulWidget {
  final String donationType;
  const Donationscreen({Key? key, required this.donationType})
      : super(key: key);

  @override
  State<Donationscreen> createState() => _DonationscreenState();
}

class _DonationscreenState extends State<Donationscreen> {
  String selectedDonationIs = "New";
  DateTime selectedDate = DateTime.now();
  TimeOfDay selectedTime =
      TimeOfDay(hour: DateTime.now().hour, minute: DateTime.now().minute);
  late UserDetail userDetail;

  TextEditingController numberOfItemController = TextEditingController();

  @override
  void initState() {
    userDetail =
        Provider.of<UserDetailProvider>(context, listen: false).userDetail!;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Donate"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Donation type",
              style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.w400),
            ),
            const SizedBox(height: 8.0),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: const BorderRadius.all(
                  Radius.circular(12.0),
                ),
              ),
              child: Text(
                widget.donationType,
                style: const TextStyle(
                  fontSize: 16.0,
                ),
              ),
            ),
            const SizedBox(height: 24.0),
            TextField(
              keyboardType: TextInputType.number,
              controller: numberOfItemController,
              decoration: InputDecoration(
                hintText: "Numbe of items",
                labelText: "Numbe of items",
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
            const SizedBox(height: 24.0),
            Text(
              "${widget.donationType} is",
              style:
                  const TextStyle(fontSize: 16.0, fontWeight: FontWeight.w400),
            ),
            const SizedBox(height: 8.0),
            widget.donationType != "Food"
                ? Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedDonationIs = "New";
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.all(16.0),
                            decoration: BoxDecoration(
                              color: selectedDonationIs == "New"
                                  ? Colors.blue
                                  : Colors.white,
                              border: Border.all(color: Colors.grey),
                              borderRadius: const BorderRadius.all(
                                Radius.circular(12.0),
                              ),
                            ),
                            child: Center(
                              child: Text(
                                "New",
                                style: TextStyle(
                                  fontSize: 16.0,
                                  fontWeight: selectedDonationIs == "New"
                                      ? FontWeight.w500
                                      : FontWeight.w400,
                                  color: selectedDonationIs == "New"
                                      ? Colors.white
                                      : Colors.black,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16.0),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedDonationIs = "Old";
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.all(16.0),
                            decoration: BoxDecoration(
                              color: selectedDonationIs == "Old"
                                  ? Colors.blue
                                  : Colors.white,
                              border: Border.all(color: Colors.grey),
                              borderRadius: const BorderRadius.all(
                                Radius.circular(12.0),
                              ),
                            ),
                            child: Center(
                              child: Text(
                                "Old",
                                style: TextStyle(
                                  fontSize: 16.0,
                                  fontWeight: selectedDonationIs == "Old"
                                      ? FontWeight.w500
                                      : FontWeight.w400,
                                  color: selectedDonationIs == "Old"
                                      ? Colors.white
                                      : Colors.black,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  )
                : Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedDonationIs = "Raw";
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.all(16.0),
                            decoration: BoxDecoration(
                              color: selectedDonationIs == "Raw"
                                  ? Colors.blue
                                  : Colors.white,
                              border: Border.all(color: Colors.grey),
                              borderRadius: const BorderRadius.all(
                                Radius.circular(12.0),
                              ),
                            ),
                            child: Center(
                              child: Text(
                                "Raw",
                                style: TextStyle(
                                  fontSize: 16.0,
                                  fontWeight: selectedDonationIs == "Raw"
                                      ? FontWeight.w500
                                      : FontWeight.w400,
                                  color: selectedDonationIs == "Raw"
                                      ? Colors.white
                                      : Colors.black,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16.0),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedDonationIs = "Coocked";
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.all(16.0),
                            decoration: BoxDecoration(
                              color: selectedDonationIs == "Coocked"
                                  ? Colors.blue
                                  : Colors.white,
                              border: Border.all(color: Colors.grey),
                              borderRadius: const BorderRadius.all(
                                Radius.circular(12.0),
                              ),
                            ),
                            child: Center(
                              child: Text(
                                "Coocked",
                                style: TextStyle(
                                  fontSize: 16.0,
                                  fontWeight: selectedDonationIs == "Coocked"
                                      ? FontWeight.w500
                                      : FontWeight.w400,
                                  color: selectedDonationIs == "Coocked"
                                      ? Colors.white
                                      : Colors.black,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
            const SizedBox(height: 24.0),
            const Text(
              "Pickup time:",
              style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.w400),
            ),
            const SizedBox(height: 8.0),
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      showCalendarToPickDate();
                    },
                    child: Container(
                      padding: const EdgeInsets.all(16.0),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        borderRadius: const BorderRadius.all(
                          Radius.circular(12.0),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            DateFormat('dd-MM-yyyy').format(selectedDate),
                            style: const TextStyle(
                              fontSize: 16.0,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const Icon(
                            Icons.calendar_month_rounded,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16.0),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      showTimePickerForTime();
                    },
                    child: Container(
                      padding: const EdgeInsets.all(16.0),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        borderRadius: const BorderRadius.all(
                          Radius.circular(12.0),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            selectedTime.format(context),
                            // DateFormat('HH:mm').format(selectedTime),
                            style: const TextStyle(
                              fontSize: 16.0,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const Icon(
                            Icons.schedule_rounded,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24.0),
            const Text(
              "Address:",
              style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.w400),
            ),
            const SizedBox(height: 8.0),
            Text(
              "${userDetail.addresses!.first.line1}, ${userDetail.addresses!.first.line2}, ${userDetail.addresses!.first.line3 ?? ""} ${userDetail.addresses!.first.city}- ${userDetail.addresses!.first.pincode}, ${userDetail.addresses!.first.state}, ${userDetail.addresses!.first.country}",
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14.0,
              ),
            ),
            const SizedBox(height: 32.0),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      showDonateMessage().then((value) {
                        if (value ?? false) {
                          if (numberOfItemController.text.isNotEmpty) {
                            Donate donate = Donate(
                              userId: userDetail.userId,
                              donationType: widget.donationType,
                              numberOfItmes:
                                  int.parse(numberOfItemController.text),
                              foodIs: selectedDonationIs,
                              pickUpDateTime: DateTime(
                                  selectedDate.year,
                                  selectedDate.month,
                                  selectedDate.day,
                                  selectedTime.hour,
                                  selectedTime.minute),
                              donationDate: DateTime.now(),
                              userDetail: userDetail,
                              donationStatus: Donation.requested,
                            );
                            Provider.of<DonationProvider>(context,
                                    listen: false)
                                .saveDonatedItem(donate);
                          } else {
                            showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: const Text("Error"),
                                content: const Text(
                                    "Please complte the form to donate item."),
                                actions: [
                                  TextButton(
                                      onPressed: () {
                                        Navigator.of(context).pop();
                                      },
                                      child: const Text("OK"))
                                ],
                              ),
                            );
                          }
                        }
                      });
                    },
                    child: const Text("Donate"),
                  ),
                ),
              ],
            ),
            Selector<DonationProvider, String>(
              shouldRebuild: (prev, next) => prev != next,
              selector: (context, donationProvider) =>
                  donationProvider.donationState,
              builder: (context, donationState, _) {
                if (donationState == "loading") {
                  Future.delayed(const Duration(milliseconds: 200), () {
                    showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder: (context) => const Dialog(
                        child: Padding(
                          padding: EdgeInsets.all(16.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              CircularProgressIndicator(),
                              SizedBox(
                                height: 8.0,
                              ),
                              Text("Please wait"),
                            ],
                          ),
                        ),
                      ),
                    );
                  });
                } else if (donationState == "saved") {
                  Future.delayed(const Duration(milliseconds: 200), () {
                    Navigator.of(context).pop();
                    showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder: (context) => AlertDialog(
                        title: const Text("Success"),
                        content: const Text(
                            "Thank you for donating this item. Our team will contact you soon to pick this item."),
                        actions: [
                          TextButton(
                            onPressed: () {
                              Provider.of<DonationProvider>(context,
                                      listen: false)
                                  .donationState = "initial";
                              Navigator.of(context).pop();
                              Navigator.of(context).pop();
                            },
                            child: const Text("OK"),
                          )
                        ],
                      ),
                    );
                  });
                } else if (donationState == "error") {
                  Future.delayed(const Duration(milliseconds: 200), () {
                    Navigator.of(context).pop();
                    showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder: (context) => AlertDialog(
                        title: const Text("Error"),
                        content: const Text(
                            "Something went wrong. Please try again after some time."),
                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                            child: const Text("OK"),
                          )
                        ],
                      ),
                    );
                  });
                }
                return const SizedBox.shrink();
              },
            )
          ],
        ),
      ),
    );
  }

  showCalendarToPickDate() async {
    DateTime? date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 90)),
    );
    if (date != null) {
      setState(() {
        selectedDate = date;
      });
    }
  }

  showTimePickerForTime() async {
    TimeOfDay? time = await showTimePicker(
      context: context,
      initialTime:
          TimeOfDay(hour: DateTime.now().hour, minute: DateTime.now().minute),
    );
    if (time != null) {
      setState(() {
        selectedTime = time;
      });
    }
  }

  Future<bool?> showDonateMessage() {
    return showDialog(
      context: context,
      builder: (context) => AlertDialog(
        content: const Text("Do you want to donate this item?"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(false);
            },
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(true);
            },
            child: const Text("Continue"),
          ),
        ],
      ),
    );
  }

  // @override
  // void dispose() {
  //   Provider.of<DonationProvider>(context, listen: false).donationState =
  //       "initial";
  //   super.dispose();
  // }
}
