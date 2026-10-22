import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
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
import '../../../../modals/class.dart';

class RoutePendingScreen extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String regionId;
  String routeid;
  RoutePendingScreen({
    required this.addedByPhone,
    required this.addedById,
    required this.addedByName,
    required this.regionId,
    required this.routeid,
    super.key,
  });
  @override
  Widget build(BuildContext context) {
    final routeNumber = ModalRoute.of(context)?.settings.arguments as String? ?? "";
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    List<String> PetBottlesImages = [
      "assets/petBottles/petBottle.png",
      "assets/petBottles/petBottle.png",
      "assets/petBottles/petBottle.png",
      "assets/petBottles/petBottle.png",
    ];
    List<double> scales = [
      3,
      2.6,
      2.3,
      1,
    ];
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
          title: "Route - ${routeNumber}",
          onBackPressed: () {
            Navigator.pop(context);
          },
          height: height / 12.7),
      body: SafeArea(
        child: Consumer<DbProviderForStoreOperator>(
            builder: (context2, value, child) {
          DriverStock? driverStock = value.currentDriverStock;
          List<Map<String, dynamic>> petBottlesLoaded =
              value.petBottlesLoadingListForRoute;
          List<Map<String, dynamic>> accessoriesLoaded =
              value.accessoriesLoadingListForRoute;
          List<Map<String, dynamic>> petBottlesUnloaded =
              value.petBottlesUnloadingListForRoute;
          List<Map<String, dynamic>> accessoriesUnloaded =
              value.accessoriesUnloadingListForRoute;
        
          int loadedFiveGallon =
              value.stockTransferDataForRoute?.fiveGallonBottle?.abs() ?? 0;
          int loadedEmptyFiveGallon =
              value.stockTransferDataForRoute?.emptyFiveGallonBottle?.abs() ?? 0;
          int unloadedFiveGallon =
              value.stockTransferDataForRoute?.unloadedFiveGallonBottle?.abs() ??
                  0;
          int unloadedEmptyFiveGallon = value
                  .stockTransferDataForRoute?.unloadedEmptyFiveGallonBottle
                  ?.abs() ??
              0;
        
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Consumer<DbProviderForStoreOperator>(
                      builder: (context1, value1, child) {
                    return Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 10),
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: whiteFFFF,
                      ),
                      child: ListView.builder(
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: value1.staffList.length,
                          shrinkWrap: true,
                          itemBuilder: (BuildContext context, int index) {
                            var staff = value1.staffList[index];
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Image.asset(
                                      staff.role == "Driver"
                                          ? "assets/icons/driverNew.png"
                                          : "assets/icons/storeOperators.png",
                                      scale: 4,
                                    ),
                                    Expanded(
                                      child: SingleChildScrollView(
                                        scrollDirection: Axis.horizontal,
                                        child: Text_Widget(
                                          text: staff.name,
                                          fontSize: font14,
                                          fontweight: wt600,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                sizedBoxHT10,
                                Row(
                                  children: [
                                    Icon(Icons.phone_outlined, size: 15),
                                    Text_Widget(
                                      text: staff.phone,
                                      fontSize: font14,
                                      fontweight: wt600,
                                    ),
                                  ],
                                ),
                                sizedBoxHT5,
                                Divider(), //sizedBoxHT5,
                              ],
                            );
                          }),
                    );
                  }),
                  sizedBoxHT10,
                  Container(
                    height: 108,
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                        vertical: 14, horizontal: 26),
                    // margin: const EdgeInsets.symmetric(
                    //   horizontal: 16,
                    // ),
                    decoration: BoxDecoration(
                        color: blue4E9E,
                        borderRadius: BorderRadius.circular(17),
                        image: const DecorationImage(
                          image:
                          AssetImage('assets/bottleStatusBG_Img.png'),
                          fit: BoxFit.cover,
                        )),
                    child: Column(
                      children: [
                        FittedBox(
                          child: Text_Widget(
                            text: '5 Gallon Bottles ',
                            color: whiteFFFF,
                            fontSize: font14,
                            fontweight: wt600,
                          ),
                        ),
                        sizedBoxHT10,
                        SizedBox(
                          height: 50,
                          child: Row(
                            children: [
                              Expanded(
                                child: Row(
                                  children: [
                                    SizedBox(
                                        height: 50,
                                        child: const Image(
                                            image: AssetImage(
                                                'assets/bottleFilled_Img.png'))),
                                    sizedBoxWT10,
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment:
                                        MainAxisAlignment.center,
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          FittedBox(
                                            child: Text_Widget(
                                               text: '${value.totalFilledCount}',
                                              fontSize: font14,
                                              fontweight: wt600,
                                              color: whiteFFFF,
                                            ),
                                          ),
                                          FittedBox(
                                            child: Text_Widget(
                                              text: "Filled",
                                              fontSize: font12,
                                              color: whiteFFFF,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Expanded(
                                child: Row(
                                  children: [
                                    SizedBox(
                                        height: 50,
                                        child: const Image(
                                            image: AssetImage(
                                                'assets/bottleEmpty_Img.png'))),
                                    sizedBoxWT10,
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment:
                                        MainAxisAlignment.center,
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          FittedBox(
                                            child: Text_Widget(
                                              text: '${value.totalEmptyCountt}',
                                              fontSize: font14,
                                              fontweight: wt600,
                                              color: whiteFFFF,
                                            ),
                                          ),
                                          FittedBox(
                                            child: Text_Widget(
                                              text: 'Empty',
                                              fontSize: font12,
                                              color: whiteFFFF,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Expanded(
                                child: Row(
                                  children: [
                                    SizedBox(
                                        height: 50,
                                        child: const Image(
                                            image: AssetImage(
                                                'assets/bottleDamage_Img.png'))),
                                    sizedBoxWT10,
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment:
                                        MainAxisAlignment.center,
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          FittedBox(
                                            child: Text_Widget(
                                              text:
                                              '${value.finalDamagedCount}',
                                              fontSize: font14,
                                              fontweight: wt600,
                                              color: whiteFFFF,
                                            ),
                                          ),
                                          FittedBox(
                                            child: Text_Widget(
                                              text: 'Damaged',
                                              fontSize: font12,
                                              color: whiteFFFF,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
        
                  sizedBoxHT10,
                  value.petBottleStockList.isEmpty?
                  Text_Widget(
                    text: 'no' 'Pet Bottles',
                    fontSize: font13,
                    fontweight: wt500,
                  ):
                  Text_Widget(
                    text: 'Pet Bottles',
                    fontSize: font14,
                    fontweight: wt600,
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
                            petBottle.productImage,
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
                  value.accessoryStockList.isEmpty?
                  Text_Widget(
                    text: 'no' 'Accessories',
                    fontSize: font13,
                    fontweight: wt500,
                  ):
                  Text_Widget(
                    text: 'Accessories',
                    fontSize: font14,
                    fontweight: wt600,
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
                                accessory.productImage,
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
                  // Service Products Section
                  value.serviceStockList.isEmpty
                      ? const SizedBox()
                      : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text_Widget(
                        text: 'Service Products',
                        fontSize: font14,
                        fontweight: wt600,
                      ),
                      const SizedBox(height: 5),
                      ListView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: value.serviceStockList.length,
                        shrinkWrap: true,
                        itemBuilder: (BuildContext context, int index) {
                          final service = value.serviceStockList[index];
                          return Container(
                            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                            margin: const EdgeInsets.symmetric(horizontal: 3, vertical: 8),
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
                                  margin: const EdgeInsets.only(right: 10),
                                  padding: const EdgeInsets.all(3),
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
                                  child: service.productImage.isNotEmpty
                                      ? Image.network(
                                    service.productImage,
                                    errorBuilder: (context, error, stackTrace) =>
                                        Image.asset('assets/icons/package-received.png'),
                                  )
                                      : Image.asset('assets/icons/package-received.png'),
                                ),
                                Expanded(
                                  child: Text_Widget(
                                    text: service.name,
                                    fontSize: font15,
                                    fontweight: wt600,
                                  ),
                                ),
                                Text_Widget(
                                  text: '${service.stock}',
                                  fontSize: font15,
                                  fontweight: wt600,
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 10),
                    ],
                  ),
        
                  value.otherStockList.isEmpty?
                  Text_Widget(
                    text: 'no' 'Others',
                    fontSize: font13,
                    fontweight: wt500,
                  ):
                  Text_Widget(
                    text: 'Others',
                    fontSize: font14,
                    fontweight: wt600,
                  ),
                  SizedBox(
                    height: 13,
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
                                other.productImage,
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
        
        
        
        
        
                  SpecialOrderRequestForStoreOperator(),
                  value.shortageItems.isEmpty?
                      SizedBox():
                  Text_Widget(
                    text: "Shortage Items ",
                    fontSize: 15,
                    color: Colors.black,
                    fontweight: FontWeight.w500,
                  ),
                 sizedBoxHT10,
                  Provider.of<DbProviderForStoreOperator>(context).shortageItems.isEmpty
                      ? SizedBox.shrink()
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
        
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: SecondaryButton_Widget(
                        text: 'Stock Transfer',
                        width: width / 1.1,
                        height: height / 16,
                        onPressed: () {
                          final provider =
                              Provider.of<DbProviderForStoreOperator>(context,
                                  listen: false);
                          provider.resetSelections();
                          provider.clearAllControllers();
                          provider.selectStaffType("Route");
                          provider.setSelectedRoute(routeNumber,routeid);
        
                          print("selected route for Stock ........."+routeNumber);
                           callNext(    DetailsPageStockTransferForRoute(
                             addedByName: addedByName,
                             addedById: addedById,
                             addedByPhone: addedByPhone,
                             routeNumber: routeNumber,
                             routeId: routeid,), context);
        
                        }),
                  ),
        
                  // value.isApprovedByNull
                  //     ?
                  Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          child: PrimaryButton_Widget(
                            text: 'Daily Final Closing',
                            width: width / 1.1,
                            height: height / 16,
                            onPressed: () async {
                              final provider = Provider.of<DbProviderForStoreOperator>(context, listen: false);

                              showDialog(
                                context: context,
                                barrierDismissible: false,
                                builder: (context) => Center(child: Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 5)),
                              );

                              List<Map<String, dynamic>> productsWithStock = await provider.checkRouteStock(routeid ?? routeNumber);
                              Navigator.of(context).pop();
                              if (productsWithStock.isNotEmpty) {
                                showStockAlertDialog(context, productsWithStock);
                                return;
                              }


                              print("clickfunctionssss");
                                provider.fetchAllStockTransferData(routeNumber: routeNumber,);
                              provider.fetchDailyFinalClosingCounts(routeNumber: routeNumber,);
        
                              List<Map<String, dynamic>> fiveGallonLoadingList =
                                  [];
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
        
                              List<Map<String, dynamic>> fiveGallonUnloadingList =
                                  [];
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
        
                              List<Map<String, dynamic>> petBottlesLoadedCopy =
                                  [];
                              for (var item in petBottlesLoaded) {
                                petBottlesLoadedCopy
                                    .add(Map<String, dynamic>.from(item));
                              }
        
                              List<Map<String, dynamic>> petBottlesUnloadedCopy =
                                  [];
                              for (var item in petBottlesUnloaded) {
                                petBottlesUnloadedCopy
                                    .add(Map<String, dynamic>.from(item));
                              }
        
                              List<Map<String, dynamic>> accessoriesLoadedCopy =
                                  [];
                              for (var item in accessoriesLoaded) {
                                accessoriesLoadedCopy
                                    .add(Map<String, dynamic>.from(item));
                              }
        
                              List<Map<String, dynamic>> accessoriesUnloadedCopy =
                                  [];
                              for (var item in accessoriesUnloaded) {
                                accessoriesUnloadedCopy
                                    .add(Map<String, dynamic>.from(item));
                              }
        
                              provider.updateListsForRoute(
                                  fiveGallonLoadingList: fiveGallonLoadingList,
                                  fiveGallonUnloadingList:
                                      fiveGallonUnloadingList,
                                  petBottlesLoadingList: petBottlesLoadedCopy,
                                  petBottlesUnloadingList: petBottlesUnloadedCopy,
                                  accessoriesLoadingList: accessoriesLoadedCopy,
                                  accessoriesUnloadingList:
                                      accessoriesUnloadedCopy);
        
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        DailyfinalclosingscreenForRoute(
                                      addedByPhone: addedByPhone,
                                      addedById: addedById,
                                      addedByName: addedByName,
                                      routeName: routeNumber,
                                          regionId: regionId,
                                          routeid: routeid,
                                    ),
                                  ));
                            },
                          ),
                        ),
                      // : SizedBox(),
                  sizedBoxHT20,
                  // Consumer<DbProviderForStoreOperator>(
                  //   builder: (context, provider, child) {
                  //     return ElevatedButton(
                  //       onPressed: () {
                  //         provider.resetAllStockValues();
                  //       },
                  //       child: Text("Clearing"),
                  //     );
                  //   },
                  // ),
        
        
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
void showStockAlertDialog(BuildContext context, List<Map<String, dynamic>> productsWithStock) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text('Stock Available', style: TextStyle(fontWeight: FontWeight.bold)),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Please unload the following products before daily closing:', style: TextStyle(fontSize: 14)),
            SizedBox(height: 16),
            ...productsWithStock.map((product) => Padding(
              padding: const EdgeInsets.only(bottom: 12.0),
              child: Row(
                children: [
                  Icon(Icons.inventory_2, size: 20, color: Colors.orange),
                  SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(product['name'], style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                        SizedBox(height: 4),
                        Text('Available Stock: ${product['available']}', style: TextStyle(color: Colors.red, fontSize: 13)),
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
                              image:
                                  AssetImage('assets/bottleFilled_Img.png'))),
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

        if (provider.specialOrderItems.isEmpty) {
          return SizedBox();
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
              child: Wrap(
                spacing: 6.5,
                children: provider.specialOrderItems.map((item) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 5),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                          horizontal: 5, vertical: 5),
                      decoration: BoxDecoration(
                        color: itemBackgroundColor ?? whiteFFFF,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // Image.asset(
                          //   item["icons"],
                          //   scale: 6,
                          // ),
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

Widget _buildProductCard(StockItem item, double width, String imagePath) {
  return Container(
    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
    margin: const EdgeInsets.symmetric(horizontal: 3, vertical: 8),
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
          margin: const EdgeInsets.only(right: 10),
          padding: const EdgeInsets.all(3),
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
          child: Image.asset("assets/petBottles/petBottle.png/$imagePath", scale: 3),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text_Widget(
                text: item.name,
                fontSize: font14,
                fontweight: wt500,
              ),
              const SizedBox(height: 2),
              Text_Widget(
                text: item.categoryName,
                fontSize: font12,
                color: Colors.grey,
              ),
            ],
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text_Widget(
              text: "${item.stock}",
              fontSize: font16,
              fontweight: wt600,
              color: item.stock > 0 ? Colors.green : Colors.red,
            ),
            Text_Widget(
              text: "Stock",
              fontSize: font10,
              color: Colors.grey,
            ),
          ],
        ),
      ],
    ),
  );
}
