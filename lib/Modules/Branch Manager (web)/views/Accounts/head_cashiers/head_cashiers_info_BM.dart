import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenProviderforBM.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../Constants/my_functions.dart';
import '../../../../Admin(web)/models/adminModels.dart';
import '../../../../Cashier(Web)/Controllers/casher_controller.dart';
import '../../../../Cashier(Web)/Views/corporate_ customers_for_cashier.dart';
import '../../../../Cashier(Web)/Views/coupon_book_sale_for_cashier.dart';
import '../../../../Cashier(Web)/Views/penalty_for_cashier.dart';
import '../../../../Cashier(Web)/Views/sales_by_card_for_cashier.dart';
import '../../../../Cashier(Web)/Views/sales_by_cash_for_cashier.dart';
import '../../../../Cashier(Web)/Views/sales_by_creditCustomers.dart';
import '../../../../Cashier(Web)/Views/total_recieved_amount_for_cashier.dart';
import '../../../../Cashier(Web)/Views/total_sales_amount_for_cashier.dart';
import '../../../../Finance Manager(Web)/Controllers/financeManagerMainProvider.dart';
import '../../../../Head Cashier/views/DashboardScreen/homeScreenForHeadCashier.dart';
import '../../../../Head Cashier/views/DashboardScreen/widgets/statCard.dart';
import '../../../../Head Cashier/views/DashboardScreen/widgets/totalAmountCard.dart';
import '../../../Providers/branch_manager_provider.dart';

class HeadCashiersInfo extends StatelessWidget {
  StaffDetailsClass? staff;
  HeadCashiersInfo({super.key,required this.staff});
  List<String> names = ["Total Routes", "Completed", "Pending Routes"];
  List<String> count = ["60", "62", "2"];
  List<String> gridcount = [
    "Total Sales Amount",
    "Total Recieved Amount",
    "Sales By Cash",
    "Sales By Card",
    "Bottle Loss",
    "Corporate Customers",
    "Shortage",
    "Sales By Credit",
    "Deposit Return",
    "Sales By Coupon",
  ];
  List<String> gridname = [
    "13,360 AED",
    "10,460 AED",
    "10,460 AED",
    "10,460 AED",
    "10,460 AED",
    "10,460 AED",
  ];
  List<String> headimage = [
    "",
    "",
    "assets/images/cash Icon.png",
    "assets/images/credit-card-svgrepo-com (1) 1.png",
    "assets/images/credit red.png",
    "assets/images/credit green.png",
    "assets/images/credit red.png",
    "assets/images/credit green.png",
    "assets/images/credit red.png",
    "assets/images/credit green.png",
  ];
  List<String> headname = [
    "",
    "",
    "Sales By Cash",
    "Sales By Card",
    "Bottle Loss",
    "Corporate Customers",
    "Shortage",
    "Sales By Credit",
    "Deposit Return",
    "Sales By Coupon",
  ];

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenProviderForBM>(context, listen: false);
    // final fm = Provider.of<FinanaceManagerMainProvider>(context, listen: false);
    final value = Provider.of<BranchManagerProvider>(context, listen: false);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      child: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.symmetric(vertical: 10),
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: whiteEBEB)),
              child: Row(
                children: [
                  InkWell(
                    onTap: () {
                      provider.backToPreviousHeadCashierTabSubScreen();
                    },
                    child: Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                          color: whiteFFFF,
                          border: Border.all(color: greyF4F5),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: whiteEBEB.withOpacity(0.2),
                              spreadRadius: 1,
                              blurRadius: 2,
                              offset: const Offset(
                                  1, 1), // Changes position of shadow
                            ),
                          ]),
                      child: Icon(
                        CupertinoIcons.back,
                        size: 25,
                        color: black0000,
                      ),
                    ),
                  ),
                  sizedBoxWT25,
                  Text_Widget(
                    text: 'Cashier',
                    fontSize: font18,
                    fontweight: wt500,
                    color: black0000,
                  )
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: whiteEBEB),
                color: whiteFFFF,
                boxShadow: [
                  BoxShadow(
                    offset: const Offset(0, 100),
                    blurRadius: 100,
                    spreadRadius: -100,
                    color: Colors.black.withOpacity(0.1),
                  ),
                  BoxShadow(
                    offset: const Offset(0, 400),
                    blurRadius: 400,
                    spreadRadius: -200,
                    color: Colors.black.withOpacity(0.2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const SizedBox(
                    height: 20,
                  ),
                  Consumer< FinanaceManagerMainProvider>(
                      builder: (context,fmpro, child) {
                      return Row(
                        children: [
                          SizedBox(width: width / 21),
                          Container(
                            decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
                            child: staff?.staffImage != null && staff!.staffImage.isNotEmpty
                                ? Image.network(
                              "https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${staff?.staffImage}",
                              width: 50,
                              height: 50,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Image.asset(
                                  "assets/person.png",
                                  width: 50,
                                  height: 50,
                                  fit: BoxFit.cover,
                                );
                              },
                              loadingBuilder: (context, child, loadingProgress) {
                                if (loadingProgress == null) return child;
                                return Center(
                                  child: CircularProgressIndicator(
                                    value: loadingProgress.expectedTotalBytes != null
                                        ? loadingProgress.cumulativeBytesLoaded /
                                        loadingProgress.expectedTotalBytes!
                                        : null,
                                  ),
                                );
                              },
                            )
                                : Image.asset(
                              "assets/person.png",
                              width: 50,
                              height: 50,
                              fit: BoxFit.cover,
                            ),
                          ),
                          sizedBoxWT8,
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text_Widget(
                                text: staff?.staffName ?? 'No Name',
                                fontSize: 14,
                                fontweight: FontWeight.w500,
                                color: Colors.black,
                              ),
                              sizedBoxHT5,
                              Text_Widget(
                                text: "EMP ID :${staff?.staffEmployeeId ?? 'No EMP ID'}",
                                fontSize: 10,
                                fontweight: FontWeight.w400,
                                color: grey5454,
                              ),
                            ],
                          ),
                          SizedBox(width: width / 24),
                          // Second Dropdown
                          Expanded(
                            child: Consumer<BranchManagerProvider>(
                              builder: (context, value, child) {
                                return Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 12),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(30),
                                    border: Border.all(color: Colors.grey.shade400),
                                  ),
                                  child: value.isLoadingCashiers
                                      ? const Center(
                                    child: CircularProgressIndicator(),
                                  )
                                      : DropdownButtonHideUnderline(
                                    child: DropdownButton<String>(
                                      isExpanded: true,
                                      icon: const Icon(
                                        Icons.arrow_drop_down,
                                        color: Colors.grey,
                                        size: 24,
                                      ),
                                      hint: Text(
                                        value.selectedCashierName?.isNotEmpty == true
                                            ? value.selectedCashierName!
                                            : "Select Cashier...",
                                        style: const TextStyle(
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 14,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      value: value.selectedCashierId,
                                      onChanged: value.cashierList.isNotEmpty
                                          ? (newValue) {
                                        print("Selected Cashier ID: $newValue");
                                        DateTime day = DateTime.now();
                                        DateTime startDate = DateTime(day.year, day.month, day.day);
                                        DateTime endDate = DateTime(day.year, day.month, day.day, 23, 59, 59, 999);
                                        final selectedCashier = value.cashierList.firstWhere(
                                              (item) => item.staffId == newValue,
                                        );

                                        value.setSelectedCashier(
                                          selectedCashier.staffName,
                                          selectedCashier.staffId,
                                          startDate,
                                          endDate,
                                          context
                                        );
                                        // Verify
                                        print("After set - ID: ${value.selectedCashierId}");
                                      }
                                          : null,
                                      dropdownColor: Colors.white,
                                      items: value.cashierList.map<DropdownMenuItem<String>>((cashier) {
                                        return DropdownMenuItem<String>(
                                          value: cashier.staffId,
                                          child: Row(
                                            children: [
                                              Expanded(
                                                child: Text(
                                                  cashier.staffName,
                                                  style: const TextStyle(
                                                    color: Colors.black,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                  overflow: TextOverflow.ellipsis,
                                                ),
                                              ),
                                              const SizedBox(width: 8),
                                              Text(
                                                '(${cashier.staffEmployeeId})',
                                                style: TextStyle(
                                                  color: Colors.grey.shade600,
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w400,
                                                ),
                                              ),
                                            ],
                                          ),
                                        );
                                      }).toList(),
                                      menuMaxHeight: 200,
                                      alignment: AlignmentDirectional.centerStart,
                                      focusColor: Colors.transparent,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),

                          SizedBox(width: width / 98),
                          Consumer<BranchManagerProvider>(
                            builder: (context, value, child) {
                              return ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  elevation: 0,
                                  padding: EdgeInsets.zero,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                ),
                                onPressed: () {
                                  value.selectDateForBranchManager(context);
                                },
                                child: Container(
                                  width: width / 9.3,
                                  height: height / 17,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(30),
                                    border: Border.all(color: Color(0xFF9B9B9B)),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.1),
                                        blurRadius: 4,
                                        offset: const Offset(0, 2),
                                      ),
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.2),
                                        blurRadius: 6,
                                        spreadRadius: -0.25,
                                        offset: const Offset(0, 4),
                                      ),
                                    ],
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        value.displayBMDate,
                                        style: TextStyle(
                                          fontSize: width / 118,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      SizedBox(width: 8),
                                      Icon(
                                          Icons.calendar_month_outlined,
                                          color: Colors.black,
                                          size: width / 70
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                          SizedBox(width: width / 98),
                          Center(
                            child: InkWell(
                              onTap: () {
                                if (value.selectedCashierName?.isNotEmpty ?? false) {
                                  fmpro.downloadSettlementPDF(context);
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text("Please select a staff member first"),
                                      duration: Duration(seconds: 2),
                                    ),
                                  );
                                }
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
                                  child: Image.asset(
                                    "assets/images/vscode-icons_file-type-pdf2.png",
                                    scale: 4,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: width / 98),
                          Center(
                            child: InkWell(
                              onTap: () {
                                if (value.selectedCashierName?.isNotEmpty ?? false) {
                                  fmpro.downloadSettlementExcel(context);
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text("Please select a staff member first"),
                                      duration: Duration(seconds: 2),
                                    ),
                                  );
                                }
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
                                  child: Image.asset(
                                    "assets/images/vscode-icons_file-type-excel.png",
                                    scale: 4,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    }
                  ),
                  sizedBoxHT20,
                  Consumer<BranchManagerProvider>(
                    builder: (context, cashierMainPro, child) {
                      // print("UI: completedSettlementCount = ${cashierMainPro.completedSettlementCount}");
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(child: StatusCard(title: 'Total Routes', count: cashierMainPro.totalRouteCount)),
                          sizedBoxWT15,
                          Expanded(child: StatusCard(title: 'Closed', count: cashierMainPro.completedSettlementCount)),
                          sizedBoxWT15,
                          Expanded(child: StatusCard(title: 'Pending Routes', count: cashierMainPro.pendingSettlementCount)),
                        ],);
                    },
                  ),
                  sizedBoxHT25,
                  Consumer2<BranchManagerProvider, FinanaceManagerMainProvider>(
                    builder: (context, value, fm, child) {
                      double totalReceivedAmount = (fm.totalSalesByCashAmount + fm.totalSalesByCardAmount) - fm.depositReturnedAmount.abs();
                      return
                        value.selectedCashierId == null || value.selectedCashierId!.isEmpty
                          ? Center(
                        child: Text(
                          "Select a cashier first",
                          style: TextStyle(
                            color: Colors.grey.shade700,
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      )
                          :
                      // GridView.builder(
                      //   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      //     crossAxisSpacing: 14,
                      //     crossAxisCount: 3,
                      //     mainAxisSpacing: 14,
                      //     mainAxisExtent: 140,
                      //   ),
                      //   physics: const NeverScrollableScrollPhysics(),
                      //   itemCount: headname.length, // 10 items
                      //   shrinkWrap: true,
                      //   itemBuilder: (BuildContext context, int index) {
                      //     double receviedAmount = (fm.totalSalesByCashAmount + fm.totalSalesByCardAmount) - fm.depositReturnedAmount.abs();
                      //     return InkWell(
                      //       onTap: () async {
                      //         // Your navigation logic
                      //         if (index == 0) {
                      //           // Total Sales Amount
                      //           DateTime selectedDate = value.selectedDateForBM ?? DateTime.now();
                      //           DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day,);
                      //           DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59),);
                      //           fm.fetchTotalProductsFromTotalSalesForBMCashier(firstDate,endDate,value.selectedCashierId??'');
                      //           callNext(TotalSalesAmountForCashier(fromWhere: 'BM',), context);
                      //         } else if (index == 1) {
                      //           // Total Recieved Amount
                      //           DateTime selectedDate = value.selectedDateForBM ?? DateTime.now();
                      //           DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day,);
                      //           DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59),);
                      //           fm.fetchCustomersByCashReceivedForBMCash(firstDate,endDate,value.selectedCashierId??'');
                      //           callNext(TotalReceivedAmountForCashier(fromWhere: 'BM',), context);
                      //         } else if (index == 2) {
                      //           // Sales By Cash
                      //           DateTime selectedDate = value.selectedDateForBM ?? DateTime.now();
                      //           DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day,);
                      //           DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59),);
                      //           fm.fetchCustomersByPaymentTypeForBMCash(firstDate,endDate,'CASH',value.selectedCashierId??'');
                      //           callNext(SalesByCashForCashier(fromWhere: 'BM',), context);
                      //         } else if (index == 3) {
                      //           // Sales By Card
                      //           DateTime selectedDate = value.selectedDateForBM ?? DateTime.now();
                      //           DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day,);
                      //           DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59),);
                      //           fm.fetchCustomersByPaymentTypeForBMCash(firstDate,endDate,'CARD',value.selectedCashierId??'');
                      //           callNext(SalesByCardForCashier(fromWhere: 'BM',), context);
                      //         } else if (index == 4) {
                      //           // Bottle Loss
                      //           DateTime selectedDate = value.selectedDateForBM ?? DateTime.now();
                      //           DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day,);
                      //           DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59),);
                      //           fm.fetchCustomersByPaymentTypeForBMCash(firstDate,endDate,'LOST',value.selectedCashierId??'');
                      //           callNext(BottleLossForCashier(fromWhere: 'BM',), context);
                      //         } else if (index == 5) {
                      //           // Corporate Customers
                      //           DateTime selectedDate = value.selectedDateForBM ?? DateTime.now();
                      //           DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day,);
                      //           DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59),);
                      //           fm.fetchCustomersByPaymentTypeForBMCash(firstDate,endDate,'CREDIT',value.selectedCashierId??'');
                      //           callNext(CorporateCustomersForCashier(fromWhere: 'BM',), context);
                      //         } else if (index == 6) {
                      //           // Shortage
                      //           DateTime selectedDate = value.selectedDateForBM ?? DateTime.now();
                      //           DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day,);
                      //           DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59),);
                      //           fm.fetchShortageOrExcessForBMCash(firstDate,endDate,'Shortage',value.selectedCashierId??'');
                      //           callNext(shortageExcess(fromWhere: 'BM',dataType: 'Shortage',), context);
                      //         } else if (index == 7) {
                      //           // Sales By Credit
                      //           DateTime selectedDate = value.selectedDateForBM ?? DateTime.now();
                      //           DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day,);
                      //           DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59),);
                      //           fm.fetchCustomersCreditForBMCash(firstDate,endDate,value.selectedCashierId??'');
                      //           callNext( SalesByCreditCutomersForCashier(fromWhere: 'BM'), context);
                      //         } else if (index == 8) {
                      //           // Deposit Return
                      //           DateTime selectedDate = value.selectedDateForBM ?? DateTime.now();
                      //           DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day,);
                      //           DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59),);
                      //           fm.fetchDepositReturnsForBMCash(firstDate,endDate,value.selectedCashierId??'');
                      //           callNext( DepositReturn(fromWhere: 'BM'), context);
                      //         } else if (index == 9) {
                      //           // Sales By Coupon
                      //           DateTime selectedDate = value.selectedDateForBM ?? DateTime.now();
                      //           DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day,);
                      //           DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59),);
                      //           fm.fetchCouponSalesForBMCash(firstDate,endDate,value.selectedCashierId??'');
                      //           callNext(CouponSaleForCashier(fromWhere: 'BM',), context);
                      //           CashierProvider cashierProvider =
                      //           Provider.of<CashierProvider>(context,
                      //               listen: false);
                      //           cashierProvider.resetDateFiltertext();
                      //         }
                      //       },
                      //       child: Container(
                      //         padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                      //         decoration: BoxDecoration(
                      //           borderRadius: BorderRadius.circular(18),
                      //           boxShadow: [
                      //             BoxShadow(
                      //               color: Colors.grey.withOpacity(0.2),
                      //               spreadRadius: 2,
                      //               blurRadius: 13.5,
                      //               offset: const Offset(0, 3),
                      //             ),
                      //           ],
                      //           image: const DecorationImage(
                      //             image: AssetImage("assets/images/bachgroundmain.png"),
                      //             fit: BoxFit.fill,
                      //           ),
                      //         ),
                      //         child: index == 0 || index == 1
                      //             ? Column(
                      //           mainAxisAlignment: MainAxisAlignment.center,
                      //           crossAxisAlignment: CrossAxisAlignment.center,
                      //           children: [
                      //             Text_Widget(
                      //               text: index == 0
                      //                   ? "${fm.totalSalesAmount ?? 0} AED"
                      //                   : "${receviedAmount} AED",
                      //               fontSize: 32,
                      //               fontweight: wt800,
                      //               color: index == 0 ? blue3F9D : greenC346,
                      //             ),
                      //             sizedBoxHT8,
                      //             Text_Widget(
                      //               text: gridcount[index],
                      //               fontSize: 12,
                      //               fontweight: wt500,
                      //               color: Colors.black,
                      //             ),
                      //           ],
                      //         )
                      //             : Column(
                      //           crossAxisAlignment: CrossAxisAlignment.start,
                      //           children: [
                      //             Container(
                      //               padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      //               decoration: BoxDecoration(
                      //                 color: whiteEBEB,
                      //                 borderRadius: BorderRadius.circular(20),
                      //               ),
                      //               child: Row(
                      //                 mainAxisSize: MainAxisSize.min,
                      //                 children: [
                      //                   Image.asset(
                      //                     headimage[index],
                      //                     scale: 3.8,
                      //                   ),
                      //                   SizedBox(width: 5),
                      //                   Text_Widget(
                      //                     text: headname[index],
                      //                     fontSize: 14,
                      //                     fontweight: wt600,
                      //                   ),
                      //                 ],
                      //               ),
                      //             ),
                      //             sizedBoxHT28,
                      //             Row(
                      //               children: [
                      //                 Column(
                      //                   crossAxisAlignment: CrossAxisAlignment.start,
                      //                   children: [
                      //                     Text_Widget(
                      //                       text: index == 2
                      //                           ? "${fm.totalSalesByCashAmountCount ?? 0}"
                      //                           : index == 3
                      //                           ? "${fm.totalCountByCard ?? 0}"
                      //                           : index == 4
                      //                           ? "${fm.totalPenaltyCount ?? 0}"
                      //                           : index == 5
                      //                           ? "${fm.totalSalesByCorporateCustomersCount ?? 0}"
                      //                           : index == 6
                      //                           ? "${fm.shortageCount ?? 0}"
                      //                           : index == 7
                      //                           ? "${fm.salesByCreditCountInfo ?? 0}"
                      //                           : index == 8
                      //                           ? "${fm.depositReturnedCount ?? 0}"
                      //                           : index == 9
                      //                           ? "${fm.totalSalesCouponCount ?? 0}"
                      //                           : "0",
                      //                       fontSize: 24,
                      //                       fontweight: wt600,
                      //                       color: index == 2
                      //                           ? orange770A
                      //                           : index == 3
                      //                           ? blueAFC2
                      //                           : index == 4
                      //                           ? blue51C2
                      //                           : index == 5
                      //                           ? green500
                      //                           : index == 6
                      //                           ? Colors.red
                      //                           : index == 7
                      //                           ? Colors.purple
                      //                           : index == 8
                      //                           ? Colors.deepPurple
                      //                           : Colors.indigo,
                      //                     ),
                      //                     Text_Widget(
                      //                       text: "Count",
                      //                       fontSize: 12,
                      //                       fontweight: wt500,
                      //                       color: grey5454,
                      //                     ),
                      //                   ],
                      //                 ),
                      //                 SizedBox(width: width / 16),
                      //                 Column(
                      //                   crossAxisAlignment: CrossAxisAlignment.start,
                      //                   children: [
                      //                     Row(
                      //                       children: [
                      //                         Text_Widget(
                      //                           text: index == 2
                      //                               ? "${fm.totalSalesByCashAmount?.toStringAsFixed(1) ?? '0'}"
                      //                               : index == 3
                      //                               ? "${fm.totalSalesByCardAmount?.toStringAsFixed(1) ?? '0'}"
                      //                               : index == 4
                      //                               ? "${fm.totalPenalty?.toStringAsFixed(1) ?? '0'}"
                      //                               : index == 5
                      //                               ? "${fm.totalSalesByCorporateCustomers?.toStringAsFixed(1) ?? '0'}"
                      //                               : index == 6
                      //                               ? "${fm.shortageAmount?.toStringAsFixed(1) ?? '0'}"
                      //                               : index == 7
                      //                               ? "${fm.salesByCreditInfo?.toStringAsFixed(1) ?? '0'}"
                      //                               : index == 8
                      //                               ? "${fm.depositReturnedAmount?.toStringAsFixed(1) ?? '0'}"
                      //                               : index == 9
                      //                               ? "${fm.totalSalesCouponAmount?.toStringAsFixed(1) ?? '0'}"
                      //                               : "0",
                      //                           fontSize: 24,
                      //                           fontweight: wt600,
                      //                           color: index == 2
                      //                               ? orange770A
                      //                               : index == 3
                      //                               ? blueAFC2
                      //                               : index == 4
                      //                               ? blue51C2
                      //                               : index == 5
                      //                               ? green500
                      //                               : index == 6
                      //                               ? Colors.red
                      //                               : index == 7
                      //                               ? Colors.purple
                      //                               : index == 8
                      //                               ? Colors.deepPurple
                      //                               : Colors.indigo,
                      //                         ),
                      //                         Text_Widget(
                      //                           text: "AED",
                      //                           fontSize: 16,
                      //                           fontweight: wt600,
                      //                           color: grey5454,
                      //                         ),
                      //                       ],
                      //                     ),
                      //                     Text_Widget(
                      //                       text: "Payments",
                      //                       fontSize: 12,
                      //                       fontweight: wt500,
                      //                       color: grey5454,
                      //                     ),
                      //                   ],
                      //                 ),
                      //               ],
                      //             ),
                      //           ],
                      //         ),
                      //       ),
                      //     );
                      //   },
                      // );
                        GridView(
                          shrinkWrap: true,
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3,
                              mainAxisSpacing: 16,
                              crossAxisSpacing: 16,
                              mainAxisExtent: 120),
                          children: [
                            InkWell(
                              // onTap: () {
                              //   DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                              //   DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                              //   if(fromWhere=="BM"){
                              //     provider.fetchTotalProductsFromTotalSalesForBM(firstDate,endDate,selectedRegionId);
                              //     callNext(TotalSalesAmountForCashier(fromWhere: 'BM',), context);
                              //   }else{
                              //     if (selectedRegionId == "All") {
                              //       provider.fetchTotalProductsFromTotalSalesForHC(firstDate,endDate);
                              //     }else{
                              //       provider.fetchTotalProductsFromTotalSalesForBM(firstDate,endDate,selectedRegionId);
                              //     }
                              //
                              //     value2.showTotalSalesAmountScreen();
                              //   }
                              //
                              // },
                              child: TotalAmountCardForHeadCashier(
                                  title: "Total Sales Amount",
                                  amount: amountFormat(fm.totalSalesAmount),
                                  amountColor: blue3F9D),
                            ),
                            InkWell(
                              // onTap: () {
                              //   print("selectedRegionId $selectedRegionId");
                              //   DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                              //   DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                              //
                              //   if(fromWhere=="BM"){
                              //     fm.fetchCustomersByCashReceivedForBM(firstDate,endDate,selectedRegionId);
                              //     callNext(TotalReceivedAmountForCashier(fromWhere: 'BM',), context);
                              //   }else{
                              //     if (selectedRegionId == "All") {
                              //       fm.fetchCustomersByCashReceivedForHC(firstDate,endDate);
                              //     }else{
                              //       fm.fetchCustomersByCashReceivedForBM(firstDate,endDate,selectedRegionId);
                              //     }
                              //
                              //     value2.showTotalReceivedScreen();
                              //   }
                              // },
                              child: TotalAmountCardForHeadCashier(
                                  title: "Total Received Amount",
                                  amount: totalReceivedAmount.toStringAsFixed(2),
                                  amountColor: Colors.green),
                            ),
                            InkWell(
                              // onTap: () {
                              //   DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                              //   DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                              //   if(fromWhere=="BM"){
                              //     fm.fetchCustomersByPaymentTypeForBM(firstDate,endDate,'CASH',selectedRegionId);
                              //     callNext(SalesByCashForCashier(fromWhere: 'BM',), context);
                              //   }else{
                              //     if (selectedRegionId == "All") {
                              //       fm.fetchCustomersByPaymentType(firstDate,endDate,'CASH');
                              //     }else{
                              //       fm.fetchCustomersByPaymentTypeForBM(firstDate,endDate,'CASH',selectedRegionId);
                              //     }
                              //
                              //     value2.showSalesByCashScreen();
                              //   }
                              // },
                              child:  StatCardForHeadCashier(
                                color: Color(0xFFFFF7F1),
                                title: 'Sales By Cash',
                                count: fm.totalSalesByCashAmountCount.toString(),
                                amount: fm.totalSalesByCashAmount.toStringAsFixed(2),
                                icon: "assets/finantialManager/salesbycash.png",
                                themeColor: orange770A,
                              ),
                            ),
                            InkWell(
                              // onTap: () {
                              //   DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                              //   DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                              //   if(fromWhere=="BM"){
                              //     fm.fetchCustomersByPaymentTypeForBM(firstDate,endDate,'CARD',selectedRegionId);
                              //     callNext(SalesByCardForCashier(fromWhere: 'BM',), context);
                              //   }else{
                              //     if (selectedRegionId == "All") {
                              //       fm.fetchCustomersByPaymentType(firstDate,endDate,'CARD');
                              //     }else{
                              //       fm.fetchCustomersByPaymentTypeForBM(firstDate,endDate,'CARD',selectedRegionId);
                              //     }
                              //
                              //     value2.showCardScreen();
                              //   }
                              //
                              // },
                              child: StatCardForHeadCashier(
                                color: Color(0xFFE6FAFF),
                                title: 'Sales By Card',
                                count: fm.totalCountByCard.toString(),
                                amount: fm.totalSalesByCardAmount.toStringAsFixed(2),
                                icon: "assets/finantialManager/salesbycard.png",
                                themeColor: green7100,
                              ),
                            ),
                            InkWell(
                              // onTap: () {
                              //   DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                              //   DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                              //   if(fromWhere=="BM"){
                              //     fm.fetchCustomersByPaymentTypeForBM(firstDate,endDate,'CREDIT',selectedRegionId);
                              //     callNext(CorporateCustomersForCashier(fromWhere: 'BM',), context);
                              //   }else{
                              //     if (selectedRegionId == "All") {
                              //       fm.fetchCustomersByPaymentType(firstDate,endDate,'CREDIT');
                              //     }else{
                              //       fm.fetchCustomersByPaymentTypeForBM(firstDate,endDate,'CREDIT',selectedRegionId);
                              //     }
                              //
                              //     value2.showCorporateCutomerScreen();
                              //   }
                              //
                              // },
                              child: StatCardForHeadCashier(
                                  color: Color(0xFFF0FCFF),
                                  icon: "assets/finantialManager/corporatecustomer.png",
                                  themeColor: blue8ED0,
                                  title: 'Corporate Customers',
                                  count: fm.totalSalesByCorporateCustomersCount.toString(),
                                  notShowAED: true,
                                  amount: fm.totalSalesByCorporateCustomers.toStringAsFixed(2)),
                            ),
                            InkWell(
                              // onTap: () {
                              //   DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                              //   DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                              //   if(fromWhere=="BM"){
                              //     fm.fetchCustomersByPaymentTypeForBM(firstDate,endDate,'LOST',selectedRegionId);
                              //     callNext(BottleLossForCashier(fromWhere: 'BM',), context);
                              //   }else{
                              //     if (selectedRegionId == "All") {
                              //       fm.fetchCustomersByPaymentType(firstDate,endDate,'LOST');
                              //     }else{
                              //       fm.fetchCustomersByPaymentTypeForBM(firstDate,endDate,'LOST',selectedRegionId);
                              //     }
                              //
                              //     value2.showBottleLoseScreen();
                              //   }
                              //
                              // },
                              child: StatCardForHeadCashier(
                                  icon: "assets/finantialManager/penalty.png",
                                  themeColor: red70000,
                                  title: 'Bottle Lost',
                                  count: fm.totalPenaltyCount.toString(),
                                  amount: fm.totalPenalty.toStringAsFixed(2),
                                  color: Color(0xFFFFF0F0)),
                            ),
                            InkWell(
                              // onTap: () {
                              //   DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                              //   DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                              //   if(fromWhere=="BM"){
                              //     fm.fetchShortageOrExcessForBM(firstDate,endDate,'Shortage',selectedRegionId);
                              //     callNext(shortageExcess(fromWhere: 'BM',dataType: 'Shortage',), context);
                              //   }else{
                              //     if (selectedRegionId == "All") {
                              //       fm.fetchShortageOrExcess(firstDate,endDate,'Shortage');
                              //     }else{
                              //       fm.fetchShortageOrExcessForBM(firstDate,endDate,'Shortage',selectedRegionId);
                              //     }
                              //
                              //     value2.showShortageScreen();
                              //   }
                              //
                              // },
                              child: StatCardForHeadCashier(
                                  icon: "assets/finantialManager/penalty.png",
                                  themeColor: Colors.redAccent,
                                  title: 'Shortage',
                                  count: fm.shortageCount.toString(),
                                  amount: fm.shortageAmount.toStringAsFixed(2),
                                  color: Color(0xFFFFF5F5)),
                            ),
                            InkWell(
                              // onTap: () {
                              //   CashierProvider cashierProvider=Provider.of<CashierProvider>(context,listen: false);
                              //
                              //   print(' FIJRIFRFRFR ');
                              //   DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                              //   DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                              //   if(fromWhere=="BM"){
                              //     fm.fetchCouponSalesForBM(firstDate,endDate,selectedRegionId);
                              //     cashierProvider.fetchCouponReportsByRouteHeadCashier(firstDate,endDate,'','FM');
                              //     cashierProvider.resetDateFiltertext();
                              //     callNext(CouponSaleForCashier(fromWhere: 'BM',), context);
                              //   }else{
                              //     if (selectedRegionId == "All") {
                              //       fm.fetchCouponSales(firstDate,endDate,);
                              //     }else{
                              //       fm.fetchCouponSalesForBM(firstDate,endDate,selectedRegionId);
                              //     }
                              //     print(' FIJRIFRFRFR ${headProvider.selectedDate}');
                              //     DateTime now = headProvider.selectedDate;
                              //     DateTime startOfDay = DateTime(now.year, now.month, now.day, 0, 0, 0);
                              //     DateTime endOfDay = DateTime(now.year, now.month, now.day, 23, 59, 59);
                              //     cashierProvider.fetchCouponReportsByRouteHeadCashier(startOfDay,endOfDay,'','FM');
                              //     cashierProvider.resetDateFiltertext();
                              //
                              //     value2.showCouponSale();
                              //   }
                              //
                              // },
                              child: StatCardForHeadCashier(
                                color: Color(0xFFF5F0FF),
                                title: 'Sales By Coupon',
                                count: fm.totalSalesCouponCount.toString(),
                                amount: fm.totalSalesCouponAmount.toStringAsFixed(2),
                                icon: "assets/finantialManager/couponbooksale.png",
                                themeColor: violet13A2,
                              ),
                            ),
                            InkWell(
                              // onTap: () {
                              //   DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                              //   DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                              //   if(fromWhere=="BM"){
                              //     fm.fetchCustomersCreditForBM(firstDate,endDate,selectedRegionId);
                              //     callNext( SalesByCreditCutomersForCashier(fromWhere: 'BM'), context);
                              //   }else{
                              //     if (selectedRegionId == "All") {
                              //       fm.fetchCustomersCredit(firstDate,endDate,);
                              //     }else{
                              //       fm.fetchCustomersCreditForBM(firstDate,endDate,selectedRegionId);
                              //     }
                              //
                              //
                              //     value2.showSalesByCreditScreen();
                              //   }
                              //
                              //
                              // },
                              child:  StatCardForHeadCashier(
                                icon: "assets/images/company-enterprise-icon 1.png",
                                themeColor: Colors.blueAccent,
                                title: "Sales By Credit",
                                count: fm.salesByCreditCountInfo.toString(),
                                amount: fm.salesByCreditInfo?.toStringAsFixed(2),
                                color: const Color(0xFFEFF6FF),
                              ),
                            ),
                            InkWell(
                              // onTap: () {
                              //   DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                              //   DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                              //   if(fromWhere=="BM"){
                              //     fm.fetchDepositReturnsForBM(firstDate,endDate,selectedRegionId);
                              //     callNext( DepositReturn(fromWhere: 'BM'), context);
                              //   }else{
                              //     if (selectedRegionId == "All"){
                              //       fm.fetchDepositReturns('',firstDate,endDate);
                              //     }else{
                              //       fm.fetchDepositReturnsForBM(firstDate,endDate,selectedRegionId);
                              //     }
                              //
                              //     value2.showDepositReturnScreen();
                              //   }
                              //
                              // },
                              child: StatCardForHeadCashier(
                                icon: "assets/images/company-enterprise-icon 1.png",
                                themeColor: Colors.blueAccent,
                                title: 'Deposit Returned',
                                count: fm.depositReturnedCount.toString(),
                                amount: fm.depositReturnedAmount.toStringAsFixed(2),
                                color: const Color(0xFFEFF6FF), // light background
                                bottleCount: fm.totalDepositReturnBottles.toString(),
                              ),
                            ),
                            InkWell(
                              // onTap: () {
                              //   DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                              //   DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                              //   final cashierProvider = Provider.of<CashierProvider>(context, listen: false);
                              //
                              //   if(fromWhere=="BM"){
                              //     cashierProvider.fetchCouponBookSalesForCash(selectedRegionId,'',firstDate,endDate,);
                              //     callNext(CouponBookSaleForCashier(fromWhere: 'BM',), context);
                              //   }else{
                              //     if (selectedRegionId == "All") {
                              //       cashierProvider.fetchCouponBookSalesForFinAll(firstDate,endDate,);
                              //     }else{
                              //       cashierProvider.fetchCouponBookSalesForCash(selectedRegionId,'',firstDate,endDate,);
                              //     }
                              //
                              //     value2.showCouponBookSaleScreen();
                              //   }
                              //
                              // },
                              child: StatCardForHeadCashier(
                                color: Color(0xFFF5F0FF),
                                title: 'Coupon Book Sale',
                                count: fm.totalCouponBookSaleCount.toString(),
                                amount: fm.totalCouponBookSaleAmount.toStringAsFixed(2),
                                icon: "assets/finantialManager/couponbooksale.png",
                                themeColor: Colors.black,
                                payment: fm.totalCouponsFromData.toString(),
                              ),
                            ),
                            // InkWell(
                            //   onTap: () {
                            //     value2.showMaintenanceChargeScreen();
                            //   },
                            //   child: StatCard(
                            //       color: Color(0xFFFDf8FE),
                            //       icon: "assets/finantialManager/maintenancecharge.png",
                            //       themeColor: greenA500,
                            //       title: 'Maintenance Charge',
                            //       count: fm.maintenanceChargeCount?.toString() ?? '0',
                            //       amount: fm.maintenanceChargeAmount?.toStringAsFixed(1) ?? '0'),
                            // ),
                            // InkWell(
                            //   onTap: () {
                            //     value2.showCouponBookSaleScreen();
                            //   },
                            //   child: StatCard(
                            //       color: Color(0xFFFDFAFE),
                            //       icon: 'assets/icons/coupan.png',
                            //       themeColor: Color(0xFF9913A2),
                            //       title: 'Coupon Book Sale',
                            //       count: fm.couponBookSaleCount?.toString() ?? '0',
                            //       amount: '${fm.couponBookSaleAmount?.toStringAsFixed(1) ?? '0'} AED'),
                            // ),
                          ],
                        );
                    },
                  ),
                  sizedBoxHT12,
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CouponCard extends StatelessWidget {
  const CouponCard({super.key, required this.couponCode, required this.count});
  final String couponCode;
  final String count;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        image: DecorationImage(
            image: AssetImage(
              'assets/icons/FrameBg1.png',
            ),
            fit: BoxFit.cover),
        color: Color(0xFFFDf8FE),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            spreadRadius: 1,
            blurRadius: 7,
            offset: Offset(0, 1), // changes position of shadow
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Coupon $couponCode AED",
              style: TextStyle(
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
                    color: Color(0xFF9913A2),
                  ),
                ),
              ),
              Text(count,
                  style: TextStyle(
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

class CouponCardSection extends StatelessWidget {
  const CouponCardSection({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView(
      shrinkWrap: true,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4, mainAxisExtent: 100, crossAxisSpacing: 16),
      children: [
        CouponCard(couponCode: '375', count: '180'),
        CouponCard(couponCode: '380', count: '180'),
        CouponCard(couponCode: '385', count: '180'),
        CouponCard(couponCode: '390', count: '180'),
      ],
    );
  }
}
