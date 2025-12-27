import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/dashboardScreenControllerForStoreManager.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/store_manager_web_controller.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/views/Stock%20Transfer/transfer_status_storeweb.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../homeScreen/home_screen.dart';

class TransferPreviewStoreweb extends StatelessWidget {

  TransferPreviewStoreweb({super.key});

  @override
  Widget build(BuildContext context) {
    final provider =
        Provider.of<DashboardScreenProviderForStoreManager>(context);

    final stockProvider =
        Provider.of<StoreManagerWebProvider>(context);
    final stockDetails = stockProvider.stockTransferData;
    List<Map<String, dynamic>> loadedPetBottles = [];
    List<Map<String, dynamic>> loadedAccessories = [];
    List<Map<String, dynamic>> loadedOthers = [];
    List<Map<String, dynamic>> unloadedPetBottles = [];
    List<Map<String, dynamic>> unloadedAccessories = [];
    List<Map<String, dynamic>> unloadedOthers = [];
    List<Map<String, dynamic>> unloadedDamage = [];

    if (stockProvider.stockTransferData?.otherProducts != null) {
      Map<String, dynamic> otherProducts = stockProvider
          .stockTransferData!.otherProducts as Map<String, dynamic>;
      if (otherProducts.containsKey('LOADED')) {
        List<dynamic> loadedProducts = otherProducts['LOADED'] as List<dynamic>;

        for (var product in loadedProducts) {
          if (product is Map) {
            String category = product['productCategory']?.toString() ?? '';
            if (category == 'Pet Bottles') {
              loadedPetBottles.add(Map<String, dynamic>.from(product));
            } else if (category == 'Accessories') {
              loadedAccessories.add(Map<String, dynamic>.from(product));
            } else if (category == 'Others') {
              loadedOthers.add(Map<String, dynamic>.from(product));
            }
          }
        }
      }

      if (otherProducts.containsKey('UNLOADED')) {
        List<dynamic> unloadedProducts = otherProducts['UNLOADED'] as List<dynamic>;

        for (var product in unloadedProducts) {
          if (product is Map) {
            String category = product['productCategory']?.toString() ?? '';
            if (category == 'Pet Bottles') {
              unloadedPetBottles.add(Map<String, dynamic>.from(product));
            } else if (category == 'Accessories') {
              unloadedAccessories.add(Map<String, dynamic>.from(product));
            } else if (category == 'Five Gallon Filled Damage Bottle' ||
                category == 'Empty Gallon Damage Bottle') {
              unloadedDamage.add(Map<String, dynamic>.from(product));
            } else if (category == 'Others') {
              unloadedOthers.add(Map<String, dynamic>.from(product));
            }
          }
        }
      }
    }

    bool hasLoadedItems = (stockDetails?.fiveGallonBottle ?? 0) > 0 ||
        (stockDetails?.emptyFiveGallonBottle ?? 0) > 0 ||
        loadedPetBottles.isNotEmpty ||
        loadedAccessories.isNotEmpty||
            loadedOthers.isNotEmpty;

    bool hasUnloadedItems = (stockDetails?.unloadedFiveGallonBottle ?? 0) > 0 ||
        (stockDetails?.unloadedEmptyFiveGallonBottle ?? 0) > 0 ||
        unloadedPetBottles.isNotEmpty ||
        unloadedAccessories.isNotEmpty||
      unloadedOthers.isNotEmpty||
    unloadedDamage.isNotEmpty;

    List<Map<String, dynamic>> petBottlesToShow = [];
    List<Map<String, dynamic>> accessoriesToShow = [];
    List<Map<String, dynamic>> damageToShow = [];

    if (hasLoadedItems && !hasUnloadedItems) {
      petBottlesToShow = loadedPetBottles;
      accessoriesToShow = [...loadedAccessories, ...loadedOthers];
    } else if (!hasLoadedItems && hasUnloadedItems) {
      petBottlesToShow = unloadedPetBottles;
      accessoriesToShow = [...unloadedAccessories, ...unloadedOthers, ...damageToShow];
    } else if (hasLoadedItems && hasUnloadedItems) {
      Map<String, dynamic> remainingInventory =
          stockProvider.calculateRemainingInventory(
              stockDetails,
              loadedPetBottles,
              unloadedPetBottles,
              loadedAccessories,
              unloadedAccessories,
              loadedOthers,
              unloadedOthers,
            unloadedDamage,
          );

      petBottlesToShow = remainingInventory['remainingPetBottles'];
      accessoriesToShow = [...remainingInventory['remainingAccessories'], ...remainingInventory['remainingOthers']];
      damageToShow = remainingInventory['remainingDamage'] as List<Map<String, dynamic>>;
      //
      // print("Loaded Pet Bottles: $loadedPetBottles");
      // print(" Unloaded Pet Bottles: $unloadedPetBottles");
      // print(" Final Pet Bottles to Show: $petBottlesToShow");
    }

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<StoreManagerWebProvider>(builder: (context2, value, child) {
      return Scaffold(
        backgroundColor: whiteFFFF,
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
            child: Column(
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  decoration: BoxDecoration(
                      color: whiteFFFF,
                      border: Border.all(color: greyEBEB),
                      borderRadius: BorderRadius.circular(12)),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      InkWell(
                        onTap: () {
                          provider.selectedIndex == 0
                              ? provider.backToTransferStatusScreenForRoute()
                              : provider.backToTransferStatusScreen();
                        },
                        child: Container(
                          height: 30,
                          width: 30,
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: whiteFFFF,
                              boxShadow: const [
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
                        text: "Transfer Preview",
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
                Visibility(
                  visible: hasLoadedItems,
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: StockTransferContainer_Widget_StockTranfer(
                      title: 'Loaded',
                      filledCount: stockDetails.fiveGallonBottle ?? 0,
                      emptyCount: stockDetails.emptyFiveGallonBottle ?? 0,
                      backgroundColor: green80FFBA,
                      items: [
                        ...loadedAccessories
                            .map<Map<String, String>>((item) => {
                                  'label': (item['productName'] ?? 'Unknown')
                                      .toString(),
                                  'count': (item['quantity'] ?? 0).toString(),
                                })
                            .toList(),
                        ...loadedPetBottles
                            .map<Map<String, String>>((item) => {
                                  'label': (item['productName'] ?? 'Unknown')
                                      .toString(),
                                  'count': (item['quantity'] ?? 0).toString(),
                                })
                            .toList(),
                        ...loadedOthers
                            .map<Map<String, String>>((item) => {
                          'label': (item['productName'] ?? 'Unknown').toString(),
                          'count': (item['quantity'] ?? 0).toString(),
                        })
                            .toList(),
                      ],
                      icon: CupertinoIcons.arrow_up_circle_fill,
                      color: greenA140,
                    ),
                  ),
                ),
                if (hasUnloadedItems) sizedBoxHT10,
                if (hasUnloadedItems)
                  Padding(
                    padding: const EdgeInsets.all(10),
                    child: StockTransferContainer_Widget_StockTranfer(
                      title: 'Unloaded',
                      filledCount: stockDetails.unloadedFiveGallonBottle ?? 0,
                      emptyCount:
                          stockDetails.unloadedEmptyFiveGallonBottle ?? 0,
                      backgroundColor: peechFE4E0,
                      items: [
                        ...unloadedAccessories
                            .map<Map<String, String>>((item) => {
                                  'label': (item['productName'] ?? 'Unknown')
                                      .toString(),
                                  'count': (item['quantity'] ?? 0).toString(),
                                })
                            .toList(),
                        ...unloadedPetBottles
                            .map<Map<String, String>>((item) => {
                                  'label': (item['productName'] ?? 'Unknown')
                                      .toString(),
                                  'count': (item['quantity'] ?? 0).toString(),
                                })
                            .toList(),
                        ...unloadedOthers
                            .map<Map<String, String>>((item) => {
                          'label': (item['productName'] ?? 'Unknown').toString(),
                          'count': (item['quantity'] ?? 0).toString(),
                        })
                            .toList(),
                      ],
                      icon: CupertinoIcons.arrow_down_circle_fill,
                      color: Color(0xff5D5D5D),
                    ),
                  ),
                if (hasUnloadedItems) sizedBoxHT5,
                if (hasLoadedItems)
                  Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 15, bottom: 15),
                        child: Text_Widget(
                          text: 'Transfer Preview',
                          fontSize: font16,
                          fontweight: wt600,
                          color: black1111,
                        ),
                      ),
                    ],
                  ),
                // Container(
                //   height: height / 10,
                //   width: width / 1.1,
                //   margin: EdgeInsets.only(top: 5, left: 16, right: 16),
                //   decoration: BoxDecoration(
                //     color: whiteFFFF,
                //   ),
                //   child: Column(
                //     mainAxisAlignment: MainAxisAlignment.center,
                //     children: [
                //       Row(
                //         mainAxisAlignment: MainAxisAlignment.spaceAround,
                //         children: [
                //           Row(
                //             children: [
                //               CircleAvatar(
                //                 radius: 8,
                //                 backgroundColor: blue8ED0,
                //               ),
                //               sizedBoxWT10,
                //               Column(
                //                 crossAxisAlignment: CrossAxisAlignment.start,
                //                 children: [
                //                   Text_Widget(
                //                     text: ((int.tryParse(value
                //                                     .loadingFiveGallonBottleController
                //                                     .text) ??
                //                                 0) -
                //                             (int.tryParse(value
                //                                     .unloadedFiveGallonBottleController
                //                                     .text) ??
                //                                 0))
                //                         .abs()
                //                         .toString(),
                //                     color: violet3F9D,
                //                     fontSize: font14,
                //                     fontweight: wt600,
                //                   ),
                //                   Text_Widget(
                //                     text: "Filled",
                //                     color: grey5454,
                //                     fontSize: font12,
                //                     fontweight: wt400,
                //                   ),
                //                 ],
                //               )
                //             ],
                //           ),
                //           Row(
                //             children: [
                //               CircleAvatar(
                //                 radius: 8,
                //                 backgroundColor: greyE9E9,
                //               ),
                //               sizedBoxWT10,
                //               Column(
                //                 crossAxisAlignment: CrossAxisAlignment.start,
                //                 children: [
                //                   Text_Widget(
                //                     text: ((int.tryParse(value
                //                         .loadedEmptyFiveGallonBottleController
                //                         .text) ??
                //                         0) -
                //                         (int.tryParse(value
                //                             .unloadedEmptyFiveGallonBottleController
                //                             .text) ??
                //                             0))
                //                         .abs()
                //                         .toString(),
                //                     color: violet3F9D,
                //                     fontSize: font14,
                //                     fontweight: wt600,
                //                   ),
                //                   Text_Widget(
                //                     text: "Empty",
                //                     color: grey5454,
                //                     fontSize: font12,
                //                     fontweight: wt400,
                //                   ),
                //                 ],
                //               )
                //             ],
                //           ),
                //           Row(
                //             children: [
                //               CircleAvatar(
                //                 radius: 8,
                //                 backgroundColor: grey7C7C,
                //               ),
                //               sizedBoxWT10,
                //               Column(
                //                 crossAxisAlignment: CrossAxisAlignment.start,
                //                 children: [
                //                   Text_Widget(
                //                     text: "0",
                //                     color: violet3F9D,
                //                     fontSize: font14,
                //                     fontweight: wt600,
                //                   ),
                //                   Text_Widget(
                //                     text: "Damaged",
                //                     color: grey5454,
                //                     fontSize: font12,
                //                     fontweight: wt400,
                //                   ),
                //                 ],
                //               )
                //             ],
                //           ),
                //
                //         ],
                //       ),
                //     ],
                //   ),
                // ),
                if (loadedPetBottles.isNotEmpty || unloadedPetBottles.isNotEmpty)
                  Row(
                    children: [
                      Padding(
                        padding:
                            const EdgeInsets.only(left: 15, top: 5, bottom: 5),
                        child: Text_Widget(
                          text: 'Pet Bottles',
                          fontSize: font16,
                          fontweight: wt600,
                          color: black1111,
                        ),
                      ),
                    ],
                  ),
                Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14.0),
                    child: Container(
                        child: petBottlesToShow.isNotEmpty
                            ? ListView.builder(
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: petBottlesToShow.length,
                                shrinkWrap: true,
                                itemBuilder: (BuildContext context, int index) {
                                  final petBottle = petBottlesToShow[index];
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
                                          child: petBottle['productImage'] != null &&
                                              petBottle['productImage'].isNotEmpty
                                              ? Image.network(
                                            'https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${petBottle['productImage']}',
                                            scale: 3,
                                            errorBuilder: (context, error, stackTrace) => Image.asset(
                                              'assets/petBottles/petBottle.png',
                                              scale: 3,
                                            ),
                                          )
                                              : Image.asset(
                                            'assets/petBottles/petBottle.png',
                                            scale: 3,
                                          ),
                                        ),
                                        Text_Widget(
                                          text: petBottle['productName'] ??
                                              'Unknown',
                                          fontSize: font14,
                                        ),
                                        const Spacer(),
                                        Text_Widget(
                                          text: '${petBottle['quantity'] ?? 0}',
                                          fontSize: font16,
                                          fontweight: wt600,
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              )
                            : Container())),
                if (loadedAccessories.isNotEmpty || unloadedAccessories.isNotEmpty)
                  Row(
                    children: [
                      Padding(
                        padding:
                            const EdgeInsets.only(left: 15, top: 5, bottom: 5),
                        child: Text_Widget(
                          text: 'Accessories',
                          fontSize: font16,
                          fontweight: wt600,
                          color: black1111,
                        ),
                      ),
                    ],
                  ),
                Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14.0),
                    child: Container(
                        child: accessoriesToShow.isNotEmpty
                            ? ListView.builder(
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: accessoriesToShow.length,
                                shrinkWrap: true,
                                itemBuilder: (BuildContext context, int index) {
                                  final accessories = accessoriesToShow[index];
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
                                          child: accessories['productImage'] != null &&
                                              accessories['productImage'].isNotEmpty
                                              ? Image.network(
                                            'https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${accessories['productImage']}',
                                            scale: 3,
                                            errorBuilder: (context, error, stackTrace) => Image.asset(
                                              'assets/petBottles/petBottle.png',
                                              scale: 3,
                                            ),
                                          )
                                              : Image.asset(
                                            'assets/petBottles/petBottle.png',
                                            scale: 3,
                                          ),
                                        ),
                                        Text_Widget(
                                          text: accessories['productName'] ??
                                              'Unknown',
                                          fontSize: font14,
                                        ),
                                        const Spacer(),
                                        Text_Widget(
                                          text:
                                              '${accessories['quantity'] ?? 0}',
                                          fontSize: font16,
                                          fontweight: wt600,
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              )
                            : Container())),


                if (unloadedDamage.isNotEmpty)
                  Row(
                    children: [
                      Padding(
                        padding:
                        const EdgeInsets.only(left: 15, top: 5, bottom: 5),
                        child: Text_Widget(
                          text: 'Damage Products',
                          fontSize: font16,
                          fontweight: wt600,
                          color: black1111,
                        ),
                      ),
                    ],
                  ),
                Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14.0),
                    child: Container(
                        child: unloadedDamage.isNotEmpty
                            ? ListView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: unloadedDamage.length,
                          shrinkWrap: true,
                          itemBuilder: (BuildContext context, int index) {
                            final others = unloadedDamage[index];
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
                                    child: others['productImage'] != null &&
                                        others['productImage'].isNotEmpty
                                        ? Image.network(
                                      'https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${others['productImage']}',
                                      scale: 3,
                                      errorBuilder: (context, error, stackTrace) => Image.asset(
                                        'assets/petBottles/petBottle.png',
                                        scale: 3,
                                      ),
                                    )
                                        : Image.asset(
                                      'assets/petBottles/petBottle.png',
                                      scale: 3,
                                    ),
                                  ),
                                  Text_Widget(
                                    text: others['productName'] ??
                                        'Unknown',
                                    fontSize: font14,
                                  ),
                                  if (others['productName'] == "Others" &&
                                      others['remark'] != null &&
                                      others['remark'].toString().isNotEmpty)
                                    Padding(
                                      padding: const EdgeInsets.only(top: 4, left: 15),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 8, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: Colors.red.withOpacity(0.24),
                                          borderRadius: BorderRadius.circular(6),
                                          border: Border.all(color: Colors.grey[300]!),
                                        ),
                                        child: Text_Widget(
                                          text: others['remark'].toString(),
                                          fontSize: font12,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ),
                                  const Spacer(),
                                  Text_Widget(
                                    text:
                                    '${others['quantity'] ?? 0}',
                                    fontSize: font16,
                                    fontweight: wt600,
                                  ),
                                ],
                              ),
                            );
                          },
                        )
                            : Container())),
                sizedBoxHT15,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                      child: SecondaryButton_Widget(
                          text: 'Back',
                          height: height / 16,
                          onPressed: () {
                            provider.selectedIndex == 0
                                ? provider.backToTransferStatusScreenForRoute()
                                : provider.backToTransferStatusScreen();
                          }),
                    ),
                    sizedBoxWT20,
                    Expanded(
                      child: PrimaryButton_Widget(
                          text: 'Submit',
                          height: height / 16,
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return AlertBox_ProcessCompletedForStoreManager(
                                  stockTransferScreenForDriver: false,
                                  fromStoreManagerInventory: false,
                                  fromStoreManagerStockTransfer: false,
                                  stockTransfer3ForStoreOperator: false,
                                  stockTransferScreenForSalesExecutive: false,
                                  stockTransferScreenForStoreManagerWeb: true,
                                  // stockInventoryTransferScreenForStoreManagerWeb: false,
                                );
                              },
                            );
                          }),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}

class AlertBox_ProcessCompletedForStoreManager extends StatelessWidget {
  bool fromStoreManagerInventory;
  bool fromStoreManagerStockTransfer;
  bool stockTransfer3ForStoreOperator;
  bool stockTransferScreenForDriver;
  bool stockTransferScreenForSalesExecutive;
  bool stockTransferScreenForStoreManagerWeb;
  AlertBox_ProcessCompletedForStoreManager(
      {super.key,
      required this.fromStoreManagerInventory,
      required this.fromStoreManagerStockTransfer,
      required this.stockTransfer3ForStoreOperator,
      required this.stockTransferScreenForDriver,
      required this.stockTransferScreenForSalesExecutive,
      required this.stockTransferScreenForStoreManagerWeb});

  @override
  Widget build(BuildContext context) {
    final provider =
        Provider.of<DashboardScreenProviderForStoreManager>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<StoreManagerWebProvider>(builder: (context1, value, child) {
      return AlertDialog(
        backgroundColor: whiteFFFF,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  alignment: Alignment.topLeft,
                  child: Text_Widget(
                    text: 'Process Completed',
                    fontSize: font16,
                    fontweight: wt500,
                  ),
                ),
                Align(
                  alignment: Alignment.topLeft,
                  child: Text_Widget(
                    text:
                        'Process successfully completed. Confirm to update inventory records.',
                    fontSize: font12,
                    fontweight: wt400,
                  ),
                ),
              ],
            ),
            sizedBoxHT25,
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                // Cancel Button
                InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Container(
                    height: height / 23,
                    width: width / 5,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: greyF4F4,
                    ),
                    child: Center(
                      child: Text_Widget(
                        text: "Cancel",
                        fontSize: font14,
                        fontweight: wt600,
                        color: black1111,
                      ),
                    ),
                  ),
                ),
                sizedBoxWT10,
                InkWell(
                  onTap: () {
                    back(context);
                    showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder: (BuildContext context) {
                        Future.delayed(Duration(seconds: 1), () {
                          back(context);
                          provider.backToTransferStatusScreen();
                          provider.backToPreviousScreen();
                        });

                        return AlertDialog(
                          backgroundColor: Colors.green,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          content: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.check_circle,
                                color: Colors.white,
                                size: 38,
                              ),
                              sizedBoxHT8,
                              Text_Widget(
                                text: 'Process Completed',
                                fontSize: font16,
                                fontweight: wt600,
                                color: whiteFFFF,
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                  child: InkWell(
                    onTap: () async {
                      // Show loading dialog with CircularProgressIndicator
                      showDialog(
                        context: context,
                        barrierDismissible: false,
                        builder: (BuildContext context) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        },
                      );

                      // Wait for stock transfer to complete
                      await value.addStockTranferStoreManager();
                      await value.getPendingTransfer();

                      // Close loading dialog
                      Navigator.of(context).pop();

                      // Execute original navigation logic
                      provider.selectedIndex == 0
                          ? {
                        back(context),
                        provider.backToTransferStatusScreenForRoute(),
                        provider.backToPreviousrouteBottleStoreWebScreen(),
                        provider.backToPreviousScreen(),
                      }
                          : {
                        back(context),
                        provider.backToTransferStatusScreen(),
                        provider.backToPreviousScreen(),
                      };
                    },

                    child: Container(
                      height: height / 23,
                      width: width / 5,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: blue3F9D,
                      ),
                      child: Center(
                        child: Text_Widget(
                          text: "Confirm",
                          fontSize: font14,
                          fontweight: wt600,
                          color: whiteFFFF,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
      );
    });
  }
}

class AlertBox_SuccessfullyAssigned extends StatelessWidget {
  AlertBox_SuccessfullyAssigned({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return AlertDialog(
      backgroundColor: whiteFFFF,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(
                        image: AssetImage('assets/images/Right gif.gif'))),
              ),
              sizedBoxHT10,
              Text_Widget(
                text: 'Successfully Assigned',
                fontSize: font16,
                fontweight: wt500,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class StockTransferContainer_Widget_StockTranfer extends StatelessWidget {
  final String? title;
  final Color? backgroundColor;
  final IconData? icon;
  final Color? color;

  final double? size;
  final int filledCount;
  final int emptyCount;
  final List<Map<String, String>> items;

  const StockTransferContainer_Widget_StockTranfer({
    super.key,
    this.title,
    this.backgroundColor,
    this.icon,
    this.color,
    this.size,
    required this.filledCount,
    required this.emptyCount,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: backgroundColor ?? Color.fromARGB(255, 204, 255, 204),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          if (title != null) // Check if title is not null
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Spacer(),
                    Text_Widget(
                      text: title!,
                      fontSize: font16,
                      fontweight: wt500,
                    ),
                    const Spacer(),
                    Icon(
                      icon,
                      color: color ?? grey5D5D,
                      size: size ?? 26,
                    ),
                  ],
                ),
                sizedBoxHT10,
              ],
            ),
          Padding(
            padding: const EdgeInsets.only(left: 5, right: 5),
            child: Container(
              decoration: const BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: grey9B9B,
                    width: 1.0,
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Image.asset(
                    'assets/bottleFilled_Img.png',
                    scale: 4,
                  ),
                  sizedBoxWT5,
                  Text_Widget(
                    text: 'Filled',
                    fontSize: font22,
                    fontweight: wt500,
                  ),
                  const Spacer(),
                  Text_Widget(
                    text: filledCount.toString(),
                    fontSize: font22,
                    fontweight: wt500,
                  ),
                ],
              ),
            ),
          ),
          sizedBoxHT10,
          Padding(
            padding: const EdgeInsets.only(left: 5, right: 5),
            child: Container(
              decoration: const BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: grey9B9B,
                    width: 1.0,
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Image.asset(
                    'assets/bottleEmpty_Img.png',
                    scale: 4,
                  ),
                  sizedBoxWT5,
                  Text_Widget(
                    text: 'Empty',
                    fontSize: font22,
                    fontweight: wt500,
                  ),
                  Spacer(),
                  Text_Widget(
                    text: emptyCount.toString(),
                    fontSize: font22,
                    fontweight: wt500,
                  ),
                ],
              ),
            ),
          ),
          sizedBoxHT10,
          Wrap(
            spacing: 5, // Horizontal spacing between items
            runSpacing: 5, // Vertical spacing between rows
            children: items.map((item) {
              return Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: whiteFFFF,
                ),
                child: Text_Widget(
                  text: '${item['label']} ${item['count']}',
                  fontSize: font14,
                  fontweight: wt500,
                ),
              );
            }).toList(),
          ),
          sizedBoxHT3,
        ],
      ),
    );
  }
}
