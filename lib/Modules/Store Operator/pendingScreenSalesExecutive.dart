import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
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
import '../Admin(web)/models/adminModels.dart';
import 'dailyFinalClosingForSalesExecutive.dart';
import 'modals/class.dart';

class pendingScreenSaleseExecutive extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
   pendingScreenSaleseExecutive({
    required this.addedByPhone,
    required this.addedById,
    required this.addedByName,
    super.key,
  });
  @override
  Widget build(BuildContext context) {

    final executiveName = ModalRoute.of(context)?.settings.arguments as String? ?? "";


    WidgetsBinding.instance.addPostFrameCallback((_) {
      // ...
      final provider = Provider.of<DbProviderForStoreOperator>(context, listen: false);
      provider.getStockTransferForExecutive(executiveName);
      // ...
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

    return Consumer<DbProviderForStoreOperator>(
        builder: (context1, value, child) {
          List<LoadedClass> petBottlesLoadingList = value.loadingList
              .where((item) => item.productCategory == "Pet Bottles")
              .toList();

          List<LoadedClass> accessoriesLoadingList = value.loadingList
              .where((item) => item.productCategory == "Accessories")
              .toList();


          return Scaffold(
            backgroundColor: whiteF7F7,
            appBar: Appbar_Widget(
                title: executiveName,
                onBackPressed: () {
                  Navigator.pop(context);
                },
                height: height / 12.7),
            body: Consumer<DbProviderForStoreOperator>(
                builder: (context2,value,child) {
                  int loadedFiveGallon = value.stockTransferData?.fiveGallonBottle ?? 0;
                  int loadedEmptyFiveGallon = value.stockTransferData?.emptyFiveGallonBottle ?? 0;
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

                          // SpecialOrderRequestForStoreOperator(),

                          Bottlestatus_Widget(
                              showDamagedSection: true,
                              title: '5 Gallon Bottles - 34',
                              filledCount: '$loadedFiveGallon',
                              emptyCount: '$loadedEmptyFiveGallon',
                              damagedCount: '13'
                          ),

                          sizedBoxHT15,
                          Text_Widget(
                            text: 'Pet Bottles',
                            fontSize: font14,
                            fontweight: wt600,
                          ),
                          Container(
                              child: petBottlesLoadingList.isNotEmpty
                                  ? ListView.builder(
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: petBottlesLoadingList.length,
                                shrinkWrap: true,
                                itemBuilder: (context, index) {
                                  final item = petBottlesLoadingList[index];
                                  // print("Item: ${item.productName}, Quantity: ${item.quantity}");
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
                                          text: item.productName,
                                          fontSize: font14,
                                        ),
                                        const Spacer(),
                                        Text_Widget(
                                          text: item.controller.text.isNotEmpty
                                              ? item.controller.text
                                              : "0",
                                          fontSize: font16,
                                          fontweight: wt600,
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              )
                                  : Text("no stock")),
                          Text_Widget(
                            text: 'Accessories',
                            fontSize: font14,
                            fontweight: wt600,
                          ),
                          sizedBoxHT5,
                          Container(
                              child: accessoriesLoadingList.isNotEmpty
                                  ? ListView.builder(
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: accessoriesLoadingList.length,
                                shrinkWrap: true,
                                itemBuilder: (context, index) {
                                  final item = accessoriesLoadingList[index];
                                  // print("Item: ${item.productName}, Quantity: ${item.quantity}");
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
                                          text: item.productName,
                                          fontSize: font14,
                                        ),
                                        const Spacer(),
                                        Text_Widget(
                                          text: item.controller.text.isNotEmpty
                                              ? item.controller.text
                                              : "0",
                                          fontSize: font16,
                                          fontweight: wt600,
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              )
                                  : Text("no stock")),
                          // Shortagelistsection(),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            child: SecondaryButton_Widget(
                                text: 'Stock Transfer',
                                width: width / 1.1,
                                height: height / 16,
                                onPressed: () {
                                  // Navigator.push(
                                  //     context,
                                  //     MaterialPageRoute(
                                  //       builder: (context) => Route_ForStoreOperator(
                                  //         routeName: "Route -108",
                                  //       ),
                                  //     )
                                  // );
                                }),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            child:PrimaryButton_Widget(
                                text: 'Daily Final Closing',
                                width: width / 1.1,
                                height: height / 16,
                                onPressed: () async {
                                  // Get the current provider
                                  final provider = Provider.of<DbProviderForStoreOperator>(context, listen: false);

                                  // Ensure we have loaded the data for this executive
                                  await provider.getStockTransferForExecutive(executiveName);

                                  // Extract the loaded and unloaded lists
                                  List<Map<String, dynamic>> fiveGallonLoadingList = [];
                                  List<Map<String, dynamic>> fiveGallonUnloadingList = [];

                                  // Add 5 gallon bottles to loading list if any
                                  if (provider.stockTransferData?.fiveGallonBottle != null &&
                                      provider.stockTransferData!.fiveGallonBottle! > 0) {
                                    fiveGallonLoadingList.add({
                                      "productName": "Five Gallon Bottle",
                                      "quantity": provider.stockTransferData!.fiveGallonBottle,
                                    });
                                  }

                                  // Add empty 5 gallon bottles to loading list if any
                                  if (provider.stockTransferData?.emptyFiveGallonBottle != null &&
                                      provider.stockTransferData!.emptyFiveGallonBottle! > 0) {
                                    fiveGallonLoadingList.add({
                                      "productName": "Empty Five Gallon",
                                      "quantity": provider.stockTransferData!.emptyFiveGallonBottle,
                                    });
                                  }

                                  // Prepare the pet bottles and accessories lists
                                  List<Map<String, dynamic>> petBottlesLoadingList = [];
                                  List<Map<String, dynamic>> accessoriesLoadingList = [];
                                  List<Map<String, dynamic>> petBottlesUnloadingList = [];
                                  List<Map<String, dynamic>> accessoriesUnloadingList = [];

                                  // Sort items into appropriate lists
                                  for (var item in provider.loadingList) {
                                    if (item.productCategory == "Pet Bottles" && item.quantity > 0) {
                                      petBottlesLoadingList.add({
                                        "productName": item.productName,
                                        "quantity": item.quantity,
                                      });
                                    } else if (item.productCategory == "Accessories" && item.quantity > 0) {
                                      accessoriesLoadingList.add({
                                        "productName": item.productName,
                                        "quantity": item.quantity,
                                      });
                                    }
                                  }

                                  for (var item in provider.unloadedList) {
                                    if (item.productCategory == "Pet Bottles" && item.quantity > 0) {
                                      petBottlesUnloadingList.add({
                                        "productName": item.productName,
                                        "quantity": item.quantity,
                                      });
                                    } else if (item.productCategory == "Accessories" && item.quantity > 0) {
                                      accessoriesUnloadingList.add({
                                        "productName": item.productName,
                                        "quantity": item.quantity,
                                      });
                                    }
                                  }

                                  // Update provider's lists before navigation
                                  provider.updateLists(
                                      fiveGallonLoadingList: fiveGallonLoadingList,
                                      fiveGallonUnloadingList: fiveGallonUnloadingList,
                                      petBottlesLoadingList: petBottlesLoadingList,
                                      petBottlesUnloadingList: petBottlesUnloadingList,
                                      accessoriesLoadingList: accessoriesLoadingList,
                                      accessoriesUnloadingList: accessoriesUnloadingList
                                  );

                                  // Now navigate to the daily closing screen
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => DailyfinalclosingscreenForSalesExecutive(
                                        addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,
                                        salesExecutiveName: executiveName,
                                      ),
                                    ),
                                  );
                                }
                            ),
                          ),
                          sizedBoxHT20,
                        ],
                      ),
                    ),
                  );
                }
            ),
          );
        });
  }
}
