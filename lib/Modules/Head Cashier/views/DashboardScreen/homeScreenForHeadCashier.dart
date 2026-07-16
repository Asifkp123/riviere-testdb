import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Cashier(Web)/Controllers/casher_controller.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/HomeScreen_CustomerCare.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/HeadCashierMainProvider.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/headCashierDashboardScreenController.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/head_cashier_controllers.dart';
import 'package:riviere/Modules/Head%20Cashier/views/Cashiers/cashiers_info.dart';
import 'package:riviere/Modules/Head%20Cashier/views/Cashiers/widgets/companyAdjustmentDetailScreenHC.dart';
import 'package:riviere/Modules/Head%20Cashier/views/Cashiers/widgets/couponBookDetailScreenHC.dart';
import 'package:riviere/Modules/Head%20Cashier/views/Cashiers/widgets/maintananceChargeDetailScreenHC.dart';
import 'package:riviere/Modules/Head%20Cashier/views/Cashiers/widgets/salesByCreditScreenHC.dart';
import 'package:riviere/Modules/Head%20Cashier/views/Cashiers/widgets/salesByOfflineCuponDetailScreenHC.dart';
import 'package:riviere/Modules/Head%20Cashier/views/Cashiers/widgets/salesByOnlineDetailScreenHC.dart';
import 'package:riviere/Modules/Head%20Cashier/views/Corporate%20Customers/views/corporateCustomerRequestsDetailScreen.dart';
import 'package:riviere/Modules/Head%20Cashier/views/Corporate%20Customers/views/corporateCustomerRequestsLIstScreen.dart';
import 'package:riviere/Modules/Head%20Cashier/views/Corporate%20Customers/views/corporate_customer_detail_screen.dart';
import 'package:riviere/Modules/Head%20Cashier/views/Corporate%20Customers/views/corporate_customers_screen.dart';
import 'package:riviere/Modules/Head%20Cashier/views/Corporate%20Customers/views/payment_history.dart';
import 'package:riviere/Modules/Head%20Cashier/views/Credit%20Settlement/credit_settlement.dart';
import 'package:riviere/Modules/Head%20Cashier/views/DashboardScreen/views/DashboardScreenForHeadCashier.dart';
import 'package:riviere/Modules/Head%20Cashier/views/DashboardScreen/views/companyAdjustmentDetailScreen.dart';
import 'package:riviere/Modules/Head%20Cashier/views/DashboardScreen/views/corporateCustomerDetailScreen.dart';
import 'package:riviere/Modules/Head%20Cashier/views/DashboardScreen/views/couponBookDetailScreen.dart';
import 'package:riviere/Modules/Head%20Cashier/views/DashboardScreen/views/maintananceChargeDetailScreen.dart';
import 'package:riviere/Modules/Head%20Cashier/views/DashboardScreen/views/penaltyDetailScreen.dart';
import 'package:riviere/Modules/Head%20Cashier/views/DashboardScreen/views/salesByCardDetailScreen.dart';
import 'package:riviere/Modules/Head%20Cashier/views/DashboardScreen/views/salesByCashDetailScreen.dart';
import 'package:riviere/Modules/Head%20Cashier/views/DashboardScreen/views/salesByCreditScreen.dart';
import 'package:riviere/Modules/Head%20Cashier/views/DashboardScreen/views/salesByOfflineCuponDetailScreen.dart';
import 'package:riviere/Modules/Head%20Cashier/views/DashboardScreen/views/salesByOnlineDetailScreen.dart';
import 'package:riviere/Modules/Head%20Cashier/views/DashboardScreen/widgets/sideBar.dart';
import 'package:riviere/Modules/Head%20Cashier/views/HeadCashier%20Routs/finance_routes.dart';
import 'package:riviere/Modules/Head%20Cashier/views/Settlement%20Report/finance_settlement_report.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../Cashier(Web)/Views/corporate_ customers_for_cashier.dart';
import '../../../Cashier(Web)/Views/credit_settlement_screen.dart';
import '../../../Cashier(Web)/Views/penalty_for_cashier.dart';
import '../../../Cashier(Web)/Views/sales_by_card_for_cashier.dart';
import '../../../Cashier(Web)/Views/sales_by_cash_for_cashier.dart';
import '../../../Cashier(Web)/Views/total_recieved_amount_for_cashier.dart';
import '../../../Cashier(Web)/Views/total_sales_amount_for_cashier.dart';
import '../../Controllers/authProviderForHC.dart';
import '../Cashiers/cashier_edit_screen.dart';
import '../Cashiers/widgets/salesByCouponScreen.dart'
    show SalesByCouponDetailScreenForHeadCashier;
import '../LoginScreen/loginScreenForHC.dart';

const String localHeadCashierVersion = "3";

class HomeScreenForHeadCashier extends StatelessWidget {
  String adminName;
  String adminRegion;
  String adminRegionId;
  // make it final

  HomeScreenForHeadCashier(
      {super.key,
      required this.adminName,
      required this.adminRegion,
      required this.adminRegionId});
  DateTime? _lastFetchedDate;
  int? _lastFetchedIndex;
  @override
  Widget build(BuildContext context) {
    final List<Widget> sections = [
      DashboardScreenForHeadCashier(
        adminRegionId: adminRegionId,
        fromWhere: 'HeadCashier',
      ),
      // CashiersHome(),
      HeadCashierRoutes(),
      HeadCashierSettlementTab(),
      HeadCashierCreditSettlement(
        regionID: adminRegionId,
      ),
      CorporateCustomersScreen()
    ];
    final provider = Provider.of<HeadCashierProvider>(context);
    final dateProvider =
        Provider.of<HeadCashierDashboardScreenProvider>(context);
    final cashPro = Provider.of<CashierProvider>(context);
    final sidebarProvider = Provider.of<HeadCashierDashboardScreenProvider>(context);
    final value = Provider.of<HeadCashierMainProvider>(context);
    if (sidebarProvider.selectedIndex == 0 &&
        (_lastFetchedDate != dateProvider.selectedDate ||
            _lastFetchedIndex != sidebarProvider.selectedIndex)) {
      DateTime firstDate = DateTime(dateProvider.selectedDate.year,
          dateProvider.selectedDate.month, dateProvider.selectedDate.day);
      DateTime endDate = DateTime(
          dateProvider.selectedDate.year,
          dateProvider.selectedDate.month,
          dateProvider.selectedDate.day,
          23,
          59,
          59,
          999);
      print("Fetching counts for date: $firstDate");
      WidgetsBinding.instance.addPostFrameCallback((_) {
        value.setSelectedRoute(null);
        sidebarProvider.fetchHeadCashierRoutesByRegion();
        sidebarProvider.fetchExecutiveDetailsByRegion();
        value.fetchRoutesByRegion(adminRegionId);
        value.fetchSeOrRouteSalesReportForHeadCashier(
            adminRegionId, firstDate, endDate, null);
        value.fetchCouponSalesForHeadCashierNew(
            adminRegionId, firstDate, endDate, null);
        value.fetchCouponReportsByRouteHeadCashier(
            firstDate, endDate, adminRegionId, 'CASHIER');
        sidebarProvider.fetchSettlementCountForDate(firstDate, endDate);

        // Initialize Credit Settlement date filter to today if not already set
        final cashierPro =
            Provider.of<CashierProvider>(context, listen: false);
        if (cashierPro.filterStartDate == null &&
            cashierPro.filterEndDate == null) {
          final today = DateTime.now();
          cashierPro.setDateFilter(today, today);
        }
      });

      _lastFetchedDate = dateProvider.selectedDate;
      _lastFetchedIndex = sidebarProvider.selectedIndex;
    }
    return Consumer<HeadCashierMainProvider>(
        builder: (context1, value22, child) {
      // print( sidebarProvider.selectedIndex.toString()+"fvvvvvvvv");
      return Scaffold(
        backgroundColor: whiteFFFF,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 15),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Row(
                children: [
                  InkWell(
                    onTap: () {
                      print("Head Cashier Profile Clicked");
                      showHeadCashierProfileDialog(
                        context,
                        adminName,
                      );
                    },
                    child: const CircleAvatar(
                      radius: 20,
                      backgroundColor: Colors.white,
                      backgroundImage: AssetImage('assets/person.png'),
                    ),
                  ),
                  sizedBoxWT10,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text_Widget(
                        text: adminName,
                        fontSize: font14,
                        color: blue3F9D,
                        fontweight: wt600,
                      ),
                      Text_Widget(
                        text: 'Head Cashier',
                        fontSize: font14,
                        color: grey5454,
                        fontweight: wt600,
                      ),
                      Text_Widget(
                        text: adminRegion,
                        fontSize: font14,
                        color: grey5454,
                        fontweight: wt600,
                      ),
                      FutureBuilder<DataSnapshot>(
                        future: FirebaseDatabase.instance
                            .ref()
                            .child("0")
                            .child("HD_CASHIER_VERSION")
                            .get(),
                        builder: (context, snapshot) {
                          if (snapshot.connectionState ==
                                  ConnectionState.done &&
                              snapshot.hasData &&
                              snapshot.data!.value != null) {
                            final serverVersion =
                                snapshot.data!.value.toString();

                            if (serverVersion != localHeadCashierVersion) {
                              return PulsingUpdateBadge(
                                currentVersion: localHeadCashierVersion,
                                latestVersion: serverVersion,
                              );
                            }
                          }

                          return Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: blueF3FF.withOpacity(0.8),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: blue3F9D.withOpacity(0.3),
                                width: 1,
                              ),
                            ),
                            child: Text_Widget(
                              text: "Version: $localHeadCashierVersion",
                              fontSize: font9,
                              fontweight: wt700,
                              color: blue3F9D,
                            ),
                          );
                        },
                      )
                    ],
                  ),
                  sidebarProvider.selectedIndex == 0
                      ? SizedBox(
                          width: 110,
                        )
                      : SizedBox.shrink(),
                  sidebarProvider.selectedIndex == 0
                      ? Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                // Consumer2<CashierProvider,
                                //         HeadCashierMainProvider>(
                                //     builder: (context, cashierPro, headMainPro,
                                //         child) {
                                //   return GestureDetector(
                                //     onTap: () {
                                //       headMainPro.downloadSaleByCashSheetPDF(
                                //           context,
                                //           regionId: adminRegionId);
                                //     },
                                //     child: Container(
                                //       width: 44,
                                //       height: 44,
                                //       decoration: BoxDecoration(
                                //         color: Colors.white,
                                //         borderRadius: BorderRadius.circular(8),
                                //         boxShadow: [
                                //           BoxShadow(
                                //             color:
                                //                 Colors.black.withOpacity(0.2),
                                //             offset: Offset(0, 4),
                                //             blurRadius: 8,
                                //             spreadRadius: 0,
                                //           ),
                                //         ],
                                //       ),
                                //       child: Center(
                                //           child: headMainPro.cashSheetPdfLoading
                                //               ? const Padding(
                                //                   padding: EdgeInsets.all(8.0),
                                //                   child:
                                //                       CircularProgressIndicator(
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
                                SizedBox(
                                  width: 15,
                                ),
                                Consumer2<CashierProvider,
                                        HeadCashierMainProvider>(
                                    builder: (context, cashierPro, headMainPro,
                                        child) {
                                  return GestureDetector(
                                    onTap: () {
                                      headMainPro.downloadSaleByCashSheetExcel(
                                          context,
                                          regionId: adminRegionId);
                                    },
                                    child: Container(
                                      width: 44,
                                      height: 44,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(8),
                                        boxShadow: [
                                          BoxShadow(
                                            color:
                                                Colors.black.withOpacity(0.2),
                                            offset: Offset(0, 4),
                                            blurRadius: 8,
                                            spreadRadius: 0,
                                          ),
                                        ],
                                      ),
                                      child: Center(
                                          child: headMainPro
                                                  .cashSheetExcelLoading
                                              ? const Padding(
                                                  padding: EdgeInsets.all(8.0),
                                                  child:
                                                      CircularProgressIndicator(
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
                            const Text('cash sheet')
                          ],
                        )
                      : SizedBox.shrink(),
                  const Spacer(),
                  sidebarProvider.selectedIndex == 0 ||
                          sidebarProvider.showPaymentHistoryScreen ==
                                  true ||
                              sidebarProvider
                                      .showCorporateCustomer2DetailScreen ==
                                  true ||
                              sidebarProvider
                                      .showCorporateCustomerInvoiceScreen ==
                                  true
                      ? SizedBox()
                      : sidebarProvider.selectedIndex != 3 &&
                              sidebarProvider.selectedIndex != 2
                          ? Container(
                              width: 200,
                              decoration: BoxDecoration(
                                borderRadius: const BorderRadius.all(
                                  Radius.circular(30.0),
                                ),
                                color: whiteFFFF,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.5),
                                    spreadRadius: 1,
                                    blurRadius: 2,
                                    offset: const Offset(0, 1),
                                  ),
                                ],
                              ),
                              child: (sidebarProvider.selectedIndex == 1 &&
                                          sidebarProvider
                                                  .showHeadCashierInfoScreen ==
                                              true) ||
                                      (sidebarProvider.selectedIndex == 2)
                                  ? Container(
                                      color: Colors.transparent,
                                    )
                                  : TextField(
                                      controller: () {
                                        switch (sidebarProvider.selectedIndex) {
                                          case 5:
                                            return value22
                                                .searchCorporateCustomerCT;
                                          case 4:
                                            return provider
                                                .creditSearchController;
                                          case 2:
                                            return sidebarProvider
                                                .searchRouteCT;
                                          case 1:
                                            return value22.searchHeadCashierCT;
                                          default:
                                            return TextEditingController();
                                        }
                                      }(),
                                      decoration: const InputDecoration(
                                        hintText: 'Search...',
                                        prefixIcon: Icon(Icons.search),
                                        border: OutlineInputBorder(
                                          borderSide:
                                              BorderSide(color: grey5454),
                                          borderRadius: BorderRadius.all(
                                            Radius.circular(30.0),
                                          ),
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderSide:
                                              BorderSide(color: grey5454),
                                          borderRadius: BorderRadius.all(
                                            Radius.circular(30.0),
                                          ),
                                        ),
                                        disabledBorder: OutlineInputBorder(
                                          borderSide:
                                              BorderSide(color: grey5454),
                                          borderRadius: BorderRadius.all(
                                            Radius.circular(30.0),
                                          ),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(30.0)),
                                        ),
                                      ),
                                      onChanged: (value) {
                                        dateProvider.clearDate();
                                        print("Search value: $value");
                                        print(
                                            "Selected index: ${sidebarProvider.selectedIndex}");

                                        switch (sidebarProvider.selectedIndex) {
                                          case 5:
                                            if (sidebarProvider
                                                    .showCorporateRequestsScreen ==
                                                true) {
                                              print(
                                                  "Calling searchCorporateCustomerRequests");
                                              value22
                                                  .searchCorporateCustomerRequests(
                                                      value);
                                            } else {
                                              print(
                                                  "Calling searchCorporateCustomer");
                                              value22.searchCorporateCustomer(
                                                  value);
                                            }
                                            break;
                                          case 4:
                                            print(
                                                "Calling searchCreditSettlement");
                                            provider.filterSettlements();
                                            break;
                                          case 2:
                                            print("Calling searchRouteHC");
                                            sidebarProvider
                                                .searchRouteHC(value);
                                            break;
                                          case 1:
                                            print("Calling searchHeadCashier");
                                            value22.searchHeadCashier(value);
                                            break;
                                          default:
                                            print(
                                                "No matching case for selectedIndex: ${sidebarProvider.selectedIndex}");
                                        }
                                      }))
                          : SizedBox(),
                  sidebarProvider.selectedIndex == 0 ||
                          sidebarProvider.selectedIndex == 1 ||
                          sidebarProvider.selectedIndex == 2 ||
                          sidebarProvider.selectedIndex == 3 ||
                          sidebarProvider.selectedIndex == 4 ||
                          sidebarProvider.showPaymentHistoryScreen == true ||
                          sidebarProvider.showCorporateCustomer2DetailScreen ==
                              true ||
                          sidebarProvider.showCorporateCustomerInvoiceScreen ==
                              true ||
                          sidebarProvider.showCorporateRequestsScreen == true
                      ? SizedBox()
                      : Padding(
                          padding: const EdgeInsets.only(left: 12.0),
                          child: StatusDropDown(),
                        ),
                  sidebarProvider.selectedIndex == 0
                      ? SizedBox(
                          width: 10,
                        )
                      : SizedBox.shrink(),
                  sidebarProvider.selectedIndex == 0
                      ? Row(
                          children: [
                            // Consumer2<CashierProvider, HeadCashierMainProvider>(
                            //     builder:
                            //         (context, cashierPro, headMainPro, child) {
                            //   return GestureDetector(
                            //     onTap: () {
                            //       headMainPro.downloadHeadCashierHomeDetailsPDF(
                            //           context);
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
                            //           child: (cashierPro.isLoading ||
                            //                   headMainPro.isPdfLoadingHC)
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
                            SizedBox(
                              width: 15,
                            ),
                            Consumer2<CashierProvider, HeadCashierMainProvider>(
                                builder:
                                    (context, cashierPro, headMainPro, child) {
                              return GestureDetector(
                                onTap: () {
                                  headMainPro
                                      .downloadHeadCashierHomeDetailsExcel(
                                          context);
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
                                      child: (cashierPro.isExcelLoading ||
                                              headMainPro.isExcelLoadingHC)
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
                        )
                      : SizedBox.shrink(),
                  sidebarProvider.selectedIndex == 0
                      ? SizedBox(
                          width: 10,
                        )
                      : SizedBox.shrink(),
                  sidebarProvider.selectedIndex == 0
                      ? Material(
                          color: Colors.transparent,
                          child: Container(
                              width: context.width / 7,
                              color: clFFFFFF,
                              child: routeSaleExecutiveDropdown("Executives",
                                  context, adminRegionId, adminRegion)))
                      : SizedBox.shrink(),
                  sidebarProvider.selectedIndex == 0
                      ? SizedBox(
                          width: 10,
                        )
                      : SizedBox.shrink(),
                  sidebarProvider.selectedIndex == 0
                      ? Material(
                          color: Colors.transparent,
                          child: Container(
                              width: context.width / 7,
                              color: clFFFFFF,
                              child: routeWiseDropdown("Routes", context,
                                  adminRegionId, adminRegion)))
                      : SizedBox.shrink(),
                  sidebarProvider.selectedIndex == 1 ||
                          sidebarProvider.selectedIndex == 2
                      ? SizedBox.shrink()
                      : sidebarProvider.selectedIndex != 3 &&
                              sidebarProvider.showCorporateRequestsScreen !=
                                  true &&
                              sidebarProvider
                                      .showCorporateCustomer2DetailScreen !=
                                  true &&
                                      sidebarProvider
                                      .showCorporateCustomerInvoiceScreen !=
                                  true
                          ? InkWell(
                              onTap: () async {
                                 if (sidebarProvider.selectedIndex == 4) {
                                  // ── DATE RANGE picker: Calendar / Multi-select / Manual ──
                                  final startCtrl = TextEditingController(
                                      text: provider.filterStartDate != null
                                          ? "${provider.filterStartDate!.day.toString().padLeft(2, '0')}/${provider.filterStartDate!.month.toString().padLeft(2, '0')}/${provider.filterStartDate!.year}"
                                          : "");
                                  final endCtrl = TextEditingController(
                                      text: provider.filterEndDate != null
                                          ? "${provider.filterEndDate!.day.toString().padLeft(2, '0')}/${provider.filterEndDate!.month.toString().padLeft(2, '0')}/${provider.filterEndDate!.year}"
                                          : "");
                                  PickerDateRange? pickedRange;
                                  List<DateTime> multiDates = [];

                                  await showDialog(
                                    context: context,
                                    builder: (dialogCtx) {
                                      // mode: 'calendar' | 'multi' | 'manual'
                                      String mode = 'calendar';
                                      return StatefulBuilder(
                                        builder: (ctx, setDlgState) {
                                          String titleText = mode == 'manual'
                                              ? "Enter Dates"
                                              : mode == 'multi'
                                                  ? "Select Multiple Dates"
                                                  : "Select Date Range";
                                          return AlertDialog(
                                            shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(20)),
                                            title: Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Text(titleText,
                                                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                                                Row(
                                                  mainAxisSize: MainAxisSize.min,
                                                  children: [
                                                    // Multi-select toggle
                                                    IconButton(
                                                      tooltip: "Multi-select",
                                                      icon: Icon(
                                                        Icons.date_range,
                                                        color: mode == 'multi' ? Colors.blue : Colors.grey,
                                                      ),
                                                      onPressed: () => setDlgState(() =>
                                                          mode = mode == 'multi' ? 'calendar' : 'multi'),
                                                    ),
                                                    // Manual edit toggle
                                                    IconButton(
                                                      tooltip: mode == 'manual' ? "Calendar" : "Type date",
                                                      icon: Icon(
                                                        mode == 'manual' ? Icons.calendar_today : Icons.edit,
                                                        color: mode == 'manual' ? Colors.blue : Colors.grey,
                                                      ),
                                                      onPressed: () => setDlgState(() =>
                                                          mode = mode == 'manual' ? 'calendar' : 'manual'),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                            content: SizedBox(
                                              width: 320,
                                              height: 300,
                                              child: mode == 'manual'
                                                  ? Column(
                                                      mainAxisSize: MainAxisSize.min,
                                                      children: [
                                                        const SizedBox(height: 20),
                                                        TextField(
                                                          controller: startCtrl,
                                                          keyboardType: TextInputType.datetime,
                                                          inputFormatters: [
                                                            FilteringTextInputFormatter.digitsOnly,
                                                            LengthLimitingTextInputFormatter(10),
                                                            HomeScreenDateInputFormatter(),
                                                          ],
                                                          decoration: InputDecoration(
                                                            labelText: "From Date (DD/MM/YYYY)",
                                                            hintText: "DD/MM/YYYY",
                                                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                                                          ),
                                                        ),
                                                        const SizedBox(height: 20),
                                                        TextField(
                                                          controller: endCtrl,
                                                          keyboardType: TextInputType.datetime,
                                                          inputFormatters: [
                                                            FilteringTextInputFormatter.digitsOnly,
                                                            LengthLimitingTextInputFormatter(10),
                                                            HomeScreenDateInputFormatter(),
                                                          ],
                                                          decoration: InputDecoration(
                                                            labelText: "To Date (DD/MM/YYYY)",
                                                            hintText: "DD/MM/YYYY",
                                                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                                                          ),
                                                        ),
                                                      ],
                                                    )
                                                  : SfDateRangePicker(
                                                      selectionMode: mode == 'multi'
                                                          ? DateRangePickerSelectionMode.multiple
                                                          : DateRangePickerSelectionMode.range,
                                                      initialSelectedRange: mode != 'multi' &&
                                                              provider.filterStartDate != null &&
                                                              provider.filterEndDate != null
                                                          ? PickerDateRange(provider.filterStartDate!, provider.filterEndDate!)
                                                          : null,
                                                      minDate: DateTime(2020),
                                                      maxDate: DateTime.now(),
                                                      onSelectionChanged: (DateRangePickerSelectionChangedArgs args) {
                                                        setDlgState(() {
                                                          if (mode == 'multi') {
                                                            multiDates = List<DateTime>.from(args.value ?? []);
                                                          } else {
                                                            pickedRange = args.value;
                                                          }
                                                        });
                                                      },
                                                    ),
                                            ),
                                            actions: [
                                              TextButton(
                                                onPressed: () => Navigator.pop(dialogCtx),
                                                child: const Text("Cancel", style: TextStyle(color: Colors.grey)),
                                              ),
                                              ElevatedButton(
                                                onPressed: () {
                                                  if (mode == 'manual') {
                                                    try {
                                                      List<String> d1 = startCtrl.text.split('/');
                                                      List<String> d2 = endCtrl.text.split('/');
                                                      DateTime start = DateTime(int.parse(d1[2]), int.parse(d1[1]), int.parse(d1[0]));
                                                      DateTime end = DateTime(int.parse(d2[2]), int.parse(d2[1]), int.parse(d2[0]));
                                                      Navigator.pop(dialogCtx);
                                                      provider.setDateFilter(start, end);
                                                    } catch (e) { debugPrint("Invalid date format"); }
                                                  } else if (mode == 'multi') {
                                                    if (multiDates.isNotEmpty) {
                                                      multiDates.sort();
                                                      Navigator.pop(dialogCtx);
                                                      provider.setDateFilter(multiDates.first, multiDates.last);
                                                    }
                                                  } else {
                                                    if (pickedRange != null && pickedRange!.startDate != null) {
                                                      Navigator.pop(dialogCtx);
                                                      provider.setDateFilter(pickedRange!.startDate!, pickedRange!.endDate ?? pickedRange!.startDate!);
                                                    }
                                                  }
                                                },
                                                child: const Text("OK"),
                                              ),
                                            ],
                                          );
                                        },
                                      );
                                    },
                                  );
                                }
                                if (sidebarProvider.selectedIndex != 4) {
                                  // ── SINGLE DATE picker: Calendar / Multi-select / Manual ──
                                  final dateCtrl = TextEditingController(
                                      text: "${dateProvider.selectedDate.day.toString().padLeft(2, '0')}/${dateProvider.selectedDate.month.toString().padLeft(2, '0')}/${dateProvider.selectedDate.year}");
                                  DateTime? pickedDate;
                                  List<DateTime> multiDates2 = [];

                                  await showDialog(
                                    context: context,
                                    builder: (dialogCtx) {
                                      // mode: 'calendar' | 'multi' | 'manual'
                                      String mode = 'calendar';
                                      return StatefulBuilder(
                                        builder: (ctx, setDlgState) {
                                          String titleText = mode == 'manual'
                                              ? "Enter Date"
                                              : mode == 'multi'
                                                  ? "Select Multiple Dates"
                                                  : "Select Date";
                                          return AlertDialog(
                                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                                            title: Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Text(titleText,
                                                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                                                Row(
                                                  mainAxisSize: MainAxisSize.min,
                                                  children: [
                                                    // Multi-select toggle
                                                    IconButton(
                                                      tooltip: "Multi-select",
                                                      icon: Icon(
                                                        Icons.date_range,
                                                        color: mode == 'multi' ? Colors.blue : Colors.grey,
                                                      ),
                                                      onPressed: () => setDlgState(() =>
                                                          mode = mode == 'multi' ? 'calendar' : 'multi'),
                                                    ),
                                                    // Manual edit toggle
                                                    IconButton(
                                                      tooltip: mode == 'manual' ? "Calendar" : "Type date",
                                                      icon: Icon(
                                                        mode == 'manual' ? Icons.calendar_today : Icons.edit,
                                                        color: mode == 'manual' ? Colors.blue : Colors.grey,
                                                      ),
                                                      onPressed: () => setDlgState(() =>
                                                          mode = mode == 'manual' ? 'calendar' : 'manual'),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                            content: SizedBox(
                                              width: 320,
                                              height: mode == 'manual' ? 140 : 300,
                                              child: mode == 'manual'
                                                  ? Column(
                                                      mainAxisSize: MainAxisSize.min,
                                                      children: [
                                                        const SizedBox(height: 20),
                                                        TextField(
                                                          controller: dateCtrl,
                                                          keyboardType: TextInputType.datetime,
                                                          inputFormatters: [
                                                            FilteringTextInputFormatter.digitsOnly,
                                                            LengthLimitingTextInputFormatter(10),
                                                            HomeScreenDateInputFormatter(),
                                                          ],
                                                          decoration: InputDecoration(
                                                            labelText: "Date (DD/MM/YYYY)",
                                                            hintText: "DD/MM/YYYY",
                                                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                                                          ),
                                                        ),
                                                      ],
                                                    )
                                                  : SfDateRangePicker(
                                                      selectionMode: mode == 'multi'
                                                          ? DateRangePickerSelectionMode.multiple
                                                          : DateRangePickerSelectionMode.single,
                                                      initialSelectedDate:
                                                          mode != 'multi' ? dateProvider.selectedDate : null,
                                                      minDate: DateTime(2000),
                                                      maxDate: DateTime.now(),
                                                      onSelectionChanged: (DateRangePickerSelectionChangedArgs args) {
                                                        setDlgState(() {
                                                          if (mode == 'multi') {
                                                            multiDates2 = List<DateTime>.from(args.value ?? []);
                                                          } else {
                                                            pickedDate = args.value;
                                                          }
                                                        });
                                                      },
                                                    ),
                                            ),
                                            actions: [
                                              TextButton(
                                                onPressed: () => Navigator.pop(dialogCtx),
                                                child: const Text("Cancel", style: TextStyle(color: Colors.grey)),
                                              ),
                                              ElevatedButton(
                                                onPressed: () {
                                                  if (mode == 'manual') {
                                                    try {
                                                      List<String> parts = dateCtrl.text.split('/');
                                                      pickedDate = DateTime(int.parse(parts[2]), int.parse(parts[1]), int.parse(parts[0]));
                                                    } catch (e) {
                                                      debugPrint("Invalid date format");
                                                      return;
                                                    }
                                                  } else if (mode == 'multi' && multiDates2.isNotEmpty) {
                                                    multiDates2.sort();
                                                    pickedDate = multiDates2.first;
                                                    // Use first→last as range
                                                    final pd2 = multiDates2.first;
                                                    Navigator.pop(dialogCtx);
                                                    dateProvider.updateDate(pd2, endDate: multiDates2.last);
                                                    final firstDate2 = DateTime(pd2.year, pd2.month, pd2.day);
                                                    final endDate2 = DateTime(multiDates2.last.year, multiDates2.last.month, multiDates2.last.day, 23, 59, 59, 999);
                                                    switch (sidebarProvider.selectedIndex) {
                                                      case 5:
                                                        if (sidebarProvider.showCorporateRequestsScreen == true) {
                                                          value22.fetchCorporateCustomersDateWiseRequests(firstDate2, endDate2);
                                                        } else {
                                                          value22.fetchInitialCorporateCustomerHead(endDate: endDate2, startDate: firstDate2);
                                                        }
                                                        if (sidebarProvider.showPaymentHistoryScreen == true) {
                                                          value22.getPaymentDetailsByDate(firstDate2, endDate2, customerId: value22.selectedCustomerId);
                                                        }
                                                        break;
                                                      case 2:
                                                        sidebarProvider.fetchRouteDateWiseRequests(firstDate2, endDate2);
                                                        break;
                                                      case 0:
                                                        value22.fetchSeOrRouteSalesReportForHeadCashier(adminRegionId, firstDate2, endDate2, value.selectedSalesReportRoute);
                                                        sidebarProvider.fetchSettlementCountForDate(firstDate2, endDate2);
                                                        if (sidebarProvider.showSalesByCash == true) {
                                                          value22.fetchCustomersByPaymentTypeForHeadCashier('CASH', adminRegionId, firstDate2, endDate2);
                                                        } else if (sidebarProvider.showSalesByCard == true) {
                                                          value22.fetchCustomersByPaymentTypeForHeadCashier('CARD', adminRegionId, firstDate2, endDate2);
                                                        } else if (sidebarProvider.showCorporateCustomersDetailScreen == true) {
                                                          value22.fetchCustomersByPaymentTypeForHeadCashier('CREDIT', adminRegionId, firstDate2, endDate2);
                                                        } else if (sidebarProvider.showPenaltyDetailScreen == true) {
                                                          value22.fetchCustomersByPaymentTypeForHeadCashier('LOST', adminRegionId, firstDate2, endDate2);
                                                        }
                                                        break;
                                                      default:
                                                        break;
                                                    }
                                                    return;
                                                  }
                                                  if (pickedDate != null) {
                                                    Navigator.pop(dialogCtx);
                                                    final pd = pickedDate!;
                                                    DateTime firstDate = DateTime(pd.year, pd.month, pd.day);
                                                    DateTime endDate = DateTime(pd.year, pd.month, pd.day, 23, 59, 59, 999);
                                                    dateProvider.updateDate(pd);
                                                    switch (sidebarProvider.selectedIndex) {
                                                      case 5:
                                                        if (sidebarProvider.showCorporateRequestsScreen == true) {
                                                          value22.fetchCorporateCustomersDateWiseRequests(pd, pd);
                                                        } else {
                                                          value22.fetchInitialCorporateCustomerHead(endDate: pd, startDate: pd);
                                                        }
                                                        if (sidebarProvider.showPaymentHistoryScreen == true) {
                                                          value22.getPaymentDetailsByDate(pd, pd, customerId: value22.selectedCustomerId);
                                                        }
                                                        break;
                                                      case 2:
                                                        sidebarProvider.fetchRouteDateWiseRequests(pd, pd);
                                                        break;
                                                      case 0:
                                                        value22.fetchSeOrRouteSalesReportForHeadCashier(adminRegionId, firstDate, endDate, value.selectedSalesReportRoute);
                                                        sidebarProvider.fetchSettlementCountForDate(firstDate, endDate);
                                                        if (sidebarProvider.showSalesByCash == true) {
                                                          value22.fetchCustomersByPaymentTypeForHeadCashier('CASH', adminRegionId, firstDate, endDate);
                                                        } else if (sidebarProvider.showSalesByCard == true) {
                                                          value22.fetchCustomersByPaymentTypeForHeadCashier('CARD', adminRegionId, firstDate, endDate);
                                                        } else if (sidebarProvider.showCorporateCustomersDetailScreen == true) {
                                                          value22.fetchCustomersByPaymentTypeForHeadCashier('CREDIT', adminRegionId, firstDate, endDate);
                                                        } else if (sidebarProvider.showPenaltyDetailScreen == true) {
                                                          value22.fetchCustomersByPaymentTypeForHeadCashier('LOST', adminRegionId, firstDate, endDate);
                                                        }
                                                        break;
                                                      default:
                                                        break;
                                                    }
                                                  }
                                                },
                                                child: const Text("OK"),
                                              ),
                                            ],
                                          );
                                        },
                                      );
                                    },
                                  );
                                }
                              },
                              child: Container(
                                margin: EdgeInsets.only(left: 10),
                                padding: EdgeInsets.symmetric(
                                    horizontal: 15, vertical: 12),
                                decoration: BoxDecoration(
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.5),
                                      spreadRadius: 1,
                                      blurRadius: 2,
                                      offset: const Offset(
                                          0, 1), // changes position of shadow
                                    ),
                                  ],
                                  borderRadius: BorderRadius.circular(30),
                                  border: Border.all(
                                      color: Colors.black, width: 0.7),
                                  color: Colors.white,
                                ),
                                child: Center(
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        sidebarProvider.selectedIndex == 4
                                            ? provider.filterStartDate != null
                                                ? "${DateFormat('dd/MM/yyyy').format(provider.filterStartDate!)} - ${DateFormat('dd/MM/yyyy').format(provider.filterEndDate!)}"
                                                : DateFormat('dd/MM/yyyy').format(DateTime.now())
                                            : dateProvider.selectedEndDate != null &&
                                                    dateProvider.selectedEndDate != dateProvider.selectedDate
                                                ? "${DateFormat('dd/MM/yyyy').format(dateProvider.selectedDate)} - ${DateFormat('dd/MM/yyyy').format(dateProvider.selectedEndDate!)}"
                                                : DateFormat('dd/MM/yyyy').format(dateProvider.selectedDate),
                                        style: TextStyle(fontSize: 16),
                                      ),
                                      SizedBox(width: 4),
                                      Container(
                                        height: 20,
                                        width: 2,
                                        color: grey,
                                      ),
                                      SizedBox(width: 4),
                                      Icon(
                                        Icons.calendar_month,
                                        size: 18,
                                        color: Colors.black,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            )
                          : SizedBox(),
                  // Refresh Button
                  sidebarProvider.selectedIndex == 0 ||
                          sidebarProvider.selectedIndex == 4 ||
                          (sidebarProvider.selectedIndex == 5 &&
                              sidebarProvider.showCorporateCustomer2DetailScreen != true &&
                              sidebarProvider.showCorporateCustomerInvoiceScreen != true)
                      ? InkWell(
                          onTap: () {
                            sidebarProvider.refreshDashboardData(
                              cashierPro: cashPro,
                              mainPro: value,
                              adminRegionId: adminRegionId,
                            );

                          },
                          child: Container(
                            margin: const EdgeInsets.only(left: 10),
                            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
                            decoration: BoxDecoration(
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.5),
                                  spreadRadius: 1,
                                  blurRadius: 2,
                                  offset: const Offset(0, 1),
                                ),
                              ],
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(color: Colors.black, width: 0.7),
                              color: Colors.white,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.refresh, size: 18, color: Colors.black),

                              ],
                            ),
                          ),
                        )
                      : const SizedBox.shrink(),
                  sidebarProvider.selectedIndex == 2 ||
                          sidebarProvider.selectedIndex == 0 ||
                          sidebarProvider.selectedIndex == 1 ||
                          sidebarProvider.showCorporateRequestsScreen == true ||
                          sidebarProvider.showCorporateCustomer2DetailScreen ==
                              true ||
                          sidebarProvider.showCorporateCustomerInvoiceScreen ==
                              true
                      ? SizedBox()
                      : sidebarProvider.selectedIndex != 3
                          ? Row(
                              children: [
                                InkWell(
                                  onTap: () {
                                    switch (sidebarProvider.selectedIndex) {
                                      case 5:
                                        if (sidebarProvider
                                                .showCorporateRequestsScreen ==
                                            true) {
                                          print(
                                              "Calling searchCorporateCustomerRequests");
                                          value22
                                              .downloadCorporateCustomerRequestPDF();
                                        } else {
                                          print(
                                              "Calling searchCorporateCustomer");
                                          value22
                                              .downloadCorporateCustomerPDF();
                                        }
                                        if (sidebarProvider
                                                .showPaymentHistoryScreen ==
                                            true) {
                                          print("exportPaymentsToPDF");
                                          value22.exportPaymentsToPDF();
                                        }
                                        break;

                                      case 4:
                                        print(
                                            "Calling downloadCreditSettlementPDF");
                                        provider
                                            .downloadFilteredSettlementsAsPDF();
                                        break;
                                      case 2:
                                        print("Calling downloadpdf");
                                        sidebarProvider
                                            .downloadRoutePDF(); // Call the function to fetch route details
                                        break;

                                      default:
                                        print(
                                            "No matching case for selectedIndex: ${sidebarProvider.selectedIndex}");
                                        break;
                                    }
                                  },
                                  child: Container(
                                    margin: EdgeInsets.only(left: 10),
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
                                        child: Image.asset(
                                      "assets/images/vscode-icons_file-type-pdf2.png",
                                      scale: 4,
                                    )),
                                  ),
                                ),
                                InkWell(
                                  onTap: () {
                                    switch (sidebarProvider.selectedIndex) {
                                      case 5:
                                        if (sidebarProvider
                                                .showCorporateRequestsScreen ==
                                            true) {
                                          print(
                                              "Calling searchCorporateCustomerRequests");
                                          value22
                                              .downloadCorporateCustomerRequestExcel();
                                        } else {
                                          print(
                                              "Calling searchCorporateCustomer");
                                          value22
                                              .downloadCorporateCustomerExcel();
                                        }
                                        if (sidebarProvider
                                                .showPaymentHistoryScreen ==
                                            true) {
                                          print("exportPaymentsToExcel");
                                          value22.exportPaymentsToExcel();
                                        }
                                        break;
                                      case 4:
                                        print(
                                            "Calling downloadCreditSettlementExcel");
                                        provider
                                            .downloadFilteredSettlementsAsExcel();
                                        break;
                                      case 2:
                                        print("Calling excel");
                                        sidebarProvider
                                            .downloadRouteExcel(); // Call the function to fetch route details
                                        break;

                                      default:
                                        print(
                                            "No matching case for selectedIndex: ${sidebarProvider.selectedIndex}");
                                        break;
                                    }
                                  },
                                  child: Container(
                                    margin: EdgeInsets.only(left: 10),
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
                                        child: Image.asset(
                                      "assets/images/vscode-icons_file-type-excel.png",
                                      scale: 4,
                                    )),
                                  ),
                                ),
                                sidebarProvider.selectedIndex == 4
                                    ? Padding(
                                        padding:
                                            const EdgeInsets.only(left: 12.0),
                                        child: InkWell(
                                          onTap: () {
                                            provider.getCreditSettlementReport(
                                                adminRegionId);
                                            provider.clearFilters();
                                          },
                                          borderRadius:
                                              BorderRadius.circular(30),
                                          child: Container(
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: Colors.blue,
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Colors.blue
                                                      .withOpacity(0.12),
                                                  spreadRadius: 2,
                                                  blurRadius: 15,
                                                ),
                                              ],
                                            ),
                                            padding: const EdgeInsets.all(10),
                                            child: const Icon(
                                              Icons.replay,
                                              color: Colors.white,
                                              size: 28,
                                            ),
                                          ),
                                        ),
                                      )
                                    : const SizedBox(),
                              ],
                            )
                          : SizedBox(),
                ],
              ),
              sizedBoxHT10,
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SidebarForHeadCashier(
                      regionId: adminRegionId,
                    ),
                    sizedBoxWT10,
                    // Main Content
                    Expanded(
                        child: sidebarProvider.showSalesByCard == true &&
                                sidebarProvider.selectedIndex == 0
                            ? SalesByCardDetailScreenForHeadCashier()
                            : sidebarProvider.showSalesByCash == true &&
                                    sidebarProvider.selectedIndex == 0
                                ? SalesByCashDetailScreenForHeadCashier()
                                : sidebarProvider.showSalesByCreditDetailScreen ==
                                            true &&
                                        sidebarProvider.selectedIndex == 0
                                    ? SalesByCreditDetailScreenForHeadCashier()
                                    : sidebarProvider.showSalesByOnlineCouponDetailScreen ==
                                                true &&
                                            sidebarProvider.selectedIndex == 0
                                        ? SalesByOnlineDetailScreenForHeadCashier()
                                        : sidebarProvider.showCompanyAdjustmentDetailScreen ==
                                                    true &&
                                                sidebarProvider.selectedIndex ==
                                                    0
                                            ? CompanyAdjustmentDetailScreenForHeadCashier()
                                            : sidebarProvider.showPenaltyDetailScreen ==
                                                        true &&
                                                    sidebarProvider.selectedIndex ==
                                                        0
                                                ? PenaltyDetailScreenForHeadCashier()
                                                : sidebarProvider.showSalesByOfflineCouponDetailScreen ==
                                                            true &&
                                                        sidebarProvider.selectedIndex ==
                                                            0
                                                    ? SalesByOfflineDetailScreenForHeadCashier()
                                                    : sidebarProvider.showCorporateCustomersDetailScreen ==
                                                                true &&
                                                            sidebarProvider
                                                                    .selectedIndex ==
                                                                0
                                                        ? CorporateCustomerDetailScreenForHeadCashier()
                                                        : sidebarProvider.showMaintenanceChargeDetailScreen ==
                                                                    true &&
                                                                sidebarProvider.selectedIndex == 0
                                                            ? MaintenanceChargeDetailScreenForHeadCashier()
                                                            : sidebarProvider.showCouponBookSaleDetailScreen == true && sidebarProvider.selectedIndex == 0
                                                                ? CouponBookSaleDetailScreenForHeadCashier(
                                                                    adminRegionId:
                                                                        sidebarProvider
                                                                            .regionId,
                                                                  )
                                                                : sidebarProvider.showSalesByCoupen == true && sidebarProvider.selectedIndex == 0
                                                                    ? SalesByCouponDetailScreenForHeadCashier()
                                                                    : sidebarProvider.showTotalSalesAmountDetailScreen == true && sidebarProvider.selectedIndex == 0
                                                                        // ? const TotalSalesAmountDetailScreenForHeadCashier()
                                                                        ? TotalSalesAmountForCashier(
                                                                            fromWhere:
                                                                                'DASHBOARD',
                                                                          )
                                                                        : sidebarProvider.showTotalReceivedDetailScreen == true && sidebarProvider.selectedIndex == 0
                                                                            ? TotalReceivedAmountForCashier(
                                                                                fromWhere: "DASHBOARD",
                                                                              )
                                                                            : sidebarProvider.showPaymentHistoryScreen == true && sidebarProvider.selectedIndex == 4
                                                                                ? PaymentHistoryForHeadCashier(
                                                                                    customer: sidebarProvider.customerPayment!,
                                                                                  )
                                                                                : sidebarProvider.showCorporateRequestsDetailScreen == true && sidebarProvider.selectedIndex == 4
                                                                                    ? CorporateCustomerRequestsDetailScreen(
                                                                                        corporateCustomerRequest: dateProvider.selectedCorporateRequest!,
                                                                                      )
                                                                                    : sidebarProvider.showCorporateRequestsScreen == true && sidebarProvider.selectedIndex == 4
                                                                                        ? CorporateCustomersRequestListScreen()
                                                                                        : sidebarProvider.showCorporateCustomer2DetailScreen == true && sidebarProvider.selectedIndex == 4
                                                                                            ? CorporateCustomer2DetailScreenForHeadCashier(customerId: sidebarProvider.customerId, customer: sidebarProvider.customer)
                                                                                            : sidebarProvider.selectedIndex == 5
                                                                                                ? CreditSheet(
                                                                                                    regionId: adminRegionId,
                                                                                                    from: "hc",
                                                                                                  )
                                                                                                : sidebarProvider.showHeadCashierTotalSalesScreen == true && sidebarProvider.selectedIndex == 1
                                                                                                    ? TotalSalesAmountForCashier(
                                                                                                        fromWhere: "HC",
                                                                                                      )
                                                                                                    : sidebarProvider.showHeadCashierTotalReceivedScreen == true && sidebarProvider.selectedIndex == 1
                                                                                                        // ? TotalRecievedAmountAllForHeadCashier()
                                                                                                        ? TotalReceivedAmountForCashier(
                                                                                                            fromWhere: 'HC',
                                                                                                          )
                                                                                                        : sidebarProvider.showSalesByCardHC == true && sidebarProvider.selectedIndex == 1
                                                                                                            ? SalesByCardForCashier(fromWhere: 'HC')
                                                                                                            : sidebarProvider.showSalesByCashHC == true && sidebarProvider.selectedIndex == 1
                                                                                                                ? SalesByCashForCashier(fromWhere: 'HC')
                                                                                                                : sidebarProvider.showSalesByCreditDetailScreenHC == true && sidebarProvider.selectedIndex == 1
                                                                                                                    ? SalesByCreditDetailScreenCashierForHeadCashier()
                                                                                                                    : sidebarProvider.showSalesByOnlineCouponDetailScreenHC == true && sidebarProvider.selectedIndex == 1
                                                                                                                        ? SalesByOnlineDetailScreenCashierForHeadCashier()
                                                                                                                        : sidebarProvider.showCompanyAdjustmentDetailScreenHC == true && sidebarProvider.selectedIndex == 1
                                                                                                                            ? CompanyAdjustmentDetailScreenCashierForHeadCashier()
                                                                                                                            : sidebarProvider.showPenaltyDetailScreenHC == true && sidebarProvider.selectedIndex == 1
                                                                                                                                ? BottleLossForCashier(fromWhere: 'HC')
                                                                                                                                : sidebarProvider.showSalesByOfflineCouponDetailScreenHC == true && sidebarProvider.selectedIndex == 1
                                                                                                                                    ? SalesByOfflineDetailScreenCashierForHeadCashier()
                                                                                                                                    : sidebarProvider.showCorporateCustomersDetailScreenHC == true && sidebarProvider.selectedIndex == 1
                                                                                                                                        ? CorporateCustomersForCashier(fromWhere: 'HC')
                                                                                                                                        : sidebarProvider.showMaintenanceChargeDetailScreenHC == true && sidebarProvider.selectedIndex == 1
                                                                                                                                            ? MaintenanceChargeDetailScreenCashierForHeadCashier()
                                                                                                                                            : sidebarProvider.showCouponBookSaleDetailScreenHC == true && sidebarProvider.selectedIndex == 1
                                                                                                                                                ? CouponBookSaleDetailScreenCashierForHeadCashier()
                                                                                                                                                : sidebarProvider.showHeadCashierInfoScreen == true && sidebarProvider.selectedIndex == 1
                                                                                                                                                    ? CashiersDetailsScreen(staff: sidebarProvider.selectedStaff!)
                                                                                                                                                    : sidebarProvider.showHeadCashierEditPage == true && sidebarProvider.selectedIndex == 1
                                                                                                                                                        ? CashierEditScreen(staff: sidebarProvider.edit!)
                                                                                                                                                        : sections[sidebarProvider.selectedIndex]),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}

// Sidebar Widget

// Sidebar Item Widget

// Filter Buttons Widget

// Sale Amount Cards Widget

// Amount Card Widget

// Stats Grid Widget

// Stat Card Widget

class CouponCardForHeadCashier extends StatelessWidget {
  const CouponCardForHeadCashier(
      {super.key, required this.couponCode, required this.count});
  final String couponCode;
  final String count;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        image: const DecorationImage(
            image: AssetImage(
              'assets/icons/FrameBg1.png',
            ),
            fit: BoxFit.cover),
        color: const Color(0xFFFDf8FE),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            spreadRadius: 1,
            blurRadius: 7,
            offset: const Offset(0, 1), // changes position of shadow
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Coupon $couponCode AED",
              style: const TextStyle(
                  fontSize: 14, color: black0000, fontWeight: FontWeight.w600)),
          sizedBoxHT10,
          Row(
            children: [
              CircleAvatar(
                radius: 16,
                child: Center(
                  child: Image.asset(
                    'assets/icons/coupan.png',
                    scale: 4,
                    color: const Color(0xFF9913A2),
                  ),
                ),
              ),
              Text(count,
                  style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF9913A2))),
            ],
          ),
        ],
      ),
    );
  }
}

class CouponCardSectionForHeadCashier extends StatelessWidget {
  const CouponCardSectionForHeadCashier({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView(
      shrinkWrap: true,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4, mainAxisExtent: 100, crossAxisSpacing: 16),
      children: [
        const CouponCardForHeadCashier(couponCode: '375', count: '180'),
        const CouponCardForHeadCashier(couponCode: '380', count: '180'),
        const CouponCardForHeadCashier(couponCode: '385', count: '180'),
        const CouponCardForHeadCashier(couponCode: '390', count: '180'),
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
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(boxShadow: [
        BoxShadow(
          color: Colors.grey.withOpacity(0.5),
          spreadRadius: 1,
          blurRadius: 2,
          offset: Offset(0, 1), // changes position of shadow
        ),
      ], borderRadius: BorderRadius.circular(13), color: whiteFFFF),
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
          )
        ],
      ),
    );
  }
}

class StatusDropDown extends StatelessWidget {
  final List<String> items = ['All', 'Paid', 'Unpaid'];

  @override
  Widget build(BuildContext context) {
    return Consumer<HeadCashierMainProvider>(
      builder: (context, provider, child) {
        return Center(
          child: Container(
            width: 150,
            height: 48,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.5),
                  spreadRadius: 1,
                  blurRadius: 2,
                  offset: const Offset(0, 1),
                ),
              ],
              border: Border.all(color: Colors.black, width: .7),
              borderRadius: BorderRadius.circular(30),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                focusColor: Colors.white,
                value: provider.selectedPaymentFilter,
                icon: const Icon(
                  Icons.keyboard_arrow_down,
                  color: Colors.black,
                ),
                style:
                    TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
                onChanged: (String? newValue) {
                  provider.filterByPaymentStatus(newValue!);
                },
                items: items.map<DropdownMenuItem<String>>((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
              ),
            ),
          ),
        );
      },
    );
  }
}

void showHeadCashierProfileDialog(BuildContext context, String name) {
  showDialog(
    context: context,
    builder: (context) => Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      backgroundColor: Colors.white,
      child: Stack(
        children: [
          Container(
            width: 300,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 10),
                Text_Widget(
                  text: name,
                  fontSize: 20,
                  fontweight: wt600,
                  color: black3333,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 30),
                SecondaryButton_Widget(
                  text: "Logout",
                  onPressed: () async {
                    AuthProviderForHC log =
                        Provider.of<AuthProviderForHC>(context, listen: false);
                    log.mobileController.clear();
                    log.otpController.clear();
                    SharedPreferences prefs =
                        await SharedPreferences.getInstance();
                    await prefs.clear();
                    callNextReplacement(LoginScreenForHC(), context);
                  },
                  borderColor: whiteFFFF,
                  textColor: red3B30,
                ),
              ],
            ),
          ),
          Positioned(
            top: 10,
            right: 10,
            child: IconButton(
              icon: const Icon(Icons.close, color: Colors.black87),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ],
      ),
    ),
  );
}

Widget routeWiseDropdown(
    String hint, BuildContext context, String regionId, String regionName) {
  return Consumer2<HeadCashierDashboardScreenProvider, HeadCashierMainProvider>(
    builder: (context1, headDashPro, headMainPro, _) {
      final selectedRoute = headMainPro.selectedSalesReportRoute?.isEmpty ?? true
          ? null
          : headMainPro.selectedSalesReportRoute;

      return GestureDetector(
        onTap: () async {
          final searchCtrl = TextEditingController();
          String? result = await showDialog<String>(
            context: context,
            builder: (ctx) {
              List<String> filtered = List.from(headMainPro.routeList);
              return StatefulBuilder(builder: (ctx, setDlgState) {
                return AlertDialog(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                  title: const Text("Select Route",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  content: SizedBox(
                    width: 280,
                    height: 350,
                    child: Column(
                      children: [
                        // Search field
                        TextField(
                          controller: searchCtrl,
                          autofocus: true,
                          decoration: InputDecoration(
                            hintText: "Search route...",
                            prefixIcon: const Icon(Icons.search, size: 20),
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 10),
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10)),
                          ),
                          onChanged: (v) {
                            setDlgState(() {
                              filtered = headMainPro.routeList
                                  .where((r) => r
                                      .toLowerCase()
                                      .contains(v.toLowerCase()))
                                  .toList();
                            });
                          },
                        ),
                        const SizedBox(height: 8),
                        // Filtered list
                        Expanded(
                          child: filtered.isEmpty
                              ? const Center(
                                  child: Text("No results",
                                      style: TextStyle(color: Colors.grey)))
                              : ListView.builder(
                                  itemCount: filtered.length,
                                  itemBuilder: (_, i) {
                                    final item = filtered[i];
                                    final isSelected = item == selectedRoute;
                                    return ListTile(
                                      dense: true,
                                      title: Text(item,
                                          style: TextStyle(
                                              fontWeight: isSelected
                                                  ? FontWeight.bold
                                                  : FontWeight.normal,
                                              color: isSelected
                                                  ? Colors.blue
                                                  : Colors.black87)),
                                      trailing: isSelected
                                          ? const Icon(Icons.check,
                                              color: Colors.blue, size: 18)
                                          : null,
                                      onTap: () => Navigator.pop(ctx, item),
                                    );
                                  },
                                ),
                        ),
                      ],
                    ),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(ctx, null),
                      child: const Text("Cancel",
                          style: TextStyle(color: Colors.grey)),
                    ),
                  ],
                );
              });
            },
          );

          if (result != null) {
            final firstDate = DateTime(
                headDashPro.selectedDate.year,
                headDashPro.selectedDate.month,
                headDashPro.selectedDate.day,
                0, 0, 0);
            final endDate = DateTime(
                headDashPro.selectedDate.year,
                headDashPro.selectedDate.month,
                headDashPro.selectedDate.day,
                23, 59, 59, 999);

            headMainPro.setSelectedRoute(result);
            headMainPro.fetchSeOrRouteSalesReportForHeadCashier(
                regionId, firstDate, endDate, headMainPro.selectedSalesReportRoute);
            headDashPro.fetchSettlementCountForDateForCash(
                headDashPro.startDateForRegionSalesReport ?? firstDate,
                headDashPro.endDateForRegionSalesReport ?? endDate,
                regionId, '');
            headMainPro.fetchCouponSalesForHeadCashierNew(
                regionId, firstDate, endDate, headMainPro.selectedSalesReportRoute);
            headMainPro.fetchCouponSalesForHeadCashier(
                regionId,
                headDashPro.startDateForRegionSalesReport ?? firstDate,
                headDashPro.endDateForRegionSalesReport ?? endDate,
                headMainPro.selectedSalesReportRoute);
          }
        },
        child: Container(
          height: 50,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(8),
            color: Colors.white,
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  selectedRoute ?? hint,
                  style: TextStyle(
                    color: selectedRoute != null
                        ? Colors.black87
                        : Colors.grey.shade600,
                    fontSize: 14,
                    overflow: TextOverflow.ellipsis,
                  ),
                  maxLines: 1,
                ),
              ),
              if (selectedRoute != null)
                GestureDetector(
                  onTap: () {
                    headMainPro.setSelectedRoute(null);
                  },
                  child: const Icon(Icons.close, size: 16, color: Colors.grey),
                )
              else
                const Icon(Icons.keyboard_arrow_down, color: Colors.grey),
            ],
          ),
        ),
      );
    },
  );
}

Widget routeSaleExecutiveDropdown(
  String hint,
  BuildContext context,
  String regionId,
  String regionName,
) {
  return Consumer3<HeadCashierDashboardScreenProvider, HeadCashierMainProvider,
      CashierProvider>(
    builder: (context1, headDashPro, headMainPro, pro, _) {
      final selectedId = pro.selectedSalesExecutiveId.isEmpty
          ? null
          : pro.selectedSalesExecutiveId;
      final selectedName = selectedId == null
          ? null
          : selectedId == 'All'
              ? 'All'
              : pro.RegionsalesExecutiveList
                  .where((s) => s.staffId == selectedId)
                  .map((s) => s.staffName)
                  .firstOrNull;

      return GestureDetector(
        onTap: () async {
          final searchCtrl = TextEditingController();
          // Build the full list including "All"
          final allItems = [
            _DropdownItem(id: 'All', label: 'All'),
            ...pro.RegionsalesExecutiveList
                .map((s) => _DropdownItem(id: s.staffId, label: s.staffName)),
          ];

          final result = await showDialog<_DropdownItem>(
            context: context,
            builder: (ctx) {
              List<_DropdownItem> filtered = List.from(allItems);
              return StatefulBuilder(builder: (ctx, setDlgState) {
                return AlertDialog(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                  title: const Text("Select Executive",
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  content: SizedBox(
                    width: 280,
                    height: 350,
                    child: Column(
                      children: [
                        // Search field
                        TextField(
                          controller: searchCtrl,
                          autofocus: true,
                          decoration: InputDecoration(
                            hintText: "Search executive...",
                            prefixIcon: const Icon(Icons.search, size: 20),
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 10),
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10)),
                          ),
                          onChanged: (v) {
                            setDlgState(() {
                              filtered = allItems
                                  .where((item) => item.label
                                      .toLowerCase()
                                      .contains(v.toLowerCase()))
                                  .toList();
                            });
                          },
                        ),
                        const SizedBox(height: 8),
                        // Filtered list
                        Expanded(
                          child: filtered.isEmpty
                              ? const Center(
                                  child: Text("No results",
                                      style: TextStyle(color: Colors.grey)))
                              : ListView.builder(
                                  itemCount: filtered.length,
                                  itemBuilder: (_, i) {
                                    final item = filtered[i];
                                    final isSelected = item.id == selectedId;
                                    return ListTile(
                                      dense: true,
                                      title: Text(item.label,
                                          style: TextStyle(
                                              fontWeight: isSelected
                                                  ? FontWeight.bold
                                                  : FontWeight.normal,
                                              color: isSelected
                                                  ? Colors.blue
                                                  : Colors.black87)),
                                      trailing: isSelected
                                          ? const Icon(Icons.check,
                                              color: Colors.blue, size: 18)
                                          : null,
                                      onTap: () => Navigator.pop(ctx, item),
                                    );
                                  },
                                ),
                        ),
                      ],
                    ),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(ctx, null),
                      child: const Text("Cancel",
                          style: TextStyle(color: Colors.grey)),
                    ),
                  ],
                );
              });
            },
          );

          if (result != null) {
            final firstDate = DateTime(
                headDashPro.selectedDate.year,
                headDashPro.selectedDate.month,
                headDashPro.selectedDate.day,
                0, 0, 0);
            final endDate = DateTime(
                headDashPro.selectedDate.year,
                headDashPro.selectedDate.month,
                headDashPro.selectedDate.day,
                23, 59, 59, 999);

            pro.setSelectedSalesExecutiveId(result.id);
            final staffId = result.id == 'All' ? '' : result.id;
            headMainPro.setSelectedRoute(
                headMainPro.selectedSalesReportRoute ?? '');
            headMainPro.fetchSeOrRouteSalesReportForHeadCashier(
                regionId, firstDate, endDate,
                headMainPro.selectedSalesReportRoute,
                staffId: staffId);
            headMainPro.fetchCouponSalesForHeadCashierNew(
                regionId, firstDate, endDate,
                headMainPro.selectedSalesReportRoute,
                staffId: staffId);
            headDashPro.fetchSettlementCountForDateForCash(
              headDashPro.startDateForRegionSalesReport!,
              headDashPro.endDateForRegionSalesReport!,
              regionId,
              headMainPro.selectedSalesReportRoute ?? '',
              staffId: staffId,
            );
            headMainPro.fetchCouponSalesForHeadCashier(
              regionId,
              headDashPro.startDateForRegionSalesReport!,
              headDashPro.endDateForRegionSalesReport!,
              headMainPro.selectedSalesReportRoute ?? '',
              staffId: staffId,
            );
            headMainPro.fetchCouponReportsByRouteHeadCashier(
              headDashPro.startDateForRegionSalesReport ?? firstDate,
              headDashPro.endDateForRegionSalesReport ?? endDate,
              regionId,
              'CASHIER',
              staffId: staffId,
            );
          }
        },
        child: Container(
          height: 50,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(8),
            color: Colors.white,
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  selectedName ?? hint,
                  style: TextStyle(
                    color: selectedName != null
                        ? Colors.black87
                        : Colors.grey.shade600,
                    fontSize: 14,
                    overflow: TextOverflow.ellipsis,
                  ),
                  maxLines: 1,
                ),
              ),
              if (selectedName != null)
                GestureDetector(
                  onTap: () => pro.setSelectedSalesExecutiveId(''),
                  child: const Icon(Icons.close, size: 16, color: Colors.grey),
                )
              else
                const Icon(Icons.keyboard_arrow_down, color: Colors.grey),
            ],
          ),
        ),
      );
    },
  );
}

/// Simple data class used by the searchable executive dropdown.
class _DropdownItem {
  final String id;
  final String label;
  const _DropdownItem({required this.id, required this.label});
}

/// Auto-inserts slashes for DD/MM/YYYY date input in the Head Cashier home screen.
class HomeScreenDateInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    String digits = newValue.text.replaceAll('/', '');
    if (digits.length > 8) digits = digits.substring(0, 8);
    final buffer = StringBuffer();
    for (int i = 0; i < digits.length; i++) {
      if (i == 2 || i == 4) buffer.write('/');
      buffer.write(digits[i]);
    }
    final formatted = buffer.toString();
    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}
