import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Store%20Operator/Provider/DbProviderForStoreOperator.dart';
import 'package:riviere/Modules/Store%20Operator/Provider/StoreOperator_provider.dart';
import 'package:riviere/Modules/Store%20Operator/views/transferLog/stockRejectedListScreen.dart';
import 'package:riviere/Modules/Store%20Operator/views/transferLog/stockTransferApproved.dart';
import 'package:riviere/Modules/Store%20Operator/views/transferLog/stockTransferPending.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../Driver/views/stockTransferScreen/RejectedStockTransfersScreen.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';
import 'package:intl/intl.dart';

class StockTransferScreen_StoreOprator extends StatelessWidget {
  const StockTransferScreen_StoreOprator({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return ChangeNotifierProvider(
      create: (_) => StoreOperator_provider(),
      child: DefaultTabController(
        length: 3,
        child: Consumer<DbProviderForStoreOperator>(
          builder: (context1,value,child) {
            int pendingCount = value.filteredLoadedOnlyPendingList.length +
                value.filteredUnloadedOnlyPendingList.length +
                value.filteredLoadedAndUnloadedPendingList.length;

            int approveCount = value.filteredLoadedOnlyApprovedList.length +
                value.filteredUnloadedOnlyApprovedList.length +
                value.filteredLoadedAndUnloadedApprovedList.length;

            int rejectedCount = value.filteredLoadedOnlyRejectedList.length +
                value.filteredUnloadedOnlyRejectedList.length +
                value.filteredLoadedAndUnloadedRejectedList.length;

            return Scaffold(
              backgroundColor: whiteF7F7,
              appBar: PreferredSize(
                preferredSize: const Size.fromHeight(125
                ),
                child: Container(
                  color: whiteF7F7,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Consumer<DbProviderForStoreOperator>(
                        builder: (context, value, child) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                            child: Row(
                              children: [
                                Expanded(
                                  child: TextField(
                                    onChanged: (text) => value.setSearchQueryTransferLog(text),
                                    decoration: InputDecoration(
                                      hintText: 'Search staff name, route...',
                                      prefixIcon: const Icon(Icons.search, color: Colors.grey),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(8.0),
                                        borderSide: BorderSide(color: Colors.grey.shade300),
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(8.0),
                                        borderSide: BorderSide(color: Colors.grey.shade300),
                                      ),
                                      filled: true,
                                      fillColor: Colors.white,
                                      contentPadding: const EdgeInsets.symmetric(vertical: 0),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                InkWell(
                                  onTap: () async {
                                    showDialog(
                                      context: context,
                                      builder: (BuildContext dialogContext) {
                                        PickerDateRange? pickedRange;
                                        return AlertDialog(
                                          title: const Text('Select Date Range'),
                                          content: SizedBox(
                                            height: 300,
                                            width: 320,
                                            child: SfDateRangePicker(
                                              selectionMode: DateRangePickerSelectionMode.range,
                                              initialSelectedRange: value.transferLogStartDate != null && value.transferLogEndDate != null
                                                  ? PickerDateRange(value.transferLogStartDate, value.transferLogEndDate)
                                                  : null,
                                              maxDate: DateTime.now(),
                                              onSelectionChanged: (DateRangePickerSelectionChangedArgs args) {
                                                pickedRange = args.value;
                                              },
                                            ),
                                          ),
                                          actions: [
                                            TextButton(
                                              onPressed: () {
                                                Navigator.pop(dialogContext);
                                                value.clearTransferLogDateRange();
                                              },
                                              child: const Text("Clear", style: TextStyle(color: Colors.red)),
                                            ),
                                            TextButton(
                                              onPressed: () => Navigator.pop(dialogContext),
                                              child: const Text("Cancel"),
                                            ),
                                            ElevatedButton(
                                              style: ElevatedButton.styleFrom(backgroundColor: blue3F9D),
                                              onPressed: () {
                                                if (pickedRange != null && pickedRange!.startDate != null) {
                                                  final start = pickedRange!.startDate!;
                                                  final end = pickedRange!.endDate ?? start;
                                                  value.setTransferLogDateRange(start, end);
                                                }
                                                Navigator.pop(dialogContext);
                                              },
                                              child: const Text("OK", style: TextStyle(color: Colors.white)),
                                            ),
                                          ],
                                        );
                                      },
                                    );
                                  },
                                  child: Container(
                                    height: 48,
                                    padding: const EdgeInsets.symmetric(horizontal: 12.0),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(8.0),
                                      border: Border.all(color: Colors.grey.shade300),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        const Icon(Icons.date_range, color: Colors.grey),
                                        if (value.transferLogStartDate != null) ...[
                                          const SizedBox(width: 8),
                                          Text(
                                            value.transferLogEndDate == value.transferLogStartDate || value.transferLogEndDate == null
                                                ? DateFormat('dd/MM/yy').format(value.transferLogStartDate!)
                                                : "${DateFormat('dd/MM/yy').format(value.transferLogStartDate!)} - ${DateFormat('dd/MM/yy').format(value.transferLogEndDate!)}",
                                            style: TextStyle(
                                              fontSize: 14,
                                              color: Colors.black87,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                          InkWell(
                                            onTap: () {
                                              value.clearTransferLogDateRange();
                                            },
                                            child: const Icon(Icons.close, size: 18, color: Colors.grey),
                                          ),
                                        ]
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }
                      ),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Consumer<DbProviderForStoreOperator>(
                          builder: (context22,value22,child) {
                            return Consumer<StoreOperator_provider>(
                              builder: (context, tabProvider, child) {
                            return
                              value22.isLoadingApproved?
                                  Center(child: CircularProgressIndicator()):
                              TabBar(
                                onTap: (index) {
                                  tabProvider.updateTabIndex(index);
                                  if (index == 0) {
                                    value.getPendingData();
                                  } else if (index == 1) {
                                    value.getApprovedData();
                                    // value.resetAllStockValues();
                                  } else if (index == 2) {
                                    value.getRejectedData();
                                  }
                                },
                              indicatorColor: blue8ED0,
                              labelColor: black1111,
                              unselectedLabelColor: black1111,
                              labelStyle: TextStyle(fontSize: font22, fontWeight: wt500),
                              unselectedLabelStyle: TextStyle(fontSize: font14, fontWeight: wt400),
                              dividerColor: Colors.transparent,
                              isScrollable: true,
                              tabAlignment: TabAlignment.start,
                              tabs: [
                                Tab(
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Text('Pending'),
                                      const SizedBox(width: 8),
                                      tabProvider.selectedTabIndex == 0
                                          ? Container(
                                              height: 32,
                                              width: 32,
                                              decoration: const BoxDecoration(
                                                color: Colors.white,
                                                shape: BoxShape.circle,
                                              ),
                                              child: Center(
                                                child: Text(
                                                  pendingCount.toString(),
                                                  style: TextStyle(
                                                    color: black1111,
                                                    fontSize: 18,
                                                    fontWeight: wt600,
                                                  ),
                                                ),
                                              ),
                                            )
                                          : Text(
                                        pendingCount.toString(),
                                              style: TextStyle(
                                                  color: black1111,
                                                  fontSize: 14,
                                                  fontWeight: wt500),
                                            ),
                                    ],
                                  ),
                                ),
                                Tab(
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Text('Approved'),
                                      const SizedBox(width: 8),
                                      tabProvider.selectedTabIndex == 1
                                          ? Container(
                                              height: 32,
                                              width: 32,
                                              decoration: const BoxDecoration(
                                                color: Colors.white,
                                                shape: BoxShape.circle,
                                              ),
                                              child: Center(
                                                child: Text(
                                                  approveCount.toString(),
                                                  style: TextStyle(
                                                    color: black1111,
                                                    fontSize: 18,
                                                    fontWeight: wt600,
                                                  ),
                                                ),
                                              ),
                                            )
                                          : Text(
                                        approveCount.toString(),
                                              style: TextStyle(
                                                  color: black1111,
                                                  fontSize: 14,
                                                  fontWeight: wt500),
                                            ),
                                    ],
                                  ),
                                ),
                                Tab(
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Text('Rejected'),
                                      const SizedBox(width: 8),
                                      tabProvider.selectedTabIndex == 1
                                          ? Container(
                                        height: 32,
                                        width: 32,
                                        decoration: const BoxDecoration(
                                          color: Colors.white,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Center(
                                          child: Text(
                                            rejectedCount.toString(),
                                            style: TextStyle(
                                              color: black1111,
                                              fontSize: 18,
                                              fontWeight: wt600,
                                            ),
                                          ),
                                        ),
                                      )
                                          : Text(
                                        rejectedCount.toString(),
                                        style: TextStyle(
                                            color: black1111,
                                            fontSize: 14,
                                            fontWeight: wt500),
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            );
                          },
                        );
                      }
                    ),
                  ),
                ],
              ),
            ),
          ),
              body: const TabBarView(
                children: [
                  StockTransferPending_storeOperator(),
                  StockTransferApproved_storeOperator(),
                  Stockrejectedlistscreen(),
                ],
              ),
            );
          }
        ),
      ),
    );
  }
}
