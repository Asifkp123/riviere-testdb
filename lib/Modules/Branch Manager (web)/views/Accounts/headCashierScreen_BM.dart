import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenControllerForBM.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';

class HeadCashierScreenBM extends StatelessWidget {
  const HeadCashierScreenBM({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenControllerForBM>(context);
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Container(
        margin: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
            color: whiteFFFF,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: whiteEBEB)),
        child: SingleChildScrollView(
          child: GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 24,
                mainAxisSpacing: 24,
                mainAxisExtent: 172),
            shrinkWrap: true,
            itemCount: 8,
            //physics: NeverScrollableScrollPhysics(),

            itemBuilder: (context, index) {
              return InkWell(
                onTap: () {
                  provider.showHeadCashierInfo();
                },
                child: Container(
                  margin: const EdgeInsets.only(right: 10),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: const [
                      BoxShadow(
                        color: grey05opt0D,
                        offset: Offset(0, 4),
                        blurRadius: 4,
                        spreadRadius: -4,
                      ),
                      BoxShadow(
                        color: grey0125op0D, // Black/200 with 12.5% opacity
                        offset: Offset(0, 16), // X: 0, Y: 16
                        blurRadius: 32, // Blur
                        spreadRadius: -4, // Spread
                      ),
                    ],
                    color: whiteFFFF,
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 160,
                        height: 156,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Image.asset(
                          'assets/images/headCashier2.png',
                          fit: BoxFit.fill,
                        ),
                      ),
                      sizedBoxWT10,
                      Expanded(
                        child: SizedBox(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text_Widget(
                                    text: 'Ariff Muhammed Khan',
                                    fontSize: font14,
                                    fontweight: wt500,
                                  ),
                                  CircleAvatar(
                                    radius: 12,
                                    backgroundColor: blue8ED0,
                                    child: Center(
                                        child: Icon(
                                      Icons.more_vert,
                                      color: whiteFFFF,
                                      size: 15,
                                    )),
                                  )
                                ],
                              ),
                              sizedBoxHT8,
                              Row(
                                children: [
                                  Text_Widget(
                                    text: 'EMP ID : ',
                                    fontSize: font10,
                                    color: grey5454,
                                  ),
                                  Text_Widget(
                                    text: '1256',
                                    fontSize: font10,
                                    color: grey5454,
                                  ),
                                ],
                              ),
                              sizedBoxHT8,
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text_Widget(
                                    text: 'Today Closed Amount',
                                    fontSize: font10,
                                    color: grey5454,
                                  ),
                                  Text_Widget(
                                    text: 'AED 12523',
                                    fontSize: font15,
                                    color: blue3F9D,
                                    fontweight: wt500,
                                  ),
                                ],
                              )
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
