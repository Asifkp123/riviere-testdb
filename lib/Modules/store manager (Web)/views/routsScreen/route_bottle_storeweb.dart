import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Driver/Provider/Driver_provider.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/dashboardScreenControllerForStoreManager.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Store Operator/Provider/DbProviderForStoreOperator.dart';
import '../../Controllers/store_manager_web_controller.dart';

class RouteDetailsPageSM extends StatelessWidget {
  final String? routeNumber;
  final String? executiveName;
  final String? regionId;
  final String? executiveId;
  final String? routeId;
  bool executive = false;

  RouteDetailsPageSM({super.key, this.routeNumber, this.executive = false, this.executiveName,this.regionId,this.executiveId,this.routeId}) {
    // print("RouteDetailsPageSM created with routeNumber: $routeNumber");
    print("Executive: $executive, ExecutiveName: $executiveName, ExecutiveId: $executiveId");
    print("route: $routeNumber");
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
                          if (!executive) SpecialOrderRequestForStoreOperator(),
                          Bottlestatus_Web(
                            showDamagedSection: true,
                            title: '5 Gallon Bottles',
                            filledCount: value.totalFilledCount.toString(),
                            emptyCount: value.totalEmptyCountt.toString(),
                            damagedCount: '${value.finalDamagedCount}',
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
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount: value.petBottleStockList.length,
                                  shrinkWrap: true,
                                  itemBuilder: (BuildContext context, int index) {
                                    final petBottle = value.petBottleStockList[index];
                                    return Container(
                                      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                                      margin: EdgeInsets.symmetric(horizontal: 3, vertical: 8),
                                      width: width / 1.1,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(15),
                                        color: whiteFFFF,
                                      ),
                                      child: Row(
                                        children: [
                                          Container(
                                            height: 50,
                                            width: 50,
                                            margin: EdgeInsets.only(right: 10),
                                            padding: EdgeInsets.all(3),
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
                                            child: petBottle.productImage.isNotEmpty
                                                ? Image.network(
                                              'https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${petBottle.productImage}',
                                              scale: 3,
                                              errorBuilder: (context, error, stackTrace) {
                                                print("Image Load Error for ${petBottle.name}: $error");
                                                return Image.asset(
                                                  'assets/petBottles/petBottle.png',
                                                  scale: 3,
                                                );
                                              },
                                            )
                                                : Image.asset(
                                              'assets/petBottles/petBottle.png',
                                              scale: 3,
                                            ),
                                          ),

                                          Text_Widget(
                                            text:'${ value.petBottleStockList[index].name}',
                                            fontSize: font15,
                                            fontweight: wt600,
                                          ),
                                          const Spacer(),
                                          Text_Widget(
                                            text:'${ value.petBottleStockList[index].stock}',
                                            fontSize: font15,
                                            fontweight: wt600,
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                ),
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
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount: value.accessoryStockList.length,
                                  shrinkWrap: true,
                                  itemBuilder: (BuildContext context, int index) {
                                       final accessory = value.accessoryStockList[index];
                                    return Container(
                                      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                                      margin: EdgeInsets.symmetric(horizontal: 3, vertical: 8),
                                      width: width / 1.1,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(15),
                                        color: whiteFFFF,
                                      ),
                                      child: Row(
                                        children: [
                                          Container(
                                            height: 50,
                                            width: 50,
                                            margin: EdgeInsets.only(right: 10),
                                            padding: EdgeInsets.all(3),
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
                                            child: accessory.productImage.isNotEmpty
                                                ? Image.network(
                                              'https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${accessory.productImage}',
                                              scale: 3,
                                              errorBuilder: (context, error, stackTrace) {
                                                print("Image Load Error for ${accessory.name}: $error");
                                                return Image.asset(
                                                  'assets/petBottles/petBottle.png',
                                                  scale: 3,
                                                );
                                              },
                                            )
                                                : Image.asset(
                                              'assets/petBottles/petBottle.png',
                                              scale: 3,
                                            ),
                                          ),
                                          Text_Widget(
                                            text:'${ value.accessoryStockList[index].name}',
                                            fontSize: font15,
                                            fontweight: wt600,
                                          ),
                                          const Spacer(),
                                          Text_Widget(
                                            text:'${ value.accessoryStockList[index].stock}',
                                            fontSize: font15,
                                            fontweight: wt600,
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                ),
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
                              text: 'Others',
                              color: black1111,
                              fontweight: FontWeight.w600,
                              fontSize: font14,
                            ),
                          ),
                          ListView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: value.otherStockList.length,
                            shrinkWrap: true,
                            itemBuilder: (BuildContext context, int index) {
                              final other = value.otherStockList[index];
                              return Container(
                                padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                                margin: EdgeInsets.symmetric(horizontal: 3, vertical: 8),
                                width: width / 1.1,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  color: whiteFFFF,
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      height: 50,
                                      width: 50,
                                      margin: EdgeInsets.only(right: 10),
                                      padding: EdgeInsets.all(3),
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
                                      child: other.productImage.isNotEmpty
                                          ? Image.network(
                                        'https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${other.productImage}',
                                        scale: 3,
                                        errorBuilder: (context, error, stackTrace) {
                                          print("Image Load Error for ${other.name}: $error");
                                          return Image.asset(
                                            'assets/petBottles/petBottle.png',
                                            scale: 3,
                                          );
                                        },
                                      )
                                          : Image.asset(
                                        'assets/petBottles/petBottle.png',
                                        scale: 3,
                                      ),
                                    ),
                                    Text_Widget(
                                      text: value.otherStockList[index].name,
                                      fontSize: font15,
                                      fontweight: wt600,
                                    ),
                                    const Spacer(),
                                    Text_Widget(
                                      text:'${ value.otherStockList[index].stock}',
                                      fontSize: font15,
                                      fontweight: wt600,
                                    ),

                                  ],
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),


                          sizedBoxHT10, Provider.of<DbProviderForStoreOperator>(context).shortageItems.isEmpty?
                          SizedBox():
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
                          Provider.of<DbProviderForStoreOperator>(context).shortageItems.isEmpty?
                          SizedBox():
                          Text_Widget(
                            text: "Shortage Items ",
                            fontSize: 15,
                            color: Colors.black,
                            fontweight: FontWeight.w500,
                          ),
                          sizedBoxHT10,
                          Provider.of<DbProviderForStoreOperator>(context).shortageItems.isEmpty
                              ? SizedBox()
                              : Wrap(
                            spacing: 5,
                            runSpacing: 5,
                            children: Provider.of<DbProviderForStoreOperator>(context)
                                .shortageItems
                                .map((item) {
                              return Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 5),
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
                                child:
                                // SecondaryButton_Widget(
                                //     text: 'Stock Transfer',
                                //     height: height / 16,
                                //     onPressed: () {
                                //       final providerrr = Provider.of<StoreManagerWebProvider>(context, listen: false);
                                //       print("Stock Transfer button clicked");
                                //       print("Route Number passed: $routeNumber");
                                //       print("Executive Name passed: $executiveName");
                                //       print("Executive flag: $executive");
                                //
                                //       executive == true? providerrr.selectStaffType("Sales Executive"):
                                //      providerrr.selectStaffType("Route");
                                //       executive == true?
                                //       providerrr.setSelectedRouteee(StockTransferClass(id: routeNumber)):
                                //       providerrr.setSelectedRouteee(StockTransferClass(id: executiveName));
                                //        provider.showTransferStatusScreenForRoute(executive: true, routeNumber: routeNumber, executiveName: executiveName,);
                                //     }
                                //     ),
                                SecondaryButton_Widget(
                                    text: 'Stock Transfer',
                                    height: height / 16,
                                    onPressed: () {
                                      final providerrr = Provider.of<StoreManagerWebProvider>(context, listen: false);
                                      print("Stock Transfer button clicked");
                                      print("Route Number passed: $routeNumber");
                                      print("Executive Name passed: $executiveName");
                                      print("Executive flag: $executive");

                                      if (executive == true) {
                                        // Executive case
                                        providerrr.selectStaffType("Sales Executive");
                                        providerrr.selectExecutive(executiveName ?? "");
                                        provider.showTransferStatusScreenForRoute(
                                          executive: true,
                                          routeNumber: routeNumber,
                                          executiveName: executiveName,

                                        );
                                      } else {
                                        // Route case
                                        providerrr.selectStaffType("Route");
                                        providerrr.selectType(routeNumber ?? "");
                                        providerrr.setSelectedRouteId(routeId ?? "");
                                        providerrr.selectedRouteForCurrentReport = routeNumber;
                                        provider.showTransferStatusScreenForRoute(
                                          executive: false,
                                          routeNumber: routeNumber,
                                          executiveName: executiveName,
                                          routeId: routeId
                                        );
                                      }
                                    }
                                ),
                              ),
                              // sizedBoxWT15,
                              // Expanded(
                              //   child: PrimaryButton_Widget(
                              //       text: 'Daily Closing',
                              //       height: height / 16,
                              //       onPressed: () {
                              //         final storeOpe = Provider.of<DbProviderForStoreOperator>(context, listen: false);
                              //         print("cliked................");
                              //        // provider. showDailyClosingPage(executive: executive,regionId: regionId,route: routeNumber, executiveName: executiveName,);
                              //
                              //         if (executive) {
                              //           provider.fetchDailyFinalClosingCountsExecutive(executive: executiveId??'');
                              //           provider.fetchAllStockTransferDataExe(executiveId: executiveId??'',);
                              //           provider. showDailyClosingPage(executive: executive,regionId: regionId,route: routeNumber, executiveName: executiveName,executiveId: executiveId);
                              //         } else {
                              //           provider.fetchDailyFinalClosingCountsStoreManager(routeNumber: routeNumber??'');
                              //           provider.fetchAllStockTransferData(routeNumber: routeNumber??'');
                              //           provider. showDailyClosingPage(
                              //             executive: executive = false,
                              //             regionId: regionId,
                              //             route: routeNumber,
                              //             executiveName: executiveName,
                              //             executiveId: executiveId,
                              //             passRouteId: routeId,
                              //           );
                              //         }
                              //
                              //
                              //       }),
                              // ),
                              sizedBoxWT15,
                              Expanded(
                                child: PrimaryButton_Widget(
                                  text: 'Daily Closing',
                                  height: height / 16,
                                  onPressed: () async {
                                    final storeOpe = Provider.of<DbProviderForStoreOperator>(context, listen: false);
                                    print("clicked................");
                                    String checkId = executive ? (executiveId ?? '') : (routeId ?? routeNumber ?? '');

                                    if (checkId.isEmpty) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(content: Text('Invalid ID')),
                                      );
                                      return;
                                    }

                                    // Show loader
                                    showDialog(
                                      context: context,
                                      barrierDismissible: false,
                                      builder: (context) => Center(child: CircularProgressIndicator()),
                                    );

                                    try {
                                      List<Map<String, dynamic>> productsWithStock = await provider.checkRouteStockWithDetails(
                                        checkId,
                                        isExecutive: executive,
                                      );

                                      Navigator.of(context).pop();

                                      // if (productsWithStock.isNotEmpty) {
                                      //   showStockAlertDialog(context, productsWithStock);
                                      // } else {
                                        if (executive) {
                                          provider.fetchDailyFinalClosingCountsExecutive(executive: executiveId ?? '');
                                          provider.fetchAllStockTransferDataExe(executiveId: executiveId ?? '');
                                          provider.showDailyClosingPage(
                                            executive: executive,
                                            regionId: regionId,
                                            route: routeNumber,
                                            executiveName: executiveName,
                                            executiveId: executiveId,
                                          );
                                        } else {
                                          provider.fetchDailyFinalClosingCountsStoreManager(routeNumber: routeNumber ?? '');
                                          provider.fetchAllStockTransferData(routeNumber: routeNumber ?? '');
                                          provider.showDailyClosingPage(
                                            executive: false,
                                            regionId: regionId,
                                            route: routeNumber,
                                            executiveName: executiveName,
                                            executiveId: executiveId,
                                            passRouteId: routeId,
                                          );
                                        }
                                      // }
                                    } catch (e) {
                                      Navigator.of(context).pop();
                                      print("Error checking stock: $e");
                                    }
                                  },
                                ),
                              ),
                            ],
                          ),
                    ]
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
void showStockAlertDialog(BuildContext context, List<Map<String, dynamic>> productsWithStock) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(
        'Stock Available',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Please unload the following products before daily closing:',
              style: TextStyle(fontSize: 14),
            ),
            SizedBox(height: 16),
            ...productsWithStock.map((product) => Padding(
              padding: const EdgeInsets.only(bottom: 12.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.inventory_2, size: 20, color: Colors.orange),
                  SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          product['name'],
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Available Stock: ${product['available']}',
                          style: TextStyle(
                            color: Colors.red,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            )).toList(),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text('OK'),
        ),
      ],
    ),
  );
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
        if (provider.isLoadingSpecialOrders) {
          return Column(
            children: [
              provider.specialOrderItems.isEmpty?SizedBox():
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

        if (provider.specialOrderItems.isEmpty) {
          // Show nothing when no data
          return SizedBox();
        } else {
          // Show actual data when available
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
              // Display special order items
              ...provider.specialOrderItems.map((item) {
                return Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  margin: const EdgeInsets.symmetric(vertical: 4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: itemBackgroundColor ?? backgroundColor ?? greenFFBA,
                  ),
                  child: Row(
                    children: [
                      // Image.asset(
                      //   item['icons'] ?? 'assets/manual pump.png',
                      //   scale: 4,
                      // ),
                      sizedBoxWT3,
                      Expanded(
                        child: Text_Widget(
                          text: item['label'] ?? '',
                          fontSize: 14,
                        ),
                      ),
                      Text_Widget(
                        text: "Qty: ${item['count']}",
                        fontSize: 14,
                        fontweight: wt600,
                      ),
                    ],
                  ),
                );
              }).toList(),
            ],
          );
        }
      },
    );
  }
}