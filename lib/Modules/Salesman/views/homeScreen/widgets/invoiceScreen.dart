import 'package:flutter/cupertino.dart';
import 'package:share_plus/share_plus.dart';

import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Sales%20Executive/views/navBar/bottumNavigation_Widget.dart';
import 'package:riviere/Modules/Salesman/views/navBarScreen/navBarScreen.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class InvoiceScreen extends StatelessWidget {
  const InvoiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: "Invoice",
        fontSize: 16,
        fontWeight: wt500,
        onBackPressed: () {
          Navigator.pop(context);
        },
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            Container(
              height: 50,
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image:
                      DecorationImage(image: AssetImage("assets/tickgif.gif"))),
            ),
            sizedBoxHT10,
            Text_Widget(
              text: "Successfully Delivered",
              fontSize: 13,
              fontweight: wt500,
            ),
            sizedBoxHT10,
            Text_Widget(
              text: "Please Confirm Payment Received",
              fontSize: 11,
              fontweight: wt400,
              color: grey5454,
            ),
            sizedBoxHT10,
            Image.asset(
              "assets/invoice.png",
            )
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Row(
          children: [
            Expanded(
              child: SecondaryButton_Widget(
                text: "Share Invoice",
                onPressed: () {
                  print("sharebutton pressed");
                  Share.share('Here is your invoice');
                  // Navigator.pop(context);
                },
              ),
            ),
            sizedBoxWT10,
            Expanded(
              child: PrimaryButton_Widget(
                text: "Continue",
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (context) => NavBarScreen(),
                    ),
                    (Route<dynamic> route) => false,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
