import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Modules/Store%20Operator/stockTransfer1_ForStoreOperator.dart';
import 'package:riviere/Modules/Store%20Operator/stockTransfer3_ForStoreOperator.dart';
import 'package:riviere/Modules/Store%20Operator/views/stockTransferScreen/stockTransferApproved.dart';
import 'package:riviere/Modules/Store%20Operator/views/stockTransferScreen/stockTransterScreen.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/containerWidgets/bottleStatus_Widgets.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../navBar_StoreOperator/navBar_storeOperator.dart';

class RouteScreen_StoreOperator extends StatelessWidget {
  const RouteScreen_StoreOperator({super.key});
  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> items = [
      {"label": "5 Gallon Bottle", "count": 3},
      {"label": "Dispenser", "count": 1},
      {"label": "330 ml", "count": 5},
    ];
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
          title: 'Route',
          onBackPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => NavBar_storeOparator()),
            );
          },
          height: height / 12.7),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                margin: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: whiteFFFF,
                ),
                child: Text_Widget(
                  text: 'Route -105',
                  fontSize: font16,
                  fontweight: wt600,
                ),
              ),
              Bottlestatus_Widget(
                  title: '5 Gallon Bottles - 50',
                  filledCount: '30',
                  emptyCount: '20',
                  damagedCount: '0'),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Text_Widget(
                  text: 'Pet Bottles',
                  fontSize: font14,
                  fontweight: wt600,
                ),
              ),
              ListView.builder(
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: 4,
                  shrinkWrap: true,
                  itemBuilder: (BuildContext context, int index) {
                    return Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 10, horizontal: 10),
                        margin: const EdgeInsets.symmetric(vertical: 5),
                        width: width / 1.1,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: whiteFFFF,
                        ),
                        child: Row(
                          children: [
                            Container(
                              height: height / 19,
                              width: width / 8,
                              margin: const EdgeInsets.only(right: 10),
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                boxShadow: const [
                                  BoxShadow(
                                    color: grey0D0D,
                                    blurRadius: 1,
                                    spreadRadius: 1,
                                  ),
                                ],
                                color: whiteFFFF,
                              ),
                              child: const Image(
                                image: AssetImage('assets/bottle_Img.png'),
                                fit: BoxFit.cover,
                              ),
                            ),
                            Text_Widget(
                              text: 'Riviere Cup 200 ml',
                              fontSize: font14,
                            ),
                            const Spacer(),
                            Text_Widget(
                              text: '20',
                              fontSize: font16,
                              fontweight: wt600,
                            )
                          ],
                        ));
                  }),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Text_Widget(
                  text: 'Accessories',
                  fontSize: font14,
                  fontweight: wt600,
                ),
              ),
              ListView.builder(
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: 4,
                  shrinkWrap: true,
                  itemBuilder: (BuildContext context, int index) {
                    return Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 10, horizontal: 10),
                        margin: const EdgeInsets.symmetric(vertical: 5),
                        width: width / 1.1,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: whiteFFFF,
                        ),
                        child: Row(
                          children: [
                            Container(
                              height: height / 19,
                              width: width / 8,
                              margin: const EdgeInsets.only(right: 10),
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                boxShadow: const [
                                  BoxShadow(
                                    color: grey0D0D,
                                    blurRadius: 1,
                                    spreadRadius: 1,
                                  ),
                                ],
                                color: whiteFFFF,
                              ),
                              child: const Image(
                                image: AssetImage('assets/dispenser_Img.png'),
                                fit: BoxFit.cover,
                              ),
                            ),
                            Text_Widget(
                              text: 'Dispenser',
                              fontSize: font14,
                            ),
                            const Spacer(),
                            Text_Widget(
                              text: '2',
                              fontSize: font16,
                              fontweight: wt600,
                            )
                          ],
                        ));
                  }),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Row(
                  children: [
                    Image(
                      image: AssetImage('assets/icons/shortege_Icon.png'),
                      width: 20,
                    ),
                    sizedBoxWT5,
                    Text_Widget(
                      text: 'Shortage',
                      fontSize: font14,
                      fontweight: wt600,
                    ),
                  ],
                ),
              ),
              Container(
                width: width,
                padding: const EdgeInsets.all(10),
                margin: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: redFD0CA,
                ),
                child: Wrap(
                  spacing: 6.9, // Horizontal spacing between containers
                  children: items.map((item) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text_Widget(
                          fontSize: font14,
                          text: '${item["label"]}  ${item["count"]}',
                          fontweight: wt500,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: PrimaryButton_Widget(
                    text: 'Daily Closing',
                    width: width / 1.1,
                    height: height / 16,
                    onPressed: () {}),
              ),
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
                            builder: (context) =>
                                stockTransfer3_ForStoreOperator(),
                          ));
                    }),
              ),
              sizedBoxHT20,
            ],
          ),
        ),
      ),
    );
  }
}
