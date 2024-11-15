import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Sales%20Executive/Inventory_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/informationScreen/information_Screen.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/containerWidgets/bottleStatus_Widgets.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

class VehicleStatusScreen extends StatelessWidget {
  const VehicleStatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(80),
        child: Column(
          children: [
            AppBar(
              backgroundColor: whiteFFFF,
              toolbarHeight: height / 22,
              elevation: 0,
              leading: const CircleAvatar(
                radius: 0.1,
                backgroundColor: whiteFFFF,
                child: CircleAvatar(
                  radius: 15,
                  backgroundColor: whiteFFFF,
                  backgroundImage: AssetImage('assets/person.png'),
                ),
              ),
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text_Widget(
                    text: 'Muhammed Naushad Para...',
                    fontSize: font14,
                    color: blue3F9D,
                    fontweight: wt600,
                  ),
                  Text_Widget(
                    text: '+971 2-8765432',
                    fontSize: font14,
                    color: grey5454,
                    fontweight: wt600,
                  ),
                ],
              ),
              actions: [
                IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const Information_Screen()),
                    );
                  },
                  icon: const Icon(
                    Icons.info_outline,
                    color: blue3F9D,
                    size: 24,
                  ),
                ),
              ],
            ),
            Container(
              height: height / 18,
              width: width,
              color: whiteFFFF,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Consumer<MainProvider>(builder: (context, value, child) {
                  return ListView.builder(
                      itemCount: 4,
                      shrinkWrap: true,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (BuildContext context, int index) {
                        return Container(
                          margin: const EdgeInsets.symmetric(horizontal: 6),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 5),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(23),
                            color: greyF4F5,
                          ),
                          child: Text_Widget(text: '108', fontSize: font14),
                        );
                      });
                }),
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: width / 1.1,
                padding: const EdgeInsets.all(13),
                margin:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  color: whiteFFFF,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text_Widget(
                      text: 'Daily Closing Status : ',
                      fontSize: font14,
                    ),
                    Text_Widget(
                      text: 'Pending',
                      color: orange9500,
                      fontSize: font14,
                      fontweight: wt600,
                    ),
                  ],
                ),
              ),
              Bottlestatus_Widget(
                  title: '5 Gallon Bottles - 50',
                  filledCount: '30',
                  emptyCount: '20',
                  damagedCount: '0'),
              // Container(
              //   width: width / 1.1,
              //   padding: const EdgeInsets.symmetric(vertical: 16,horizontal:10 ),
              //   margin: const EdgeInsets.symmetric(horizontal: 16,),
              //   decoration: BoxDecoration(
              //     color: blue4E9E,
              //     borderRadius: BorderRadius.circular(17),
              //     image: const DecorationImage(image: AssetImage('assets/bottleStatusBG_Img.png'),
              //         fit: BoxFit.cover,
              //
              //     )
              //   ),
              //   child: Column(
              //     children: [
              //       Text_Widget(text: '5 Gallon Bottles - 50',
              //         color: whiteFFFF,
              //         fontSize: font14,
              //         fontweight: wt600,),
              //       sizedBoxHT10,
              //       Row(
              //         mainAxisAlignment: MainAxisAlignment.spaceAround,
              //         children: [
              //           SizedBox(
              //             child:
              //             Row(
              //               children: [
              //                 SizedBox(
              //                     height: height/14.2,
              //                     child: const Image(image: AssetImage('assets/bottleFilled_Img.png'))),
              //                 sizedBoxWT10,
              //                 SizedBox(
              //                   child: Column(
              //                     crossAxisAlignment: CrossAxisAlignment.start,
              //                     children: [
              //                       Text_Widget(text: '30',
              //                         fontSize: font14,
              //                         fontweight: wt600,
              //                         color: whiteFFFF,),
              //                       Text_Widget(text: 'Filled',
              //                         fontSize: font12,
              //                         color: whiteFFFF,),
              //                     ],
              //                   ),
              //                 ),
              //               ],
              //             ),
              //           ),
              //           SizedBox(
              //             child: Row(
              //               children: [
              //                 SizedBox(
              //                     height: height/14.2,
              //                     child: const Image(image: AssetImage('assets/bottleEmpty_Img.png'))),
              //                 sizedBoxWT10,
              //                 SizedBox(
              //                   child: Column(
              //                     crossAxisAlignment: CrossAxisAlignment.start,
              //                     children: [
              //                       Text_Widget(text: '20',
              //                         fontSize: font14,
              //                         fontweight: wt600,
              //                         color: whiteFFFF,),
              //                       Text_Widget(text: 'Empty',
              //                         fontSize: font12,
              //                         color: whiteFFFF,),
              //                     ],
              //                   ),
              //                 ),
              //               ],
              //             ),
              //           ),
              //           SizedBox(
              //             child:Row(
              //               children: [
              //                 SizedBox(
              //                     height: height/14.2,
              //                     child: const Image(image: AssetImage('assets/bottleDamage_Img.png'))),
              //                 sizedBoxWT10,
              //                 SizedBox(
              //                   child: Column(
              //                     crossAxisAlignment: CrossAxisAlignment.start,
              //                     children: [
              //                       Text_Widget(text: '0',
              //                         fontSize: font14,
              //                         fontweight: wt600,
              //                         color: whiteFFFF,),
              //                       Text_Widget(text: 'Damaged',
              //                         fontSize: font12,
              //                         color: whiteFFFF,),
              //                     ],
              //                   ),
              //                 ),
              //               ],
              //             ),
              //           ),
              //         ],
              //       )
              //     ],
              //
              //   ),
              //
              // ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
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
                padding: const EdgeInsets.symmetric(vertical: 10),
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
              SizedBox(
                height: 10,
              ),
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => InventoryScreen()),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.only(left: 15),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: blue8ED0,
                  ),
                  child: Row(
                    children: [
                      Image.asset(
                        'assets/icons/inventory_Icon.png',
                        scale: 2.5,
                      ),
                      sizedBoxWT10,
                      Text_Widget(
                        text: 'Inventory',
                        fontSize: font14,
                        fontweight: wt500,
                        color: whiteFFFF,
                      ),
                      const Spacer(),
                      IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.navigate_next_outlined,
                            color: whiteFFFF, size: 17),
                      ),
                    ],
                  ),
                ),
              ),
              sizedBoxHT20,
            ],
          ),
        ),
      ),
    );
  }
}
