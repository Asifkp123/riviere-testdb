import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/dashboardScreenControllerForStoreManager.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Widgets/AlertBoxes/AlertBox_ClosingCompleted.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../Controllers/store_manager_web_controller.dart';
import '../Stock Transfer/stocktransfer_approved_storeweb.dart';

class RouteBottleStoreweb extends StatelessWidget {
  RouteBottleStoreweb({super.key});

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
      final provider = Provider.of<DashboardScreenProviderForStoreManager>(context);
      var height = MediaQuery.of(context).size.height;
      var width = MediaQuery.of(context).size.width;
      return Consumer<StoreManagerWebProvider>(
        builder: (context1,value,child) {
          List<Map<String, dynamic>> allProducts = [];


          if (value.selectedRoutee?.otherProducts != null &&
              value.selectedRoutee!.otherProducts!.containsKey('items') &&
              value.selectedRoutee!.otherProducts!['items'] is List) {

            allProducts = List<Map<String, dynamic>>.from(
                value.selectedRoutee!.otherProducts!['items']);
          }

          List<Map<String, dynamic>> petBottlesList = allProducts
              .where((item) => item['productCategory'] == 'Pet Bottles')
              .toList();

          List<Map<String, dynamic>> accessoriesList = allProducts
              .where((item) => item['productCategory'] == 'Accessories')
              .toList();


          return Scaffold(
            backgroundColor: whiteFFFF,
            body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
              child: Column(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                    decoration: BoxDecoration(
                        color: whiteFFFF, border: Border.all(color: greyEBEB)),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        InkWell(
                          onTap: () {
                            provider.backToPreviousScreen();
                          },
                          child: Container(
                            height: 30,
                            width: 30,
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: whiteFFFF,
                                boxShadow: [
                                  BoxShadow(
                                    color: Color(
                                        0x14000000), // Equivalent to #00000014 (8% opacity)
                                    offset: Offset(0, 0), // No offset
                                    blurRadius: 16, // Blur radius
                                    spreadRadius: 0, // Spread radius
                                  ),
                                ],
                                border: Border.all(color: greyEBEB)),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.chevron_left,
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(
                          width: width / 50,
                        ),
                        Text_Widget(
                          text: "Route",
                          fontSize: 18,
                          fontweight: FontWeight.w500,
                          color: black1111,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(
                        horizontal: width / 80, vertical: width / 80),
                    height: height,
                    width: width,
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      border: Border.all(color: greyEBEB),
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding:
                                EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                            width: width,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: greyF4F4),
                            child: Text_Widget(
                              text: "Route - ${value.selectedRoutee?.routeNumber ?? ''}",
                              fontSize: width / 90,
                              fontweight: FontWeight.w500,
                              color: black1111,
                            ),
                          ),
                          sizedBoxHT15,
                          Bottlestatus_Web(
                            showDamagedSection: true,
                            title: '5 Gallon Bottles - ${'0'}',
                            filledCount: value.selectedRoutee?.fiveGallonBottle.toString() ?? '0',
                            emptyCount: value.selectedRoutee?.emptyFiveGallonBottle.toString() ?? '0',
                            damagedCount: '200',
                          ),
                          sizedBoxHT15,

                          SizedBox(
                            height: 15,
                          ),
                          Container(
                            decoration:
                                BoxDecoration(border: Border.all(color: greyEBEB)),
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
                                    itemCount: petBottlesList.length,
                                    shrinkWrap: true,
                                    physics: const NeverScrollableScrollPhysics(),
                                    itemBuilder: (BuildContext context, int index) {
                                      final petBottleItem = petBottlesList[index];

                                      return Container(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 10, horizontal: 10),
                                          margin: const EdgeInsets.symmetric(
                                              vertical: 5),
                                          width: width,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(15),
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
                                                    'assets/petBottles/petBottle.png'),
                                              ),
                                              Text_Widget(
                                                text: petBottleItem["productName"] ?? "",
                                                fontSize: font14,
                                              ),
                                              const Spacer(),
                                              Text_Widget(
                                                text: petBottleItem["quantity"] != null
                                                    ? petBottleItem["quantity"].toString()
                                                    : "",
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
                            decoration:
                                BoxDecoration(border: Border.all(color: greyEBEB)),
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
                                      itemCount: accessoriesList.length,
                                      shrinkWrap: true,
                                      physics: const NeverScrollableScrollPhysics(),
                                      itemBuilder: (BuildContext context, int index) {
                                        final  accessories = accessoriesList[index];
                                        final accessoriesItems =
                                        accessoriesData[index];
                                        return Container(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 10, horizontal: 10),
                                            margin: const EdgeInsets.symmetric(
                                                vertical: 5),
                                            width: width,
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(15),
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
                                                      accessoriesItems['image'],
                                                      fit: BoxFit.contain,
                                                    )),
                                                Text_Widget(
                                                  text: accessories['productName']??'',
                                                  fontSize: font14,
                                                ),
                                                const Spacer(),
                                                Text_Widget(
                                                  text: accessories["quantity"] != null
                                                      ? accessories["quantity"].toString()
                                                      : "",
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
                          Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(left: 8, right: 8),
                                child: Image.asset(
                                  'assets/icons/shortege_Icon.png',
                                  scale: 3,
                                ),
                              ),
                              Text_Widget(
                                text: "Shortage",
                                fontSize: width / 90,
                                fontweight: FontWeight.w600,
                                color: black1111,
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 15,
                          ),
                          Container(
                            padding:
                                EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                            width: width / 2.4,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: redD0CA),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 10),
                                  width: width / 8,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                      color: whiteFFFF),
                                  child: Text_Widget(
                                    textAlign: TextAlign.center,
                                    text: "5 Gallon Bottle 3",
                                    fontSize: width / 90,
                                    fontweight: FontWeight.w500,
                                    color: black1111,
                                  ),
                                ),
                                Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 10),
                                  width: width / 8,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                      color: whiteFFFF),
                                  child: Text_Widget(
                                    textAlign: TextAlign.center,
                                    text: "Dispenser 1",
                                    fontSize: width / 90,
                                    fontweight: FontWeight.w500,
                                    color: black1111,
                                  ),
                                ),
                                Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 10),
                                  width: width / 8,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                      color: whiteFFFF),
                                  child: Text_Widget(
                                    textAlign: TextAlign.center,
                                    text: "330 ml 5",
                                    fontSize: width / 90,
                                    fontweight: FontWeight.w500,
                                    color: black1111,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 20,
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: SecondaryButton_Widget(
                                    text: 'Stock Transfer',
                                    height: height / 16,
                                    onPressed: () {}),
                              ),
                              sizedBoxWT15,
                              Expanded(
                                child: PrimaryButton_Widget(
                                    text: 'Daily Closing',
                                    height: height / 16,
                                    onPressed: () {
                                     provider. showDailyClosingPage();
                                      // showDialog(
                                      //   context: context,
                                      //   builder: (BuildContext context) {
                                      //     // return AlertBox_ProcessCompleted();
                                      //     return const AlertBox_ClosingCompleted(fromRouteScreen: true,);
                                      //   },
                                      // );
                                    }),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }
    );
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
      width: width,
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
            mainAxisAlignment: MainAxisAlignment.center,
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
              sizedBoxWT25,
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
              sizedBoxWT25,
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
