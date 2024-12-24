import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/dashboardScreenControllerForStoreManager.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

class CurrentStatusStoremanager extends StatelessWidget {
  CurrentStatusStoremanager({super.key});

  final List<Map<String, dynamic>> petBottlesData = [
    {
      "image": 'assets/petBottles/petBottle.png',
      "text": '220 ml x 1 Carton',
      "count": '80'
    },
    {
      "image": 'assets/petBottles/petBottle.png',
      "text": '330 ml x 24 Pcs',
      "count": '60'
    },
    {
      "image": 'assets/petBottles/petBottle.png',
      "text": '500 ml x 24 Pcs',
      "count": '40'
    },
    {
      "image": 'assets/petBottles/petBottle.png',
      "text": '1.5 Ltr x 12 Pcs',
      "count": '40'
    },
  ];

  final List<Map<String, dynamic>> accessoriesData = [
    {
      "image": 'assets/hot&Cool Dispenser.png',
      "text": 'Hot & Cool Dispenser',
      "count": '350'
    },
    {"image": 'assets/bottleRak.png', "text": 'Bottle Rak', "count": '20'},
    {
      "image": 'assets/icons/miniwaterdispenser.png',
      "text": 'Mini Water Dispenser',
      "count": '30'
    },
    {"image": 'assets/manual pump.png', "text": 'Manual Pump', "count": '15'},
    {
      "image": 'assets/Tissue.png',
      "text": 'Tissue 1*5 150 double ply',
      "count": '9'
    },
  ];

  @override
  Widget build(BuildContext context) {
    final provider =
        Provider.of<DashboardScreenControllerForStoreManager>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
        backgroundColor: whiteFFFF,
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            child: Column(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(
                      horizontal: width / 80, vertical: width / 80),
                  height: height,
                  width: width,
                  decoration: BoxDecoration(
                    border: Border.all(color: greyEBEB),
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        ConstrainedBox(
                          constraints: BoxConstraints(
                              maxWidth:
                                  width), // Use width here to provide finite constraints
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Bottlestatus_Web(
                                  showDamagedSection: true,
                                  title: '5 Gallon Bottles - 50',
                                  filledCount: '5000',
                                  emptyCount: '2000',
                                  damagedCount: '200',
                                ),
                              ),
                              sizedBoxWT15,
                              Expanded(
                                child: Padding(
                                  padding: EdgeInsets.only(bottom: height / 18),
                                  child: InkWell(
                                    onTap: () {
                                      provider.showMinimumOrderScreen();
                                    },
                                    child: Container(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: width / 80),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(12),
                                        color: blueF3FF,
                                      ),
                                      child: Row(
                                        // Ensure Row wraps its content
                                        children: [
                                          const Image(
                                            image: AssetImage(
                                                'assets/icons/order2.png'),
                                            width: 20,
                                            color: blue3F9D,
                                          ),
                                          sizedBoxWT10,
                                          Text_Widget(
                                            text: "Minimum Order Quantity",
                                            color: blue3F9D,
                                            fontSize: font14,
                                          ),
                                          Spacer(),
                                          IconButton(
                                            onPressed: () {
                                              provider.showMinimumOrderScreen();
                                            },
                                            icon: const Icon(
                                              Icons.navigate_next_outlined,
                                              color: blue3F9D,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 15,
                        ),
                        Container(
                            padding: const EdgeInsets.symmetric(
                                vertical: 10, horizontal: 10),
                            margin: const EdgeInsets.symmetric(vertical: 5),
                            width: width,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                color: whiteFFFF,
                                border: Border.all(color: greyEBEB)),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text_Widget(
                                  text: 'Five Gallon Bottle',
                                  color: black1111,
                                  fontweight: FontWeight.w600,
                                  fontSize: font14,
                                ),
                                SizedBox(
                                  height: 5,
                                ),
                                Row(
                                  children: [
                                    Container(
                                      height: height / 19,
                                      width: 50,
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
                                        image:
                                            AssetImage('assets/bottle_Img.png'),
                                        fit: BoxFit.contain,
                                      ),
                                    ),
                                    Text_Widget(
                                      text: 'Five Gallon Bottle',
                                      fontSize: font14,
                                    ),
                                    const Spacer(),
                                    Text_Widget(
                                      text: '1000',
                                      fontSize: font16,
                                      fontweight: wt600,
                                    )
                                  ],
                                ),
                              ],
                            )),
                        SizedBox(
                          height: 15,
                        ),
                        Container(
                          decoration: BoxDecoration(
                              border: Border.all(color: greyEBEB)),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(5),
                                child: Text_Widget(
                                  text: 'Pet Bottles',
                                  color: black1111,
                                  fontweight: FontWeight.w600,
                                  fontSize: font14,
                                ),
                              ),
                              ListView.builder(
                                  itemCount: petBottlesData.length,
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemBuilder:
                                      (BuildContext context, int index) {
                                    final petBottleItems =
                                        petBottlesData[index];

                                    return Container(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 10, horizontal: 10),
                                        margin: const EdgeInsets.symmetric(
                                            vertical: 5),
                                        width: width,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(15),
                                          color: whiteFFFF,
                                        ),
                                        child: Row(
                                          children: [
                                            Container(
                                              height: height / 19,
                                              width: 50,
                                              margin: const EdgeInsets.only(
                                                  right: 10),
                                              padding: const EdgeInsets.all(6),
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                                boxShadow: const [
                                                  BoxShadow(
                                                    color: grey0D0D,
                                                    blurRadius: 1,
                                                    spreadRadius: 1,
                                                  ),
                                                ],
                                                color: whiteFFFF,
                                              ),
                                              child: Image.asset(
                                                  petBottleItems['image']),
                                            ),
                                            Text_Widget(
                                              text: petBottleItems['text'],
                                              fontSize: font14,
                                            ),
                                            const Spacer(),
                                            Text_Widget(
                                              text: petBottleItems['count'],
                                              fontSize: font16,
                                              fontweight: wt600,
                                            )
                                          ],
                                        ));
                                  }),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 15,
                        ),
                        Container(
                          decoration: BoxDecoration(
                              border: Border.all(color: greyEBEB)),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(5),
                                child: Text_Widget(
                                  text: 'Accessories',
                                  color: black1111,
                                  fontweight: FontWeight.w600,
                                  fontSize: font14,
                                ),
                              ),
                              ListView.builder(
                                  itemCount: accessoriesData.length,
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemBuilder:
                                      (BuildContext context, int index) {
                                    final accessoriesItems =
                                        accessoriesData[index];
                                    return Container(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 10, horizontal: 10),
                                        margin: const EdgeInsets.symmetric(
                                            vertical: 5),
                                        width: width,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(15),
                                          color: whiteFFFF,
                                        ),
                                        child: Row(
                                          children: [
                                            Container(
                                                height: height / 19,
                                                width: 50,
                                                margin: const EdgeInsets.only(
                                                    right: 10),
                                                padding:
                                                    const EdgeInsets.all(6),
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                  boxShadow: const [
                                                    BoxShadow(
                                                      color: grey0D0D,
                                                      blurRadius: 1,
                                                      spreadRadius: 1,
                                                    ),
                                                  ],
                                                  color: whiteFFFF,
                                                ),
                                                child: Image.asset(
                                                  accessoriesItems['image'],
                                                  fit: BoxFit.contain,
                                                )),
                                            Text_Widget(
                                              text: accessoriesItems['text'],
                                              fontSize: font14,
                                            ),
                                            const Spacer(),
                                            Text_Widget(
                                              text: accessoriesItems['count'],
                                              fontSize: font16,
                                              fontweight: wt600,
                                            )
                                          ],
                                        ));
                                  }),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        ));
  }
}

class Bottlestatus_Web extends StatelessWidget {
  final String title;
  final String filledCount;
  final String emptyCount;
  final String damagedCount;
  final bool? showDamagedSection;
  const Bottlestatus_Web(
      {super.key,
      required this.title,
      required this.filledCount,
      required this.emptyCount,
      required this.damagedCount,
      this.showDamagedSection});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Container(
      width: width / 2,
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 10),
      //margin: const EdgeInsets.symmetric(horizontal: 16,),
      decoration: BoxDecoration(
          color: blue4E9E,
          borderRadius: BorderRadius.circular(17),
          image: const DecorationImage(
            image: AssetImage('assets/bottleStatusBG_Img.png'),
            fit: BoxFit.cover,
          )),
      child: Column(
        children: [
          Text_Widget(
            text: title,
            color: whiteFFFF,
            fontSize: width / 80,
            fontweight: wt600,
          ),
          sizedBoxHT10,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              SizedBox(
                child: Row(
                  children: [
                    SizedBox(
                        height: height / 14.2,
                        child: const Image(
                            image: AssetImage('assets/bottleFilled_Img.png'))),
                    sizedBoxWT10,
                    SizedBox(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text_Widget(
                            text: filledCount,
                            fontSize: width / 90,
                            fontweight: wt600,
                            color: whiteFFFF,
                          ),
                          Text_Widget(
                            text: 'Filled',
                            fontSize: width / 100,
                            color: whiteFFFF,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                child: Row(
                  children: [
                    SizedBox(
                        height: height / 16,
                        child: const Image(
                            image: AssetImage('assets/bottleEmpty_Img.png'))),
                    sizedBoxWT10,
                    SizedBox(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text_Widget(
                            text: emptyCount,
                            fontSize: width / 90,
                            fontweight: wt600,
                            color: whiteFFFF,
                          ),
                          Text_Widget(
                            text: 'Empty',
                            fontSize: width / 100,
                            color: whiteFFFF,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              showDamagedSection == true
                  ? SizedBox(
                      child: Row(
                        children: [
                          SizedBox(
                              height: height / 14.2,
                              child: const Image(
                                  image: AssetImage(
                                      'assets/bottleDamage_Img.png'))),
                          sizedBoxWT10,
                          SizedBox(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text_Widget(
                                  text: damagedCount,
                                  fontSize: width / 90,
                                  fontweight: wt600,
                                  color: whiteFFFF,
                                ),
                                Text_Widget(
                                  text: 'Damaged',
                                  fontSize: width / 100,
                                  color: whiteFFFF,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    )
                  : SizedBox()
            ],
          )
        ],
      ),
    );
  }
}
