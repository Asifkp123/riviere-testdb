import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Store%20Operator/Widgets/alertBoxForProcessCompletedForStoreOperator.dart';
import 'package:riviere/Modules/Store%20Operator/views/navBar_StoreOperator/navBar_storeOperator.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../Constants/SizedBox.dart';
import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Constants/my_functions.dart';
import '../../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import 'Provider/DbProviderForStoreOperator.dart';
import 'Widgets/dailyClosingTable.dart';


class DailyfinalclosingscreenForSalesExecutive extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  final String? salesExecutiveName;
  final String? salesExecutiveid;
   DailyfinalclosingscreenForSalesExecutive({
    super.key,
    required this.addedByPhone,
     required this.addedById,
     required this.addedByName,
    this.salesExecutiveName,
    this.salesExecutiveid,

  });


  @override
  Widget build(BuildContext context) {


    final List<String> gallonBottleImg = [
      'assets/bottleFilled_Img.png',
      'assets/bottleEmpty_Img.png'
    ];
    final List<String> gallonBottleName = [
      "Five Gallon Bottle",

      'Empty Five Gallon',
    ];

    final List<String> petBottleImg = [
      "assets/petBottles/220ml.png",
      "assets/petBottles/b330ml.png",
      "assets/petBottles/b500ml.png",
      'assets/petBottles/petBottle.png'
    ];

      var height = MediaQuery.of(context).size.height;
      var width = MediaQuery.of(context).size.width;

            return Consumer<DbProviderForStoreOperator>(
                builder: (context1,value,child) {

                  // Initialize these lists

                  List<Map<String, dynamic>> fiveGallonLoadingListt = [];
                  List<Map<String, dynamic>> fiveGallonUnloadingListt = [];
                  fiveGallonLoadingListt = value.fiveGallonLoadingListt;
                  fiveGallonUnloadingListt = value.fiveGallonUnloadingListt;

                  List<String> allTransferIds = value.getAllTransferIds();

                  List<String> getAllUniqueProductNames(List<Map<String, dynamic>> list1, List<Map<String, dynamic>> list2) {
                    Set<String> productNames = {};

                    for (var item in list1) {
                      productNames.add(item["productName"]);
                    }

                    for (var item in list2) {
                      productNames.add(item["productName"]);
                    }

                    return productNames.toList();
                  }



                  // Get all unique pet bottle product names
                  List<String> allPetBottleProducts = getAllUniqueProductNames(
                      value.petBottlesLoadingList,
                      value.petBottlesUnloadingList
                  );

                  // Get all unique accessory product names
                  List<Map<String, dynamic>> totalAccessoriesStock =
                  value.calculateTotalStockForDailyClosingExecutive(
                      value.accessoriesLoadingList,
                      value.accessoriesUnloadingList
                  );
                  List<String> allAccessoryProducts = getAllUniqueProductNames(
                      value.accessoriesLoadingList,
                      value.accessoriesUnloadingList
                  );

                return Scaffold(
                    backgroundColor: whiteF7F7,
                    appBar: Appbar_Widget(
                        title: "Daily Final Closing",
                        onBackPressed: () {
                          Navigator.pop(
                            context,
                          );
                        },
                        height: height / 12.7),
                    body: SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            BottleTrackerTable(),
                          ],
                        ),
                      ),
                    ),
                    bottomNavigationBar: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 23),
                      child: PrimaryButton_Widget(
                          text: "Daily Final Closing",
                          onPressed: () => showDialog(
                            context: context,
                            builder: (context) =>
                                AlertBox_ProcessCompletedForStoreOperator(
                                  onCancel: () async{
                                    SharedPreferences prefs = await SharedPreferences.getInstance();

                                    String? operatorRegionId = prefs.getString('operatorRegionId');

                                    callNext(NavBar_storeOparator(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,regionId: operatorRegionId??"",), context);
                                  },
                                  onConfirm: () async {
                                    // Show loading indicator
                                    showDialog(
                                      context: context,
                                      barrierDismissible: false,
                                      builder: (BuildContext context) {
                                        return Center(child: CircularProgressIndicator());
                                      },
                                    );

                                    try {

                                      print("Transfer IDs to update: ${allTransferIds.length}");
                                      for (String id in allTransferIds) {
                                        print("ID: $id");
                                      }
                                      await value.updateExecutiveStatus(salesExecutiveName??'');
                                      await value.addApprovalStatusForExe(salesExecutiveid??'',salesExecutiveName??'');

                                      // Close loading dialog
                                      Navigator.of(context).pop();

                                      // Navigate back to main screen
                                      Future.delayed(Duration(milliseconds: 500), () {
                                        callNextReplacement(NavBar_storeOparator(addedByName: addedByName,addedById: addedById,addedByPhone: addedByPhone,regionId: '',), context);
                                      });
                                    } catch (e) {
                                      // Close loading dialog
                                      Navigator.of(context).pop();

                                      // Show error message
                                      ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(content: Text("Error updating status: $e"))
                                      );
                                    }
                                  },
                                ),
                          ),
                      ),
                    )
                );
              }
          );
        }
  }


class AlertBox_ProcessCompletedForStoreOperator extends StatelessWidget {
  final VoidCallback onCancel;
  final VoidCallback onConfirm;

  AlertBox_ProcessCompletedForStoreOperator({
    super.key,
    required this.onCancel,
    required this.onConfirm,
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text_Widget(
                text: 'Closing Completed',
                fontSize: font16,
                fontweight: wt500,
              ),
              Text_Widget(
                text:
                'Daily Closing Process completed. Confirm to update in records.',
                fontSize: font12,
                fontweight: wt400,
              ),
            ],
          ),
          sizedBoxHT25,
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              InkWell(
                onTap: onCancel,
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
                onTap: onConfirm,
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
            ],
          )
        ],
      ),
    );
  }
}



class ProductCard extends StatelessWidget {
  const ProductCard(
      {super.key,
        required this.productName,
        required this.productImage,
        required this.loadedCount,
        required this.unloadedCount});
  final String productName;
  final String productImage;
  final int loadedCount;
  final int unloadedCount;
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Container(
      margin: EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
      //margin: EdgeInsets.symmetric(horizontal: 3, vertical: 8),
      width: width / 1.1,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: whiteFFFF,
      ),
      child: Row(
        children: [
          Flexible(
            flex: 5,
            child: Row(
              children: [
                Container(
                  height: height / 19,
                  width: width / 8,
                  margin: EdgeInsets.only(right: 4),
                  padding: EdgeInsets.all(6),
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
                  child: Image(
                    image: AssetImage(productImage),
                  ),
                ),
                Expanded(
                  child: Text_Widget(
                    text: productName,
                    fontSize: font14,
                    textOverflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          //const Spacer(),
          Flexible(
            flex: 3,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Icon(
                        CupertinoIcons.arrow_up_circle_fill,
                        size: 24,
                        color: greenA140,
                      ),
                      Text_Widget(
                        text: loadedCount.toString(),
                        fontSize: font16,
                        fontweight: wt600,
                      ),
                    ],
                  ),
                ),
                sizedBoxWT5,
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Icon(
                        CupertinoIcons.arrow_down_circle_fill,
                        size: 24,
                        color: grey5D5D,
                      ),
                      Text_Widget(
                        text: unloadedCount.toString(),
                        fontSize: font16,
                        fontweight: wt600,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
