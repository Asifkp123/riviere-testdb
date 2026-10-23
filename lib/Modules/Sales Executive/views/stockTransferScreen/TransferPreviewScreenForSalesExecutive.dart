import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Sales%20Executive/views/navBar/bottomNavigation_Widget.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';

import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Driver/Provider/Driver_provider.dart';
import '../../controller/salesExecutiveProvider.dart';

class TransferpreviewScreen extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  TransferpreviewScreen({super.key,required this.addedById,required this.addedByName,required this.addedByPhone});

  @override
  Widget build(BuildContext context) {
    List<String> PetBottlesImages = [
      "assets/petBottles/petBottle.png",
      "assets/petBottles/petBottle.png",
      "assets/petBottles/petBottle.png",
      "assets/petBottles/petBottle.png",
      "assets/petBottles/petBottle.png",
      "assets/petBottles/petBottle.png",
    ];

    final stockProvider = Provider.of<SalesExecutiveProvider>(context);
    final stockDetails = stockProvider.stockTransferData;
    List<Map<String, dynamic>> loadedPetBottles = [];
    List<Map<String, dynamic>> loadedAccessories = [];
    List<Map<String, dynamic>> loadedOthers = [];
    List<Map<String, dynamic>> unloadedPetBottles = [];
    List<Map<String, dynamic>> unloadedAccessories = [];
    List<Map<String, dynamic>> unloadedOthers = [];

    if (stockProvider.stockTransferData?.otherProducts != null) {
      Map<String, dynamic> otherProducts = stockProvider.stockTransferData!.otherProducts as Map<String, dynamic>;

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
        loadedAccessories.isNotEmpty ||
        loadedOthers.isNotEmpty;

    bool hasUnloadedItems = (stockDetails?.unloadedFiveGallonBottle ?? 0) > 0 ||
        (stockDetails?.unloadedEmptyFiveGallonBottle ?? 0) > 0 ||
        unloadedPetBottles.isNotEmpty ||
        unloadedAccessories.isNotEmpty ||
        unloadedOthers.isNotEmpty;

    List<Map<String, dynamic>> petBottlesToShow = [];
    List<Map<String, dynamic>> accessoriesToShow = [];
    List<Map<String, dynamic>> othersToShow = [];

    if (hasLoadedItems && !hasUnloadedItems) {
      petBottlesToShow = loadedPetBottles;
      accessoriesToShow = loadedAccessories;
      othersToShow = loadedOthers;
    } else if (!hasLoadedItems && hasUnloadedItems) {
      petBottlesToShow = unloadedPetBottles;
      accessoriesToShow = unloadedAccessories;
      othersToShow = unloadedOthers;
    } else if (hasLoadedItems && hasUnloadedItems) {
      Map<String, dynamic> remainingInventory = stockProvider.calculateRemainingInventory(
        stockDetails,
        loadedPetBottles,
        unloadedPetBottles,
        loadedAccessories,
        unloadedAccessories,
        loadedOthers,
        unloadedOthers,
      );

      petBottlesToShow = remainingInventory['remainingPetBottles'] as List<Map<String, dynamic>>;
      accessoriesToShow = remainingInventory['remainingAccessories'] as List<Map<String, dynamic>>;
      othersToShow = remainingInventory['remainingOthers'] as List<Map<String, dynamic>>;
    }
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<SalesExecutiveProvider>(
        builder: (context3,store,child) {
          int loaded = int.tryParse(store.loadingFiveGallonBottleController.text) ?? 0;
          int unloaded = int.tryParse(store.unloadedFiveGallonBottleController.text) ?? 0;
          int filledCount = (loaded - unloaded).abs();
          return Scaffold(
            backgroundColor: whiteF7F7,
            appBar: Appbar_Widget(
              title: 'Stock Transfer',
              onBackPressed: () {
                store.clearControllers();
                back(context);
              },
              height: height / 12.7,
            ),
            body: SafeArea(
              child: Stack(
                children: [
                  SingleChildScrollView(
                    child: Column(
                      children: [
                        if (hasLoadedItems)
                          Padding(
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
                              ],
                              icon: CupertinoIcons.arrow_up_circle_fill,
                              color: greenA140,
                            ),
                          ),
                        sizedBoxHT10,
              
                        if (hasUnloadedItems)
                          Padding(
                            padding: const EdgeInsets.all(10),
                            child: StockTransferContainer_Widget_StockTranfer(
                              title: 'Unloaded',
                              filledCount: stockDetails.unloadedFiveGallonBottle ?? 0,
                              emptyCount: stockDetails.unloadedEmptyFiveGallonBottle ?? 0,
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
                              ],
                              icon: CupertinoIcons.arrow_down_circle_fill,
                              color: Color(0xff5D5D5D),
                            ),
                          ),
                        if (hasUnloadedItems) sizedBoxHT5,
                        // Transfer Preview text
                        // if (showLoaded || showBoth)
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
                        // if (showLoaded || showBoth)
                        Container(
                          height: height / 10,
                          width: width / 1.1,
                          margin: EdgeInsets.only(top: 5, left: 16, right: 16),
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
              
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceAround,
                                children: [
                                  Row(
                                    children: [
                                      CircleAvatar(
                                        radius: 8,
                                        backgroundColor: blue8ED0,
                                      ),
                                      sizedBoxWT10,
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text_Widget(
                                            text: ((int.tryParse(store.loadingFiveGallonBottleController.text) ?? 0) -
                                                (int.tryParse(store.unloadedFiveGallonBottleController.text) ?? 0))
                                                .toString()
                                                .replaceAll("-", ""),
                                            color: violet3F9D,
                                            fontSize: font14,
                                            fontweight: wt600,
                                          ),
              
                                          Text_Widget(
                                            text: "Filled",
                                            color: grey5454,
                                            fontSize: font12,
                                            fontweight: wt400,
                                          ),
                                        ],
                                      )
                                    ],
                                  ),
              
                                  Row(
                                    children: [
                                      CircleAvatar(
                                        radius: 8,
                                        backgroundColor: greyE9E9,
                                      ),
                                      sizedBoxWT10,
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text_Widget(
                                            text: ((int.tryParse(store.loadedEmptyFiveGallonBottleController.text) ?? 0) -
                                                (int.tryParse(store.unloadedEmptyFiveGallonBottleController.text) ?? 0))
                                                .toString()
                                                .replaceAll("-", ""),
                                            color: violet3F9D,
                                            fontSize: font14,
                                            fontweight: wt600,
                                          ),
              
                                          Text_Widget(
                                            text: "Empty",
                                            color: grey5454,
                                            fontSize: font12,
                                            fontweight: wt400,
                                          ),
                                        ],
                                      )
                                    ],
                                  ),
                                  // Row(
                                  //   children: [
                                  //     CircleAvatar(
                                  //       radius: 8,
                                  //       backgroundColor: grey7C7C,
                                  //     ),
                                  //     sizedBoxWT10,
                                  //     Column(
                                  //       crossAxisAlignment: CrossAxisAlignment.start,
                                  //       children: [
                                  //         Text_Widget(
                                  //           text: "0",
                                  //           color: violet3F9D,
                                  //           fontSize: font14,
                                  //           fontweight: wt600,
                                  //         ),
                                  //         Text_Widget(
                                  //           text: "Damaged",
                                  //           color: grey5454,
                                  //           fontSize: font12,
                                  //           fontweight: wt400,
                                  //         ),
                                  //       ],
                                  //     )
                                  //   ],
                                  // ),
                                ],
                              ),
                            ],
                          ),
                        ),
              
              
                        Row(
                          children: [
                            Padding(
                              padding:
                              const EdgeInsets.only(left: 15, top: 5, bottom: 5),
                              child:
                        petBottlesToShow.isNotEmpty?
                              Text_Widget(
                                text: 'Pet Bottles',
                                fontSize: font16,
                                fontweight: wt600,
                                color: black1111,
                              ):SizedBox()
                            ),
                          ],
                        ),
                        Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 14.0),
                            child: Container(
                                child:
                                     ListView.builder(
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount:  petBottlesToShow.length,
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
                                              petBottle['productImage'],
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
                            )),
                        Row(
                          children: [
                            Padding(
                              padding:
                              const EdgeInsets.only(left: 15, top: 5, bottom: 5),
                              child: accessoriesToShow.isNotEmpty?
                              Text_Widget(
                                text: 'Accessories',
                                fontSize: font16,
                                fontweight: wt600,
                                color: black1111,
                              ):SizedBox()
                            ),
                          ],
                        ),
                        Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 14.0),
                            child: Container(
                                child:
                                    ListView.builder(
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
                                              accessories['productImage'],
                                              scale: 3,
                                              errorBuilder: (context, error, stackTrace) => Image.asset(
                                                'assets/icons/package-received.png',
                                                scale: 3,
                                              ),
                                            )
                                                : Image.asset(
                                              'assets/icons/package-received.png',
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
                                    )),
                        Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 15, top: 5, bottom: 5),
                              child: othersToShow.isNotEmpty
                                  ? Text_Widget(
                                text: 'Others',
                                fontSize: font16,
                                fontweight: wt600,
                                color: black1111,
                              )
                                  : SizedBox(),
                            ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 14.0),
                          child: Container(
                            child: ListView.builder(
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: othersToShow.length,
                              shrinkWrap: true,
                              itemBuilder: (BuildContext context, int index) {
                                final other = othersToShow[index];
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
                                        child: other['productImage'] != null &&
                                            other['productImage'].isNotEmpty
                                            ? Image.network(
                                          other['productImage'],
                                          scale: 3,
                                          errorBuilder: (context, error, stackTrace) => Image.asset(
                                            'assets/icons/package-received.png',
                                            scale: 3,
                                          ),
                                        )
                                            : Image.asset(
                                          'assets/icons/package-received.png',
                                          scale: 3,
                                        ),
                                      ),
                                      Text_Widget(
                                        text: other['productName'] ?? 'Unknown',
                                        fontSize: font14,
                                      ),
                                      const Spacer(),
                                      Text_Widget(
                                        text: '${other['quantity'] ?? 0}',
                                        fontSize: font16,
                                        fontweight: wt600,
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Positioned(
                  //   top: height / 1.38,
                  //   // top: 650,
                  //   child:
                  // ),
                ],
              ),
            ),
            bottomNavigationBar: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 18),
                child: PrimaryButton_Widget(
                    text: "Submit",
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          // return AlertBox_ProcessCompleted();
                          return AlertBox_ProcessCompleted(
                            stockTransfer3ForStoreOperator: true,
                            stockTransferScreenForDriver: false,
                            fromStoreManagerInventory: false,
                            fromStoreManagerStockTransfer: false,
                            stockTransferScreenForSalesExecutive: false,
                            stockTransferScreenForStoreManagerWeb: false,
                            stockInventoryTransferScreenForStoreManagerWeb: false,
                            addedByPhone: addedByPhone,
                            addedById: addedById,
                            addedByName: addedByName,
                          );
                        },
                      );
                    }),
                // child: AlertBox_ProcessCompleted(),
              ),
            ),
          );
        }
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


class AlertBox_ProcessCompleted extends StatelessWidget {
  bool fromStoreManagerInventory;
  bool fromStoreManagerStockTransfer;
  bool stockTransfer3ForStoreOperator;
  bool stockTransferScreenForDriver;
  bool stockTransferScreenForSalesExecutive;
  bool stockTransferScreenForStoreManagerWeb;
  bool stockInventoryTransferScreenForStoreManagerWeb;
  String addedById;
  String addedByName;
  String addedByPhone;
  AlertBox_ProcessCompleted({
    super.key,
    required this.fromStoreManagerInventory,
    required this.fromStoreManagerStockTransfer,
    required this.stockTransfer3ForStoreOperator,
    required this.stockTransferScreenForDriver,
    required this.stockTransferScreenForSalesExecutive,
    required this.stockTransferScreenForStoreManagerWeb,
    required this.stockInventoryTransferScreenForStoreManagerWeb,
    required this.addedById,required this.addedByName,required this.addedByPhone
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return
      Consumer<SalesExecutiveProvider>(
          builder: (context1,value,child) {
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
                      Text_Widget(
                        text: 'Process Completed',
                        fontSize: font16,
                        fontweight: wt500,
                      ),
                      Text_Widget(
                        text:
                        'Process successfully completed. Confirm to update inventory records.',
                        fontSize: font12,
                        fontweight: wt400,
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
                          finish(context);
                          showDialog(
                            context: context,
                            barrierDismissible: false,
                            builder: (BuildContext context) {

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
                            final prefs = await SharedPreferences.getInstance();
                            String? userId = prefs.getString('userId');
                            String? userName = prefs.getString('userName');
                            String? regionId = prefs.getString('regionId');
                            String? region = prefs.getString('region');
                            String? phone = prefs.getString('phoneNumber');
                            // Show loading indicator
                            showDialog(
                              context: context,
                              barrierDismissible: false,
                              builder: (BuildContext context) {
                                return Center(
                                  child: Image.asset(
                                    'assets/loading-ezgif.com-gif-to-webp-converter.webp',
                                    scale: 5,
                                  ),
                                );
                              },
                            );

print("Adding Stock Transfer Executive");
                            await value.addStockTransferExecutive();
                             value.clearControllers();

                            // Close loading dialog
                            Navigator.of(context).pop();

                            // Navigate to next screen
                            callNextReplacement(
                                BottomNavigation(
                                  userPhone: phone??'',
                                  userId: userId??"",
                                  userName:userName??"",
                                   region: region??"",
                                  regionId: regionId??'',
                                ),
                                context
                            );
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
          }
      );
  }
}
