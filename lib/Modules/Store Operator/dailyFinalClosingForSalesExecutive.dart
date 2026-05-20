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
import 'Provider/StoreOperator_provider.dart';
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

      var height = MediaQuery.of(context).size.height;
      var width = MediaQuery.of(context).size.width;

            return Consumer<DbProviderForStoreOperator>(
                builder: (context1,value,child) {

                  List<String> allTransferIds = value.getAllTransferIds();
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
                    body: SafeArea(
                      child: SingleChildScrollView(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              BottleTrackerTableExecutive(),
                            ],
                          ),
                        ),
                      ),
                    ),
                    bottomNavigationBar: SafeArea(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 23),
                        child: PrimaryButton_Widget(
                            text: "Daily Final Closing",
                            onPressed: () => showDialog(
                              context: context,
                              builder: (context) =>
                                  AlertBox_ProcessCompletedForStoreOperator(
                                    onCancel: () async{
                      
                                      back(context);
                      
                                      // callNext(NavBar_storeOparator(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,regionId: operatorRegionId??"",), context);
                                    },
                                    onConfirm: () async {
                                      SharedPreferences prefs = await SharedPreferences.getInstance();
                                      String? staffRegion = prefs.getString('operatorRegion');
                                      String? operatorRegionId = prefs.getString('operatorRegionId');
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
                                        value.statusSetting(from: "closing",executiveId: salesExecutiveid);
                                        await value.updateExecutiveStatus(salesExecutiveName??'');
                                        await value.addApprovalStatusForExe(salesExecutiveid??'',salesExecutiveName??'');
                      
                                        // Close loading dialog
                                        Navigator.of(context).pop();
                      
                                        // Navigate back to main screen
                                        Future.delayed(Duration(milliseconds: 500), () {
                                          Provider.of<StoreOperator_provider>(context, listen: false).resetNavigation();
                                          final storePro = Provider.of<StoreOperator_provider>(context, listen: false);
                                          storePro.updateTabIndex(0);
                                          callNextReplace(NavBar_storeOparator(addedByName: addedByName,addedById: addedById,addedByPhone: addedByPhone,regionId: operatorRegionId??"",regionName: staffRegion,), context);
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
class BottleTrackerTableExe extends StatelessWidget {
  const BottleTrackerTableExe({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final dbprovider = Provider.of<DbProviderForStoreOperator>(context, listen: false);
    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      child: Column(
        children: [
          // 5 Gallon Bottle Header
          Container(
            width: double.infinity,
            color: const Color(0xFF0099CC),
            padding: const EdgeInsets.symmetric(vertical: 12.0),
            child: const Text(
              '5 Gallon Bottle',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16.0,
              ),
              textAlign: TextAlign.center,
            ),
          ),


          // _buildDataRow('Total Loaded', dbprovider.totalLoadedCount.toString()),
          // _buildDataRow('Total Sales', dbprovider.totalSalesCount.toString()),
          // _buildDataRow('Damaged',dbprovider.damagedCount.toString() ),
          // _buildDataRow('Balance', dbprovider.balance.toString()),
          // _buildDataRow('New Agreement', dbprovider.newAgreementCount.toString()),
          // _buildDataRow('Extra Agreement', dbprovider.extraAgreementCount.toString()),
          // _buildDataRow('Return Agreement', dbprovider.returnAgreementCount.toString()),
          // _buildDataRow('Cancel Agreement', dbprovider.cancelAgreementCount.toString()),
          // _buildDataRow('Loss Agreement', dbprovider.lostAgreementCount.toString()),
          // _buildDataRow('Short', dbprovider.shortageCount.toString()),
          // _buildDataRow('Add',  dbprovider.excessCount.toString()),
          // _buildDataRow('Empty', dbprovider.totalEmptybottleCount.toString()),


          _buildDataRow('Total Loaded',
              dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.totalLoadedCount.toString()),

          _buildDataRow('Total Sales',
              dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.totalSalesCount.toString()),

          _buildDataRow('Damaged',
              dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.damagedCount.toString()),

          _buildDataRow('Balance',
              dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.balance.toString()),

          // _buildDataRow('New Agreement',
          //     dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.newAgreementCount.toString()),
          //
          // _buildDataRow('Extra Agreement',
          //     dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.extraAgreementCount.toString()),
          //
          // _buildDataRow('Return Agreement',
          //     dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.returnAgreementCount.toString()),
          //
          // _buildDataRow('Cancel Agreement',
          //     dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.cancelAgreementCount.toString()),
          //
          // _buildDataRow('Loss Agreement',
          //     dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.lostAgreementCount.toString()),

          _buildDataRow('Short',
              dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.shortageCount.toString()),

          _buildDataRow('Add',
              dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.excessCount.toString()),

          _buildDataRow('Empty',
              dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.totalEmptybottleCount.toString()),




          dbprovider.dailyProductSummaryList.isEmpty
              ? SizedBox(height: 10)
              : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Accessory Header
              Container(
                color: const Color(0xFF0099CC),
                child: Row(
                  children: const [
                    Expanded(
                      flex: 2,
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
                        child: Text(
                          'Accessories',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
                        child: Text(
                          'Issued',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
                        child: Text(
                          'Return',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Accessory Rows
              ...dbprovider.dailyProductSummaryList.map((item) {
                return _buildAccessoryRow(
                  item.name,
                  item.loaded.toString(),
                  item.unloaded.toString(),
                );
              }).toList(),
            ],
          ),

          // // Accessory Header
          // Container(
          //   color: const Color(0xFF0099CC),
          //   child: Row(
          //     children: const [
          //       Expanded(
          //         flex: 2,
          //         child: Padding(
          //           padding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
          //           child: Text(
          //             'Accessories',
          //             style: TextStyle(
          //               color: Colors.white,
          //               fontWeight: FontWeight.bold,
          //             ),
          //             textAlign: TextAlign.center,
          //           ),
          //         ),
          //       ),
          //       Expanded(
          //         child: Padding(
          //           padding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
          //           child: Text(
          //             'Issued',
          //             style: TextStyle(
          //               color: Colors.white,
          //               fontWeight: FontWeight.bold,
          //             ),
          //             textAlign: TextAlign.center,
          //           ),
          //         ),
          //       ),
          //       Expanded(
          //         child: Padding(
          //           padding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
          //           child: Text(
          //             'Return',
          //             style: TextStyle(
          //               color: Colors.white,
          //               fontWeight: FontWeight.bold,
          //             ),
          //             textAlign: TextAlign.center,
          //           ),
          //         ),
          //       ),
          //     ],
          //   ),
          // ),
          //
          // // Accessory rows
          // Column(
          //   crossAxisAlignment: CrossAxisAlignment.start,
          //   children: dbprovider.dailyProductSummaryList.map((item) {
          //     return _buildAccessoryRow(
          //       item.name,
          //       item.loaded.toString(),
          //       item.unloaded.toString(),
          //     );
          //   }).toList(),
          // )

        ],
      ),
    );
  }

  // Helper method for bottle data rows
  Widget _buildDataRow(String label, String value) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade300, width: 1.0),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
              child: Text(
                label,
                style: const TextStyle(
                  fontWeight: FontWeight.normal,
                ),
              ),
            ),
          ),
          Container(
            width: 1.0,
            height: 40.0,
            color: Colors.grey.shade300,
          ),
          Expanded(
            flex: 1,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
              child: Text(
                value,
                textAlign: TextAlign.right,
                style: const TextStyle(
                  fontWeight: FontWeight.normal,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Helper method for accessory rows
  Widget _buildAccessoryRow(String accessory, String issued, String returned) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade300, width: 1.0),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
              child: Text(
                accessory,
                style: const TextStyle(
                  fontWeight: FontWeight.normal,
                ),
              ),
            ),
          ),
          Container(
            width: 1.0,
            height: 40.0,
            color: Colors.grey.shade300,
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
              child: Text(
                issued,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.normal,
                ),
              ),
            ),
          ),
          Container(
            width: 1.0,
            height: 40.0,
            color: Colors.grey.shade300,
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
              child: Text(
                returned,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.normal,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
