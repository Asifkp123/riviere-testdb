import 'dart:math';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/HeadCashierMainProvider.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/headCashierDashboardScreenController.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/head_cashier_controllers.dart';
import 'package:riviere/Modules/Head%20Cashier/views/Cashiers/cashiers_home.dart';
import 'package:riviere/Modules/Head%20Cashier/views/Cashiers/cashiers_info.dart';
import 'package:riviere/Modules/Head%20Cashier/views/Cashiers/total_recieved_amount_all.dart';
import 'package:riviere/Modules/Head%20Cashier/views/Cashiers/total_sales_amount_for_head_cashiers.dart';
import 'package:riviere/Modules/Head%20Cashier/views/Cashiers/widgets/companyAdjustmentDetailScreenHC.dart';
import 'package:riviere/Modules/Head%20Cashier/views/Cashiers/widgets/corporateCustomerDetailScreenHC.dart';
import 'package:riviere/Modules/Head%20Cashier/views/Cashiers/widgets/couponBookDetailScreenHC.dart';
import 'package:riviere/Modules/Head%20Cashier/views/Cashiers/widgets/maintananceChargeDetailScreenHC.dart';
import 'package:riviere/Modules/Head%20Cashier/views/Cashiers/widgets/penaltyDetailScreenHC.dart';
import 'package:riviere/Modules/Head%20Cashier/views/Cashiers/widgets/salesByCardDetailScreenHC.dart';
import 'package:riviere/Modules/Head%20Cashier/views/Cashiers/widgets/salesByCashDetailScreenHC.dart';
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
import 'package:riviere/Modules/Head%20Cashier/views/DashboardScreen/views/totalReceivedAmountScreenForFM.dart';
import 'package:riviere/Modules/Head%20Cashier/views/DashboardScreen/views/totalSalesAmountDetailScreenForFM.dart';
import 'package:riviere/Modules/Head%20Cashier/views/DashboardScreen/widgets/sideBar.dart';
import 'package:riviere/Modules/Head%20Cashier/views/HeadCashier%20Routs/finance_routes.dart';
import 'package:riviere/Modules/Head%20Cashier/views/Settlement%20Report/finance_settlement_report.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../Cashier(Web)/Views/corporate_ customers_for_cashier.dart';
import '../../../Cashier(Web)/Views/penalty_for_cashier.dart';
import '../../../Cashier(Web)/Views/sales_by_card_for_cashier.dart';
import '../../../Cashier(Web)/Views/sales_by_cash_for_cashier.dart';
import '../../../Cashier(Web)/Views/total_recieved_amount_for_cashier.dart';
import '../../../Cashier(Web)/Views/total_sales_amount_for_cashier.dart';
import '../../Controllers/HeadCashierMainProvider.dart';
import '../Cashiers/cashier_edit_screen.dart';

class HomeScreenForHeadCashier extends StatelessWidget {
  String adminName;
  String adminRegion;
  String adminRegionId;
  // make it final

  HomeScreenForHeadCashier({ super.key,required this.adminName,required this.adminRegion,required this.adminRegionId});

  @override
  Widget build(BuildContext context) {
    final List<Widget> sections = [
      DashboardScreenForHeadCashier(adminRegionId: adminRegionId,),
      CashiersHome(),
      HeadCashierRoutes(),
      HeadCashierSettlementTab(),
      HeadCashierCreditSettlement(),
      CorporateCustomersScreen()
    ];
    final provider = Provider.of<HeadCashierProvider>(context);
    final dateProvider = Provider.of<HeadCashierDashboardScreenProvider>(context);
    final sidebarProvider = Provider.of<HeadCashierDashboardScreenProvider>(context);

    return Consumer<HeadCashierMainProvider>(
        builder: (context1,value22,child) {
          // print( sidebarProvider.selectedIndex.toString()+"fvvvvvvvv");
          return Scaffold(
            backgroundColor: whiteFFFF,
            body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 50.0, vertical: 15),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 20,
                        backgroundColor: Colors.white,
                        backgroundImage: AssetImage('assets/person.png'),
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
                        ],
                      ),
                      const Spacer(),
                      sidebarProvider.selectedIndex==0|| sidebarProvider.selectedIndex==5&& sidebarProvider.showPaymentHistoryScreen == true&&sidebarProvider.showCorporateCustomer2DetailScreen == true?SizedBox():
                      sidebarProvider.selectedIndex!=3? Container(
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
                              offset:
                              const Offset(0, 1),
                            ),
                          ],
                        ),

                        child:


                        sidebarProvider.selectedIndex == 1 && sidebarProvider.showHeadCashierInfoScreen == true
                            ? Container(color: Colors.transparent,)
                            : TextField(
                            controller: () {
                              switch (sidebarProvider.selectedIndex) {

                              case 5:
                                return value22.searchCorporateCustomerCT;
                              case 4:
                                return provider.creditSearchController;
                              case 2:
                                return sidebarProvider.searchRouteCT;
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
                                borderSide: BorderSide(color: grey5454),
                                borderRadius: BorderRadius.all(
                                  Radius.circular(30.0),
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: grey5454),
                                borderRadius: BorderRadius.all(
                                  Radius.circular(30.0),
                                ),
                              ),
                              disabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: grey5454),
                                borderRadius: BorderRadius.all(
                                  Radius.circular(30.0),
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.all(Radius.circular(30.0)),
                              ),
                            ),
                            onChanged: (value) {
                              print("Search value: $value");
                              print("Selected index: ${sidebarProvider.selectedIndex}");

                                switch (sidebarProvider.selectedIndex) {
                                case 5:
                                  if (sidebarProvider.showCorporateRequestsScreen == true) {
                                  print("Calling searchCorporateCustomerRequests");
                                  value22.searchCorporateCustomerRequests(value);
                                  } else {
                                  print("Calling searchCorporateCustomer");
                                  value22.searchCorporateCustomer(value);
                                  }
                                  break;
                                case 4:
                                  print("Calling searchCreditSettlement");
                                  provider.filterSettlements();
                                  break;
                                case 2:
                                  print("Calling searchRouteHC");
                                  sidebarProvider.searchRouteHC(value);
                                  break;
                                case 1:
                                  print("Calling searchHeadCashier");
                                  value22.searchHeadCashier(value);
                                  break;
                                default:
                                  print("No matching case for selectedIndex: ${sidebarProvider.selectedIndex}");
                                }
                            }
                        )
                      ):SizedBox(),
                      sidebarProvider.selectedIndex==0|| sidebarProvider.selectedIndex==1|| sidebarProvider.selectedIndex==2||
                          sidebarProvider.selectedIndex==3|| sidebarProvider.selectedIndex==4||sidebarProvider.showPaymentHistoryScreen == true
                          ||sidebarProvider.showCorporateCustomer2DetailScreen == true?SizedBox():
                      Padding(
                        padding: const EdgeInsets.only(left: 12.0),
                        child: RoundedDropdown(),
                      ),
                      sidebarProvider.selectedIndex == 1
                          ? SizedBox.shrink()
                          :      sidebarProvider.selectedIndex!=3?InkWell(
                        onTap: () async {

if(sidebarProvider.selectedIndex==4)
                            {DateTimeRange? dateRange =
                                  await showDateRangePicker(
                                context: context,
                                firstDate: DateTime(2020),
                                lastDate: DateTime.now(),
                                initialDateRange:
                                    provider.filterStartDate != null &&
                                            provider.filterEndDate != null
                                        ? DateTimeRange(
                                            start: provider.filterStartDate!,
                                            end: provider.filterEndDate!,
                                          )
                                        : null,
                              );

                              if (dateRange != null) {
                                provider.setDateFilter(
                                    dateRange.start, dateRange.end);
                              }}
                              else


                          {DateTime? pickedDate = await showDatePicker(
                            context: context,
                            initialDate: dateProvider.selectedDate,
                            firstDate: DateTime(2000),
                            lastDate: DateTime.now(),
                          );
                          DateTime firstDate = DateTime(pickedDate!.year,pickedDate!.month, pickedDate!.day);
                          DateTime endDate = DateTime(pickedDate!.year, pickedDate!.month, pickedDate!.day, 23, 59, 59, 999);

                          if (pickedDate != null) {
                            
                            dateProvider.updateDate(pickedDate); // Update the selected date in the provider

                            switch (sidebarProvider.selectedIndex) {
                              case 5:
                              if (sidebarProvider.showCorporateRequestsScreen == true) {
                                print("Calling searchCorporateCustomerRequests");
                                value22.fetchCorporateCustomersDateWiseRequests(pickedDate, pickedDate); // Call the function to fetch corporate customer requests
                              } else {
                                print("Calling searchCorporateCustomer");
                                value22.fetchCorporateCustomer(pickedDate, pickedDate); // Call the function to fetch corporate customers
                              }
                              if (sidebarProvider.showPaymentHistoryScreen == true) {
                                value22.getPaymentDetailsByDate(pickedDate, pickedDate, customerId: value22.selectedCustomerId);
                              }
                              break;
                              
                              case 2:
                              print("Calling searchddffRouteHC");
                              sidebarProvider.fetchRouteDateWiseRequests(pickedDate, pickedDate); // Call the function to fetch route details
                              break;

                              case 0:
                              print("dashboardscreen");
                              value22.fetchSeOrRouteSalesReportForHeadCashier(adminRegionId, firstDate, endDate);

                              if (sidebarProvider.showSalesByCash == true) {
                                print("showSalesByCash");
                                value22.fetchCustomersByPaymentTypeForHeadCashier('CASH', adminRegionId, firstDate, endDate);
                              } else if (sidebarProvider.showSalesByCard == true) {
                                print("showSalesByCard");
                                value22.fetchCustomersByPaymentTypeForHeadCashier('CARD', adminRegionId, firstDate, endDate);
                              } else if (sidebarProvider.showCorporateCustomersDetailScreen == true) {
                                print("showCorporateCustomersDetailScreen");
                                value22.fetchCustomersByPaymentTypeForHeadCashier('CREDIT', adminRegionId, firstDate, endDate);
                              } else if (sidebarProvider.showPenaltyDetailScreen == true) {
                                print("showPenaltyDetailScreen");
                                value22.fetchCustomersByPaymentTypeForHeadCashier('LOST', adminRegionId, firstDate, endDate);
                              }
                              break;

                              default:
                              print("No matching case for selectedIndex: ${sidebarProvider.selectedIndex}");
                              break;
                            }
                          }}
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
                            border: Border.all(color: Colors.black, width: 0.7),
                            color: Colors.white,
                          ),
                          child: Center(
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(sidebarProvider.selectedIndex==4? provider.filterStartDate != null
                                        ? "${DateFormat('dd/MM/yyyy').format(provider.filterStartDate!)} - ${DateFormat('dd/MM/yyyy').format(provider.filterEndDate!)}"
                                        : "Select Date Range":
                                  dateProvider.selectedDate == DateTime.now()
                                      ? "Today"
                                      : "${dateProvider.selectedDate.toLocal()}"
                                      .split(' ')[0],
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
                      ):SizedBox(),
                      sidebarProvider.selectedIndex == 0 ||
                          sidebarProvider.selectedIndex == 1
                          ? SizedBox()
                          :     sidebarProvider.selectedIndex!=3? Row(
                        children: [
                          InkWell(
                            onTap: () {
                                switch (sidebarProvider.selectedIndex) {
                                case 5:
                                  if (sidebarProvider.showCorporateRequestsScreen == true) {
                                  print("Calling searchCorporateCustomerRequests");
                                  value22.downloadCorporateCustomerRequestPDF();
                                  } else {
                                  print("Calling searchCorporateCustomer");
                                  value22.downloadCorporateCustomerPDF();
                                  }
                                  if (sidebarProvider.showPaymentHistoryScreen == true) {
                                  print("exportPaymentsToPDF");
                                  value22.exportPaymentsToPDF();
                                  }
                                  break;

                                case 4:
                                  print("Calling downloadCreditSettlementPDF");
                                  provider.downloadFilteredSettlementsAsPDF();
                                  break;
                                case 2:
                                  print("Calling downloadpdf");
                                  sidebarProvider.downloadRoutePDF(); // Call the function to fetch route details
                                  break;

                                default:
                                  print("No matching case for selectedIndex: ${sidebarProvider.selectedIndex}");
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
                                  if (sidebarProvider.showCorporateRequestsScreen == true) {
                                  print("Calling searchCorporateCustomerRequests");
                                  value22.downloadCorporateCustomerRequestExcel();
                                  } else {
                                  print("Calling searchCorporateCustomer");
                                  value22.downloadCorporateCustomerExcel();
                                  }
                                  if (sidebarProvider.showPaymentHistoryScreen == true) {
                                  print("exportPaymentsToExcel");
                                  value22.exportPaymentsToExcel();
                                  }
                                  break;
                                case 4:
                                  print("Calling downloadCreditSettlementExcel");
                                  provider.downloadFilteredSettlementsAsExcel();
                                  break;
                                case 2:
                                  print("Calling excel");
                                  sidebarProvider.downloadRouteExcel(); // Call the function to fetch route details
                                  break;

                                default:
                                  print("No matching case for selectedIndex: ${sidebarProvider.selectedIndex}");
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
                        ],
                      ):SizedBox(),
                    ],
                  ),
                  sizedBoxHT10,
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SidebarForHeadCashier(regionId: adminRegionId,),
                        sizedBoxWT10,
                        // Main Content
                        Expanded(
                            child: sidebarProvider.showSalesByCard == true &&
                                sidebarProvider.selectedIndex == 0
                                ? SalesByCardDetailScreenForHeadCashier()
                                : sidebarProvider.showSalesByCash == true &&
                                sidebarProvider.selectedIndex == 0
                                ? SalesByCashDetailScreenForHeadCashier()
                                : sidebarProvider.showSalesByCreditDetailScreen == true &&
                                        sidebarProvider.selectedIndex == 0
                                    ? SalesByCreditDetailScreenForHeadCashier()
                                    : sidebarProvider.showSalesByOnlineCouponDetailScreen ==
                                                true &&
                                            sidebarProvider.selectedIndex == 0
                                        ? SalesByOnlineDetailScreenForHeadCashier()
                                        : sidebarProvider.showCompanyAdjustmentDetailScreen ==
                                                    true &&
                                                sidebarProvider.selectedIndex == 0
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
                                                            sidebarProvider.selectedIndex ==
                                                                0
                                                        ? CorporateCustomerDetailScreenForHeadCashier()
                                                        : sidebarProvider.showMaintenanceChargeDetailScreen ==
                                                                    true &&
                                                                sidebarProvider.selectedIndex ==
                                                                    0
                                                            ? MaintenanceChargeDetailScreenForHeadCashier()
                                                            : sidebarProvider.showCouponBookSaleDetailScreen ==
                                                                        true &&
                                                                    sidebarProvider.selectedIndex == 0
                                                                ? CouponBookSaleDetailScreenForHeadCashier()
                                                                : sidebarProvider.showTotalSalesAmountDetailScreen == true && sidebarProvider.selectedIndex == 0
                                                                    // ? const TotalSalesAmountDetailScreenForHeadCashier()
                                                                    ?  TotalSalesAmountForCashier(fromWhere: 'DASHBOARD',)
                                                                    : sidebarProvider.showTotalReceivedDetailScreen == true && sidebarProvider.selectedIndex == 0
                                                                        ? TotalReceivedAmountForCashier(fromWhere:"DASHBOARD",)
                                                                        : sidebarProvider.showPaymentHistoryScreen == true && sidebarProvider.selectedIndex == 5
                                                                            ? PaymentHistoryForHeadCashier(customerId: sidebarProvider.customerId)
                                                                            : sidebarProvider.showCorporateRequestsDetailScreen == true && sidebarProvider.selectedIndex == 5
                                                                                ? CorporateCustomerRequestsDetailScreen(corporateCustomerRequest: dateProvider.selectedCorporateRequest!,)
                                                                                : sidebarProvider.showCorporateRequestsScreen == true && sidebarProvider.selectedIndex == 5
                                                                                    ? CorporateCustomersRequestListScreen()
                                                                                    : sidebarProvider.showCorporateCustomer2DetailScreen == true && sidebarProvider.selectedIndex == 5
                                                                                        ? CorporateCustomer2DetailScreenForHeadCashier(customerId: sidebarProvider.customerId,)
                                                                                        : sidebarProvider.showHeadCashierTotalSalesScreen == true && sidebarProvider.selectedIndex == 1
                                                                                            ?  TotalSalesAmountForCashier(fromWhere:"HC",)
                                : sidebarProvider.showHeadCashierTotalReceivedScreen == true && sidebarProvider.selectedIndex == 1
                                // ? TotalRecievedAmountAllForHeadCashier()
                                                                                                ?  TotalReceivedAmountForCashier(fromWhere: 'HC',)
                                                                                                : sidebarProvider.showSalesByCardHC == true && sidebarProvider.selectedIndex == 1
                                                                                                    ?  SalesByCardForCashier(fromWhere: 'HC')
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
                                :  sidebarProvider.showHeadCashierEditPage == true && sidebarProvider.selectedIndex == 1
                                ?CashierEditScreen(staff: sidebarProvider.edit!)
                                : sections[sidebarProvider.selectedIndex]


                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        }
    );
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

class RoundedDropdown extends StatefulWidget {
  @override
  _RoundedDropdownState createState() => _RoundedDropdownState();
}

class _RoundedDropdownState extends State<RoundedDropdown> {
  final List<String> items = ['Paid', 'Unpaid', 'Pending']; // Dropdown options
  String selectedValue = 'Paid'; // Default selected value

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 150,
        height: 48,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          color: whiteFFFF,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              spreadRadius: 1,
              blurRadius: 2,
              offset: const Offset(0, 1), // changes position of shadow
            ),
          ],
          border: Border.all(color: Colors.black, width: .7),
          borderRadius: BorderRadius.circular(30), // Rounded corners
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            focusColor: whiteFFFF,
            value: selectedValue,
            icon: const Icon(
              Icons.keyboard_arrow_down,
              color: black0000,
            ),
            style: TextStyle(color: Colors.black, fontWeight: wt500),
            onChanged: (String? newValue) {
              // Update the selected value
              setState(() {
                selectedValue = newValue!;
              });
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
  }
}