import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Driver/Provider/Driver_provider.dart';
import 'package:riviere/Modules/Store%20Operator/modals/class.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/dashboardScreenControllerForStoreManager.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Widgets/AlertBoxes/AlertBox_ClosingCompleted.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Store Operator/Provider/DbProviderForStoreOperator.dart';
import '../../../Store Operator/Widgets/specialOrderSection.dart';
import '../../Controllers/store_manager_web_controller.dart';
import '../Stock Transfer/stocktransfer_approved_storeweb.dart';
import '../Stock Transfer/transfer_storeweb.dart';

class RouteDetailsPageSM extends StatelessWidget {
  final String? routeNumber;
  final String? executiveName;
  final String? regionId;

  bool executive = false;

  RouteDetailsPageSM({super.key, this.routeNumber, this.executive = false, this.executiveName,this.regionId}) {
    print("RouteDetailsPageSM created with routeNumber: $routeNumber");
    print("Executive: $executive, ExecutiveName: $executiveName");
  }

  final List<Map<String, dynamic>> petBottlesData = [

    {
      "image": 'assets/petBottles/petBottle.png',

    },
    {
      "image": 'assets/petBottles/petBottle.png',

    },
    {
      "image": 'assets/petBottles/petBottle.png',

    },
    {
      "image": 'assets/petBottles/petBottle.png',

    },
  ];

  final List<Map<String, dynamic>> accessoriesData = [
    {
      "image": 'assets/hot&Cool Dispenser.png',

    },
    {"image": 'assets/bottleRak.png',  },
    {
      "image": 'assets/icons/miniwaterdispenser.png',

    },
    {"image": 'assets/manual pump.png', },
    {
      "image": 'assets/Tissue.png',

      },
    ];

      @override
      Widget build(BuildContext context) {
        final provider = Provider.of<DashboardScreenProviderForStoreManager>(context);
        final value4 = Provider.of<DriverProvider>(context);
        // WidgetsBinding.instance.addPostFrameCallback((_) {
        //
        //   Provider.of<DbProviderForStoreOperator>(context, listen: false)
        //       .getOperatorSpecialOrders(routeNumber!);
        // });
        var height = MediaQuery.of(context).size.height;
        var width = MediaQuery.of(context).size.width;
        return Consumer<StoreManagerWebProvider>(
          builder: (context1,value,child) {

            List<Map<String, dynamic>> petBottlesList = [];
            List<Map<String, dynamic>> accessoriesList = [];
            List<Map<String, dynamic>> othersList = [];


            if (value.selectedRoutee != null && value.selectedRoutee!.otherProducts != null) {

              if (value.selectedRoutee!.otherProducts!.containsKey('items') &&
                  value.selectedRoutee!.otherProducts!['items'] is List) {

                List items = value.selectedRoutee!.otherProducts!['items'];

                for (var product in items) {
                  if (product is Map) {
                    String category = product['productCategory']?.toString() ?? '';

                    if (category == 'Pet Bottles') {
                      petBottlesList.add(Map<String, dynamic>.from(product));
                    } else if (category == 'Accessories') {
                      accessoriesList.add(Map<String, dynamic>.from(product));
                    } else if (category == 'Others') {
                      accessoriesList.add(Map<String, dynamic>.from(product));
                      othersList.add(Map<String, dynamic>.from(product));
                    }
                  }
                }
              }
            }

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
                          text: executive? "Executive":"Route",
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
                              text: executive
                                  ? "Executive - ${executiveName ?? ''}"
                                  : "Route - ${value.selectedRoutee?.routeNumber ?? ''}",
                              fontSize: width / 90,
                              fontweight: FontWeight.w500,
                              color: black1111,
                            ),
                          ),
                          sizedBoxHT15,
                          SpecialOrderRequestForStoreOperator(),
                          Bottlestatus_Web(
                            showDamagedSection: true,
                            title: '5 Gallon Bottles',
                            filledCount: value.selectedRoutee?.fiveGallonBottle?.abs().toString() ?? '0',
                            emptyCount: value.selectedRoutee?.emptyFiveGallonBottle?.abs().toString() ?? '0',
                            damagedCount: '${value4.totalDamagedCount}',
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
                                        final accessories = accessoriesList[index];

                                        String defaultImage ='assets/petBottles/petBottle.png';
                                        String imageAsset = defaultImage;

                                        if (index < accessoriesData.length) {
                                          imageAsset = accessoriesData[index]['image'] ?? defaultImage;
                                        }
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
                                                      imageAsset,
                                                      fit: BoxFit.contain,
                                                    )
                                                ),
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
                          if (othersList.isNotEmpty) ...[
                            Padding(
                              padding: const EdgeInsets.all(5),
                              child: Text_Widget(
                                text: 'Others',
                                color: black1111,
                                fontweight: FontWeight.w600,
                                fontSize: font14,
                              ),
                            ),
                            ListView.builder(
                                itemCount: othersList.length,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder: (BuildContext context, int index) {
                                  final others = othersList[index];

                                  String defaultImage ='assets/petBottles/petBottle.png';
                                  String imageAsset = defaultImage;

                                  if (index < accessoriesData.length) {
                                    imageAsset = accessoriesData[index]['image'] ?? defaultImage;
                                  }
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
                                            text: others['productName']??'',
                                            fontSize: font14,
                                          ),
                                          const Spacer(),
                                          Text_Widget(
                                            text: others["quantity"] != null
                                                ? others["quantity"].toString()
                                                : "",
                                            fontSize: font16,
                                            fontweight: wt600,
                                          )
                                        ],
                                      ));
                                }),
                          ],
                          SizedBox(
                            height: 15,
                          ),
                          Row(
                            children: [
                              Image.asset("assets/icons/shortege_Icon.png", scale: 2),
                              SizedBox(
                                width: 4,
                              ),
                              Text_Widget(
                                text: "Shortage",
                                fontSize: 14,
                                color: black0000,
                                fontweight: FontWeight.w500,
                              )
                            ],
                          ),
                          SizedBox(
                            height: 16,
                          ),
                          Provider.of<DbProviderForStoreOperator>(context).shortageItems.isEmpty
                              ? Text_Widget(
                            text: "No shortage items available",
                            fontSize: 14,
                            color: Colors.grey,
                            fontweight: FontWeight.w400,
                          )
                              : Wrap(
                            spacing: 5,
                            runSpacing: 5,
                            children: Provider.of<DriverProvider>(context).shortageItems.map((item) {
                              return Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  color: Color.fromARGB(255, 255, 232, 229),
                                ),
                                child: Text_Widget(
                                  text: "${item['name']} : ${item['count']}",
                                  fontSize: 14,
                                  color: Colors.black,
                                  fontweight: FontWeight.w500,
                                ),
                              );
                            }).toList(),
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
                                    onPressed: () {
                                      final providerrr = Provider.of<StoreManagerWebProvider>(context, listen: false);
                                      print("Stock Transfer button clicked");
                                      print("Route Number passed: $routeNumber");
                                      print("Executive Name passed: $executiveName");
                                      print("Executive flag: $executive");

                                      executive == true? providerrr.selectStaffType("Sales Executive"):
                                     providerrr.selectStaffType("Route");
                                      executive == true?
                                      providerrr.setSelectedRouteee(StockTransferClass(id: routeNumber)):
                                      providerrr.setSelectedRouteee(StockTransferClass(id: executiveName));
                                      //callNext(TransferStoreWeb(routeVisible: true,), context);
                                       provider.showTransferStatusScreenForRoute(executive: true);
                                    }
                                    ),
                              ),
                              sizedBoxWT15,
                              Expanded(
                                child: PrimaryButton_Widget(
                                    text: 'Daily Closing',
                                    height: height / 16,
                                    onPressed: () {
                                     provider. showDailyClosingPage(executive: provider.isExecutive,regionId: regionId);
                                     provider.fetchDailyFinalClosingCountsStoreManager(routeNumber: routeNumber!);
                                     provider.fetchDailyFinalProductsDetailsStoreManager(routeNumber: routeNumber!);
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




class SpecialOrderRequestForStoreOperator extends StatelessWidget {
  const SpecialOrderRequestForStoreOperator(
      {super.key, this.backgroundColor, this.itemBackgroundColor});
  final Color? backgroundColor;
  final Color? itemBackgroundColor;

  @override
  Widget build(BuildContext context) {
    return Consumer<DbProviderForStoreOperator>(
      builder: (context, provider, child) {
        // Show loading indicator while fetching data
        if (provider.isLoadingSpecialOrders) {
          return Column(
            children: [
              Row(
                children: [
                  Image.asset(
                    'assets/icons/specialOrderRequestIcon2.png',
                    scale: 4,
                  ),
                  sizedBoxWT3,
                  Text_Widget(
                    text: "Special Order Request",
                    fontSize: 14,
                    fontweight: wt600,
                  )
                ],
              ),
              sizedBoxHT10,
              Center(child: CircularProgressIndicator()),
            ],
          );
        }

        // Show message when no data is available
        if (provider.specialOrderItems.isEmpty) {
          return Column(
            children: [
              Row(
                children: [
                  Image.asset(
                    'assets/icons/specialOrderRequestIcon2.png',
                    scale: 4,
                  ),
                  sizedBoxWT3,
                  Text_Widget(
                    text: "Special Order Request",
                    fontSize: 14,
                    fontweight: wt600,
                  )
                ],
              ),
              sizedBoxHT10,
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                margin: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: backgroundColor ?? greenFFBA,
                ),
                child: Center(
                  child: Text_Widget(
                    text: "No special orders for this route",
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          );
        }


        return Column(
          children: [
            Row(
              children: [
                Image.asset(
                  'assets/icons/specialOrderRequestIcon2.png',
                  scale: 4,
                ),
                sizedBoxWT3,
                Text_Widget(
                  text: "Special Order Request",
                  fontSize: 14,
                  fontweight: wt600,
                )
              ],
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              margin: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: backgroundColor ?? greenFFBA,
              ),
              child: provider.specialOrderItems.isEmpty
                  ? Center(
                child: Text_Widget(
                  text: "No special orders found",
                  fontSize: 14,
                ),
              )
                  : Wrap(
                spacing: 6.5,
                children: provider.specialOrderItems.map((item) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 5),
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                      decoration: BoxDecoration(
                        color: itemBackgroundColor ?? whiteFFFF,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image.asset(
                            item["icons"],
                            scale: 6,
                          ),
                          Text_Widget(
                            fontSize: font14,
                            text: '  ${item["label"]} : ${item["count"]}',
                            fontweight: wt500,
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        );
      },
    );
  }
}