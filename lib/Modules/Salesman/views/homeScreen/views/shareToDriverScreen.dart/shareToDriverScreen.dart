import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/deliveryInfoCard_Widgets.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../../Constants/fontWeights.dart';
import '../../../../widgets/orderCancellation_ForSalesman.dart';
import '../../../navBarScreen/navBarScreen.dart';

class ShareToDriverScreen extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
   ShareToDriverScreen({super.key,required this.addedById,required this.addedByName,required this.addedByPhone});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
          title: "Share to Driver",
          onBackPressed: () {
            Navigator.pop(context);
          },
          height: 66),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: ListView(
          children: [
            const SizedBox(
              height: 10,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(
                    child: Row(
                      children: [
                        const Icon(
                          Icons.corporate_fare_outlined,
                          size: 12,
                          color: black0000,
                        ),
                        sizedBoxWT3,
                        Text_Widget(
                          text: 'Building',
                          fontSize: font12,
                          color: grey8181,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    width: 7,
                  ),

                  SizedBox(
                    child: Row(
                      children: [
                        const Image(
                          image: AssetImage('assets/icons/stackIcon.png'),
                          width: 12,
                          color: black0000,
                        ),
                        sizedBoxWT3,
                        Text_Widget(
                          text: 'floor',
                          fontSize: font12,
                          color: grey8181,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    width: 7,
                  ),

                  SizedBox(
                    child: Row(
                      children: [
                        const Icon(
                          Icons.circle,
                          size: 12,
                          color: greenCF08,
                        ),
                        sizedBoxWT3,
                        Text_Widget(
                          text: 'New',
                          fontSize: font12,
                          color: grey8181,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    width: 7,
                  ),
                  SizedBox(
                      child: Row(
                    children: [
                      const Icon(
                        Icons.remove_circle,
                        size: 12,
                        color: red30000,
                      ),
                      sizedBoxWT3,
                      Text_Widget(
                        text: 'DND',
                        fontSize: font12,
                        color: grey8181,
                      ),
                    ],
                  )),
                ],
              ),
            ),
            SizedBox(
              height: 14,
            ),
            DeliveryInfoCardWidgets(
              showFloorToggleButton: true,
              showDeliveryButton: false,
              bottleCount: '100',
              locationName: '109 A - SHADIYA STC BUILDING',
              addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            Expanded(
                child:
                    SecondaryButton_Widget(text: 'Cancel', onPressed: () {
                      callNext(orderCancellation_ForSalesman(), context);
                    })),
            sizedBoxWT10,
            Expanded(
              child: PrimaryButton_Widget(
                text: "Submit",
                onPressed: () {
                  // showConfirmationDialog(context);
                  _showCustomBottomSheetAndNavigate(context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void showConfirmationDialog(BuildContext context) {}

  void _showCustomBottomSheetAndNavigate(BuildContext context) {
    String gifImage = getGifForCategory();

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      isDismissible: false,
      builder: (BuildContext bottomSheetContext) {
        return WillPopScope(
          onWillPop: () async => false,
          child: Container(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    ClipOval(
                      child: Image.asset(
                        gifImage,
                        width: 56,
                        height: 56,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 20),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text_Widget(
                          text: "Successfully shared with driver",
                          fontSize: 14,
                          fontweight: wt500,
                          color: black0000,
                        ),
                        // Text_Widget(
                        //   text: "Your order has been successfully shared with \nthe driver for prompt delivery",
                        //   fontSize: 11,
                        //   fontweight: wt400,
                        //   color: grey5454,
                        // ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );

    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pop(context);
      callNext(NavBarScreenForSaleMan(userId: '', userName: '', userPhone: '', region: '', regionId: '', route: '',), context);
    });
  }

  String getGifForCategory() {
    return 'assets/rightTick.png';
  }
}
