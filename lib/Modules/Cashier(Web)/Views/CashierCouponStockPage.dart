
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
import 'invalidCouponLogsScreen.dart';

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
                    // sizedBoxWT20,
                    // Expanded(
                    //   flex: 1,
                    //   child: InkWell(
                    //     onTap: () {
                    //       callNext(
                    //         InvalidCouponLogsScreen(
                    //           initialRegionId: regionId,
                    //         ),
                    //         context,
                    //       );
                    //     },
                    //     child: Container(
                    //       height: 45,
                    //       decoration: BoxDecoration(
                    //         color: const Color(0xFFE11D48),
                    //         borderRadius: BorderRadius.circular(8),
                    //       ),
                    //       child: const Center(
                    //         child: Text(
                    //           'Invalid Logs',
                    //           style: TextStyle(
                    //             color: Colors.white,
                    //             fontSize: 16,
                    //             fontWeight: FontWeight.w600,
                    //           ),
                    //         ),
                    //       ),
                    //     ),
                    //   ),
                    // ),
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
                    icon: CupertinoIcons.ticket_fill,
                    color: Colors.purple,
                    backgroundColor: const Color.fromRGBO(230, 200, 255, 0.5),
                    child: (transfer.coupons != null && (transfer.coupons as List).isNotEmpty)
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: List.generate(
                              (transfer.coupons as List).length,
                              (couponIndex) {
                                var coupon = (transfer.coupons as List)[couponIndex];
                                return CouponTransferItemWidget(
                                  coupon: Map<String, dynamic>.from(coupon as Map),
                                );
                              },
                            ),
                          )
                        : const SizedBox.shrink(),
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
                                // value.approveCouponTransfer(
                                //     context,
                                //     transfer,
                                // );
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

class CouponTransferItemWidget extends StatefulWidget {
  final Map<String, dynamic> coupon;

  const CouponTransferItemWidget({
    super.key,
    required this.coupon,
  });

  @override
  State<CouponTransferItemWidget> createState() => _CouponTransferItemWidgetState();
}

class _CouponTransferItemWidgetState extends State<CouponTransferItemWidget> {
  bool _isExpanded = false;

  List<String> _extractCouponNumbers(Map<String, dynamic> coupon) {
    var seriesVal = coupon['SERIES_NAME'] ??
        coupon['seriesName'] ??
        coupon['serialNumber'] ??
        coupon['SERIAL_NUMBER'] ??
        '';
    String series = seriesVal.toString().trim();

    // 1. Direct list of books/coupons if present
    var rawBookIds = coupon['bookIds'] ?? coupon['resolvedBookIds'] ?? coupon['books'];
    if (rawBookIds is List && rawBookIds.isNotEmpty) {
      List<String> result = [];
      for (var e in rawBookIds) {
        if (e == null) continue;
        String str = e.toString().trim();
        if (str.isEmpty) continue;
        final match = RegExp(r'^([A-Za-z]+)(\d+)$').firstMatch(str);
        if (match != null) {
          result.add("${match.group(1)} ${match.group(2)}");
        } else if (series.isNotEmpty && RegExp(r'^\d+$').hasMatch(str)) {
          result.add("$series $str");
        } else {
          result.add(str);
        }
      }
      return result;
    }

    // 2. Generate from start and end book numbers
    var startVal = coupon['START_BOOK'] ??
        coupon['startBookNumber'] ??
        coupon['startBook'] ??
        coupon['START_BOOK_NUMBER'];
    var endVal = coupon['END_BOOK'] ??
        coupon['endBookNumber'] ??
        coupon['endBook'] ??
        coupon['END_BOOK_NUMBER'];

    if (startVal != null && endVal != null) {
      int? startNum = int.tryParse(startVal.toString().replaceAll(RegExp(r'[^0-9]'), ''));
      int? endNum = int.tryParse(endVal.toString().replaceAll(RegExp(r'[^0-9]'), ''));

      if (series.isEmpty) {
        final match = RegExp(r'^[A-Za-z]+').firstMatch(startVal.toString().trim());
        if (match != null) {
          series = match.group(0)!;
        }
      }

      if (startNum != null && endNum != null && endNum >= startNum && (endNum - startNum) <= 1000) {
        List<String> generated = [];
        for (int i = startNum; i <= endNum; i++) {
          generated.add(series.isNotEmpty ? "$series $i" : "$i");
        }
        return generated;
      }
    }

    return [];
  }

  @override
  Widget build(BuildContext context) {
    final coupon = widget.coupon;
    final couponName = coupon['couponName'] ?? coupon['name'] ?? 'Unknown Coupon';
    final quantity = (coupon['quantity'] ?? coupon['count'] ?? 0).toString();

    var startBook = coupon['START_BOOK'] ??
        coupon['startBookNumber'] ??
        coupon['startBook'] ??
        coupon['START_BOOK_NUMBER'];
    var endBook = coupon['END_BOOK'] ??
        coupon['endBookNumber'] ??
        coupon['endBook'] ??
        coupon['END_BOOK_NUMBER'];
    var seriesVal = coupon['SERIES_NAME'] ??
        coupon['seriesName'] ??
        coupon['serialNumber'] ??
        coupon['SERIAL_NUMBER'] ??
        '';
    String series = seriesVal.toString().trim();

    String range = '';
    if (startBook != null && endBook != null) {
      range = series.isNotEmpty
          ? "From: $series $startBook  To: $series $endBook"
          : "From: $startBook  To: $endBook";
    }

    final couponNumbers = _extractCouponNumbers(coupon);
    final bool hasMany = couponNumbers.length > 30;
    final displayedNumbers = (hasMany && !_isExpanded)
        ? couponNumbers.take(30).toList()
        : couponNumbers;

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.purple.withOpacity(0.2)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row: Coupon Name & Range & Count
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    Text(
                      couponName,
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: black1111,
                      ),
                    ),
                    if (range.isNotEmpty)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF3E8FF),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: const Color(0xFFD8B4FE)),
                        ),
                        child: Text(
                          range,
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xFF6B21A8),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFEDE9FE),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  quantity,
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF5B21B6),
                  ),
                ),
              ),
            ],
          ),

          // Coupon Numbers List
          if (couponNumbers.isNotEmpty) ...[
            const SizedBox(height: 10),
            const Divider(height: 1, color: Color(0xFFF1F5F9)),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.confirmation_number_outlined,
                      size: 14,
                      color: Color(0xFF7C3AED),
                    ),
                    const SizedBox(width: 5),
                    Text(
                      "Coupon Numbers (${couponNumbers.length}):",
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF475569),
                      ),
                    ),
                  ],
                ),
                if (hasMany)
                  InkWell(
                    onTap: () {
                      setState(() {
                        _isExpanded = !_isExpanded;
                      });
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                      child: Text(
                        _isExpanded ? "Show Less" : "View All (${couponNumbers.length})",
                        style: GoogleFonts.poppins(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF7C3AED),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 6),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: displayedNumbers.map((numStr) {
                return Container(
                  padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: const Color(0xFFCBD5E1)),
                  ),
                  child: Text(
                    numStr,
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF1E293B),
                    ),
                  ),
                );
              }).toList(),
            ),
            if (hasMany && !_isExpanded) ...[
              const SizedBox(height: 4),
              InkWell(
                onTap: () {
                  setState(() {
                    _isExpanded = true;
                  });
                },
                child: Text(
                  "+ ${couponNumbers.length - 30} more coupons...",
                  style: GoogleFonts.poppins(
                    fontSize: 11,
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF7C3AED),
                  ),
                ),
              ),
            ],
          ],
        ],
      ),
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

                    String? expandedCouponKey;

                    return StatefulBuilder(
                      builder: (context, setDialogState) {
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
                                      final String itemKey = (couponItem['couponId'] ??
                                              couponItem['productName'] ??
                                              index.toString())
                                          .toString();
                                      final bool isExpanded = (expandedCouponKey == itemKey);

                                      return CouponStockDialogItem(
                                        couponItem: couponItem,
                                        isExpanded: isExpanded,
                                        cashierId: cashierId,
                                        onToggleExpand: () {
                                          setDialogState(() {
                                            if (expandedCouponKey == itemKey) {
                                              expandedCouponKey = null;
                                            } else {
                                              expandedCouponKey = itemKey;
                                            }
                                          });
                                        },
                                      );
                                    },
                                  );
                                },
                              ),
                            ],
                          ),
                        );
                      },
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

class CouponStockDialogItem extends StatefulWidget {
  final Map<String, dynamic> couponItem;
  final bool isExpanded;
  final VoidCallback onToggleExpand;
  final String cashierId;

  const CouponStockDialogItem({
    super.key,
    required this.couponItem,
    required this.isExpanded,
    required this.onToggleExpand,
    required this.cashierId,
  });

  @override
  State<CouponStockDialogItem> createState() => _CouponStockDialogItemState();
}

class _CouponStockDialogItemState extends State<CouponStockDialogItem> {
  bool _showAll = false;
  bool _isLoadingNumbers = false;
  bool _hasFetched = false;
  List<String> _loadedNumbers = [];

  @override
  void initState() {
    super.initState();
    if (widget.isExpanded) {
      _fetchNumbers();
    }
  }

  @override
  void didUpdateWidget(covariant CouponStockDialogItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    // When this item is expanded and numbers have not been fetched yet, fetch on demand
    if (widget.isExpanded && !oldWidget.isExpanded && !_hasFetched) {
      _fetchNumbers();
    }
  }

  List<String> _formatRawNumbers(dynamic rawList) {
    if (rawList is! List || rawList.isEmpty) return [];
    List<String> result = [];
    for (var e in rawList) {
      if (e == null) continue;
      String str = e.toString().trim();
      if (str.isEmpty) continue;
      final match = RegExp(r'^([A-Za-z]+)(\d+)$').firstMatch(str);
      if (match != null) {
        result.add("${match.group(1)} ${match.group(2)}");
      } else {
        result.add(str);
      }
    }
    return result;
  }

  Future<void> _fetchNumbers({bool forceRefresh = false}) async {
    if (_isLoadingNumbers) return;

    // If numbers were already fetched and not forcing refresh, use existing
    if (!forceRefresh &&
        widget.couponItem['numbersFetched'] == true &&
        widget.couponItem['couponNumbers'] is List) {
      if (mounted) {
        setState(() {
          _loadedNumbers =
              _formatRawNumbers(widget.couponItem['couponNumbers']);
          _hasFetched = true;
        });
      }
      return;
    }

    setState(() {
      _isLoadingNumbers = true;
    });

    try {
      final provider = Provider.of<CashierProvider>(context, listen: false);
      final cId = (widget.couponItem['couponId'] ?? '').toString();
      final series = (widget.couponItem['serialNumber'] ??
              widget.couponItem['SERIES_NAME'] ??
              widget.couponItem['seriesName'] ??
              '')
          .toString();

      final fetched = await provider.fetchCouponNumbersForCashierCoupon(
        cashierId: widget.cashierId,
        couponId: cId,
        seriesName: series,
        couponItem: widget.couponItem,
      );

      if (mounted) {
        setState(() {
          _loadedNumbers = _formatRawNumbers(fetched);
          _hasFetched = true;
          _isLoadingNumbers = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoadingNumbers = false;
          _hasFetched = true;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final couponItem = widget.couponItem;
    final bool hasMany = _loadedNumbers.length > 30;
    final displayedNumbers = (hasMany && !_showAll)
        ? _loadedNumbers.take(30).toList()
        : _loadedNumbers;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: widget.isExpanded
              ? const Color(0xFF3F51B5).withOpacity(0.5)
              : greyEBEB,
          width: widget.isExpanded ? 1.5 : 1,
        ),
        borderRadius: BorderRadius.circular(8),
        boxShadow: widget.isExpanded
            ? [
                BoxShadow(
                  color: const Color(0xFF3F51B5).withOpacity(0.08),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                )
              ]
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row with InkWell
          InkWell(
            onTap: widget.onToggleExpand,
            borderRadius: BorderRadius.circular(8),
            child: Padding(
              padding: const EdgeInsets.all(12),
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
                      child: couponItem['couponImage'] != null &&
                              couponItem['couponImage'].toString().isNotEmpty
                          ? Image.network(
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
                            )
                          : Image.asset(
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

                  // Stock Count Badge
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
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

                  const SizedBox(width: 8),

                  // Arrow Down/Up Button
                  Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: widget.isExpanded
                          ? const Color(0xFF3F51B5).withOpacity(0.1)
                          : const Color(0xFFF1F5F9),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(
                        color: widget.isExpanded
                            ? const Color(0xFF3F51B5).withOpacity(0.3)
                            : const Color(0xFFE2E8F0),
                      ),
                    ),
                    child: Icon(
                      widget.isExpanded
                          ? Icons.keyboard_arrow_up_rounded
                          : Icons.keyboard_arrow_down_rounded,
                      color: widget.isExpanded
                          ? const Color(0xFF3F51B5)
                          : const Color(0xFF64748B),
                      size: 20,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Expandable Coupon Numbers Section
          if (widget.isExpanded) ...[
            const Divider(height: 1, color: Color(0xFFE2E8F0)),
            Padding(
              padding: const EdgeInsets.all(12),
              child: _isLoadingNumbers
                  ? Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Color(0xFF3F51B5),
                            ),
                          ),
                          SizedBox(width: 12),
                          Text(
                            "Loading coupon numbers...",
                            style: TextStyle(
                              fontSize: 13,
                              color: Color(0xFF64748B),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                const Icon(
                                  Icons.confirmation_number_outlined,
                                  size: 15,
                                  color: Color(0xFF3F51B5),
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  _loadedNumbers.isEmpty
                                      ? "Coupon Numbers (0):"
                                      : "Coupon Numbers (${_loadedNumbers.length}):",
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF334155),
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                InkWell(
                                  onTap: () => _fetchNumbers(forceRefresh: true),
                                  borderRadius: BorderRadius.circular(4),
                                  child: const Padding(
                                    padding: EdgeInsets.all(4),
                                    child: Icon(
                                      Icons.refresh_rounded,
                                      size: 16,
                                      color: Color(0xFF64748B),
                                    ),
                                  ),
                                ),
                                if (hasMany) ...[
                                  const SizedBox(width: 8),
                                  InkWell(
                                    onTap: () {
                                      setState(() {
                                        _showAll = !_showAll;
                                      });
                                    },
                                    child: Text(
                                      _showAll
                                          ? "Show Less"
                                          : "View All (${_loadedNumbers.length})",
                                      style: const TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFF3F51B5),
                                      ),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        if (_loadedNumbers.isEmpty)
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                                vertical: 12, horizontal: 10),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF8FAFC),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: const Center(
                              child: Text(
                                "No coupon numbers available in inventory",
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                            ),
                          )
                        else
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: displayedNumbers.map((numStr) {
                              return Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 5),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF8FAFC),
                                  borderRadius: BorderRadius.circular(6),
                                  border: Border.all(
                                      color: const Color(0xFFCBD5E1)),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(
                                      Icons.confirmation_number_outlined,
                                      size: 13,
                                      color: Color(0xFF64748B),
                                    ),
                                    const SizedBox(width: 5),
                                    Text(
                                      numStr,
                                      style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFF1E293B),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }).toList(),
                          ),
                        if (hasMany && !_showAll) ...[
                          const SizedBox(height: 6),
                          InkWell(
                            onTap: () {
                              setState(() {
                                _showAll = true;
                              });
                            },
                            child: Text(
                              "+ ${_loadedNumbers.length - 30} more coupons...",
                              style: const TextStyle(
                                fontSize: 11,
                                fontStyle: FontStyle.italic,
                                fontWeight: FontWeight.w500,
                                color: Color(0xFF3F51B5),
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
            ),
          ],
        ],
      ),
    );
  }
}
