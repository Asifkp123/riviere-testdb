import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/assignedToMe_Screen.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';

import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../controllers/salesmanager_Home_Screen_Controller.dart';

void assignSuccessAlertDialog(BuildContext context, String addedById, String addedByName, String addedByPhone) {
  // Store the context reference that will be valid throughout the dialog's lifetime
  final NavigatorState navigator = Navigator.of(context);
  final provider = Provider.of<MainProvider>(context, listen: false);

  showDialog(
    context: context,
    barrierDismissible: false, // Prevent dismissing by tapping outside
    builder: (dialogContext) {
      var height = MediaQuery.of(dialogContext).size.height;

      // Use a separate timer that we can cancel if needed
      Timer timer = Timer(const Duration(seconds: 2), () {
        // Use the navigator from the stored context
        if (navigator.mounted) {
          navigator.pop();

          provider.setRouteForAssignedToMeCategory("Assigned");
          provider.setPageIndex(1);

          navigator.push(
            MaterialPageRoute(
              builder: (context) => AssignedToMeScreen(
                addedById: addedById,
                addedByName: addedByName,
                addedByPhone: addedByPhone, addedRegion: '', regionId: '',

              ),
            ),
          );
        }
      });

      // Cancel the timer if the dialog is dismissed
      return PopScope(
        onPopInvoked: (didPop) {
          timer.cancel();
          return;
        },
        child: AlertDialog(
          backgroundColor: greyF3F3,
          insetPadding: const EdgeInsets.symmetric(horizontal: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          content: SizedBox(
            height: height / 3.4,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  " assets/images/Comfirm_Successfull-ezgif.com-gif-to-webp-converter.webp",
                  scale: 7,
                ),
                const Text(
                  'Successfully Added To Route',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}


void approvalRequestAlertDialog(BuildContext context) {
  final provider =
      Provider.of<SalesManagerHomeScreenProvider>(context, listen: false);
  showDialog(
    context: context,
    builder: (context) {
      final mainPro = Provider.of<MainProvider>(context);
      var height = MediaQuery.of(context).size.height;
      var width = MediaQuery.of(context).size.width;
      return AlertDialog(
        backgroundColor: greyF3F3,
        insetPadding: const EdgeInsets.symmetric(horizontal: 10),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        content: Container(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'Company Adjustment Request',
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              sizedBoxHT10,
              Text(
                "40 AED - 20 AED = 20 AED",
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                ),
              ),
              sizedBoxHT10,
              Container(
                padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: whiteFFFF,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Five Gallon Bottle",
                        style: GoogleFonts.poppins(
                          color: black1111,
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                        )),
                    SizedBox(
                      width: width / 4,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          InkWell(
                            onTap: () {
                              mainPro.decrementBottle(mainPro.bottleCount);
                            },
                            child: CircleAvatar(
                              radius: 12,
                              backgroundColor: blueF3FF,
                              child: Icon(
                                CupertinoIcons.minus,
                                color: blue2C3F,
                                size: 16,
                              ),
                            ),
                          ),
                          Text_Widget(
                            text: '${mainPro.bottleCount}',
                            fontSize: 22,
                            fontweight: wt500,
                          ),
                          InkWell(
                            onTap: () {
                              mainPro.incrementBottle(mainPro.bottleCount);
                              print("bottleCount");
                              print(mainPro.bottleCount);
                            },
                            child: CircleAvatar(
                              radius: 12,
                              backgroundColor: blueF3FF,
                              child: Icon(
                                CupertinoIcons.plus,
                                color: blue2C3F,
                                size: 16,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              sizedBoxHT10,
              Row(
                children: [
                  Expanded(
                    child: SecondaryButton_Widget(
                        text: "Cancel",
                        onPressed: () {
                          Navigator.pop(context);
                        }),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  Expanded(
                    child: PrimaryButton_Widget(
                        text: "Submit",
                        onPressed: () {
                          provider.submitButtonClick();

                          Navigator.pop(context);
                        }),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}
