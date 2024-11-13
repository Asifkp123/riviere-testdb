import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/deliveryInfoCard_Widgets.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class ShareToDriverScreen extends StatelessWidget {
  const ShareToDriverScreen({super.key});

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
        child: Stack(
          children: [
            ListView(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 14, vertical: 5.5),
                  height: 55,
                  width: double.infinity,
                  decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(13.6)),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Image.asset("assets/icons/driver.png"),
                          sizedBoxWT10,
                          Text_Widget(
                            text: "Name",
                            fontSize: 13,
                            fontweight: FontWeight.w500,
                          )
                        ],
                      ),
                      Row(
                        children: [
                          Image.asset("assets/icons/call.png"),
                          sizedBoxWT10,
                          Text_Widget(
                            text: "0000000000",
                            color: grey5454,
                            fontSize: 13,
                            fontweight: FontWeight.w400,
                          )
                        ],
                      )
                    ],
                  ),
                ),
                SizedBox(
                  height: 14,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Building Icon and Text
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
                SizedBox(
                  height: 14,
                ),
                DeliveryInfoCardWidgets(
                  showFloorToggleButton: true,
                  showDeliveryButton: false,
                  bottleCount: '100',
                  locationName: '109 A - SHADIYA STC BUILDING',
                ),
              ],
            ),
            Positioned(
              bottom: 1,
              left: 1,
              right: 1,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                      child: SecondaryButton_Widget(
                          text: 'Cancel', onPressed: () {})),
                  sizedBoxWT10,
                  Expanded(
                    child: PrimaryButton_Widget(
                      text: "Submit",
                      onPressed: () {
                        showConfirmationDialog(context);
                      },
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  void showConfirmationDialog(BuildContext context) {}
}
