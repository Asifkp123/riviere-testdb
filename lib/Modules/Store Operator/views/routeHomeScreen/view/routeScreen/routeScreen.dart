import 'package:flutter/material.dart';
import 'package:riviere/Modules/Store%20Operator/Widgets/dailyFinalClosingScreen.dart';
import 'package:riviere/Modules/Store%20Operator/Widgets/shortageListSection.dart';
import 'package:riviere/Modules/Store%20Operator/Widgets/specialOrderSection.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/AccessoriesWidget.dart';
import '../../../../../../Widgets/containerWidgets/bottleStatus_Widgets.dart';
import '../../../../../../Widgets/petBottlesWidget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Route_ForStoreOperator.dart';

class RouteScreen_StoreOperator extends StatelessWidget {
  final String routeName;
  const RouteScreen_StoreOperator({
    super.key,
    required this.routeName,
  });
  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> items = [
      {
        "icons": "assets/miniwaterdispenser.png",
        "label": "Mini Water Dispenser",
        "count": 3
      },
      {"icons": "assets/bottleRak.png", "label": "Bottle Rak", "count": 1},
      {
        "icons": "assets/petBottles/petBottle.png",
        "label": "330 ml x 24 Pcs",
        "count": 5
      },
    ];
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
          title: routeName,
          onBackPressed: () {
            Navigator.pop(context);
          },
          height: height / 12.7),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                margin: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: whiteFFFF,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Image.asset(
                          "assets/icons/driverNew.png",
                          scale: 4,
                        ),
                        Text_Widget(
                          text: 'Driver Name',
                          fontSize: font14,
                          fontweight: wt600,
                        ),
                      ],
                    ),
                    sizedBoxHT10,
                    Row(
                      children: [
                        Icon(Icons.phone_outlined, size: 15),
                        Text_Widget(
                          text: '+971 2-8765432',
                          fontSize: font14,
                          fontweight: wt600,
                        ),
                      ],
                    ),
                    sizedBoxHT5,
                    Divider(),
                    sizedBoxHT5,
                    Row(
                      children: [
                        Image.asset(
                          "assets/icons/storeOperators.png",
                          scale: 4,
                        ),
                        Text_Widget(
                          text: 'Sales Name',
                          fontSize: font14,
                          fontweight: wt600,
                        ),
                      ],
                    ),
                    sizedBoxHT10,
                    Row(
                      children: [
                        Icon(Icons.phone_outlined, size: 15),
                        Text_Widget(
                          text: '+971 2-8765432',
                          fontSize: font14,
                          fontweight: wt600,
                        ),
                      ],
                    ),
                    sizedBoxHT5,
                    Divider(),
                    sizedBoxHT5,
                    Row(
                      children: [
                        Image.asset(
                          "assets/icons/storeOperators.png",
                          scale: 4,
                        ),
                        Text_Widget(
                          text: 'SalesMan Name',
                          fontSize: font14,
                          fontweight: wt600,
                        ),
                      ],
                    ),
                    sizedBoxHT10,
                    Row(
                      children: [
                        Icon(Icons.phone_outlined, size: 15),
                        Text_Widget(
                          text: '+971 2-8765432',
                          fontSize: font14,
                          fontweight: wt600,
                        ),
                      ],
                    ),
                    sizedBoxHT5,
                    Divider(),
                    //sizedBoxHT5,
                  ],
                ),
              ),
              sizedBoxHT10,

              SpecialOrderRequestForStoreOperator(),

              const Bottlestatus_Widget(
                  showDamagedSection: true,
                  title: '5 Gallon Bottles - 100',
                  filledCount: '60',
                  emptyCount: '27',
                  damagedCount: '13'),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Text_Widget(
                  text: 'Pet Bottles',
                  fontSize: font14,
                  fontweight: wt600,
                ),
              ),
              PetBottlesWidget(),
              Text_Widget(
                text: 'Accessories',
                fontSize: font14,
                fontweight: wt600,
              ),
              sizedBoxHT16,
              AccessoriesWidget(),
              Shortagelistsection(),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: SecondaryButton_Widget(
                    text: 'Stock Transfer',
                    width: width / 1.1,
                    height: height / 16,
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Route_ForStoreOperator(
                              routeName: routeName,
                            ),
                          ));
                    }),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: PrimaryButton_Widget(
                    text: 'Daily Final Closing',
                    width: width / 1.1,
                    height: height / 16,
                    onPressed: () {
                      Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => Dailyfinalclosingscreen(
                                  routeName: routeName,
                                ),
                              ))
                          // showDialog(
                          //   context: context,
                          //   builder: (BuildContext context) {
                          //     // return AlertBox_ProcessCompleted();
                          //     return AlertBox_ClosingCompleted(
                          //       fromRouteScreen: false,
                          //     );
                          //   },
                          // )
                          ;
                    }),
              ),
              // sizedBoxHT20,
            ],
          ),
        ),
      ),
    );
  }
}
