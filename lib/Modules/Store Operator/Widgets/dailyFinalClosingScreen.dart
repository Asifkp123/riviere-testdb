import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';

import '../../../Constants/SizedBox.dart';
import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Constants/my_functions.dart';
import '../../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../Provider/DbProviderForStoreOperator.dart';
import '../views/navBar_StoreOperator/navBar_storeOperator.dart';
import '../views/routeHomeScreen/Widget/LoadedAndUnLoadedList_Approved.dart';
import 'dailyClosingTable.dart';


class DailyfinalclosingscreenForRoute extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  final String? routeName;
  final bool isApprovalPending;
  String regionId;
  String routeid;
  DailyfinalclosingscreenForRoute({
    super.key,
    required this.addedByPhone,
    required this.addedById,
    required this.addedByName,
    this.routeName,
    this.isApprovalPending = false,
    required this.regionId,
    required this.routeid,

  });


  @override
  Widget build(BuildContext context) {




    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Consumer<DbProviderForStoreOperator>(
        builder: (context1,value,child) {
          List<Map<String, dynamic>> fiveGallonLoadingList = [];
          List<Map<String, dynamic>> fiveGallonUnloadingList = [];
          fiveGallonLoadingList = value.fiveGallonLoadingListForRoute;
          fiveGallonUnloadingList = value.fiveGallonUnloadingListForRoute;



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
              value.petBottlesLoadingListForRoute,
              value.petBottlesUnloadingListForRoute
          );

          // Get all unique accessory product names
          List<Map<String, dynamic>> totalAccessoriesStock =
          value.calculateTotalStockForDailyClosingRoute(
              value.accessoriesLoadingListForRoute,
              value.accessoriesUnloadingListForRoute
          );

          List<String> getAllUniqueAccessoryNames(List<Map<String, dynamic>> list1, List<Map<String, dynamic>> list2) {
            Set<String> productNames = {};

            for (var item in list1) {
              productNames.add(item["productName"]);
            }

            for (var item in list2) {
              productNames.add(item["productName"]);
            }

            return productNames.toList();
          }


          List<String> allAccessoryProducts = getAllUniqueAccessoryNames(
              value.accessoriesLoadingListForRoute,
              value.accessoriesUnloadingListForRoute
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

              bottomNavigationBar: isApprovalPending
                  ? null
                  :Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 23),
                child: PrimaryButton_Widget(
                  text: "Daily Final Closing",
                  onPressed: () => showDialog(
                    context: context,
                    builder: (context) =>
                        AlertBox_ProcessCompletedForStoreOperator(
                          onCancel: () {
                            callNext(NavBar_storeOparator(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,regionId: '',), context);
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
                              List<String> allTransferIds = value.getAllTransferIdsForRoute().cast<String>();
                              // Call the function to update status
                              print("Transfer IDs to update: ${allTransferIds.length}");
                              for (String id in allTransferIds) {
                                print("ID: $id");
                              }
                              await value.updateRouteStatus(routeName??'');
                              await value.addApprovalStatusForRoute(routeid,routeName??'',);

                              Navigator.of(context).pop();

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
      margin: EdgeInsets.symmetric(vertical: 3),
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
