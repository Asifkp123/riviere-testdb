import 'package:flutter/material.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/phoneOrderScreen/phoneOrderScreen.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Constants/my_functions.dart';
import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';

class ReturnedForReturnedList extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
   ReturnedForReturnedList({super.key,required this.addedById,required this.addedByName,required this.addedByPhone});

  @override
  Widget build(BuildContext context) {
    Future.delayed(const Duration(seconds: 2), () {
      alertReturnedScanQr(context,addedById,addedByName,addedByPhone);
    });

    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: const Appbar_Widget(
        title: "Service",
        fontSize: 16,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              sizedBoxHT20,
              CircleAvatar(
                radius: 40,
                backgroundColor: Colors.white,
                child: Image.asset(
                  'assets/icons/serviceIcon.png',
                  scale: 4,
                ),
              ),
              sizedBoxHT10,
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: 'Scan the QR Code\n',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: wt500,
                        color: grey5454,
                      ),
                    ),
                    TextSpan(
                      text: 'of the Returned product',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: wt500,
                        color: black0000,
                      ),
                    ),
                  ],
                ),
              ),
              sizedBoxHT20,
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      spreadRadius: 2,
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    'assets/images/pickupscaner.png',
                    scale: 4.5,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void alertReturnedScanQr(BuildContext context,String addedById,String addedByName,String addedByPhone) {
    showDialog(
      context: context,
      builder: (context) {
        var height = MediaQuery.of(context).size.height;
        var width = MediaQuery.of(context).size.width;

        return AlertDialog(
          backgroundColor: greyF3F3,
          insetPadding: const EdgeInsets.symmetric(horizontal: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text_Widget(
                text: "Product Serial Number",
                fontSize: 12,
                fontweight: FontWeight.w400,
                color: grey5454,
              ),
              Text_Widget(
                text: "RD987456321359",
                fontSize: 16,
                fontweight: FontWeight.w500,
                color: black1111,
              ),
              sizedBoxHT16,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                    child: Container(
                      width: width / 2.55,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        color: whiteF4F4,
                        border: Border.all(color: blue2C3F, width: 1),
                      ),
                      child: Center(
                        child: Text_Widget(
                          text: 'Cancel',
                          fontSize: font14,
                          color: blue2C3F,
                          fontweight: wt600,
                        ),
                      ),
                    ),
                  ),
                  sizedBoxWT8,
                  InkWell(
                    onTap: () {
                      Navigator.of(context).pop();
                      callNextReplacement( ReturnedFor2ReturnedList(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,), context);
                    },
                    child: Container(
                      width: width / 2.55,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        color: blue2C3F,
                      ),
                      child: Center(
                        child: Text_Widget(
                          text: 'Continue',
                          fontSize: font14,
                          color: whiteFFFF,
                          fontweight: wt600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

}
class ReturnedFor2ReturnedList extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
   ReturnedFor2ReturnedList({super.key,required this.addedById,required this.addedByName,required this.addedByPhone});

  @override
  Widget build(BuildContext context) {
    Future.delayed(const Duration(seconds: 2), () {
      alertReturned2ScanQr(context,addedById,addedByName,addedByPhone);
    });

    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: const Appbar_Widget(
        title: "Service",
        fontSize: 16,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              sizedBoxHT20,
              CircleAvatar(
                radius: 40,
                backgroundColor: Colors.white,
                child: Image.asset(
                  'assets/icons/serviceIcon.png',
                  scale: 4,
                ),
              ),
              sizedBoxHT10,
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: 'Scan the QR Code\n',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: wt500,
                        color: grey5454,
                      ),
                    ),
                    TextSpan(
                      text: 'of the Stand by product',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: wt500,
                        color: black0000,
                      ),
                    ),
                  ],
                ),
              ),
              sizedBoxHT20,
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      spreadRadius: 2,
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    'assets/images/pickupscaner.png',
                    scale: 4.5,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void alertReturned2ScanQr(BuildContext context,String addedById,String addedByName,String addedByPhone) {
    showDialog(
      context: context,
      builder: (context) {
        var height = MediaQuery.of(context).size.height;
        var width = MediaQuery.of(context).size.width;

        return AlertDialog(
          backgroundColor: greyF3F3,
          insetPadding: const EdgeInsets.symmetric(horizontal: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text_Widget(
                text: "Product Serial Number",
                fontSize: 12,
                fontweight: FontWeight.w400,
                color: grey5454,
              ),
              Text_Widget(
                text: "RD987456321359",
                fontSize: 16,
                fontweight: FontWeight.w500,
                color: black1111,
              ),
              sizedBoxHT16,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                    child: Container(
                      width: width / 2.55,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        color: whiteF4F4,
                        border: Border.all(color: blue2C3F, width: 1),
                      ),
                      child: Center(
                        child: Text_Widget(
                          text: 'Cancel',
                          fontSize: font14,
                          color: blue2C3F,
                          fontweight: wt600,
                        ),
                      ),
                    ),
                  ),
                  sizedBoxWT8,
                  InkWell(
                    onTap: () {
                      Navigator.of(context).pop();
                      alertReturned3ScanQr(context,addedById,addedByName,addedByPhone);
                    },
                    child: Container(
                      width: width / 2.55,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        color: blue2C3F,
                      ),
                      child: Center(
                        child: Text_Widget(
                          text: 'Continue',
                          fontSize: font14,
                          color: whiteFFFF,
                          fontweight: wt600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
  void alertReturned3ScanQr(BuildContext context,String addedById,String addedByName,String addedByPhone) {
    showDialog(
      context: context,
      builder: (context) {
        var height = MediaQuery.of(context).size.height;
        var width = MediaQuery.of(context).size.width;

        return AlertDialog(
          backgroundColor: greyF3F3,
          insetPadding: const EdgeInsets.symmetric(horizontal: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text_Widget(
                text: "Confirm the 4 AED service charge\nhas been received.",
                fontSize: 14,
                fontweight: wt500,
                color: black0000,
              ),

              sizedBoxHT16,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                    child: Container(
                      width: width / 2.55,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        color: whiteF4F4,
                        border: Border.all(color: blue2C3F, width: 1),
                      ),
                      child: Center(
                        child: Text_Widget(
                          text: 'Cancel',
                          fontSize: font14,
                          color: blue2C3F,
                          fontweight: wt600,
                        ),
                      ),
                    ),
                  ),
                  sizedBoxWT8,
                  InkWell(
                    onTap: () {
                      Navigator.of(context).pop();
                       returnedSuccessAlertDialog(context,addedById,addedByName,addedByPhone);
                    },
                    child: Container(
                      width: width / 2.55,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        color: blue2C3F,
                      ),
                      child: Center(
                        child: Text_Widget(
                          text: 'Confirm',
                          fontSize: font14,
                          color: whiteFFFF,
                          fontweight: wt600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

void returnedSuccessAlertDialog(BuildContext context,String addedById,String addedByName,String addedByPhone) {
  showDialog(
    context: context,
    builder: (context) {
      Future.delayed(const Duration(seconds: 3), () {

        Navigator.of(context).pop();
        callNextReplacement( PhoneOrderScreen(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName, userRouteNumber: '', fromWhere: '', userDesignation: '',), context);
      });

      return AlertDialog(
        backgroundColor: greyF3F3,
        insetPadding: const EdgeInsets.symmetric(horizontal: 10),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ClipOval(
              child: Image.asset(
                "assets/images/Right gif.gif",
                width: 56,
                height: 56,
                fit: BoxFit.cover,
              ),
            ),
            sizedBoxHT5,
            const Text_Widget(
              text: "Product Successfully Returned",
              fontSize: 12,
              fontweight: FontWeight.w400,
              color: grey5454,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    },
  );
}
}
