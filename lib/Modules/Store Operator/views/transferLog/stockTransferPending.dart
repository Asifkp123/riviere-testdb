import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Store%20Operator/Provider/DbProviderForStoreOperator.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../stockTransfer1_ForStoreOperator.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/my_functions.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../stockTransfer1_ForStoreOperator.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/my_functions.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../stockTransfer1_ForStoreOperator.dart';
import '../routeHomeScreen/Widget/LoadedAndUnLoadedList_Approved.dart';

class StockTransferPending_storeOperator extends StatelessWidget {
  const StockTransferPending_storeOperator({super.key});

  // @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    // WidgetsBinding.instance.addPostFrameCallback((_) async{
    //   final provider = Provider.of<DbProviderForStoreOperator>(context, listen: false);
    // await provider.getPendingData();
    // });

    return Consumer<DbProviderForStoreOperator>(
        builder: (context, value, child) {
        return RefreshIndicator(
          onRefresh: () async {
            await value.getPendingData();
          },
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12,),
              child: Column(
                children: [
                 sizedBoxHT10,
                  if (value.isLoadingTransferData)
                    Container(
                      height: MediaQuery.of(context).size.height * 0.6,
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 5),
                            SizedBox(height: 16),
                            Text_Widget(
                              text: "Loading Transfer Data...",
                              fontSize: font14,
                              fontweight: wt400,
                              color: grey5454,
                            ),
                          ],
                        ),
                      ),
                    )
                  else if (!value.isLoadingTransferData &&
                      value.filteredLoadedOnlyPendingList.isEmpty &&
                      value.filteredLoadedAndUnloadedPendingList.isEmpty &&
                      value.filteredUnloadedOnlyPendingList.isEmpty)
                    Container(
                      height: MediaQuery.of(context).size.height * 0.6,
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.inbox_outlined,
                              size: 64,
                              color: grey5454.withOpacity(0.5),
                            ),
                            SizedBox(height: 16),
                            Text_Widget(
                              text: "No Pending Transfers",
                              fontSize: font16,
                              fontweight: wt500,
                              color: grey5454,
                            ),
                            SizedBox(height: 8),
                            Text_Widget(
                              text: "All transfers have been processed",
                              fontSize: font12,
                              fontweight: wt400,
                              color:Colors.transparent,
                            ),
                          ],
                        ),
                      ),
                    ),
                  if (value.filteredLoadedOnlyPendingList.isNotEmpty)
                  ListView.builder(
                    itemCount: value.filteredLoadedOnlyPendingList.length,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      final transfer = value.filteredLoadedOnlyPendingList[index];
                      return Container(
          
                        margin: EdgeInsets.symmetric(vertical: 12),
                        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(13),
                          boxShadow: [
                            BoxShadow(
                              color: grey.withOpacity(0.2),
                              spreadRadius: 1,
                              blurRadius: 4,
                              offset: const Offset(0, 1),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      if (transfer.executiveName != null && transfer.executiveName!.isNotEmpty)
                                        SizedBox(
                                          width: 250,
                                          child: Text_Widget(
                                            text: "Executive Name: ${transfer.executiveName}",
                                            fontSize: font16,
                                            fontweight: wt500,
                                          ),
                                        )
                                      else
                                        Text_Widget(
                                          text: "Route No: ${transfer.transferToRoute != null && transfer.transferToRoute!.isNotEmpty ? transfer.transferToRoute : 'N/A'}",
                                          fontSize: font16,
                                          fontweight: wt500,
                                        ),
          
                                      Text_Widget(
                                        text: value.formatDate(transfer.addedDate ?? 'No Date'),
                                        fontSize: font14,
                                        fontweight: wt500,
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text_Widget(
                                        text: transfer.transferStatus?? 'No Status',
                                        fontSize: font14,
                                        fontweight: wt500,
                                        color: greenB315,
                                      ),
                                      Text_Widget(
                                        text: value.formatTime(transfer.addedDate ?? 'No Time'),
                                        fontSize: font14,
                                        fontweight: wt500,
                                        color: grey5454,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            StockTransferContainer_Widget(
                              title: 'Loaded',
                              filledCount: transfer.fiveGallonBottle ?? 0,
                              emptyCount: transfer.emptyFiveGallonBottle ?? 0,
                              items: [
                                // Map five gallon bottle info
                                {
                                  'label': 'Five Gallon Bottle',
                                  'count': (transfer.fiveGallonBottle ?? 0).toString(),
                                },
                                {
                                  'label': 'Empty Five Gallon Bottle',
                                  'count': (transfer.emptyFiveGallonBottle ?? 0).toString(),
                                },
                                // Convert otherProducts list to the correct format
                                if (transfer.otherProducts != null)
                                  ...List.generate(transfer.otherProducts!.length, (index) {
                                    var product = transfer.otherProducts![index];
                                    return {
                                      'label': product['productName'] ?? 'Product ${index + 1}',
                                      'count': (product['quantity'] ?? 0).toString(),
                                    };
                                  }),
                              ],
                              icon: CupertinoIcons.arrow_up_circle_fill,
                              color: greenA140,
                              backgroundColor: Color.fromRGBO(186, 255, 186, 0.5),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          
          
                  // loaded and unloaded list..........
                  if (value.filteredLoadedAndUnloadedPendingList.isNotEmpty)
                  sizedBoxHT15,
                  ListView.builder(
                    shrinkWrap: true,
                    itemCount: value.filteredLoadedAndUnloadedPendingList.length ~/ 2,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      // Find the loaded and unloaded transfers with the same ID
                      final loadedTransfer = value.filteredLoadedAndUnloadedPendingList.firstWhere(
                              (t) => t.transferId == value.filteredLoadedAndUnloadedPendingList[index * 2].transferId && t.transferType == "LOADED"
                      );
                      final unloadedTransfer = value.filteredLoadedAndUnloadedPendingList.firstWhere(
                              (t) => t.transferId == value.filteredLoadedAndUnloadedPendingList[index * 2].transferId && t.transferType == "UNLOADED"
                      );
          
                      return Container(
                        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: grey.withOpacity(0.2),
                              spreadRadius: 1,
                              blurRadius: 4,
                              offset: const Offset(0, 1),
                            ),
                          ],
                        ),
                        margin: const EdgeInsets.only(bottom: 8), // Add spacing if needed
                        child: Column(
                          children: [
                            // Header Section (Route & Date)
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      if (loadedTransfer.executiveName != null && loadedTransfer.executiveName!.isNotEmpty)
                                        Text_Widget(
                                          text: "Executive Name: ${loadedTransfer.executiveName}",
                                          fontSize: font16,
                                          fontweight: wt500,
                                        )
                                      else
          
                                        Text_Widget(
                                          text: "Route No: ${loadedTransfer.transferToRoute != null && loadedTransfer.transferToRoute!.isNotEmpty ? loadedTransfer.transferToRoute : 'N/A'}",
                                          fontSize: font16,
                                          fontweight: wt500,
                                        ),
                                      Text_Widget(
                                        text: value.formatDate(loadedTransfer.addedDate?? 'no Date'),
                                        fontSize: font14,
                                        fontweight: wt500,
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text_Widget(
                                        text: loadedTransfer.transferStatus?? 'No Status',
                                        fontSize: font14,
                                        fontweight: wt500,
                                        color: greenB315,
                                      ),
                                      Text_Widget(
                                        text: value.formatTime(loadedTransfer.addedDate?? 'no Time'),
                                        fontSize: font14,
                                        fontweight: wt500,
                                        color: grey5454,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
          
                            // For the loadedAndUnloadedList section
                            StockTransferContainer_WidgetClose(
                              title: 'Loaded',
                              filledCount: loadedTransfer.fiveGallonBottle ?? 0,
                              emptyCount: loadedTransfer.emptyFiveGallonBottle ?? 0,
                              items: [
                                // Map five gallon bottle info
                                {
                                  'label': 'Five Gallon Bottle',
                                  'count': (loadedTransfer.fiveGallonBottle ?? 0).toString(),
                                },
                                {
                                  'label': 'Empty Five Gallon Bottle',
                                  'count': (loadedTransfer.emptyFiveGallonBottle ?? 0).toString(),
                                },
                                // Handle otherProducts - this fixes the Iterable error
                                if (loadedTransfer.otherProducts != null)
                                  ...(() {
                                    List<Map<String, String>> result = [];
                                    // Check if otherProducts is a List
                                    if (loadedTransfer.otherProducts! is List) {
                                      for (var item in loadedTransfer.otherProducts as List) {
                                        result.add({
                                          'label': item["productName"] ?? 'Unknown Product',
                                          'count': (item["quantity"] ?? 0).toString(),
                                        });
                                      }
                                    }
                                    // Check if otherProducts is a Map
                                    else if (loadedTransfer.otherProducts! is Map) {
                                      (loadedTransfer.otherProducts as Map).forEach((key, value) {
                                        if (value is Map && value.containsKey("productName") && value.containsKey("quantity")) {
                                          result.add({
                                            'label': value["productName"] ?? 'Unknown Product',
                                            'count': (value["quantity"] ?? 0).toString(),
                                          });
                                        } else {
                                          result.add({
                                            'label': key.toString(),
                                            'count': value.toString(),
                                          });
                                        }
                                      });
                                    }
                                    return result;
                                  })(),
                              ],
                              icon: CupertinoIcons.arrow_up_circle_fill,
                              color: greenA140,
                              backgroundColor: const Color.fromRGBO(186, 255, 186, 0.5),
                              items2: [],
                            ),
          
                            // For the loadedAndUnloadedList section
                            StockTransferContainer_WidgetClose(
                              title: 'Unloaded',
                              filledCount: unloadedTransfer.fiveGallonBottle ?? 0,
                              emptyCount: unloadedTransfer.emptyFiveGallonBottle ?? 0,
                              items: [
                                // Map five gallon bottle info
                                {
                                  'label': 'Five Gallon Bottle',
                                  'count': (unloadedTransfer.fiveGallonBottle ?? 0).toString(),
                                },
                                {
                                  'label': 'Empty Five Gallon Bottle',
                                  'count': (unloadedTransfer.emptyFiveGallonBottle ?? 0).toString(),
                                },
                                // Handle otherProducts - this fixes the Iterable error
                                if (unloadedTransfer.otherProducts != null)
                                  ...(() {
                                    List<Map<String, String>> result = [];
                                    // Check if otherProducts is a List
                                    if (unloadedTransfer.otherProducts! is List) {
                                      for (var item in unloadedTransfer.otherProducts as List) {
                                        result.add({
                                          'label': item["productName"] ?? 'Unknown Product',
                                          'count': (item["quantity"] ?? 0).toString(),
                                        });
                                      }
                                    }
                                    // Check if otherProducts is a Map
                                    else if (unloadedTransfer.otherProducts! is Map) {
                                      (unloadedTransfer.otherProducts as Map).forEach((key, value) {
                                        if (value is Map && value.containsKey("productName") && value.containsKey("quantity")) {
                                          result.add({
                                            'label': value["productName"] ?? 'Unknown Product',
                                            'count': (value["quantity"] ?? 0).toString(),
                                          });
                                        } else {
                                          result.add({
                                            'label': key.toString(),
                                            'count': value.toString(),
                                          });
                                        }
                                      });
                                    }
                                    return result;
                                  })(),
                              ],
                              icon: CupertinoIcons.arrow_down_circle_fill,
                              color: grey5454,
                              backgroundColor: Color.fromRGBO(255, 208, 202, 0.5),
                              items2: [],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          
          
                  // unlode section.......
                  if (value.filteredUnloadedOnlyPendingList.isNotEmpty)
                  sizedBoxHT15,
                  ListView.builder(
                    itemCount: value.filteredUnloadedOnlyPendingList.length,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      final transfer = value.filteredUnloadedOnlyPendingList[index];
                      return Container(
                        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: grey.withOpacity(0.2),
                              spreadRadius: 1,
                              blurRadius: 4,
                              offset: const Offset(0, 1),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      if (transfer.executiveName != null && transfer.executiveName!.isNotEmpty)
                                        Text_Widget(
                                          text: "Executive Name: ${transfer.executiveName}",
                                          fontSize: font16,
                                          fontweight: wt500,
                                        )
                                      else
                                        Text_Widget(
                                          text: "Route No: ${transfer.transferToRoute != null && transfer.transferToRoute!.isNotEmpty ? transfer.transferToRoute : 'N/A'}",
                                          fontSize: font16,
                                          fontweight: wt500,
                                        ),
          
                                      Text_Widget(
                                        text: value.formatDate(transfer.addedDate?? 'no Date'),
                                        fontSize: font14,
                                        fontweight: wt500,
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text_Widget(
                                        text: transfer.transferStatus?? 'No Status',
                                        fontSize: font14,
                                        fontweight: wt500,
                                        color: greenB315,
                                      ),
                                      Text_Widget(
                                        text: value.formatTime(transfer.addedDate?? 'no Time'),
                                        fontSize: font14,
                                        fontweight: wt500,
                                        color: grey5454,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            StockTransferContainer_Widget(
                              title: 'Unloaded',
                              filledCount: transfer.fiveGallonBottle ?? 0,
                              emptyCount: transfer.emptyFiveGallonBottle ?? 0,
                              items: [
                                // Map five gallon bottle info
                                {
                                  'label': 'Five Gallon Bottle',
                                  'count': (transfer.fiveGallonBottle ?? 0).toString(),
                                },
                                {
                                  'label': 'Empty Five Gallon Bottle',
                                  'count': (transfer.emptyFiveGallonBottle ?? 0).toString(),
                                },
                                // Convert otherProducts list to the correct format
                                if (transfer.otherProducts != null)
                                  ...List.generate(transfer.otherProducts!.length, (index) {
                                    var product = transfer.otherProducts![index];
                                    return {
                                      'label': product['productName'] ?? 'Product ${index + 1}',
                                      'count': (product['quantity'] ?? 0).toString(),
                                    };
                                  }),
                              ],
                              icon: CupertinoIcons.arrow_down_circle_fill,
                              color: grey5454,
                              backgroundColor: Color.fromRGBO(255, 208, 202, 0.5),
                            ),
                          ],
                        ),
                      );
                    },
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

