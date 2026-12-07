


import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Store%20Operator/modals/class.dart';
import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../store manager (Web)/views/Stock Transfer/stock_transfer_tab_storeweb.dart';
import '../../controllers/salesManProvider.dart';
import 'package:flutter/cupertino.dart';

import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:riviere/Modules/Common/StaffCouponTransferMobilePage.dart';
import 'SalesmanCouponReportPage.dart';

class SalesmanCouponListingPage extends StatefulWidget {
  final String salesmanId;

  const SalesmanCouponListingPage({
    super.key,
    required this.salesmanId,
  });

  @override
  State<SalesmanCouponListingPage> createState() =>
      _SalesmanCouponListingPageState();
}

class _SalesmanCouponListingPageState extends State<SalesmanCouponListingPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final smProvider = Provider.of<SalesManProvider>(context, listen: false);
      final now = DateTime.now();
      smProvider.setSalesmanCouponDateRange(now, now);
      smProvider.getSalesmanPendingCoupons(widget.salesmanId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: const Appbar_Widget(
        title: "Coupons",
        height: 66,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Consumer<SalesManProvider>(
          builder: (context, controller, _) => Column(
            children: [
              Row(
                children: [
                  Expanded(
                    flex: 5,
                    child: CustomTabBarForSmWeb(
                      onCategorySelected: (category) =>
                          _handleCategorySelection(category, context),
                    ),
                  ),
                  /*
                  const SizedBox(width: 6),
                  Expanded(
                    flex: 2,
                    child: InkWell(
                      onTap: () async {
                        final prefs = await SharedPreferences.getInstance();
                        final userName = prefs.get('userName')?.toString() ?? 'Salesman';
                        final regIdVal = prefs.get('regionId') ?? prefs.get('userRegionId');
                        final regionId = regIdVal is List && regIdVal.isNotEmpty
                            ? regIdVal.first.toString()
                            : regIdVal?.toString();
                        final regNameVal = prefs.get('region') ?? prefs.get('userRegion');
                        final regionName = regNameVal is List && regNameVal.isNotEmpty
                            ? regNameVal.first.toString()
                            : regNameVal?.toString();
                        if (context.mounted) {
                          callNext(
                            StaffCouponTransferMobilePage(
                              senderId: widget.salesmanId,
                              senderName: userName,
                              senderRole: 'Salesman',
                              senderRegionId: regionId,
                              senderRegionName: regionName,
                            ),
                            context,
                          );
                        }
                      },
                      child: Container(
                        height: 40,
                        decoration: BoxDecoration(
                          color: const Color(0xFF2C3F9D),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.swap_horiz_rounded, color: Colors.white, size: 16),
                              SizedBox(width: 4),
                              Text(
                                'Transfer',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  */
                  const SizedBox(width: 6),
                  Expanded(
                    flex: 2,
                    child: InkWell(
                      onTap: () {
                        controller.salesmanSelectedReportDate = DateTime.now();
                        controller.salesmanSelectedReportCoupon = 'All'; // Coupon reset
                        controller.salesmanFilteredReportData.clear(); // Filtered data clear
                        controller.salesmanReportCouponList.clear();
                        callNext(SalesmanCouponReportPage(salesmanId: widget.salesmanId,), context);
                      },
                      child: Container(
                        height: 40,
                        decoration: BoxDecoration(
                          color: const Color(0xFF3F51B5),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Center(
                          child: Text(
                            'Report',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              InkWell(
                onTap: () {
                  DateTime? tempStart =
                      controller.salesmanCouponFromDate ?? DateTime.now();
                  DateTime? tempEnd =
                      controller.salesmanCouponToDate ?? DateTime.now();

                  showDialog(
                    context: context,
                    builder: (dialogCtx) {
                      return AlertDialog(
                        backgroundColor: whiteFFFF,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        contentPadding: const EdgeInsets.all(16),
                        content: SizedBox(
                          width: 320,
                          height: 400,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    "Select Date Range",
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                      color: black1111,
                                    ),
                                  ),
                                  IconButton(
                                    icon: const Icon(
                                      Icons.close,
                                      size: 20,
                                      color: grey5454,
                                    ),
                                    onPressed: () => Navigator.pop(dialogCtx),
                                  ),
                                ],
                              ),
                              const Divider(color: greyEBEB),
                              Expanded(
                                child: SfDateRangePicker(
                                  backgroundColor: Colors.white,
                                  selectionMode:
                                      DateRangePickerSelectionMode.range,
                                  initialSelectedRange:
                                      PickerDateRange(tempStart, tempEnd),
                                  maxDate: DateTime.now()
                                      .add(const Duration(days: 365)),
                                  rangeSelectionColor:
                                      blue3F9D.withValues(alpha: 0.12),
                                  startRangeSelectionColor: blue3F9D,
                                  endRangeSelectionColor: blue3F9D,
                                  todayHighlightColor: blue3F9D,
                                  selectionColor: blue3F9D,
                                  headerStyle: const DateRangePickerHeaderStyle(
                                    backgroundColor: Colors.white,
                                    textStyle: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: black1111,
                                    ),
                                  ),
                                  monthViewSettings:
                                      const DateRangePickerMonthViewSettings(
                                    firstDayOfWeek: 1,
                                    viewHeaderStyle:
                                        DateRangePickerViewHeaderStyle(
                                      backgroundColor: Colors.white,
                                      textStyle: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        color: grey5454,
                                      ),
                                    ),
                                  ),
                                  monthCellStyle:
                                      const DateRangePickerMonthCellStyle(
                                    textStyle: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      color: black1111,
                                    ),
                                    todayTextStyle: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: blue3F9D,
                                    ),
                                  ),
                                  yearCellStyle:
                                      const DateRangePickerYearCellStyle(
                                    textStyle: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      color: black1111,
                                    ),
                                    todayTextStyle: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: blue3F9D,
                                    ),
                                  ),
                                  onSelectionChanged:
                                      (DateRangePickerSelectionChangedArgs
                                          args) {
                                    if (args.value is PickerDateRange) {
                                      tempStart = args.value.startDate;
                                      tempEnd = args.value.endDate ??
                                          args.value.startDate;
                                    }
                                  },
                                ),
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(dialogCtx),
                                    child: const Text(
                                      "Cancel",
                                      style: TextStyle(
                                        color: grey5454,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: blue3F9D,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 16,
                                        vertical: 10,
                                      ),
                                    ),
                                    onPressed: () async {
                                      if (tempStart != null) {
                                        final start = tempStart!;
                                        final end = tempEnd ?? tempStart!;
                                        controller.setSalesmanCouponDateRange(
                                          start,
                                          end,
                                        );
                                        Navigator.pop(dialogCtx);
                                        await controller
                                            .refreshCurrentSalesmanCouponList(
                                          widget.salesmanId,
                                        );
                                      }
                                    },
                                    child: const Text(
                                      "Apply",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          controller.salesmanCouponFromDate != null &&
                                  controller.salesmanCouponToDate != null
                              ? (DateFormat('dd/MM/yyyy').format(controller.salesmanCouponFromDate!) ==
                                      DateFormat('dd/MM/yyyy').format(controller.salesmanCouponToDate!)
                                  ? DateFormat('E, dd MMM yyyy').format(controller.salesmanCouponFromDate!)
                                  : "${DateFormat('dd/MM/yyyy').format(controller.salesmanCouponFromDate!)} - ${DateFormat('dd/MM/yyyy').format(controller.salesmanCouponToDate!)}")
                              : DateFormat('E, dd MMM yyyy').format(DateTime.now()),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const Icon(
                        Icons.calendar_month,
                        color: grey5454,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 8),

              Expanded(
                child: RefreshIndicator(
                  color: const Color(0xFF2C3F9D),
                  onRefresh: () async {
                    final smProvider = Provider.of<SalesManProvider>(context, listen: false);
                    await smProvider.refreshCurrentSalesmanCouponList(widget.salesmanId);
                  },
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: Center(
                      child: _buildCategoryContent(
                        context,
                        controller.selectedSalesmanCouponTab,
                      ),
                    ),
                  ),
                ),
              ),

              sizedBoxHT20,
            ],
          ),
        ),
      ),
    );
  }



  void _handleCategorySelection(String category, BuildContext context) async {
    final salesmanProvider = Provider.of<SalesManProvider>(context, listen: false);

    salesmanProvider.setSelectedSalesmanCouponTab(category);

    if (category == "Approved") {
      if (!salesmanProvider.isLoadingSalesmanCouponApproved) {
        await salesmanProvider.getSalesmanApprovedCoupons(widget.salesmanId);
      }
    } else if (category == "Pending") {
      if (!salesmanProvider.isLoadingSalesmanCouponPending) {
        await salesmanProvider.getSalesmanPendingCoupons(widget.salesmanId);
      }
    } else if (category == "Rejected") {
      if (!salesmanProvider.isLoadingSalesmanCouponRejected) {
        await salesmanProvider.getSalesmanRejectedCoupons(widget.salesmanId);
      }
    }
  }

  Widget _buildCategoryContent(BuildContext context, String category) {
    final provider = Provider.of<SalesManProvider>(context);

    bool isLoading = false;
    if (category == "Pending") {
      isLoading = provider.isLoadingSalesmanCouponPending;
    } else if (category == "Approved") {
      isLoading = provider.isLoadingSalesmanCouponApproved;
    } else if (category == "Rejected") {
      isLoading = provider.isLoadingSalesmanCouponRejected;
    }

    if (isLoading) {
      return Center(
        child: Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 4.5),
      );
    }

    return SalesmanCouponListWidget(
      selectedTab: category,
      staffId: widget.salesmanId,
    );
  }
}

class SalesmanCouponListWidget extends StatefulWidget {
  final String selectedTab;
  final String staffId;

  const SalesmanCouponListWidget({
    super.key,
    required this.selectedTab,
    required this.staffId,
  });

  @override
  State<SalesmanCouponListWidget> createState() =>
      _SalesmanCouponListWidgetState();
}

class _SalesmanCouponListWidgetState extends State<SalesmanCouponListWidget> {
  String? _expandedCouponKey;

  @override
  Widget build(BuildContext context) {
    return Consumer<SalesManProvider>(
      builder: (context, value, child) {
        List<TransferModel> currentList = [];

        if (widget.selectedTab == "Pending") {
          currentList = value.salesmanCouponPendingList;
        } else if (widget.selectedTab == "Approved") {
          currentList = value.salesmanCouponApprovedList;
        } else if (widget.selectedTab == "Rejected") {
          currentList = value.salesmanCouponRejectedList;
        }

        if (currentList.isEmpty) {
          return const SizedBox(
            height: 100,
            child: Center(
              child: Text(
                'No Transfer',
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

            final List couponsList = (transfer.coupons is List)
                ? (transfer.coupons as List)
                : [];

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
                            Text_Widget(
                              text: "From: ${transfer.addedByType ?? 'N/A'} - ${transfer.type ?? 'N/A'}",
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
                    child: couponsList.isEmpty
                        ? const SizedBox.shrink()
                        : Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: List.generate(couponsList.length, (couponIdx) {
                              final item = couponsList[couponIdx];
                              final Map<String, dynamic> cMap = (item is Map)
                                  ? Map<String, dynamic>.from(item)
                                  : {};
                              final String itemKey =
                                  "${transfer.id ?? transfer.transferId ?? index}_$couponIdx";
                              final bool isExpanded =
                                  (_expandedCouponKey == itemKey);

                              return SalesmanTransferCouponItemWidget(
                                transfer: transfer,
                                couponData: cMap,
                                isExpanded: isExpanded,
                                onToggle: () {
                                  setState(() {
                                    if (_expandedCouponKey == itemKey) {
                                      _expandedCouponKey = null;
                                    } else {
                                      _expandedCouponKey = itemKey;
                                    }
                                  });
                                },
                              );
                            }),
                          ),
                  ),

                  if (widget.selectedTab == "Pending") ...[
                    sizedBoxHT15,
                    Row(
                      children: [
                        Expanded(
                          child: SizedBox(
                            height: 40,
                            child: ElevatedButton(
                              onPressed: () {
                                value.rejectSalesmanCouponTransfer(
                                  context,
                                  transfer,
                                  widget.staffId,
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
                                value.approveSalesmanCouponTransfer(
                                  context,
                                  transfer,
                                  widget.staffId,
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

class SalesmanTransferCouponItemWidget extends StatefulWidget {
  final TransferModel transfer;
  final Map<String, dynamic> couponData;
  final bool isExpanded;
  final VoidCallback onToggle;

  const SalesmanTransferCouponItemWidget({
    super.key,
    required this.transfer,
    required this.couponData,
    required this.isExpanded,
    required this.onToggle,
  });

  @override
  State<SalesmanTransferCouponItemWidget> createState() =>
      _SalesmanTransferCouponItemWidgetState();
}

class _SalesmanTransferCouponItemWidgetState
    extends State<SalesmanTransferCouponItemWidget> {
  bool _isLoadingFallback = false;
  List<String> _numbers = [];

  @override
  void initState() {
    super.initState();
    _resolveNumbers();
  }

  @override
  void didUpdateWidget(covariant SalesmanTransferCouponItemWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isExpanded && !oldWidget.isExpanded && _numbers.isEmpty) {
      _fetchFallbackIfNeeded();
    }
  }

  void _resolveNumbers() {
    final c = widget.couponData;
    List<String> result = [];

    // 1. Direct bookIds list from STOCK_TRANSFER doc
    var rawBookIds = c['bookIds'] ??
        c['resolvedBookIds'] ??
        c['books'] ??
        c['couponNumbers'] ??
        c['BOOK_IDS'];
    if (rawBookIds is List && rawBookIds.isNotEmpty) {
      for (var b in rawBookIds) {
        if (b != null && b.toString().trim().isNotEmpty) {
          String str = b.toString().trim();
          final match = RegExp(r'^([A-Za-z]+)(\d+)$').firstMatch(str);
          if (match != null) {
            result.add("${match.group(1)} ${match.group(2)}");
          } else {
            result.add(str);
          }
        }
      }
      if (result.isNotEmpty) {
        _numbers = result;
        return;
      }
    }

    // 2. Start & End Book range from STOCK_TRANSFER doc
    var startVal = c['startBookNumber'] ??
        c['START_BOOK'] ??
        c['startBook'] ??
        c['START_BOOK_NUMBER'];
    var endVal = c['endBookNumber'] ??
        c['END_BOOK'] ??
        c['endBook'] ??
        c['END_BOOK_NUMBER'];
    var seriesVal = c['serialNumber'] ??
        c['SERIES_NAME'] ??
        c['seriesName'] ??
        '';
    String series = seriesVal.toString().trim();

    if (startVal != null && endVal != null) {
      int? sNum = int.tryParse(
          startVal.toString().replaceAll(RegExp(r'[^0-9]'), ''));
      int? eNum = int.tryParse(
          endVal.toString().replaceAll(RegExp(r'[^0-9]'), ''));
      if (sNum != null && eNum != null && eNum >= sNum && (eNum - sNum) <= 500) {
        for (int i = sNum; i <= eNum; i++) {
          result.add(series.isNotEmpty ? "$series $i" : "$i");
        }
        _numbers = result;
        return;
      }
    }
  }

  Future<void> _fetchFallbackIfNeeded() async {
    if (_numbers.isNotEmpty || _isLoadingFallback) return;

    final tId = (widget.transfer.id ?? widget.transfer.transferId ?? '')
        .toString()
        .trim();
    if (tId.isEmpty) return;

    setState(() => _isLoadingFallback = true);

    try {
      final doc = await FirebaseFirestore.instance
          .collection('COUPON_BOOK_TRANSFERS')
          .doc(tId)
          .get();

      if (doc.exists) {
        final d = doc.data()!;
        List<String> list = [];
        var bIds = d['bookIds'];
        if (bIds is List && bIds.isNotEmpty) {
          for (var b in bIds) {
            if (b != null && b.toString().trim().isNotEmpty) {
              String str = b.toString().trim();
              final match = RegExp(r'^([A-Za-z]+)(\d+)$').firstMatch(str);
              if (match != null) {
                list.add("${match.group(1)} ${match.group(2)}");
              } else {
                list.add(str);
              }
            }
          }
        }
        if (list.isEmpty &&
            d['startBookNumber'] != null &&
            d['endBookNumber'] != null) {
          int s = (d['startBookNumber'] as num).toInt();
          int e = (d['endBookNumber'] as num).toInt();
          String ser = (d['seriesName'] ?? d['serialNumber'] ?? '').toString();
          for (int i = s; i <= e; i++) {
            list.add(ser.isNotEmpty ? "$ser $i" : "$i");
          }
        }

        if (list.isNotEmpty && mounted) {
          setState(() {
            _numbers = list;
            _isLoadingFallback = false;
          });
          return;
        }
      }
    } catch (e) {
      debugPrint("Fallback fetch error: $e");
    }

    if (mounted) {
      setState(() => _isLoadingFallback = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final couponName =
        widget.couponData['couponName'] ?? 'Unknown Coupon';
    final quantity = (widget.couponData['quantity'] ?? 0).toString();

    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: widget.isExpanded
              ? const Color(0xFF7E22CE)
              : Colors.transparent,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 3,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Bar
          InkWell(
            onTap: widget.onToggle,
            borderRadius: BorderRadius.circular(8),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              child: Row(
                children: [
                  const Icon(
                    CupertinoIcons.ticket,
                    size: 16,
                    color: Color(0xFF7E22CE),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      "$couponName - $quantity",
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1E293B),
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      color: widget.isExpanded
                          ? const Color(0xFFF3E8FF)
                          : const Color(0xFFF1F5F9),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Icon(
                      widget.isExpanded
                          ? Icons.keyboard_arrow_up_rounded
                          : Icons.keyboard_arrow_down_rounded,
                      size: 20,
                      color: widget.isExpanded
                          ? const Color(0xFF7E22CE)
                          : const Color(0xFF64748B),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Expanded Details
          if (widget.isExpanded) ...[
            const Divider(height: 1, color: Color(0xFFF1F5F9)),
            Padding(
              padding: const EdgeInsets.all(10),
              child: _isLoadingFallback
                  ? const Padding(
                      padding: EdgeInsets.symmetric(vertical: 8),
                      child: Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(
                              width: 14,
                              height: 14,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Color(0xFF7E22CE),
                              ),
                            ),
                            SizedBox(width: 8),
                            Text(
                              "Loading numbers...",
                              style: TextStyle(
                                fontSize: 12,
                                color: Color(0xFF64748B),
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  : _numbers.isEmpty
                      ? const Text(
                          "No specific coupon serial numbers recorded",
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                            fontStyle: FontStyle.italic,
                          ),
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Coupon Numbers (${_numbers.length}):",
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF64748B),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Wrap(
                              spacing: 6,
                              runSpacing: 6,
                              children: _numbers.map((numStr) {
                                return Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFF8FAFC),
                                    borderRadius: BorderRadius.circular(6),
                                    border: Border.all(
                                      color: const Color(0xFFE2E8F0),
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Icon(
                                        Icons.confirmation_number_outlined,
                                        size: 11,
                                        color: Color(0xFF7E22CE),
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        numStr,
                                        style: const TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w600,
                                          color: Color(0xFF0F172A),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }).toList(),
                            ),
                          ],
                        ),
            ),
          ],
        ],
      ),
    );
  }
}
