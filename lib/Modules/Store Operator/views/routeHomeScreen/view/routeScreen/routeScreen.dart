import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Driver/Provider/Driver_provider.dart';
import 'package:riviere/Modules/Store%20Operator/Provider/DbProviderForStoreOperator.dart';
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

class RoutePendingScreen extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  RoutePendingScreen({
    required this.addedByPhone,
    required this.addedById,
    required this.addedByName,
    super.key,
  });
  @override
  Widget build(BuildContext context) {
    final routeNumber = ModalRoute.of(context)?.settings.arguments as String? ?? "";

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<DbProviderForStoreOperator>(context, listen: false);
      if (!provider.dataInitializedForRoute) {
        provider.getStockTransferForRouteStock(routeNumber);
        provider.setDataInitializedForRoute(true);
      }
    });

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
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


    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
          title: "Route - ${routeNumber}",
          onBackPressed: () {
            Navigator.pop(context);
          },
          height: height / 12.7),
      body: Consumer<DbProviderForStoreOperator>(
          builder: (context2,value,child) {

            List<Map<String, dynamic>> petBottlesLoaded = value.petBottlesLoadingListForRoute;
            List<Map<String, dynamic>> accessoriesLoaded = value.accessoriesLoadingListForRoute;
            List<Map<String, dynamic>> petBottlesUnloaded = value.petBottlesUnloadingListForRoute;
            List<Map<String, dynamic>> accessoriesUnloaded = value.accessoriesUnloadingListForRoute;

            // Loaded gallon bottles data
            // Change this in your widget class
            int loadedFiveGallon = value.stockTransferDataForRoute?.fiveGallonBottle?.abs() ?? 0;
            int loadedEmptyFiveGallon = value.stockTransferDataForRoute?.emptyFiveGallonBottle?.abs() ?? 0;
            int unloadedFiveGallon = value.stockTransferDataForRoute?.unloadedFiveGallonBottle?.abs() ?? 0;
            int unloadedEmptyFiveGallon = value.stockTransferDataForRoute?.unloadedEmptyFiveGallonBottle?.abs() ?? 0;

            // Calculate balances
            int balanceFiveGallon = loadedFiveGallon - unloadedFiveGallon;
            int balanceEmptyFiveGallon = loadedEmptyFiveGallon - unloadedEmptyFiveGallon;


            bool showLoaded = value.showLoadedForRoute;
            bool showUnloaded = value.showUnloadedForRoute;
            bool showBalance = value.showBalanceForRoute;



            return SingleChildScrollView(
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

                    // loaded only section...........
                    if (showLoaded) ...[
                      Consumer<DriverProvider>(
                        builder: (context2,value2,child) {
                          return Bottlestatus_Widget(
                              showDamagedSection: true,
                              title: '5 Gallon Bottles',
                              filledCount: '${loadedFiveGallon.abs()}',
                              emptyCount: '${loadedEmptyFiveGallon.abs()}',
                              damagedCount: '${value.totalDamagedCount}',
                          );
                        }
                      ),

                      sizedBoxHT15,
                      Text_Widget(
                        text: 'Pet Bottles',
                        fontSize: font14,
                        fontweight: wt600,
                      ),
                      petBottlesLoaded.isNotEmpty
                          ? ListView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: petBottlesLoaded.length,
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          final item = petBottlesLoaded[index];
                          return Container(
                            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                            margin: EdgeInsets.symmetric(horizontal: 3, vertical: 8),
                            width: width / 1.1,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: whiteFFFF,
                              border: Border.all(color: Colors.grey.withOpacity(0.2)),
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
                                  child: Image.asset("assets/petBottles/petBottle.png", scale: 3),
                                ),
                                Text_Widget(
                                  text: item["productName"] ?? "",
                                  fontSize: font14,
                                ),
                                const Spacer(),
                                Text_Widget(
                                  text: "${item['quantity'] ?? 0}",
                                  fontSize: font16,
                                  fontweight: wt600,
                                ),
                              ],
                            ),
                          );
                        },
                      )
                          : Container(
                          padding: EdgeInsets.all(10),
                          child: SizedBox()
                      ),
                      Text_Widget(
                        text: 'Accessories',
                        fontSize: font14,
                        fontweight: wt600,
                      ),
                      sizedBoxHT5,
                      Container(
                          child:accessoriesLoaded.isNotEmpty
                              ? ListView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: accessoriesLoaded.length,
                            shrinkWrap: true,
                            itemBuilder: (context, index) {
                              final item = accessoriesLoaded[index];
                              return Container(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 10, horizontal: 10),
                                margin: EdgeInsets.symmetric(
                                    horizontal: 3, vertical: 8),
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
                                          "assets/petBottles/petBottle.png",
                                          scale: 3),
                                    ),
                                    Text_Widget(
                                      text: item["productName"] ?? "",
                                      fontSize: font14,
                                    ),
                                    const Spacer(),
                                    Text_Widget(
                                      text: "${item['quantity'] ?? 0}",
                                      fontSize: font16,
                                      fontweight: wt600,
                                    ),
                                  ],
                                ),
                              );
                            },
                          )
                              :  SizedBox()),],


                    // unloaded only..............
                    if (showUnloaded) ...[
                      Bottlestatus_Widget(
                          showDamagedSection: true,
                          title: '5 Gallon Bottles',
                          filledCount: '$unloadedFiveGallon',
                          emptyCount: '$unloadedEmptyFiveGallon',
                        damagedCount: '${value.totalDamagedCount}',
                      ),

                      sizedBoxHT15,
                      Text_Widget(
                        text: 'Pet Bottles',
                        fontSize: font14,
                        fontweight: wt600,
                      ),

                      // Pet Bottles - Unloaded
                      petBottlesUnloaded.isNotEmpty
                          ? ListView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: petBottlesUnloaded.length,
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          final item = petBottlesUnloaded[index];
                          return Container(
                            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                            margin: EdgeInsets.symmetric(horizontal: 3, vertical: 8),
                            width: width / 1.1,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: whiteFFFF,
                              border: Border.all(color: Colors.grey.withOpacity(0.2)),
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
                                  child: Image.asset("assets/petBottles/petBottle.png", scale: 3),
                                ),
                                Text_Widget(
                                  text: item["productName"] ?? "",
                                  fontSize: font14,
                                ),
                                const Spacer(),
                                Text_Widget(
                                  text: "${item['quantity'] ?? 0}",
                                  fontSize: font16,
                                  fontweight: wt600,
                                ),
                              ],
                            ),
                          );
                        },
                      )
                          : Container(
                          padding: EdgeInsets.all(10),
                          child: SizedBox(),
                      ),

                      sizedBoxHT15,
                      Text_Widget(
                        text: 'Accessories',
                        fontSize: font14,
                        fontweight: wt600,
                      ),

                      // Accessories - Unloaded
                      accessoriesUnloaded.isNotEmpty
                          ? ListView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: accessoriesUnloaded.length,
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          final item = accessoriesUnloaded[index];
                          return Container(
                            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                            margin: EdgeInsets.symmetric(horizontal: 3, vertical: 8),
                            width: width / 1.1,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: whiteFFFF,
                              border: Border.all(color: Colors.grey.withOpacity(0.2)),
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
                                  child: Image.asset("assets/accessories/${item['productName']}.png",
                                      scale: 3,
                                      errorBuilder: (context, error, stackTrace) =>
                                          Image.asset("assets/petBottles/petBottle.png", scale: 3)),
                                ),
                                Text_Widget(
                                  text: item["productName"] ?? "",
                                  fontSize: font14,
                                ),
                                const Spacer(),
                                Text_Widget(
                                  text: "${item['quantity'] ?? 0}",
                                  fontSize: font16,
                                  fontweight: wt600,
                                ),
                              ],
                            ),
                          );
                        },
                      )
                          : Container(
                          padding: EdgeInsets.all(10),
                          child:  SizedBox()
                      ),],


                    // loaded and unloaded means balance.....
                    if (showBalance) ...[
                      Bottlestatus_Widget(
                          showDamagedSection: true,
                          title: '5 Gallon Bottles',
                          filledCount: '$balanceFiveGallon',
                          emptyCount: '$balanceEmptyFiveGallon',
                        damagedCount: '${value.totalDamagedCount}',
                      ),
                      sizedBoxHT15,
                      Text_Widget(
                        text: 'Pet Bottles ',
                        fontSize: font14,
                        fontweight: wt600,
                      ),


                      value.petBottlesBalanceListUIForRoute.isNotEmpty
                          ? ListView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: value.petBottlesBalanceListUIForRoute.length,
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          final item = value.petBottlesBalanceListUIForRoute[index];
                          return Container(
                            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                            margin: EdgeInsets.symmetric(horizontal: 3, vertical: 8),
                            width: width / 1.1,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: whiteFFFF,
                              border: Border.all(color: Colors.grey.withOpacity(0.2)),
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
                                  child: Image.asset("assets/petBottles/petBottle.png", scale: 3),
                                ),
                                Text_Widget(
                                  text: item.productName ?? "",
                                  fontSize: font14,
                                ),
                                const Spacer(),
                                Text_Widget(
                                  text: "${item.quantity ?? 0}",
                                  fontSize: font16,
                                  fontweight: wt600,
                                ),
                              ],
                            ),
                          );
                        },
                      )
                          : Container(
                          padding: EdgeInsets.all(10),
                          child:  SizedBox()
                      ),

                      sizedBoxHT15,
                      Text_Widget(
                        text: 'Accessories',
                        fontSize: font14,
                        fontweight: wt600,
                      ),

                      //  Accessories - Balance........
                      value.accessoriesBalanceListUIForRoute.isNotEmpty
                          ? ListView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: value.accessoriesBalanceListUIForRoute.length,
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          final item = value.accessoriesBalanceListUIForRoute[index];
                          return Container(
                            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                            margin: EdgeInsets.symmetric(horizontal: 3, vertical: 8),
                            width: width / 1.1,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: whiteFFFF,
                              border: Border.all(color: Colors.grey.withOpacity(0.2)),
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
                                  child: Image.asset("assets/accessories/${item.productName}.png",
                                      scale: 3,
                                      errorBuilder: (context, error, stackTrace) =>
                                          Image.asset("assets/petBottles/petBottle.png", scale: 3)),
                                ),
                                Text_Widget(
                                  text: item.productName ?? "",
                                  fontSize: font14,
                                ),
                                const Spacer(),
                                Text_Widget(
                                  text: "${item.quantity ?? 0}",
                                  fontSize: font16,
                                  fontweight: wt600,
                                ),
                              ],
                            ),
                          );
                        },
                      )
                          : Container(
                          padding: EdgeInsets.all(10),
                          child:  SizedBox()
                      ),],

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

                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: SecondaryButton_Widget(
                          text: 'Stock Transfer',
                          width: width / 1.1,
                          height: height / 16,
                          onPressed: () {
                            final provider = Provider.of<DbProviderForStoreOperator>(context, listen: false);
                            provider.resetSelections();
                            provider.selectStaffType("Route");
                            provider.setSelectedRoute(routeNumber);
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => DetailsPageStockTransferForRoute(
                                    addedByName: addedByName,
                                    addedById: addedById,addedByPhone: addedByPhone,routeNumber: routeNumber,
                                  ),
                                )
                            );
                          }),
                    ),
                    value.transferData?['APPROVED_BY'] != null &&
                        value.transferData!['APPROVED_BY'].toString().isNotEmpty
                        ?
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: PrimaryButton_Widget(
                        text: 'Daily Final Closing',
                        width: width / 1.1,
                        height: height / 16,
                        onPressed: () async {
                          final provider = Provider.of<DbProviderForStoreOperator>(context, listen: false);

                          List<Map<String, dynamic>> fiveGallonLoadingList = [];
                          if (loadedFiveGallon > 0) {
                            fiveGallonLoadingList.add({
                              'productName': "Five Gallon Bottle",
                              'quantity': loadedFiveGallon,
                              'transferType': 'LOADED'
                            });
                          }
                          if (loadedEmptyFiveGallon > 0) {
                            fiveGallonLoadingList.add({
                              'productName': "Empty Five Gallon",
                              'quantity': loadedEmptyFiveGallon,
                              'transferType': 'LOADED',
                              'isEmpty': true
                            });
                          }

                          List<Map<String, dynamic>> fiveGallonUnloadingList = [];
                          if (unloadedFiveGallon > 0) {
                            fiveGallonUnloadingList.add({
                              'productName': "Five Gallon Bottle",
                              'quantity': unloadedFiveGallon,
                              'transferType': 'UNLOADED'
                            });
                          }
                          if (unloadedEmptyFiveGallon > 0) {
                            fiveGallonUnloadingList.add({
                              'productName': "Empty Five Gallon",
                              'quantity': unloadedEmptyFiveGallon,
                              'transferType': 'UNLOADED',
                              'isEmpty': true
                            });
                          }


                          List<Map<String, dynamic>> petBottlesLoadedCopy = [];
                          for (var item in petBottlesLoaded) {
                            petBottlesLoadedCopy.add(Map<String, dynamic>.from(item));
                          }

                          List<Map<String, dynamic>> petBottlesUnloadedCopy = [];
                          for (var item in petBottlesUnloaded) {
                            petBottlesUnloadedCopy.add(Map<String, dynamic>.from(item));
                          }

                          List<Map<String, dynamic>> accessoriesLoadedCopy = [];
                          for (var item in accessoriesLoaded) {
                            accessoriesLoadedCopy.add(Map<String, dynamic>.from(item));
                          }

                          List<Map<String, dynamic>> accessoriesUnloadedCopy = [];
                          for (var item in accessoriesUnloaded) {
                            accessoriesUnloadedCopy.add(Map<String, dynamic>.from(item));
                          }


                          provider.updateListsForRoute(
                              fiveGallonLoadingList: fiveGallonLoadingList,
                              fiveGallonUnloadingList: fiveGallonUnloadingList,
                              petBottlesLoadingList: petBottlesLoadedCopy,
                              petBottlesUnloadingList: petBottlesUnloadedCopy,
                              accessoriesLoadingList: accessoriesLoadedCopy,
                              accessoriesUnloadingList: accessoriesUnloadedCopy
                          );


                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => DailyfinalclosingscreenForRoute(
                                  addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,
                                  routeName: routeNumber,
                                ),
                              )
                          );
                        },
                      ),
                    ):SizedBox(),
                    sizedBoxHT20,
                  ],
                ),
              ),
            );
          }
      ),
    );
  }
}

class Bottlestatus_Widget extends StatelessWidget {
  final String title;
  final String filledCount;
  final String emptyCount;
  final String damagedCount;
  final bool? showDamagedSection;
  const Bottlestatus_Widget(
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
            fontSize: font14,
            fontweight: wt600,
          ),
          sizedBoxHT10,
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: SizedBox(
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
                              fontSize: font14,
                              fontweight: wt600,
                              color: whiteFFFF,
                            ),
                            Text_Widget(
                              text: 'Filled',
                              fontSize: font12,
                              color: whiteFFFF,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // SizedBox(width: width/5.56,),
              Expanded(
                child: SizedBox(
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
                              fontSize: font14,
                              fontweight: wt600,
                              color: whiteFFFF,
                            ),
                            Text_Widget(
                              text: 'Empty',
                              fontSize: font12,
                              color: whiteFFFF,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              showDamagedSection == true
                  ? Expanded(
                child: SizedBox(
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
                              fontSize: font14,
                              fontweight: wt600,
                              color: whiteFFFF,
                            ),
                            Text_Widget(
                              text: 'Damaged',
                              fontSize: font12,
                              color: whiteFFFF,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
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

        // Show data when available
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