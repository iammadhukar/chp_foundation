import 'dart:ui';

import 'package:chp_foundation/core/chp_assets.dart';
import 'package:flutter/material.dart';

class YourDonation extends StatelessWidget {
  const YourDonation({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 180,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(12.0)),
        image: DecorationImage(
          image: Image.asset(ChpAssets.yourDonation).image,
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.red.withOpacity(0.7),
          borderRadius: const BorderRadius.all(Radius.circular(12.0)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,
          children: const [
            Text(
              "You have donated",
              style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 18.0,
                  color: Colors.white),
            ),
            SizedBox(height: 12.0),
            Text(
              "₹ 1000",
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 22.0,
                  color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
