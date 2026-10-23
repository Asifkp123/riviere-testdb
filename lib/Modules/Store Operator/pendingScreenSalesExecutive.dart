import 'package:cached_network_image/cached_network_image.dart';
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
import 'Route_ForStoreOperator.dart';
import 'dailyFinalClosingForSalesExecutive.dart';
import 'modals/class.dart';

class pendingScreenSaleseExecutive extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String exename;
  String exeId;
  String regionId;
   pendingScreenSaleseExecutive({
    required this.addedByPhone,
    required this.addedById,
    required this.addedByName,
    required this.exename,
    required this.exeId,
    required this.regionId,
    super.key,
  });
  @override
  Widget build(BuildContext context) {
    final executiveName = ModalRoute.of(context)?.settings.arguments as String? ?? "";


    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

          return Scaffold(
            backgroundColor: whiteF7F7,
            appBar: Appbar_Widget(
                title: executiveName,
                onBackPressed: () {
                  Navigator.pop(context);
                },
                height: height / 12.7),
            body: SafeArea(
              child: Consumer<DbProviderForStoreOperator>(
                  builder: (context2,value,child) {
              
                    List<Map<String, dynamic>> petBottlesLoaded = value.petBottlesLoadingList;
                    List<Map<String, dynamic>> accessoriesLoaded = value.accessoriesLoadingList;
                    List<Map<String, dynamic>> petBottlesUnloaded = value.petBottlesUnloadingList;
                    List<Map<String, dynamic>> accessoriesUnloaded = value.accessoriesUnloadingList;
              
                    // Loaded gallon bottles data
                    int loadedFiveGallon = (value.stockTransferData?.fiveGallonBottle ?? 0).abs();
                    int loadedEmptyFiveGallon = (value.stockTransferData?.emptyFiveGallonBottle ?? 0).abs();
              
                    // Unloaded gallon bottles data
                    int unloadedFiveGallon = (value.stockTransferData?.unloadedFiveGallonBottle ?? 0).abs();
                    int unloadedEmptyFiveGallon = (value.stockTransferData?.unloadedEmptyFiveGallonBottle ?? 0).abs();
              
              
                    return SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Consumer<DbProviderForStoreOperator>(
                            //     builder: (context,value1,child) {
                            //     return Container(
                            //       width: double.infinity,
                            //       padding:
                            //       const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                            //       margin: const EdgeInsets.symmetric(vertical: 8),
                            //       decoration: BoxDecoration(
                            //         borderRadius: BorderRadius.circular(8),
                            //         color: whiteFFFF,
                            //       ),
                            //       child: ListView.builder(
                            //           physics:NeverScrollableScrollPhysics(),
                            //           itemCount: value1.staffListByExecutiveroute.length,
                            //           shrinkWrap: true,
                            //           itemBuilder: (BuildContext context, int index) {
                            //             var staff=value1.staffListByExecutiveroute[index];
                            //           return Column(
                            //             crossAxisAlignment: CrossAxisAlignment.start,
                            //             children: [
                            //               Row(
                            //                 children: [
                            //                   Image.asset(
                            //                     staff.role=="Driver"?  "assets/icons/driverNew.png": "assets/icons/storeOperators.png",
                            //                     scale: 4,
                            //                   ),
                            //                   Text_Widget(
                            //                     text: staff.name,
                            //                     fontSize: font14,
                            //                     fontweight: wt600,
                            //                   ),
                            //                 ],
                            //               ),
                            //               sizedBoxHT10,
                            //               Row(
                            //                 children: [
                            //                   Icon(Icons.phone_outlined, size: 15),
                            //                   Text_Widget(
                            //                     text: staff.phone,
                            //                     fontSize: font14,
                            //                     fontweight: wt600,
                            //                   ),
                            //                 ],
                            //               ),
                            //               sizedBoxHT5,
                            //               Divider(),
                            //
                            //               //sizedBoxHT5,
                            //             ],
                            //           );
                            //         }
                            //       ),
                            //     );
                            //   }
                            // ),
                            sizedBoxHT10,
              
                            // SpecialOrderRequestForStoreOperator(),
              
              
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
                                                        text: '${value.totalFilledCountExe}',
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
                                                        text: '${value.totalEmptyCountExe}',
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
                            value.petBottleStockListExe.isEmpty? Text_Widget(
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
                              itemCount: value.petBottleStockListExe.length,
                              shrinkWrap: true,
                              itemBuilder: (BuildContext context, int index) {
              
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
                                        child:
                                        // Image.asset(
                                        //   "assets/petBottles/petBottle.png",
                                        // ),
                                        // Image.network(value.petBottleStockListExe[index].productImage)

                                    CachedNetworkImage(
                                  imageUrl: value.petBottleStockListExe[index].productImage,
                                    fit: BoxFit.cover,
                                    // placeholder: (context, url) => const Center(
                                    //   child: CircularProgressIndicator(),
                                    // ),
                                    errorWidget: (context, url, error) => const Icon(
                                      Icons.error,
                                      color: Colors.red,
                                    ),
                                  )
                                      ),
              
                                      Text_Widget(
                                        text:'${ value.petBottleStockListExe[index].name}',
                                        fontSize: font15,
                                        fontweight: wt600,
                                      ),
                                      const Spacer(),
                                      Text_Widget(
                                        text:'${ value.petBottleStockListExe[index].stock}',
                                        fontSize: font15,
                                        fontweight: wt600,
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                            value.accessoryStockListExe.isEmpty?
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
                              itemCount: value.accessoryStockListExe.length,
                              shrinkWrap: true,
                              itemBuilder: (BuildContext context, int index) {
              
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
                                        child:

                                        CachedNetworkImage(
                                          imageUrl: value.accessoryStockListExe[index].productImage,
                                          fit: BoxFit.cover,
                                          // placeholder: (context, url) => const Center(
                                          //   child: CircularProgressIndicator(),
                                          // ),
                                          errorWidget: (context, url, error) => const Icon(
                                            Icons.error,
                                            color: Colors.red,
                                          ),
                                        )


                                        // Image.asset(
                                        //   "assets/petBottles/petBottle.png",
                                        // ),
                                      ),
                                      Text_Widget(
                                        text:'${ value.accessoryStockListExe[index].name}',
                                        fontSize: font15,
                                        fontweight: wt600,
                                      ),
                                      const Spacer(),
                                      Text_Widget(
                                        text:'${ value.accessoryStockListExe[index].stock}',
                                        fontSize: font15,
                                        fontweight: wt600,
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
              
                            value.otherStockListExe.isEmpty?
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
                              itemCount: value.otherStockListExe.length,
                              shrinkWrap: true,
                              itemBuilder: (BuildContext context, int index) {
              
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
                                        child:
                                        // Image.asset(
                                        //   "assets/petBottles/petBottle.png",
                                        // ),
                                    CachedNetworkImage(
                                  imageUrl: value.otherStockListExe[index].productImage,
                                    fit: BoxFit.cover,
                                    // placeholder: (context, url) => const Center(
                                    //   child: CircularProgressIndicator(),
                                    // ),
                                    errorWidget: (context, url, error) => const Icon(
                                      Icons.error,
                                      color: Colors.red,
                                    ),
                                  )
                                      ),
                                      Text_Widget(
                                        text: value.otherStockListExe[index].name,
                                        fontSize: font15,
                                        fontweight: wt600,
                                      ),
                                      const Spacer(),
                                      Text_Widget(
                                        text:'${ value.otherStockListExe[index].stock}',
                                        fontSize: font15,
                                        fontweight: wt600,
                                      ),
              
                                    ],
                                  ),
                                );
                              },
                            ),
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
                                ? Text_Widget(
                              text: "No shortage items available",
                              fontSize: 14,
                              color: Colors.grey,
                              fontweight: FontWeight.w400,
                            )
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
                                  onPressed: ()async {
                                    final provider = Provider.of<DbProviderForStoreOperator>(context, listen: false);
                                    await provider.resetSelections();
                                    provider.clearAllControllers();
                                    await Future.delayed(Duration(milliseconds: 50));
              
                                    provider.reloadStockTransferDataLists();
              
                                    provider.selectStaffType("Sales Executive");
              
                                    print("select executive stock transfer details.........${executiveName}");
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => DetailsPageStockTransfer(
                                          addedByName:
                                          addedByName,addedById: addedById,addedByPhone: addedByPhone,executivename: executiveName,executiveId: exeId,
                                          ),
                                        )
                                    );
                                  }),
                            ),
                            // value.transferData?['APPROVED_BY'] != null &&
                            //     value.transferData!['APPROVED_BY'].toString().isNotEmpty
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
                                    builder: (context) =>  Center(child: Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 5)),
                                  );

                                  List<Map<String, dynamic>> productsWithStock = await provider.checkExecutiveStock(exeId);
                                  Navigator.of(context).pop();
                                  if (productsWithStock.isNotEmpty) {
                                    showStockAlertDialog(context, productsWithStock);
                                    return;
                                  }
                                  provider.fetchAllStockTransferData(executiveId: exeId,);
                                  provider.fetchDailyFinalClosingCountsExecutive(executiveId: exeId);
              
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
              
              
                                  provider.updateLists(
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
                                        builder: (context) => DailyfinalclosingscreenForSalesExecutive(
                                          addedByPhone: addedByPhone,
                                          addedById: addedById,
                                          addedByName: addedByName,
                                          salesExecutiveName: executiveName,
                                          salesExecutiveid: exeId,
                                        ),
                                      )
                                  );
                                },
                              ),
                            ),
                                // :SizedBox(),
                            sizedBoxHT20,
                          ],
                        ),
                      ),
                    );
                  }
              ),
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
