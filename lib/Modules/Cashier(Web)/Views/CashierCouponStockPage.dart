
// ignore_for_file: deprecated_member_use

import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Store Operator/modals/class.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';
import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../../store manager (Web)/views/Stock Transfer/stock_transfer_tab_storeweb.dart';
import '../Controllers/casher_controller.dart';
import 'CashierCouponTransferReportPage.dart';

class CashierCouponStockPage extends StatelessWidget {
  final String staffId;
  final String regionId;

  const CashierCouponStockPage({
    super.key,
    required this.staffId,
    required this.regionId,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: whiteFFFF,
      appBar: AppBar(
        title: const Text('Coupons'),
        backgroundColor: whiteFFFF,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Consumer<CashierProvider>(
          builder: (context, controller, _) => Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: whiteFFFF,
              border: Border.all(color: whiteEBEB),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(12),
              ),
            ),
            child: Column(
              children: [
                Align(
                  child: Consumer<CashierProvider>(
                      builder: (context,provider,child) {
                        return Align(
                          alignment: Alignment.centerRight,
                          child: InkWell(
                            onTap: () async {
                  
                  
                              PickerDateRange? pickedRange;
                  
                              await showDialog(
                                barrierDismissible: false,
                                context: context,
                                builder: (dialogContext) {
                                  return StatefulBuilder(
                                    builder: (context, setDialogState) {
                                      return AlertDialog(
                                        title: const Text("Select Date Range"),
                                        content: SizedBox(
                                          width: 300,
                                          height: 350,
                                          child: SfDateRangePicker(
                                            selectionMode: DateRangePickerSelectionMode.range,
                                            initialSelectedRange: provider.startCouponsDate != null && provider.endCouponsDate != null
                                                ? PickerDateRange(provider.startCouponsDate!, provider.endCouponsDate!)
                                                : null,
                                            minDate: DateTime(2020),
                                            maxDate: DateTime.now(),
                                            onSelectionChanged: (DateRangePickerSelectionChangedArgs args) {
                                              setDialogState(() {
                                                pickedRange = args.value;
                                              });
                                            },
                                          ),
                                        ),
                                        actions: [
                                          TextButton(
                                            onPressed: () => Navigator.pop(dialogContext),
                                            child: const Text("Cancel"),
                                          ),
                                          ElevatedButton(
                                            onPressed: (pickedRange != null && pickedRange!.startDate != null)
                                                ? () {
                                              final selectedStart = pickedRange!.startDate!;
                                              final selectedEnd = pickedRange!.endDate ?? selectedStart;
                  
                                              Navigator.pop(dialogContext);
                  
                                              provider.startCouponsDate = selectedStart;
                                              provider.endCouponsDate = selectedEnd;
                                              _handleCategorySelection(provider.selectedCouponTab, context);
                                            }
                                                : null,
                                            child: const Text("OK"),
                                          ),
                                        ],
                                      );
                                    },
                                  );
                                },
                              );
                            },
                            child: Container(
                              width: 250,
                              padding: EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: greyEBEB, width: 1),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text("${DateFormat('dd MMM yyyy')
                                          .format(provider.startCouponsDate!)}-${provider.endCouponsDate==null?"End Date":DateFormat('dd MMM yyyy')
                                          .format(provider.endCouponsDate!)}",
                                      style: GoogleFonts.poppins(
                                        fontSize: 13,
                                        color:black1111

                                      ),
                                      overflow: TextOverflow.ellipsis,
                                      maxLines: 2,
                                    ),
                                  ),
                                  InkWell(
                                       onTap:(){
                                         provider.startCouponsDate=DateTime.now();
                                         provider.endCouponsDate=DateTime.now();
                                         _handleCategorySelection(provider.selectedCouponTab, context);
                                          },
                                    child: const Icon(
                                      Icons.close,
                                      color: blue3F9D,
                                      size: 20,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }
                  ),
                ),
                SizedBox(height: 10),
                Row(
                  children: [

                    Expanded(
                      flex: 3,
                      child: CustomTabBarForSmWeb(
                        onCategorySelected: (category) =>
                            _handleCategorySelection(category, context),
                      ),
                    ),
                    sizedBoxWT20,

                    Expanded(
                      flex: 1,
                      child: InkWell(
                        onTap: () async {
                          showDialog(
                            context: context,
                            barrierDismissible: false,
                            builder: (context) => const Center(
                              child: CircularProgressIndicator(),
                            ),
                          );

                          await controller.fetchAllStaff(regionId);
                          await controller.fetchCoupons(regionId);
                          controller.selectedReportDate = DateTime.now();
                          await controller.fetchCouponTransferReport(staffId, regionId);
                          Navigator.pop(context);
                          callNext(
                            CashierCouponTransferReportPage(
                              regionId: regionId,
                              cashierId: staffId,
                            ),
                            context,
                          );
                        },
                        child: Container(
                          height: 45,
                          decoration: BoxDecoration(
                            color: const Color(0xFF3F51B5),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Center(
                            child: Text(
                              'Report',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),

                    sizedBoxWT20,
                    Expanded(
                      flex: 1,
                      child: InkWell(
                        onTap: () {
                          showCouponStockDialog(context, staffId);
                        },
                        child: Container(
                          height: 45,
                          decoration: BoxDecoration(
                            color: const Color(0xFF3F51B5),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Center(
                            child: Text(
                              'Coupon Stock',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                Expanded(
                  child: SingleChildScrollView(
                    child: Center(
                      child: _buildCategoryContent(
                        context,
                        controller.selectedCouponTab,
                      ),
                    ),
                  ),
                ),

                sizedBoxHT20,
              ],
            ),
          ),
        ),
      ),
    );
  }




  void _handleCategorySelection(String category, BuildContext context) async {
    final cashierProvider =
    Provider.of<CashierProvider>(context, listen: false);

    cashierProvider.setSelectedCouponTab(category);

    if (category == "Approved") {
      if (!cashierProvider.isLoadingCouponApproved) {
        await cashierProvider.getCashierApprovedCoupons(staffId);
      }
    } else if (category == "Pending") {
      if (!cashierProvider.isLoadingCouponPending) {
        await cashierProvider.getCashierPendingCoupons(staffId);
      }
    } else if (category == "Rejected") {
      if (!cashierProvider.isLoadingCouponRejected) {
        await cashierProvider.getCashierRejectedCoupons(staffId);
      }
    }
  }

  Widget _buildCategoryContent(BuildContext context, String category) {
    final provider = Provider.of<CashierProvider>(context);

    bool isLoading = false;
    if (category == "Pending") {
      isLoading = provider.isLoadingCouponPending;
    } else if (category == "Approved") {
      isLoading = provider.isLoadingCouponApproved;
    } else if (category == "Rejected") {
      isLoading = provider.isLoadingCouponRejected;
    }

    if (isLoading) {
      return const SizedBox(
        height: 100,
        child: Center(child: CircularProgressIndicator()),
      );
    }


    return CashierCouponListWidget(selectedTab: category,staffId: staffId,);
  }
}
class CashierCouponListWidget extends StatelessWidget {
  final String selectedTab;
  final String staffId;

  const CashierCouponListWidget({
    super.key,
    required this.selectedTab,
    required this.staffId,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<CashierProvider>(
      builder: (context, value, child) {
        List<TransferModel> currentList = [];

        if (selectedTab == "Pending") {
          currentList = value.cashierCouponPendingList;
        } else if (selectedTab == "Approved") {
          currentList = value.cashierCouponApprovedList;
        } else if (selectedTab == "Rejected") {
          currentList = value.cashierCouponRejectedList;
        }

        // No data check
        if (currentList.isEmpty) {
          return const SizedBox(
            height: 100,
            child: Center(
              child: Text(
                'No Data',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey,
                ),
              ),
            ),
          );
        }

        return ListView.builder(
          itemCount: currentList.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            final transfer = currentList[index];

            Color statusColor;
            if (transfer.transferStatus == 'Pending') {
              statusColor = Colors.orange;
            } else if (transfer.transferStatus == 'Approved') {
              statusColor = green00A82A;
            } else if (transfer.transferStatus == 'Rejected') {
              statusColor = Colors.red;
            } else {
              statusColor = Colors.grey;
            }

            return Container(
              margin: const EdgeInsets.symmetric(vertical: 14),
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(13),
                border: Border.all(
                  color: Colors.purple.withOpacity(0.3),
                  width: 1,
                ),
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
                  // Header Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            transfer.addedByType != "Cashier"?
                            Text_Widget(
                              text: "From: ${transfer.addedByType ?? 'N/A'}",
                              fontSize: font16,
                              fontweight: wt500,
                            ):
                            Text_Widget(
                              text: "To: ${transfer.transferToStaffName ?? 'N/A'}",
                              fontSize: font16,
                              fontweight: wt500,
                            ),
                            Text_Widget(
                              text: value.formatDateStr(transfer.addedDate ?? 'No Date'),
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
                              text: transfer.transferStatus ?? 'No Status',
                              fontSize: font14,
                              fontweight: wt500,
                              color: statusColor,
                            ),
                            Text_Widget(
                              text: value.formatTimeStr(transfer.addedDate ?? 'No Time'),
                              fontSize: font14,
                              fontweight: wt500,
                              color: grey5454,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  StockTransferContainer_Widget_Coupon(
                    title: 'Coupon Transfer',
                    items: [
                      if (transfer.coupons != null)
                        ...List.generate(
                          (transfer.coupons as List).length,
                              (couponIndex) {
                            var coupon = (transfer.coupons as List)[couponIndex];
                            String label = coupon['couponName'] ?? 'Unknown Coupon';
                            var startBook = coupon['START_BOOK'] ??
                                coupon['startBookNumber'] ??
                                coupon['startBook'] ??
                                coupon['START_BOOK_NUMBER'];
                            var endBook = coupon['END_BOOK'] ??
                                coupon['endBookNumber'] ??
                                coupon['endBook'] ??
                                coupon['END_BOOK_NUMBER'];
                            var series = coupon['SERIES_NAME'] ??
                                coupon['seriesName'] ??
                                coupon['serialNumber'] ??
                                coupon['SERIAL_NUMBER'] ??
                                '';
                            if (startBook != null && endBook != null) {
                              String range = series.toString().trim().isNotEmpty
                                  ? "From: $series $startBook  To: $series $endBook"
                                  : "From: $startBook  To: $endBook";
                              label = "$label ($range)";
                            }
                            return {
                              'label': label,
                              'count': (coupon['quantity'] ?? 0).toString(),
                            };
                          },
                        ),
                    ],
                    icon: CupertinoIcons.ticket_fill,
                    color: Colors.purple,
                    backgroundColor: const Color.fromRGBO(230, 200, 255, 0.5),
                  ),
                  if (selectedTab == "Pending" && transfer.addedByType != "Cashier") ...[
                    sizedBoxHT15,
                    Row(
                      children: [
                        Expanded(
                          child: SizedBox(
                            height: 40,
                            child: ElevatedButton(
                              onPressed: () {
                                value.rejectCouponTransfer(
                                  context,
                                  transfer,
                                  staffId,
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.red.shade400,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                elevation: 2,
                              ),
                              child: Text(
                                'Reject',
                                style: TextStyle(
                                  color: whiteFFFF,
                                  fontSize: font14,
                                  fontWeight: wt600,
                                ),
                              ),
                            ),
                          ),
                        ),
                        sizedBoxWT15,
                        Expanded(
                          child: SizedBox(
                            height: 40,
                            child: ElevatedButton(
                              onPressed: () {
                                value.approveCouponTransfer(
                                  context,
                                  transfer,
                                  staffId,
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                elevation: 2,
                              ),
                              child: Text(
                                'Approve',
                                style: TextStyle(
                                  color: whiteFFFF,
                                  fontSize: font14,
                                  fontWeight: wt600,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            );
          },
        );
      },
    );
  }
}


void showCouponStockDialog(BuildContext context, String cashierId) {
  final provider = Provider.of<CashierProvider>(context, listen: false);

  provider.fetchCashierCouponStock(cashierId);

  showDialog(
    context: context,
    builder: (BuildContext context) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Container(
          width: MediaQuery.of(context).size.width * 0.6,
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.8,
          ),
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Coupon Stock',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: black1111,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),

              const SizedBox(height: 15),
              const Divider(),
              const SizedBox(height: 15),

              Expanded(
                child: Consumer<CashierProvider>(
                  builder: (context, provider, _) {
                    if (provider.isLoadingCouponStock) {
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    }

                    if (provider.cashierCouponsData.isEmpty) {
                      return const Center(
                        child: Text(
                          'No Coupons Available',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey,
                          ),
                        ),
                      );
                    }

                    return SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Coupons Header Container
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: greyEBEB.withOpacity(0.3),
                              border: Border.all(color: greyEBEB),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Text(
                              'Coupons',
                              style: TextStyle(
                                color: black1111,
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                            ),
                          ),

                          const SizedBox(height: 10),

                          // Coupons List
                          Builder(
                            builder: (context) {
                              List<Map<String, dynamic>> sortedList =
                                  provider.cashierCouponsData.values
                                      .map((e) => Map<String, dynamic>.from(e))
                                      .toList();
                              sortedList.sort((a, b) {
                                int idxA = (a['index'] is num)
                                    ? (a['index'] as num).toInt()
                                    : (int.tryParse(a['index']?.toString() ?? '') ?? 999);
                                int idxB = (b['index'] is num)
                                    ? (b['index'] as num).toInt()
                                    : (int.tryParse(b['index']?.toString() ?? '') ?? 999);
                                return idxA.compareTo(idxB);
                              });

                              return ListView.separated(
                                itemCount: sortedList.length,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                separatorBuilder: (context, index) =>
                                    const SizedBox(height: 8),
                                itemBuilder: (BuildContext context, int index) {
                                  Map<String, dynamic> couponItem =
                                      sortedList[index];
                                  return _buildCouponContainer(couponItem);
                                },
                              );
                            },
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

Widget _buildCouponContainer(Map<String, dynamic> couponItem) {
   log("${couponItem['couponImage']} couponImage");
  return Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: Colors.white,
      border: Border.all(
        color: greyEBEB,
        width: 1,
      ),
      borderRadius: BorderRadius.circular(8),
    ),
    child: Row(
      children: [
        // Coupon Image
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius: BorderRadius.circular(8),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child:couponItem['couponImage'] != null ? Image.network(
              "https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${couponItem['couponImage']}",
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: Colors.grey[200],
                  child: const Icon(
                    Icons.broken_image_outlined,
                    color: Colors.grey,
                    size: 32,
                  ),
                );
              },
            ) : Image.asset(
              'assets/coupen_Img.png',
              fit: BoxFit.cover,
            ),
          ),
        ),

        const SizedBox(width: 12),

        // Coupon Details
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                couponItem['productName'] ?? 'N/A',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: black1111,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Text(
                    'Serial: ${couponItem['serialNumber'] ?? 'N/A'}',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    'Leafs: ${couponItem['leafCount'] ?? 0}',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        // Stock Count
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: greenFFBA.withOpacity(0.2),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(
            '${couponItem['quantity'] ?? 0}',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.green,
            ),
          ),
        ),
      ],
    ),
  );
}
