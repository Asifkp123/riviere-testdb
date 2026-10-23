import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/views/routes/showDialogs/AddSalesExicutiveDialog.dart';
import 'package:riviere/Modules/Cashier(Web)/Views/penalty_for_cashier.dart';
import 'package:riviere/Modules/Cashier(Web)/Views/sales_by_card_for_cashier.dart';
import 'package:riviere/Modules/Cashier(Web)/Views/sales_by_cash_for_cashier.dart';
import 'package:riviere/Modules/Cashier(Web)/Views/sales_by_creditCustomers.dart';
import 'package:riviere/Modules/Cashier(Web)/Views/total_recieved_amount_for_cashier.dart';
import 'package:riviere/Modules/Cashier(Web)/Views/total_sales_amount_for_cashier.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/headCashierDashboardScreenController.dart';
import 'package:riviere/Modules/Head%20Cashier/views/DashboardScreen/widgets/statsGrids.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Cashier(Web)/Controllers/casher_controller.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/HeadCashierMainProvider.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/headCashierDashboardScreenController.dart';
import 'package:riviere/Modules/Head%20Cashier/views/DashboardScreen/widgets/statCard.dart';
import 'package:riviere/Modules/Head%20Cashier/views/DashboardScreen/widgets/totalAmountCard.dart';

import '../../General Manager(Web)/Controllers/serviceAgreementControllerGM.dart';
import '../../Head Cashier/views/DashboardScreen/views/salesByCashDetailScreen.dart';
import 'coupon_book_sale_details_for_cashier.dart';
import 'coupon_book_sale_for_cashier.dart';

class RegionsalesReport extends StatefulWidget {
  final String adminRegionId;
  final String routeNumber;
  final String regionName;
  final String cashierId;

  const RegionsalesReport({
    super.key,
    required this.adminRegionId,
    required this.routeNumber,
    required this.regionName,
    required this.cashierId,
  });

  @override
  State<RegionsalesReport> createState() => _RegionsalesreportState();
}

class _RegionsalesreportState extends State<RegionsalesReport> {
  @override
  void initState() {
    super.initState();
    // No fetch here; HomeScreenForHeadCashier triggers fetchSettlementCountForDate
  }

  @override
  Widget build(BuildContext context) {
    print(widget.cashierId);
    print("sddddddddddddddddddddddddddd");
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Container(
      height: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: whiteFFFF,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 1,
            blurRadius: 2,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Visibility(
              child: Container(
                height: 56,
                padding: EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 4,
                      offset: Offset(0, 2),
                    )
                  ],
                ),
                // --- Start of change: Use Row with Spacer ---
                child: Row(
                  children: [
                    // 1. Back Button (Left)
                    IconButton(
                      onPressed: () {
                        finish(context);
                      },
                      icon: Icon(Icons.arrow_back_ios, size: 30),
                    ),
                    const Text(
                      'Region Sales Report',
                      style: TextStyle(
                        decoration: TextDecoration.none,
                        color: Colors.black,
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                // --- End of change ---
              ),
            ),
            sizedBoxHT10,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                /// sale by sheet
                Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        // Consumer2<CashierProvider, HeadCashierMainProvider>(
                        //     builder: (context, cashierPro, headMainPro, child) {
                        //   return GestureDetector(
                        //     onTap: () {
                        //       cashierPro.downloadRegionSalesReportCashSheetPDF(
                        //         context,
                        //         regionId: widget.adminRegionId,
                        //         selectedRoute:
                        //             headMainPro.selectedSalesReportRoute,
                        //       );
                        //     },
                        //     child: Container(
                        //       width: 44,
                        //       height: 44,
                        //       decoration: BoxDecoration(
                        //         color: Colors.white,
                        //         borderRadius: BorderRadius.circular(8),
                        //         boxShadow: [
                        //           BoxShadow(
                        //             color: Colors.black.withOpacity(0.2),
                        //             offset: Offset(0, 4),
                        //             blurRadius: 8,
                        //             spreadRadius: 0,
                        //           ),
                        //         ],
                        //       ),
                        //       child: Center(
                        //           child: cashierPro
                        //                   .isRegionSalesCashSheetPdfLoading
                        //               ? const Padding(
                        //                   padding: EdgeInsets.all(8.0),
                        //                   child: CircularProgressIndicator(
                        //                     strokeWidth: 2,
                        //                   ),
                        //                 )
                        //               : Image.asset(
                        //                   "assets/images/vscode-icons_file-type-pdf2.png",
                        //                   scale: 4,
                        //                 )),
                        //     ),
                        //   );
                        // }),
                        // const SizedBox(
                        //   width: 15,
                        // ),
                        Consumer2<CashierProvider, HeadCashierMainProvider>(
                            builder: (context, cashierPro, headMainPro, child) {
                          return GestureDetector(
                            onTap: () {
                              cashierPro
                                  .downloadRegionSalesReportCashSheetExcel(
                                context,
                                regionId: widget.adminRegionId,
                                selectedRoute:
                                    headMainPro.selectedSalesReportRoute,
                              );
                            },
                            child: Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.2),
                                    offset: Offset(0, 4),
                                    blurRadius: 8,
                                    spreadRadius: 0,
                                  ),
                                ],
                              ),
                              child: Center(
                                  child: cashierPro
                                          .isRegionSalesCashSheetExcelLoading
                                      ? const Padding(
                                          padding: EdgeInsets.all(8.0),
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                          ),
                                        )
                                      : Image.asset(
                                          "assets/images/vscode-icons_file-type-excel.png",
                                          scale: 4,
                                        )),
                            ),
                          );
                        }),
                      ],
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    const Text(
                      "Cash sheet",
                      style: TextStyle(fontSize: 10, color: Colors.black),
                    )
                  ],
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Column(
                      children: [
                        Row(
                          children: [
                            // Consumer2<CashierProvider, HeadCashierMainProvider>(
                            //     builder: (context, cashierPro, headMainPro, child) {
                            //   return GestureDetector(
                            //     onTap: () {
                            //       cashierPro.downloadRegionSalesReportPDF(context,
                            //           regionId: widget.adminRegionId ?? "",
                            //           selectedRoute:
                            //               headMainPro.selectedSalesReportRoute);
                            //     },
                            //     child: Container(
                            //       width: 44,
                            //       height: 44,
                            //       decoration: BoxDecoration(
                            //         color: Colors.white,
                            //         borderRadius: BorderRadius.circular(8),
                            //         boxShadow: [
                            //           BoxShadow(
                            //             color: Colors.black.withOpacity(0.2),
                            //             offset: Offset(0, 4),
                            //             blurRadius: 8,
                            //             spreadRadius: 0,
                            //           ),
                            //         ],
                            //       ),
                            //       child: Center(
                            //           child: cashierPro.isLoading
                            //               ? const Padding(
                            //                   padding: EdgeInsets.all(8.0),
                            //                   child: CircularProgressIndicator(
                            //                     strokeWidth: 2,
                            //                   ),
                            //                 )
                            //               : Image.asset(
                            //                   "assets/images/vscode-icons_file-type-pdf2.png",
                            //                   scale: 4,
                            //                 )),
                            //     ),
                            //   );
                            // }),
                            // SizedBox(
                            //   width: 15,
                            // ),
                            Consumer2<CashierProvider, HeadCashierMainProvider>(
                                builder: (context, cashierPro, headMainPro, child) {
                              return GestureDetector(
                                onTap: () {
                                  cashierPro.downloadRegionSalesReportExcel(context,
                                      regionId: widget.adminRegionId ?? "",
                                      selectedRoute:
                                          headMainPro.selectedSalesReportRoute);
                                },
                                child: Container(
                                  width: 44,
                                  height: 44,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(8),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.2),
                                        offset: Offset(0, 4),
                                        blurRadius: 8,
                                        spreadRadius: 0,
                                      ),
                                    ],
                                  ),
                                  child: Center(
                                      child: cashierPro.isRegionSalesReportExcelLoading
                                          ? const Padding(
                                              padding: EdgeInsets.all(8.0),
                                              child: CircularProgressIndicator(
                                                strokeWidth: 2,
                                              ),
                                            )
                                          : Image.asset(
                                              "assets/images/vscode-icons_file-type-excel.png",
                                              scale: 4,
                                            )),
                                ),
                              );
                            }),
                          ],
                        ),
                        SizedBox(height: 10),
                        const Align(
                            alignment: Alignment.topRight,
                            child: Text("Total Sales"
                              ,style: TextStyle(fontSize: 10, color: Colors.black),))
                      ],
                    ),
                    const SizedBox(
                      width: 15,
                    ),
                    Material(
                        color: Colors.transparent,
                        child: Container(
                            width: context.width / 7,
                            color: clFFFFFF,
                            child: routeSaleExecutiveDropdown(
                                "Executives",
                                context,
                                widget.adminRegionId,
                                widget.regionName,widget.cashierId))),
                    const SizedBox(
                      width: 10,
                    ),
                    Material(
                        color: Colors.transparent,
                        child: Container(
                            width: context.width / 7,
                            color: clFFFFFF,
                            child: routeWiseDropdown("Routes", context,
                                widget.adminRegionId, widget.regionName,widget.cashierId))),
                    sizedBoxWT10,
                    Consumer3<HeadCashierDashboardScreenProvider, HeadCashierMainProvider, CashierProvider>(
                      builder: (context, headDashPro, headMainPro, cashierPro, child) {
                        return Material(
                          color: Colors.transparent,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(8),
                            onTap: headMainPro.isFetchingSalesReport
                                ? null
                                : () async {
                                    final start = headDashPro.startDateForRegionSalesReport ?? DateTime.now();
                                    final end = headDashPro.endDateForRegionSalesReport ?? DateTime.now();
                                    final startOfDay = DateTime(start.year, start.month, start.day, 0, 0, 0);
                                    final endOfDay = DateTime(end.year, end.month, end.day, 23, 59, 59, 999);

                                    final selectedRoute = headMainPro.selectedSalesReportRoute;
                                    final targetRoute = (selectedRoute == null || selectedRoute == "All") ? "" : selectedRoute;

                                    final selectedStaff = cashierPro.selectedSalesExecutiveId;
                                    final targetStaffId = (selectedStaff.isEmpty || selectedStaff == "All") ? "" : selectedStaff;

                                    await headMainPro.fetchSeOrRouteSalesReportForCashier(
                                      widget.adminRegionId,
                                      startOfDay,
                                      endOfDay,
                                      targetRoute,
                                      staffId: targetStaffId,
                                    );

                                    headDashPro.fetchSettlementCountForDateForCash(
                                      startOfDay,
                                      endOfDay,
                                      widget.adminRegionId,
                                      targetRoute,
                                      staffId: targetStaffId,
                                    );

                                    headMainPro.fetchCouponSalesForHeadCashier(
                                      widget.adminRegionId,
                                      startOfDay,
                                      endOfDay,
                                      targetRoute,
                                      staffId: targetStaffId,
                                    );

                                    await cashierPro.fetchSettlementDetailsForRegion(
                                      widget.cashierId,
                                      startOfDay,
                                      endOfDay,
                                      selectedRoute: targetRoute,
                                      selectedStaffId: targetStaffId,
                                    );
                                  },
                            child: Container(
                              height: 50,
                              padding: const EdgeInsets.symmetric(horizontal: 18),
                              decoration: BoxDecoration(
                                color: blue2C3F,
                                borderRadius: BorderRadius.circular(8),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.1),
                                    offset: const Offset(0, 2),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  if (headMainPro.isFetchingSalesReport)
                                    const SizedBox(
                                      width: 18,
                                      height: 18,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                      ),
                                    )
                                  else
                                    const Icon(Icons.search, color: Colors.white, size: 20),
                                  const SizedBox(width: 8),
                                  const Text(
                                    "Search",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                    sizedBoxWT10,
                    Consumer3<HeadCashierDashboardScreenProvider, HeadCashierMainProvider,CashierProvider>(
                        builder: (context1, headDashPro, headMainPro, cashierPro,child) {
                      return Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: () {
                            showCalendarRangeAlert(
                              context: context,
                              firstDate: DateTime(2015),
                              lastDate: DateTime.now(),
                              initialStartDate:
                                  headDashPro.startDateForRegionSalesReport ??
                                      DateTime.now(),
                              initialEndDate:
                                  headDashPro.endDateForRegionSalesReport ??
                                      DateTime.now(),
                              onConfirm: (DateTime start, DateTime end) async {
                                final startOfDay = DateTime(start.year,
                                    start.month, start.day, 0, 0, 0);
                                final endOfDay = DateTime(end.year, end.month,
                                    end.day, 23, 59, 59, 999);
                                print("🗓️ START DATE: $startOfDay");
                                print("🗓️ END DATE: $endOfDay");
                                print("🔑 REGION ID: ${widget.adminRegionId}");
                                print("🛣️ SELECTED ROUTE: ${headMainPro.selectedSalesReportRoute}");
                                await headDashPro.setDateRange(
                                  startOfDay,
                                  endOfDay,
                                );
                                // headProvider.fetchSettlementCountForDateForCash(headProvider.startDateForRegionSalesReport!, headProvider.endDateForRegionSalesReport!, regionId);

                                final selectedStaff = cashierPro.selectedSalesExecutiveId;
                                final targetStaffId = (selectedStaff.isEmpty || selectedStaff == "All") ? "" : selectedStaff;
                                final selectedRoute = headMainPro.selectedSalesReportRoute;
                                final targetRoute = (selectedRoute == null || selectedRoute == "All") ? "" : selectedRoute;

                                await headMainPro
                                    .fetchSeOrRouteSalesReportForCashier(
                                        widget.adminRegionId,
                                        startOfDay,
                                        endOfDay,
                                        targetRoute,
                                        staffId: targetStaffId);
                                headDashPro.fetchSettlementCountForDateForCash(
                                    startOfDay,
                                    endOfDay,
                                    widget.adminRegionId,
                                    targetRoute,
                                    staffId: targetStaffId);
                                headMainPro.fetchCouponSalesForHeadCashier(
                                    widget.adminRegionId,
                                    startOfDay,
                                    endOfDay,
                                    targetRoute,
                                    staffId: targetStaffId);
                                print("📡 CALLING fetchSettlementDetailsForRegion...");
                                print("   staffId: ${widget.adminRegionId}");
                                print("   date passed: $startOfDay");

                                await cashierPro.fetchSettlementDetailsForRegion(
                                  widget.cashierId,
                                  startOfDay,
                                  endOfDay,
                                  selectedRoute: targetRoute,
                                  selectedStaffId: targetStaffId,
                                );
                                // ✅ Step 3: After fetch — result check
                                print("✅ AFTER FETCH:");
                                print("   isSettlementDataLoaded: ${cashierPro.isSettlementDataLoaded}");
                                print("   receivable: ${cashierPro.settlementReceivableAmount}");
                                print("   cashReceived: ${cashierPro.settlementCashReceived}");
                                print("   credit: ${cashierPro.settlementCredit}");
                                print("   excess: ${cashierPro.settlementExcessAmount}");
                              },
                              onCancel: () async {
                                await headDashPro
                                    .clearDateAndSetTodayForRegionReport();
                                headDashPro
                                    .fetchHeadCashierRoutesByRegionForCash(
                                        widget.regionName);
                                final selectedStaff = cashierPro.selectedSalesExecutiveId;
                                final targetStaffId = (selectedStaff.isEmpty || selectedStaff == "All") ? "" : selectedStaff;
                                final selectedRoute = headMainPro.selectedSalesReportRoute;
                                final targetRoute = (selectedRoute == null || selectedRoute == "All") ? "" : selectedRoute;
                                final start = headDashPro.startDateForRegionSalesReport ?? DateTime.now();
                                final end = headDashPro.endDateForRegionSalesReport ?? DateTime.now();
                                headMainPro.fetchCouponSalesForHeadCashier(
                                    widget.adminRegionId,
                                    start,
                                    end,
                                    targetRoute,
                                    staffId: targetStaffId);
                                await headMainPro
                                    .fetchSeOrRouteSalesReportForCashier(
                                        widget.adminRegionId,
                                        start,
                                        end,
                                        targetRoute,
                                        staffId: targetStaffId);
                                headDashPro.fetchSettlementCountForDateForCash(
                                    start,
                                    end,
                                    widget.adminRegionId,
                                    targetRoute,
                                    staffId: targetStaffId);
                                await cashierPro.fetchSettlementDetailsForRegion(
                                  widget.cashierId,
                                  start,
                                  end,
                                  selectedRoute: targetRoute,
                                  selectedStaffId: targetStaffId,
                                );
                              },
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(color: Colors.grey),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  offset: const Offset(0, 4),
                                  blurRadius: 8,
                                  spreadRadius: -2,
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  headDashPro.selectedDateRangeText.isEmpty
                                      ? 'Select Date'
                                      : headDashPro.selectedDateRangeText,
                                  style: const TextStyle(fontSize: 14),
                                ),
                                const SizedBox(width: 5),
                                Container(
                                    color: Colors.grey, width: 1, height: 20),
                                const SizedBox(width: 5),
                                const Icon(Icons.calendar_month),
                              ],
                            ),
                          ),
                        ),
                      );
                    }),
                    sizedBoxWT20,
                    Material(
                      color: Colors.transparent,
                      child: Consumer2<HeadCashierDashboardScreenProvider,
                              HeadCashierMainProvider>(
                          builder: (context1, headDashPro, headMainPro, _) {
                        return InkWell(
                          onTap: () async {
                            CashierProvider cashierPro = Provider.of<CashierProvider>(context, listen: false);
                             cashierPro.setSelectedSalesExecutiveId("");
                            ServiceAgreementProviderGM dateProvider =
                                Provider.of<ServiceAgreementProviderGM>(context,
                                    listen: false);
                            DateTime now = DateTime.now();
                            DateTime firstDate = DateTime(
                              now.year,
                              now.month,
                              now.day,
                            );
                            DateTime endDate = DateTime(
                              now.year,
                              now.month,
                              now.day,
                              23,
                              59,
                              59,
                              999,
                            );
                            await headMainPro.setSelectedRoute(null);
                            await headDashPro
                                .clearDateAndSetTodayForRegionReport();
                            headDashPro.fetchHeadCashierRoutesByRegionForCash(
                                widget.regionName);
                            headDashPro.fetchExecutiveDetailsByRegionForCash(
                                widget.regionName);
                            headDashPro.fetchSettlementCountForDateForCash(
                                firstDate, endDate, widget.adminRegionId, '');
                            headMainPro.fetchCouponSalesForHeadCashier(
                                widget.adminRegionId, firstDate, endDate, null);
                            await headMainPro
                                .fetchSeOrRouteSalesReportForCashier(
                                    widget.adminRegionId,
                                    firstDate,
                                    endDate,
                                    null);
                            await cashierPro.fetchSettlementDetailsForRegion(
                              widget.cashierId,
                              firstDate,
                              endDate,
                            );
                          },
                          child: Container(
                            padding: EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.grey),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  offset: const Offset(0, 4),
                                  blurRadius: 8,
                                  spreadRadius: -2,
                                ),
                              ],
                            ),
                            child: Icon(
                              Icons.refresh_outlined,
                              color: Colors.black,
                              size: 24,
                            ),
                          ),
                        );
                      }),
                    ),
                    sizedBoxWT10,
                  ],
                ),
              ],
            ),
            sizedBoxHT10,
            Consumer<HeadCashierDashboardScreenProvider>(
              builder: (context, cashierMainPro, child) {
                print(
                    "UI: completedSettlementCount = ${cashierMainPro.completedSettlementCount}");
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                        child: StatusCard(
                            title: 'Total Routes',
                            count: cashierMainPro.totalRouteCount)),
                    sizedBoxWT15,
                    Expanded(
                        child: StatusCard(
                            title: 'Closed',
                            count: cashierMainPro.completedSettlementCount)),
                    sizedBoxWT15,
                    Expanded(
                        child: StatusCard(
                            title: 'Pending Routes',
                            count: cashierMainPro.pendingSettlementCount)),
                  ],
                );
              },
            ),
            SizedBox(
              height: 15,
            ),
            Consumer<HeadCashierDashboardScreenProvider>(
              builder: (context, cashierMainPro, child) {
                // print("UI: completedSettlementCount = ${cashierMainPro.completedSettlementCount}");
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: cashierMainPro.isExecutiveLoading
                          ? Container(
                              padding: const EdgeInsets.all(15),
                              decoration: BoxDecoration(
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.5),
                                    spreadRadius: 1,
                                    blurRadius: 2,
                                    offset: const Offset(0, 1),
                                  ),
                                ],
                                borderRadius: BorderRadius.circular(13),
                                color: whiteFFFF,
                              ),
                              child: Column(
                                children: [
                                  Text_Widget(
                                    text: 'Total Executives',
                                    fontSize: 14,
                                    fontweight: wt500,
                                    color: black0000,
                                  ),
                                  sizedBoxHT10,
                                  const SizedBox(
                                    height: 25,
                                    width: 25,
                                    child: CircularProgressIndicator(
                                        strokeWidth: 2),
                                  ),
                                ],
                              ),
                            )
                          : StatusCard(
                              title: 'Total Executives',
                              count: cashierMainPro.totalExecutiveCount),
                    ),
                    sizedBoxWT15,
                    Expanded(
                      child: cashierMainPro.isExecutiveLoading
                          ? Container(
                              padding: const EdgeInsets.all(15),
                              decoration: BoxDecoration(
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.5),
                                    spreadRadius: 1,
                                    blurRadius: 2,
                                    offset: const Offset(0, 1),
                                  ),
                                ],
                                borderRadius: BorderRadius.circular(13),
                                color: whiteFFFF,
                              ),
                              child: Column(
                                children: [
                                  Text_Widget(
                                    text: 'Executive Closed',
                                    fontSize: 14,
                                    fontweight: wt500,
                                    color: black0000,
                                  ),
                                  sizedBoxHT10,
                                  const SizedBox(
                                    height: 25,
                                    width: 25,
                                    child: CircularProgressIndicator(
                                        strokeWidth: 2),
                                  ),
                                ],
                              ),
                            )
                          : StatusCard(
                              title: 'Executive Closed',
                              count: cashierMainPro.executiveClosedCount),
                    ),
                    sizedBoxWT15,
                    Expanded(
                      child: cashierMainPro.isExecutiveLoading
                          ? Container(
                              padding: const EdgeInsets.all(15),
                              decoration: BoxDecoration(
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.5),
                                    spreadRadius: 1,
                                    blurRadius: 2,
                                    offset: const Offset(0, 1),
                                  ),
                                ],
                                borderRadius: BorderRadius.circular(13),
                                color: whiteFFFF,
                              ),
                              child: Column(
                                children: [
                                  Text_Widget(
                                    text: 'Executive Pending',
                                    fontSize: 14,
                                    fontweight: wt500,
                                    color: black0000,
                                  ),
                                  sizedBoxHT10,
                                  const SizedBox(
                                    height: 25,
                                    width: 25,
                                    child: CircularProgressIndicator(
                                        strokeWidth: 2),
                                  ),
                                ],
                              ),
                            )
                          : StatusCard(
                              title: 'Executive Pending',
                              count: cashierMainPro.executivePendingCount),
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 16),
            const Divider(
              height: 5,
              thickness: 5,
              color: greyF3F3,
            ),
            const SizedBox(height: 16),
            Material(
              color: Colors.transparent,
              child:
                  StatsGridForHeadCashier(adminRegionId: widget.adminRegionId),
            ),
            const SizedBox(height: 16),
            Consumer<CashierProvider>(
              builder: (context25, cashierPro, child) {
                return Visibility(
                  child: Container(
                    width: width * 0.25,
                    padding: const EdgeInsets.all(20),
                    margin: const EdgeInsets.only(right: 20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.blue[200]!),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 8,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Settlement Summary',
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.blue[800],
                            decoration: TextDecoration.none,
                          ),
                        ),
                        const SizedBox(height: 16),
                        _buildSettlementRow(
                          'Total Receivable',
                          '${cashierPro.settlementReceivableAmount.toStringAsFixed(2)} AED',
                          Colors.blue[700]!,
                        ),
                        const Divider(height: 24),
                        _buildSettlementRow(
                          'Received',
                          '${cashierPro.settlementCashReceived.toStringAsFixed(2)} AED',
                          Colors.green[700]!,
                        ),
                        const Divider(height: 24),
                        _buildSettlementRow(
                          'Credit',
                          '${cashierPro.settlementCredit.toStringAsFixed(2)} AED',
                          Colors.orange[700]!,
                        ),
                        const Divider(height: 24),
                        _buildSettlementRow(
                          'Excess Amount',
                          '${cashierPro.settlementExcessAmount.toStringAsFixed(2)} AED',
                          Colors.red[700]!,
                        ),
                      ],
                    ),
                  ),
                );
              },
            )
          ],
        ),
      ),
    );
  }
}

Widget _buildSettlementRow(String label, String value, Color valueColor) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(
        label,
        style: GoogleFonts.poppins(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: Colors.grey[700],
          decoration: TextDecoration.none,
        ),
      ),
      Text(
        value,
        style: GoogleFonts.poppins(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: valueColor,
          decoration: TextDecoration.none,
        ),
      ),
    ],
  );
}

class StatsGridForHeadCashier extends StatelessWidget {
  String adminRegionId;
  StatsGridForHeadCashier({super.key, required this.adminRegionId});

  Future<void> _showLoadingAndExecute(
      BuildContext context, Future<void> Function() action) async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) {
        return Center(
          child: Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp'),
        );
      },
    );
    try {
      await action();
    } catch (e) {
      print("Error during fetch operation: $e");
    } finally {
      if (context.mounted) {
        Navigator.of(context).pop();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<HeadCashierDashboardScreenProvider>(context);
    final mainprovider = Provider.of<HeadCashierMainProvider>(context);
    final cash = Provider.of<CashierProvider>(context);
    return GridView(
      shrinkWrap: true,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          mainAxisExtent: 120),
      children: [
        Consumer2<HeadCashierMainProvider, CashierProvider>(
            builder: (context58, mainPro, cashierPro, child) {
          return InkWell(
            onTap: () async {
              // print(mainPro.totalSalesAmount);
              // print(mainPro.saleByCouponAmount);
              // print("mainPro.totalSalesAmount + mainPro.saleByCouponAmount");

              // cashierPro.totalSalesAmount = mainPro.totalSalesAmount;
              await _showLoadingAndExecute(context, () async {
                await cashierPro.fetchTotalProductsFromTotalSalesForCashier(
                    adminRegionId,
                    mainPro.selectedSalesReportRoute ?? "",
                    context);
              });
              callNext(
                  TotalSalesAmountForCashier(
                    fromWhere: 'sale',
                  ),
                  context);
            },
            child: TotalAmountCardForHeadCashier(
                title: "Total Sales Amount",
                amount: amountFormat(
                    mainPro.totalSalesAmount + mainPro.saleByCouponAmount),
                amountColor: blue3F9D),
          );
        }),
        Consumer2<HeadCashierMainProvider, CashierProvider>(
            builder: (context58, mainPro, cashierPro, child) {
          double totalReceivedAmount = (mainPro.totalSalesByCashAmount +
                  mainPro.totalSalesByCardAmount) -
              mainPro.depositReturnedAmount.abs();
          return InkWell(
            onTap: () async {
              await _showLoadingAndExecute(context, () async {
                await cashierPro.fetchCustomersByCashReceivedForCashier(
                    adminRegionId,
                    mainPro.selectedSalesReportRoute ?? "",
                    context);
              });
              callNext(
                  TotalReceivedAmountForCashier(
                    fromWhere: 'sale',
                  ),
                  context);
            },
            child: TotalAmountCardForHeadCashier(
                title: "Total Received Amount",
                amount: totalReceivedAmount.toStringAsFixed(4),
                amountColor: Colors.green),
          );
        }),
        InkWell(
          onTap: () async {
            final dateProvider =
                Provider.of<HeadCashierDashboardScreenProvider>(context,
                    listen: false);
            final start = dateProvider.startDateForRegionSalesReport;
            final end = dateProvider.endDateForRegionSalesReport;
            if (start == null || end == null) {
              print("Date range not selected");
              return;
            }

            DateTime firstDate = DateTime(start.year, start.month, start.day);

            DateTime endDate = DateTime(
              end.year,
              end.month,
              end.day,
              23,
              59,
              59,
              999,
            );

            await _showLoadingAndExecute(context, () async {
              await mainprovider.fetchCustomersByPaymentTypeForCashier(
                  'CASH',
                  adminRegionId,
                  mainprovider.selectedSalesReportRoute ?? "",
                  firstDate,
                  endDate,
                  staffId: cash.selectedSalesExecutiveId);
            });
            // mainprovider.fetchSeOrRouteSalesReportForHeadCashier(firstDate,endDate);
            callNext(SalesByCashForCashier(fromWhere: 'sale'), context);
          },
          child: StatCardForHeadCashier(
            color: Color(0xFFFFF7F1),
            title: 'Sales By Cash',
            count: mainprovider.totalSalesByCashAmountCount.toString(),
            amount: mainprovider.totalSalesByCashAmount.toStringAsFixed(4),
            icon: "assets/finantialManager/salesbycash.png",
            themeColor: orange770A,
          ),
        ),
        InkWell(
          onTap: () async {
            final dateProvider =
                Provider.of<HeadCashierDashboardScreenProvider>(context,
                    listen: false);
            final start = dateProvider.startDateForRegionSalesReport;
            final end = dateProvider.endDateForRegionSalesReport;
            if (start == null || end == null) {
              print("Date range not selected");
              return;
            }

            DateTime firstDate = DateTime(start.year, start.month, start.day);

            DateTime endDate = DateTime(
              end.year,
              end.month,
              end.day,
              23,
              59,
              59,
              999,
            );
            await _showLoadingAndExecute(context, () async {
              await mainprovider.fetchCustomersByPaymentTypeForCashier(
                  'CARD',
                  adminRegionId,
                  mainprovider.selectedSalesReportRoute ?? "",
                  firstDate,
                  endDate,
                  staffId: cash.selectedSalesExecutiveId);
            });
            // mainprovider.fetchSeOrRouteSalesReportForHeadCashier(firstDate,endDate);
            callNext(SalesByCardForCashier(fromWhere: 'sale'), context);
          },
          child: StatCardForHeadCashier(
            color: Color(0xFFE6FAFF),
            title: 'Sales By Card',
            count: mainprovider.totalCountByCard.toString(),
            amount: mainprovider.totalSalesByCardAmount.toStringAsFixed(4),
            icon: "assets/finantialManager/salesbycard.png",
            themeColor: green7100,
          ),
        ),

        InkWell(
          onTap: () async {
            final dateProvider =
                Provider.of<HeadCashierDashboardScreenProvider>(context,
                    listen: false);
            final start = dateProvider.startDateForRegionSalesReport;
            final end = dateProvider.endDateForRegionSalesReport;
            if (start == null || end == null) {
              print("Date range not selected");
              return;
            }

            DateTime firstDate = DateTime(start.year, start.month, start.day);

            DateTime endDate = DateTime(
              end.year,
              end.month,
              end.day,
              23,
              59,
              59,
              999,
            );
            await _showLoadingAndExecute(context, () async {
              await mainprovider.fetchCustomersByPaymentTypeForCashier(
                  'LOST',
                  adminRegionId,
                  mainprovider.selectedSalesReportRoute ?? "",
                  firstDate,
                  endDate,
                  staffId: cash.selectedSalesExecutiveId);
            });
            // mainprovider.fetchSeOrRouteSalesReportForHeadCashier(firstDate,endDate);
            callNext(BottleLossForCashier(fromWhere: 'sale'), context);
          },
          child: StatCardForHeadCashier(
              icon: "assets/finantialManager/penalty.png",
              themeColor: red70000,
              title: 'Bottle Lost',
              count: mainprovider.totalPenaltyCount.toString(),
              amount: mainprovider.totalPenalty.toStringAsFixed(4),
              color: Color(0xFFFFF0F0)),
        ),

        InkWell(
          onTap: () async {
            await _showLoadingAndExecute(context, () async {
              await mainprovider.fetchShortageOrExcessForCashier(
                  adminRegionId,
                  mainprovider.selectedSalesReportRoute ?? "",
                  'Shortage',
                  context,
                  staffId: cash.selectedSalesExecutiveId);
            });
            callNext(shortageExcess(fromWhere: 'sale', dataType: 'Shortage'),
                context);
          },
          child: StatCardForHeadCashier(
              icon: "assets/finantialManager/penalty.png",
              themeColor: Colors.redAccent,
              title: 'Shortage',
              count: mainprovider.shortageCount.toString(),
              amount: mainprovider.shortageAmount.toStringAsFixed(4),
              color: Color(0xFFFFF5F5)),
        ),
        // InkWell(
        //   onTap: () async {
        //     print('adminRegionId $adminRegionId');
        //     await mainprovider.fetchShortageOrExcessForHeadCashier(
        //         adminRegionId, 'Excess');
        //     callNext(HeadCashierShortageExcess(dataType: 'Excess', adminRegionId: adminRegionId), context);
        //   },
        //   child: StatCardForHeadCashier(
        //       icon: "assets/finantialManager/penalty.png",
        //       themeColor: Colors.green,
        //       title: 'Excess',
        //       count: mainprovider.excessCount.toString(),
        //       amount: mainprovider.excessAmount.toString(),
        //       color: Color(0xFFF0FFF4)),
        // ),
        InkWell(                                                              // ★ NEW BLOCK
          onTap: () async {
            final dateProvider =
            Provider.of<HeadCashierDashboardScreenProvider>(context,
                listen: false);
            final start = dateProvider.startDateForRegionSalesReport;
            final end = dateProvider.endDateForRegionSalesReport;
            if (start == null || end == null) {
              print("Date range not selected");
              return;
            }

            DateTime firstDate = DateTime(start.year, start.month, start.day);
            DateTime endDate = DateTime(
              end.year,
              end.month,
              end.day,
              23,
              59,
              59,
              999,
            );
            await _showLoadingAndExecute(context, () async {
              await mainprovider.fetchCustomersByPaymentTypeForCashier(
                  'ONLINE',
                  adminRegionId,
                  mainprovider.selectedSalesReportRoute ?? "",
                  firstDate,
                  endDate,
                  staffId: cash.selectedSalesExecutiveId);
            });
            callNext(SalesByOnlineForCashier(fromWhere: "HC"), context);
          },
          child: StatCardForHeadCashier(
            color: const Color(0xFFFCE4F5),
            title: 'Online Payments',
            count: mainprovider.totalCountByOnline.toString(),
            amount: mainprovider.totalSalesByOnlineAmount.toStringAsFixed(4),
            icon: "assets/finantialManager/salesbycard.png",
            themeColor: pink1fFA0,
          ),
        ),
        InkWell(
          onTap: () async {
            print(' JR FHJBRHJRF ');
            CashierProvider cashierProvider =
                Provider.of<CashierProvider>(context, listen: false);
            final dateProvider =
                Provider.of<HeadCashierDashboardScreenProvider>(context,
                    listen: false);
            final start = dateProvider.startDateForRegionSalesReport;
            final end = dateProvider.endDateForRegionSalesReport;
            if (start == null || end == null) {
              print("Date range not selected");
              return;
            }

            DateTime firstDate = DateTime(start.year, start.month, start.day);

            DateTime endDate = DateTime(
              end.year,
              end.month,
              end.day,
              23,
              59,
              59,
              999,
            );

            final startday = dateProvider.startDateForRegionSalesReport;
            final endday = dateProvider.endDateForRegionSalesReport;
            if (startday == null || endday == null) {
              print("Date range not selected");
              return;
            }

            DateTime startOfDay =
                DateTime(startday.year, startday.month, startday.day);

            DateTime endOfDay = DateTime(
              endday.year,
              endday.month,
              endday.day,
              23,
              59,
              59,
              999,
            );

            await _showLoadingAndExecute(context, () async {
              await mainprovider.fetchCouponSalesForCashier(adminRegionId, firstDate,
                  endDate, mainprovider.selectedSalesReportRoute ?? "",
                  staffId: cash.selectedSalesExecutiveId);

              print(dateProvider.startDateForRegionSalesReport.toString() +
                  ' FJRFNRJKFRNF ');
              print(dateProvider.endDateForRegionSalesReport.toString() +
                  ' FJRFNRJKFRNF ');

              await cashierProvider.fetchCouponReportsByRouteCashier(
                  startOfDay,
                  endOfDay,
                  adminRegionId,
                  mainprovider.selectedSalesReportRoute ?? "",
                  'sale');
            });
            callNext(CouponSaleForCashier(fromWhere: 'sale'), context);
          },
          child: StatCardForHeadCashier(
            color: Color(0xFFF5F0FF),
            title: 'Sales By Coupon',
            count: mainprovider.newcouponCount.toString(),
            amount: '',
            icon: "assets/finantialManager/couponbooksale.png",
            themeColor: violet13A2,
          ),
        ),
        Consumer<HeadCashierMainProvider>(
          builder: (context, mainprovider, child) {
            // Calculate VAT-inclusive total from coupon reports
            double totalAmountWithVat = 0.0;
            for (final report in mainprovider.couponReportListForHC) {
              if (report.couponData.isEmpty) continue;
              final couponMap = Map<String, dynamic>.from(report.couponData);

              double couponSubtotal = 0;
              for (final entry in couponMap.entries) {
                final couponData = Map<String, dynamic>.from(entry.value);
                final quantity = (couponData['QUANTITY'] ?? 0).toDouble();
                final price = (couponData['PRICE'] ?? 0).toDouble();
                couponSubtotal += quantity * price;
              }

              final String taxCategory = (report.taxCategory.isEmpty
                      ? 'INCLUDING'
                      : report.taxCategory)
                  .toUpperCase();
              final bool isExcluding = taxCategory == 'EXCLUDING';
              final double vatAmount = report.vatAmount;

              if (isExcluding && couponSubtotal > 0 && vatAmount > 0) {
                totalAmountWithVat += couponSubtotal + vatAmount;
              } else {
                totalAmountWithVat += couponSubtotal;
              }
            }

            return InkWell(
              onTap: () async {
                final dateProvider =
                    Provider.of<HeadCashierDashboardScreenProvider>(context,
                        listen: false);
                CashierProvider cashierProvider =
                    Provider.of<CashierProvider>(context, listen: false);
                final start = dateProvider.startDateForRegionSalesReport;
                final end = dateProvider.endDateForRegionSalesReport;

                if (start == null || end == null) {
                  print("Date range not selected");
                  return;
                }

                DateTime firstDate =
                    DateTime(start.year, start.month, start.day);
                DateTime endDate = DateTime(
                  end.year,
                  end.month,
                  end.day,
                  23,
                  59,
                  59,
                  999,
                );
                await _showLoadingAndExecute(context, () async {
                  await cashierProvider.fetchCouponBookSalesForCashier(
                      adminRegionId,
                      mainprovider.selectedSalesReportRoute ?? "",
                      firstDate,
                      endDate);
                });
                callNext(CouponBookSaleForCashier(fromWhere: 'sale'), context);
              },
              child: StatCardForHeadCashier(
                color: Color(0xFFEFE9FF),
                title: 'Coupon Book Sale',
                count: mainprovider.totalCouponBookSaleCount.toString(),
                amount: amountFormat(totalAmountWithVat > 0
                    ? totalAmountWithVat
                    : mainprovider.totalCouponBookSaleAmount),
                subTitle2: 'Payments',
                icon: "assets/finantialManager/couponbooksale.png",
                themeColor: violet13A2,
              ),
            );
          },
        ),

        InkWell(
          onTap: () async {
            await _showLoadingAndExecute(context, () async {
              await cash.fetchDepositReturnsCashier(adminRegionId,
                  mainprovider.selectedSalesReportRoute ?? "", context);
            });
            callNext(DepositReturn(fromWhere: 'HC'), context);
          },
          child: StatCardForHeadCashier(
            icon: "assets/images/company-enterprise-icon 1.png",
            themeColor: Colors.blueAccent,
            title: 'Deposit Returned',
            count: mainprovider.depositReturnedCount.toString(),
            amount: mainprovider.depositReturnedAmount.toStringAsFixed(4),
            color: const Color(0xFFEFF6FF), // light background
            bottleCount: mainprovider.totalDepositReturnBottles.toString(),
          ),
        ),
        InkWell(
          onTap: () async {
            final dateProvider =
                Provider.of<HeadCashierDashboardScreenProvider>(context,
                    listen: false);
            final start = dateProvider.startDateForRegionSalesReport;
            final end = dateProvider.endDateForRegionSalesReport;

            if (start == null || end == null) {
              print("Date range not selected");
              return;
            }

            DateTime firstDate = DateTime(start.year, start.month, start.day);

            DateTime endDate = DateTime(
              end.year,
              end.month,
              end.day,
              23,
              59,
              59,
              999,
            );
            await _showLoadingAndExecute(context, () async {
              await cash.fetchCustomersCreditDashForCashier(
                  adminRegionId,
                  mainprovider.selectedSalesReportRoute ?? "",
                  firstDate,
                  endDate);
            });
            callNext(
                SalesByCreditCutomersForCashier(fromWhere: 'sale'), context);
          },
          child: StatCardForHeadCashier(
            icon: "assets/images/company-enterprise-icon 1.png",
            themeColor: Colors.blueAccent,
            title: "Sales By Credit",
            count: mainprovider.salesByCreditCountInfo.toString(),
            amount: mainprovider.salesByCreditInfo?.toStringAsFixed(4),
            color: const Color(0xFFEFF6FF),
          ),
        ),
      ],
    );
  }
}

class StatusCard extends StatelessWidget {
  const StatusCard({
    super.key,
    required this.title,
    required this.count,
    this.textColor,
  });
  final String title;
  final Color? textColor;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 1,
            blurRadius: 2,
            offset: const Offset(0, 1),
          ),
        ],
        borderRadius: BorderRadius.circular(13),
        color: whiteFFFF,
      ),
      child: Column(
        children: [
          Text_Widget(
            text: title,
            fontSize: 14,
            fontweight: wt500,
            color: textColor ?? black0000,
          ),
          sizedBoxHT10,
          Text_Widget(
            text: count.toString(),
            fontSize: 21,
            fontweight: wt600,
            color: textColor ?? black0000,
          ),
        ],
      ),
    );
  }
}

// Widget routeWiseDropdown(
//     String hint, BuildContext context, String regionId, String regionName) {
//   return Consumer3<HeadCashierDashboardScreenProvider, HeadCashierMainProvider,
//       CashierProvider>(
//     builder: (context1, headDashPro, headMainPro, pro, _) {
//       return Container(
//         height: 50,
//         decoration: BoxDecoration(
//           border: Border.all(color: Colors.grey.shade300),
//           borderRadius: BorderRadius.circular(8),
//         ),
//         child: DropdownButtonHideUnderline(
//           child: DropdownButton<String>(
//             value: headMainPro.selectedSalesReportRoute?.isEmpty ?? true
//                 ? null
//                 : headMainPro.selectedSalesReportRoute,
//             hint: Padding(
//               padding: const EdgeInsets.only(left: 12),
//               child: Text(
//                 hint,
//                 style: TextStyle(
//                   color: Colors.grey.shade600,
//                   fontSize: 14,
//                 ),
//               ),
//             ),
//             items: headMainPro.routeList.map((executive) {
//               return DropdownMenuItem<String>(
//                 value: executive,
//                 child: Padding(
//                   padding: const EdgeInsets.only(left: 12),
//                   child: Text(executive),
//                 ),
//               );
//             }).toList(),
//             onChanged: (value) async {
//               pro.setSelectedSalesExecutiveId(""); // Clear executive filter
//               headMainPro.setSelectedRoute(value!);
//               await headMainPro.fetchSeOrRouteSalesReportForCashier(
//                   regionId,
//                   headDashPro.startDateForRegionSalesReport!,
//                   headDashPro.endDateForRegionSalesReport!,
//                   headMainPro.selectedSalesReportRoute ?? "");
//               headDashPro.fetchSettlementCountForDateForCash(
//                   headDashPro.startDateForRegionSalesReport!,
//                   headDashPro.endDateForRegionSalesReport!,
//                   regionId,
//                   headMainPro.selectedSalesReportRoute ?? "");
//               headMainPro.fetchCouponSalesForHeadCashier(
//                   regionId,
//                   headDashPro.startDateForRegionSalesReport!,
//                   headDashPro.endDateForRegionSalesReport!,
//                   headMainPro.selectedSalesReportRoute);
//             },
//             isExpanded: true,
//             icon: const Padding(
//               padding: EdgeInsets.only(right: 12),
//               child: Icon(Icons.keyboard_arrow_down, color: Colors.grey),
//             ),
//           ),
//         ),
//       );
//     },
//   );
// }

Widget routeSaleExecutiveDropdown(
  String hint,
  BuildContext context,
  String regionId,
  String regionName,
  String cashierId,
) {
  return Consumer3<HeadCashierDashboardScreenProvider, HeadCashierMainProvider,
      CashierProvider>(
    builder: (context1, headDashPro, headMainPro, pro, child) {
      return Container(
        height: 50,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(8),
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            isExpanded: true,
            value: (pro.selectedSalesExecutiveId.isEmpty ||
                    (pro.selectedSalesExecutiveId != "All" &&
                        !pro.RegionsalesExecutiveList.any((s) => s.staffId == pro.selectedSalesExecutiveId)))
                ? null
                : pro.selectedSalesExecutiveId,
            hint: Padding(
              padding: const EdgeInsets.only(left: 12),
              child: Text(
                hint,
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 14,
                ),
              ),
            ),
            // ✅ Add "All" option first
            items: [
              const DropdownMenuItem<String>(
                value: "All",
                child: Padding(
                  padding: EdgeInsets.only(left: 12),
                  child: Text("All"),
                ),
              ),
              ...pro.RegionsalesExecutiveList.map((staff) {
                return DropdownMenuItem<String>(
                  value: staff.staffId,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 12),
                    child: Text(staff.staffName),
                  ),
                );
              }).toList(),
            ],

            onChanged: (value) {
              if (value == null) return;
              pro.setSelectedSalesExecutiveId(value);
            },

            icon: const Padding(
              padding: EdgeInsets.only(right: 12),
              child: Icon(Icons.keyboard_arrow_down, color: Colors.grey),
            ),
          ),
        ),
      );
    },
  );
}

Widget routeWiseDropdown(
  String hint,
  BuildContext context,
  String regionId,
  String regionName,
  String cashierId,
) {
  return Consumer3<HeadCashierDashboardScreenProvider, HeadCashierMainProvider,
      CashierProvider>(
    builder: (context1, headDashPro, headMainPro, pro, _) {
      return GestureDetector(
        onTap: () {
          showRouteSearchDialog(
            context,
            hint,
            regionId,
            cashierId,
            headDashPro,
            headMainPro,
            pro,
          );
        },
        child: Container(
          height: 50,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(8),
          ),
          alignment: Alignment.centerLeft,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                (headMainPro.selectedSalesReportRoute == null ||
                        headMainPro.selectedSalesReportRoute!.isEmpty)
                    ? hint
                    : headMainPro.selectedSalesReportRoute!,
              ),
              Icon(
                Icons.keyboard_arrow_down_outlined,
                color: Colors.grey.shade300,
              )
            ],
          ),
        ),
      );
    },
  );
}

void showRouteSearchDialog(
  BuildContext context,
  String hint,
  String regionId,
  String cashierId,
  HeadCashierDashboardScreenProvider headDashPro,
  HeadCashierMainProvider headMainPro,
  CashierProvider pro,
) {
  List<String> allRoutes = ["All", ...headMainPro.routeList];
  List<String> filteredRoutes = List.from(allRoutes);

  TextEditingController searchController = TextEditingController();

  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        surfaceTintColor: Colors.transparent,
        contentPadding: const EdgeInsets.all(8),
        titlePadding: const EdgeInsets.all(8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8), // ✅ radius 3
        ),
        title: Text(
          hint,
          style: const TextStyle(fontSize: 16),
        ),
        content: StatefulBuilder(
          builder: (context, setState) {
            return SizedBox(
              width: 200,
              height: 300,
              child: Column(
                children: [
                  // 🔍 Search Field
                  TextField(
                    controller: searchController,
                    decoration: InputDecoration(
                      hintText: "Search route...",
                      prefixIcon: Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onChanged: (value) {
                      setState(() {
                        filteredRoutes = allRoutes.where((route) {
                          return route
                              .toLowerCase()
                              .contains(value.toLowerCase());
                        }).toList();
                      });
                    },
                  ),

                  const SizedBox(height: 10),

                  // 📋 Route List
                  Expanded(
                    child: filteredRoutes.isEmpty
                        ? const Center(child: Text("No routes found"))
                        : ListView.builder(
                            itemCount: filteredRoutes.length,
                            itemBuilder: (context, index) {
                              final route = filteredRoutes[index];

                              bool isSelected =
                                  route == headMainPro.selectedSalesReportRoute;

                              return ListTile(
                                title: Text(route),
                                trailing: isSelected
                                    ? const Icon(Icons.check,
                                        color: Colors.green)
                                    : null,
                                onTap: () {
                                  Navigator.pop(context);
                                  headMainPro.setSelectedRoute(route);
                                },
                              );
                            },
                          ),
                  ),
                ],
              ),
            );
          },
        ),
      );
    },
  );
}
