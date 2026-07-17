import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/Controllers/financeManagerMainProvider.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../Admin(web)/models/adminModels.dart';
import '../../../Cashier(Web)/Controllers/casher_controller.dart';
import '../../../Head Cashier/views/DashboardScreen/widgets/statCard.dart';
import '../../../Head Cashier/views/DashboardScreen/widgets/totalAmountCard.dart';
import '../../Controllers/dashboardScreenController.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/Controllers/dashboardScreenController.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/DashboardScreen/widgets/statCard.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/DashboardScreen/widgets/totalAmountCard.dart';

import '../../../../../Constants/my_functions.dart';

class HeadCashiersDetailsScreen extends StatelessWidget {
  StaffDetailsClass staff;
  HeadCashiersDetailsScreen({super.key,required this.staff});
  List<String> names = ["Total Routes", "Completed", "Pending Routes"];
  List<String> count = ["60", "62", "2"];

  List<String> gridcount = [
    "Total Sales Amount",
    "Total Recieved Amount",
    "Total Recieved Amount",
    "Total Recieved Amount",
    "Total Recieved Amount",
    "Total Recieved Amount",


    // "Total Recieved Amount",
    // "Total Recieved Amount",
    // "Total Recieved Amount",
    // "Total Recieved Amount",
    // "Total Recieved Amount",
    // "Total Recieved Amount",
  ];

  List<String> headimage = [
    "",
    "",
    "assets/images/cash Icon.png",
    "assets/images/credit-card-svgrepo-com (1) 1.png",
    "assets/images/credit red.png",
    "assets/images/company-enterprise-icon 1.png",

    // "assets/web/images/mobile_off_24dp_E8EAED_FILL0_wght300_GRAD0_opsz24 1.png",
    // "assets/web/images/smartphone_24dp_E8EAED_FILL0_wght300_GRAD0_opsz24 1.png",
    // "assets/web/images/credit_card_24dp_E8EAED_FILL0_wght300_GRAD0_opsz24 1.png",
    // "assets/images/credit green.png",
    // "assets/finantialManager/maintenancecharge.png",
    // "assets/web/images/lsicon_coupon-outline.png",
  ];

  List<String> headname = [
    "",
    "",
    "Sales By Cash",
    "Sales By Credit",
    "Bottle Loose",
    "Corporate Customers",
    // "Sales By Offline Coupon",
    // "Sales By Online Coupon",
    // "Sales By Card",
    // "Company Adjustment",
    // "Maintenance Charge",
    // "Coupon Book Sale",
  ];

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenProvider>(context, listen: false);
    final value = Provider.of<FinanaceManagerMainProvider>(context, listen: false);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      child: SingleChildScrollView(
        child: Container(
          decoration: BoxDecoration(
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
              Row(
                children: [
                  InkWell(
                      onTap: () {
                        provider.backToPreviousHeadCashierTabSubScreen();
                        value.searchController.clear();
                        value.clearSelectedDate();
                        value.clearDropdownSelection();
                      },
                      child: const Icon(
                        Icons.arrow_back_ios_new,
                        color: grey4F4F,
                        size: 18,
                      )),
                  SizedBox(
                    width: width / 21,
                  ),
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
                      )
                    ],
                  ),
                  SizedBox(
                    width: width / 24,
                  ),
                  Container(
                    width: width / 6.2,
                    height: height / 17,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: grey9B9B),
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
                    child: value.isLoadingStaffNames
                        ? Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        color: Colors.white,
                      ),
                      child: Center(
                        child: SizedBox(
                          width: width / 100,
                          height: width / 100,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(grey9B9B),
                          ),
                        ),
                      ),
                    )
                        : GestureDetector(
                      onTap: () {

                        if (value.staffNamesForDropdown.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('No staff available'),
                              backgroundColor: Colors.red,
                              duration: Duration(seconds: 2),
                            ),
                          );
                        }
                      },
                      child: DropdownButtonFormField<String>(
                        value: value.selectedStaffName.isEmpty ? null : value.selectedStaffName,
                        decoration: InputDecoration(
                          prefixIcon: Icon(
                            Icons.person,
                            color: grey9B9B,
                            size: width / 70,
                          ),
                          hintText: "Select Staff",
                          hintStyle: TextStyle(color: grey9B9B, fontSize: width / 125),
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        ),
                        icon: Icon(Icons.arrow_drop_down, color: grey9B9B),
                        isExpanded: true,
                        dropdownColor: Colors.white,
                        items: value.staffNamesForDropdown.isEmpty
                            ? [
                          DropdownMenuItem<String>(
                            value: null,
                            enabled: false,
                            child: Text(
                              "No staff available",
                              style: TextStyle(
                                color: grey9B9B,
                                fontSize: width / 125,
                              ),
                            ),
                          ),
                        ]
                            : value.staffNamesForDropdown.map((String staffName) {
                          return DropdownMenuItem<String>(
                            value: staffName,
                            child: Container(
                              width: double.infinity,
                              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              child: Text(
                                staffName,
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: width / 125,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          );
                        }).toList(),
                        onChanged: value.staffNamesForDropdown.isEmpty
                            ? null
                            : (String? newValue) async {
                          DateTime day = DateTime.now();
                          DateTime firstDate = DateTime(day.year, day.month, day.day);
                          DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));

                          if (newValue != null) {
                            value.selectedStaffName = newValue;
                            value.notifyListeners();

                            String regionId = staff.staffRegionId ?? '';
                            String? selectedStaffId = value.staffDetailsMap[newValue];
                            value.selectedStaffId = selectedStaffId;
                            await value.fetchAllSalesCountAndAmountsForStaff(
                                firstDate,
                                endDate,
                                selectedStaffId!,
                            );
                          }
                        },
                      ),
                    ),
                  ),
                  SizedBox(
                    width: width / 98,
                  ),
                  Consumer<FinanaceManagerMainProvider>(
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
                          value.selectCusFromDateForCash(context,staff.staffRegionId);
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
                              Text_Widget(
                                text: "${value.displayDate} |",
                                fontSize: width / 118,
                                fontweight: FontWeight.w500,
                              ),
                              SizedBox(width: 8),
                              Icon(Icons.calendar_month_outlined, color: Colors.black, size: width / 70),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                  SizedBox(
                    width: width / 98,
                  ),
                  Center(
                    child: InkWell(
                      onTap: () {
                        String? selectedStaffName = value.selectedStaffName.isEmpty ? null : value.selectedStaffName;

                        value.downloadFinanceManagerPDF(
                            context,
                            selectedHeadCashier: staff,
                            selectedStaffFromDropdown: selectedStaffName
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
                            child: Image.asset(
                          "assets/images/vscode-icons_file-type-pdf2.png",
                          scale: 4,
                        )),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: width / 98,
                  ),
                  Center(
                    child: InkWell(
                      onTap: () {
                        String? selectedStaffName = value.selectedStaffName.isEmpty ? null : value.selectedStaffName;

                        value.downloadFinanceManagerExcel(
                            context,
                            selectedHeadCashier: staff,
                            selectedStaffFromDropdown: selectedStaffName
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
                            child: Image.asset(
                          "assets/images/vscode-icons_file-type-excel.png",
                          scale: 4,
                        )),
                      ),
                    ),
                  ),
                ],
              ),
              sizedBoxHT25,

              /// GRID.....................
              value.selectedStaffName.isEmpty ?Center(child: Text("select staff to view details")):
          Consumer2<DashboardScreenProvider,FinanaceManagerMainProvider>(
              builder: (context2,value2,provider,child) {
                double totalReceivedAmount = (provider.totalSalesByCashAmount + provider.totalSalesByCardAmount +
                    provider.shortageAmount) - provider.depositReturnedAmount.abs();
                 return GridView(
                             shrinkWrap: true,
                             gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    mainAxisExtent: 120),
                             children: [

                  InkWell(
                    onTap: () {
                      DateTime day = provider.selectedDateForCashier ?? DateTime.now();

                      DateTime firstDate = DateTime(day.year, day.month, day.day);
                      DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));

                      String? staffId = provider.selectedStaffId;
                      provider.fetchTotalProductsFromTotalSalesForHCStaff(firstDate,endDate,staffId??'');
                      value2.showHeadCashierTotalSales();
                    },
                    child: TotalAmountCardForHeadCashier(
                        title: "Total Sales Amount",
                        amount: amountFormat(provider.totalSalesAmount),
                        amountColor: blue3F9D),
                  ),

                  InkWell(
                    onTap: () {
                      DateTime day = provider.selectedDateForCashier ?? DateTime.now();
                      DateTime firstDate = DateTime(day.year, day.month, day.day);
                      DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));

                      String? staffId = provider.selectedStaffId;
                      provider.fetchCustomersByCashReceivedForHCStaff(firstDate,endDate,staffId??'');
                      value2.showHeadCashierTotalReceived();
                    },
                    child: TotalAmountCardForHeadCashier(
                        title: "Total Received Amount",
                        amount: totalReceivedAmount.toString(),
                        amountColor: Colors.green),
                  ),
                  InkWell(
                    onTap: () {
                      DateTime day = provider.selectedDateForCashier ?? DateTime.now();
                      DateTime firstDate = DateTime(day.year, day.month, day.day);
                      DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                      String? staffId = provider.selectedStaffId;
                      provider.fetchCustomersByPaymentTypeStaff(firstDate,endDate,'CASH',staffId??'');
                      value2.showSalesByCashScreenHC();
                    },
                    child:  StatCardForHeadCashier(
                      color: Color(0xFFFFF7F1),
                      title: 'Sales By Cash',
                      count: provider.totalSalesByCashAmountCount.toString(),
                      amount: provider.totalSalesByCashAmount.toString(),
                      icon: "assets/finantialManager/salesbycash.png",
                      themeColor: orange770A,
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      DateTime day = provider.selectedDateForCashier ?? DateTime.now();
                      DateTime firstDate = DateTime(day.year, day.month, day.day);
                      DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                      String? staffId = provider.selectedStaffId;
                      provider.fetchCustomersByPaymentTypeStaff(firstDate,endDate,'CARD',staffId??'');
                      value2.showSalesByCardScreenHC();
                    },
                    child: StatCardForHeadCashier(
                      color: Color(0xFFE6FAFF),
                      title: 'Sales By Card',
                      count: provider.totalCountByCard.toString(),
                      amount: provider.totalSalesByCardAmount.toString(),
                      icon: "assets/finantialManager/salesbycard.png",
                      themeColor: green7100,
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      DateTime day = provider.selectedDateForCashier ?? DateTime.now();
                      DateTime firstDate = DateTime(day.year, day.month, day.day);
                      DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                      String? staffId = provider.selectedStaffId;
                      provider.fetchCustomersByPaymentTypeStaff(firstDate,endDate,'CREDIT',staffId??'');
                      value2.showCorporateCutomer();
                    },
                    child: StatCardForHeadCashier(
                        color: Color(0xFFF0FCFF),
                        icon: "assets/finantialManager/corporatecustomer.png",
                        themeColor: blue8ED0,
                        title: 'Corporate Customers',
                        count: provider.totalSalesByCorporateCustomersCount.toString(),
                        notShowAED: true,
                        amount: provider.totalSalesByCorporateCustomers.toString()),
                  ),
                  InkWell(
                    onTap: () {
                      DateTime day = provider.selectedDateForCashier ?? DateTime.now();
                      DateTime firstDate = DateTime(day.year, day.month, day.day);
                      DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                      String? staffId = provider.selectedStaffId;
                      provider.fetchCustomersByPaymentTypeStaff(firstDate,endDate,'LOST',staffId??'');
                      value2.showPenaltyScreenHC();
                    },
                    child: StatCardForHeadCashier(
                        icon: "assets/finantialManager/penalty.png",
                        themeColor: red70000,
                        title: 'Bottle Lost',
                        count: provider.totalPenaltyCount.toString(),
                        amount: provider.totalPenalty.toString(),
                        color: Color(0xFFFFF0F0)),
                  ),
                  InkWell(
                    onTap: () {
                      DateTime day = provider.selectedDateForCashier ?? DateTime.now();
                      DateTime firstDate = DateTime(day.year, day.month, day.day);
                      DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                      String? staffId = provider.selectedStaffId;
                      provider.fetchShortageOrExcessStaff(firstDate,endDate,'Shortage',staffId??'');
                      value2.showShortage();
                    },
                    child: StatCardForHeadCashier(
                        icon: "assets/finantialManager/penalty.png",
                        themeColor: Colors.redAccent,
                        title: 'Shortage',
                        count: provider.shortageCount.toString(),
                        amount: provider.shortageAmount.toString(),
                        color: Color(0xFFFFF5F5)),
                  ),
                  InkWell(
                    onTap: () {
                      DateTime day = provider.selectedDateForCashier ?? DateTime.now();
                      DateTime firstDate = DateTime(day.year, day.month, day.day);
                      DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                      String? staffId = provider.selectedStaffId;
                      provider.fetchCouponSalesStaff(firstDate,endDate,staffId??'');
                      value2.showOnlineCouponScreenHC();
                      CashierProvider cashierProvider =
                      Provider.of<CashierProvider>(context,
                          listen: false);
                      cashierProvider.resetDateFiltertext();
                    },
                    child: StatCardForHeadCashier(
                      color: Color(0xFFF5F0FF),
                      title: 'Sales By Coupon',
                      count: provider.totalSalesCouponCount.toString(),
                      amount: provider.totalSalesCouponAmount.toString(),
                      icon: "assets/finantialManager/couponbooksale.png",
                      themeColor: violet13A2,
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      DateTime day = provider.selectedDateForCashier ?? DateTime.now();
                      DateTime firstDate = DateTime(day.year, day.month, day.day);
                      DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                      String? staffId = provider.selectedStaffId;
                      provider.fetchCustomersCreditStaff(firstDate,endDate,staffId??'');
                      value2.showSalesByCreditScreenHC();
                    },
                    child:  StatCardForHeadCashier(
                      icon: "assets/images/company-enterprise-icon 1.png",
                      themeColor: Colors.blueAccent,
                      title: "Sales By Credit",
                      count: provider.salesByCreditCountInfo.toString(),
                      amount: provider.salesByCreditInfo.toString(),
                      color: const Color(0xFFEFF6FF),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      DateTime day = provider.selectedDateForCashier ?? DateTime.now();
                      DateTime firstDate = DateTime(day.year, day.month, day.day);
                      DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                      String? staffId = provider.selectedStaffId;
                      provider.fetchDepositReturnsStaff('',firstDate,endDate,staffId??'');
                      value2.showDepositReturn();
                    },
                    child: StatCardForHeadCashier(
                      icon: "assets/images/company-enterprise-icon 1.png",
                      themeColor: Colors.blueAccent,
                      title: 'Deposit Returned',
                      count: provider.depositReturnedCount.toString(),
                      amount: provider.depositReturnedAmount.toString(),
                      color: const Color(0xFFEFF6FF), // light background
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
                  //       count: provider.maintenanceChargeCount?.toString() ?? '0',
                  //       amount: provider.maintenanceChargeAmount?.toStringAsFixed(1) ?? '0'),
                  // ),
                  InkWell(
                    onTap: () {
                      DateTime day = provider.selectedDateForCashier ?? DateTime.now();
                      DateTime firstDate = DateTime(day.year, day.month, day.day);
                      DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                      String? staffId = provider.selectedStaffId;
                      provider.fetchCouponSalesBookStaff(firstDate,endDate,staffId??'');
                      value2.showCouponBookSaleScreenFm();
                    },
                    child: StatCard(
                        color: Color(0xFFFDFAFE),
                        icon: 'assets/icons/coupan.png',
                        themeColor: Color(0xFF9913A2),
                        title: 'Coupon Book Sale',
                       count: provider.totalCouponBookSaleCount.toString(),
                       amount: provider.totalCouponBookSaleAmount.toString(),
                    ),
                  ),
                             ],
                           );
               }
             ),


              // Consumer<FinanaceManagerMainProvider>(
              //   builder: (context, providerC, child) {
              //     return GridView.builder(
              //       gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              //           crossAxisSpacing: 14,
              //           crossAxisCount: 3,
              //           mainAxisSpacing: 14,
              //           mainAxisExtent: 140
              //       ),
              //       physics: const NeverScrollableScrollPhysics(),
              //       itemCount: headname.length,
              //       shrinkWrap: true,
              //       itemBuilder: (BuildContext context, int index) {
              //         // Dynamic values based on index
              //         String displayAmount = "";
              //         String displayCount = "";
              //
              //         if (index == 0) {
              //
              //           displayAmount = "${providerC.totalSaleAmountForHeadCash?.toStringAsFixed(1) ?? '0'} AED";
              //           displayCount = "Total Sales Amount";
              //         } else if (index == 1) {
              //           displayAmount = "${providerC.cashReceivedForHeadCash?.toStringAsFixed(1) ?? '0'} AED";
              //           displayCount = "Total Received Amount";
              //         } else if (index == 2) {
              //           displayAmount = "${providerC.salesByCashForHeadCash?.toStringAsFixed(1) ?? '0'} AED";
              //           displayCount = "${providerC.salesByCashCountForHeadCash ?? 1}";
              //         } else if (index == 3) {
              //           displayAmount = "${providerC.salesByCreditForHeadCash?.toStringAsFixed(1) ?? '0'} AED";
              //           displayCount = "${providerC.salesByCreditCountForHeadCash ?? 1}";
              //         } else if (index == 4) {
              //           // Penalty
              //           displayAmount = "${providerC.penaltyForHeadCash?.toStringAsFixed(1) ?? '0'} AED";
              //           displayCount = "${providerC.penaltyCountForHeadCash ?? 1}";
              //         } else if (index == 5) {
              //           // Corporate Customers
              //           displayAmount = "${providerC.corporateCustomerAmountForHeadCash?.toStringAsFixed(1) ?? '0'} AED";
              //           displayCount = "${providerC.corporateCustomerCountForHeadCash ?? 1}";
              //         }
              //
              //         return InkWell(
              //           onTap: () {
              //             if (index == 0) {
              //               provider.showHeadCashierTotalSales();
              //             } else if (index == 1) {
              //               provider.showHeadCashierTotalReceived();
              //             } else if (index == 2) {
              //               provider.showSalesByCashScreenHC();
              //             } else if (index == 3) {
              //               provider.showSalesByCreditScreenHC();
              //             }
              //
              //             // else if (index == 4) {
              //             //   provider.showOfflineCouponScreenHC();
              //             // }
              //             // COMMENTED OUT - Sales By Online Coupon
              //             // else if (index == 5) {
              //             //   provider.showOnlineCouponScreenHC();
              //             // }
              //             // COMMENTED OUT - Sales By Card
              //             // else if (index == 6) {
              //             //   provider.showSalesByCardScreenHC();
              //             // }
              //             else if (index == 4) {
              //               provider.showPenaltyScreenHC();
              //             }
              //             // COMMENTED OUT - Company Adjustment
              //             // else if (index == 8) {
              //             //   provider.showCompanyAdjustmentScreenHC();
              //             // }
              //             else if (index == 5) {
              //               provider.showCorporateCustomersScreenHC();
              //             }
              //             // COMMENTED OUT - Maintenance Charge
              //             // else if (index == 10) {
              //             //   provider.showMaintenanceChargeScreenHC();
              //             // }
              //             // COMMENTED OUT - Coupon Book Sale
              //             // else if (index == 11) {
              //             //   provider.showCouponBookSaleScreenHC();
              //             // }
              //             // gridcount[index]==0?callNext(const TotalSalesAmountForHeadCashiers(), context):null;
              //             // print('dnfdkjdf'+gridcount[index]);
              //           },
              //           child: Container(
              //               padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
              //               decoration: BoxDecoration(
              //                 borderRadius: BorderRadius.circular(18),
              //                 boxShadow: [
              //                   BoxShadow(
              //                     color: Colors.grey.withOpacity(0.2),
              //                     spreadRadius: 2,
              //                     blurRadius: 13.5,
              //                     offset: const Offset(0, 3),
              //                   ),
              //                 ],
              //                 image: const DecorationImage(
              //                     image: AssetImage("assets/images/bachgroundmain.png"),
              //                     fit: BoxFit.fill
              //                 ),
              //               ),
              //               child: index == 0 || index == 1
              //                   ? Column(
              //                 mainAxisAlignment: MainAxisAlignment.center,
              //                 crossAxisAlignment: CrossAxisAlignment.center,
              //                 children: [
              //                   Text_Widget(
              //                       text: displayAmount,
              //                       fontSize: 32,
              //                       fontweight: wt800,
              //                       color: index == 0 ? blue3F9D : index == 1 ? greenC346 : Colors.black
              //                   ),
              //                   sizedBoxHT8,
              //                   Text_Widget(
              //                       text: displayCount,
              //                       fontSize: 12,
              //                       fontweight: wt500,
              //                       color: index == 2 ? Colors.red : Colors.black
              //                   ),
              //                 ],
              //               )
              //                   : Column(
              //                 crossAxisAlignment: CrossAxisAlignment.start,
              //                 children: [
              //                   Container(
              //                     padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              //                     decoration: BoxDecoration(
              //                       color: whiteEBEB,
              //                       borderRadius: BorderRadius.circular(20),
              //                     ),
              //                     child: Row(
              //                       mainAxisSize: MainAxisSize.min,
              //                       children: [
              //                         Image.asset(
              //                           headimage[index],
              //                           scale: 3.8,
              //                         ),
              //                         SizedBox(width: 5),
              //                         Text_Widget(
              //                           text: headname[index],
              //                           fontSize: 14,
              //                           fontweight: wt600,
              //                         ),
              //                       ],
              //                     ),
              //                   ),
              //                   sizedBoxHT28,
              //                   Row(
              //                     children: [
              //                       Column(
              //                         crossAxisAlignment: CrossAxisAlignment.start,
              //                         children: [
              //                           Text_Widget(
              //                               text: displayCount, // Dynamic count value
              //                               fontSize: 24,
              //                               fontweight: wt600,
              //                               color: index == 0
              //                                   ? orange770A
              //                                   : index == 1
              //                                   ? blueAFC2
              //                                   : index == 2
              //                                   ? orange770A
              //                                   : index == 3
              //                                   ? blueAFC2
              //                                   : index == 4
              //                                   ? red70000
              //                                   : index == 5
              //                                   ? blue8ED0
              //                                   : blue51C2
              //                           ),
              //                           Text_Widget(
              //                             text: "Count",
              //                             fontSize: 12,
              //                             fontweight: wt500,
              //                             color: grey5454,
              //                           ),
              //                         ],
              //                       ),
              //                       SizedBox(width: width / 16),
              //                       Column(
              //                         crossAxisAlignment: CrossAxisAlignment.start,
              //                         children: [
              //                           Row(
              //                             children: [
              //                               Text_Widget(
              //                                   text: displayAmount.replaceAll(' AED', ''), // Remove AED for this display
              //                                   fontSize: 24,
              //                                   fontweight: wt600,
              //                                   color: index == 0
              //                                       ? orange770A
              //                                       : index == 1
              //                                       ? blueAFC2
              //                                       : index == 2
              //                                       ? orange770A
              //                                       : index == 3
              //                                       ? blueAFC2
              //                                       : index == 4
              //                                       ? red70000
              //                                       : index == 5
              //                                       ? blue8ED0
              //                                       : blue51C2
              //                               ),
              //                               Text_Widget(
              //                                   text: "AED",
              //                                   fontSize: 16,
              //                                   fontweight: wt600,
              //                                   color: grey5454
              //                               ),
              //                             ],
              //                           ),
              //                           Text_Widget(
              //                             text: "Payments",
              //                             fontSize: 12,
              //                             fontweight: wt500,
              //                             color: grey5454,
              //                           ),
              //                         ],
              //                       ),
              //                     ],
              //                   ),
              //                 ],
              //               )
              //           ),
              //         );
              //       },
              //     );
              //   },
              // ),
              // GridView.builder(
              //   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              //       // childAspectRatio: 3.5,
              //       crossAxisSpacing: 14,
              //       crossAxisCount: 3,
              //       mainAxisSpacing: 14,
              //       mainAxisExtent: 140),
              //   physics: const NeverScrollableScrollPhysics(),
              //   itemCount: headname.length,
              //   shrinkWrap: true,
              //   itemBuilder: (BuildContext context, int index) {
              //     return InkWell(
              //       onTap: () {
              //         if (index == 0) {
              //           provider.showHeadCashierTotalSales();
              //         } else if (index == 1) {
              //           provider.showHeadCashierTotalReceived();
              //         } else if (index == 2) {
              //           provider.showSalesByCashScreenHC();
              //         } else if (index == 3) {
              //           provider.showSalesByCreditScreenHC();
              //         } else if (index == 4) {
              //           provider.showOfflineCouponScreenHC();
              //         } else if (index == 5) {
              //           provider.showOnlineCouponScreenHC();
              //         } else if (index == 6) {
              //           provider.showSalesByCardScreenHC();
              //         } else if (index == 7) {
              //           provider.showPenaltyScreenHC();
              //         } else if (index == 8) {
              //           provider.showCompanyAdjustmentScreenHC();
              //         } else if (index == 9) {
              //           provider.showCorporateCustomersScreenHC();
              //         } else if (index == 10) {
              //           provider.showMaintenanceChargeScreenHC();
              //         } else if (index == 11) {
              //           provider.showCouponBookSaleScreenHC();
              //         }
              //         // gridcount[index]==0?callNext(const TotalSalesAmountForHeadCashiers(), context):null;
              //         // print('dnfdkjdf'+gridcount[index]);
              //       },
              //       child: Container(
              //           padding: const EdgeInsets.symmetric(
              //               horizontal: 8, vertical: 10),
              //           decoration: BoxDecoration(
              //             borderRadius: BorderRadius.circular(18),
              //             boxShadow: [
              //               BoxShadow(
              //                 color: Colors.grey.withOpacity(0.2),
              //                 spreadRadius: 2,
              //                 blurRadius: 13.5,
              //                 offset: const Offset(0, 3),
              //               ),
              //             ],
              //             image: const DecorationImage(
              //                 image: AssetImage(
              //                   "assets/images/bachgroundmain.png",
              //                 ),
              //                 fit: BoxFit.fill),
              //           ),
              //           child: index == 0 || index == 1
              //               ? Column(
              //                   mainAxisAlignment: MainAxisAlignment.center,
              //                   crossAxisAlignment: CrossAxisAlignment.center,
              //                   children: [
              //                     Text_Widget(
              //                         text: gridname[index],
              //                         fontSize: 32,
              //                         fontweight: wt800,
              //                         color: index == 0
              //                             ? blue3F9D
              //                             : index == 1
              //                                 ? greenC346
              //                                 : Colors.black),
              //                     sizedBoxHT8,
              //                     Text_Widget(
              //                         text: gridcount[index],
              //                         fontSize: 12,
              //                         fontweight: wt500,
              //                         color: index == 2
              //                             ? Colors.red
              //                             : Colors.black),
              //                   ],
              //                 )
              //               : Column(
              //                   crossAxisAlignment: CrossAxisAlignment.start,
              //                   children: [
              //                     Container(
              //                       padding: EdgeInsets.symmetric(
              //                           horizontal: 10, vertical: 5),
              //                       decoration: BoxDecoration(
              //                         color: whiteEBEB,
              //                         borderRadius: BorderRadius.circular(20),
              //                       ),
              //                       child: Row(
              //                         mainAxisSize: MainAxisSize.min,
              //                         children: [
              //                           Image.asset(
              //                             headimage[index],
              //                             scale: 3.8,
              //                           ),
              //                           SizedBox(width: 5), // Adjust spacing
              //                           Text_Widget(
              //                             text: headname[index],
              //                             fontSize: 14,
              //                             fontweight: wt600,
              //                           ),
              //                         ],
              //                       ),
              //                     ),
              //                     sizedBoxHT28,
              //                     Row(
              //                       children: [
              //                         Column(
              //                           crossAxisAlignment:
              //                               CrossAxisAlignment.start,
              //                           children: [
              //                             Text_Widget(
              //                                 text: "20",
              //                                 fontSize: 24,
              //                                 fontweight: wt600,
              //                                 color: index == 0
              //                                     ? orange770A
              //                                     : index == 1
              //                                         ? blueAFC2
              //                                         : index == 2
              //                                             ? orange770A
              //                                             : index == 3
              //                                                 ? blueAFC2
              //                                                 : index == 4
              //                                                     ? blue51C2
              //                                                     : index == 5
              //                                                         ? green500
              //                                                         : index ==
              //                                                                 6
              //                                                             ? green71000
              //                                                             : index == 7
              //                                                                 ? red70000
              //                                                                 : index == 8
              //                                                                     ? greenC5000
              //                                                                     : index == 9
              //                                                                         ? blue8ED0
              //                                                                         : index == 10
              //                                                                             ? greenA500
              //                                                                             : index == 11
              //                                                                                 ? violet13A2
              //                                                                                 : blue51C2),
              //                             Text_Widget(
              //                               text: "Count",
              //                               fontSize: 12,
              //                               fontweight: wt500,
              //                               color: grey5454,
              //                             ),
              //                           ],
              //                         ),
              //                         SizedBox(
              //                           width: width / 16,
              //                         ),
              //                         Column(
              //                           crossAxisAlignment:
              //                               CrossAxisAlignment.start,
              //                           children: [
              //                             Row(
              //                               children: [
              //                                 Text_Widget(
              //                                     text: "170",
              //                                     fontSize: 24,
              //                                     fontweight: wt600,
              //                                     color: index == 0
              //                                         ? orange770A
              //                                         : index == 1
              //                                             ? blueAFC2
              //                                             : index == 2
              //                                                 ? orange770A
              //                                                 : index == 3
              //                                                     ? blueAFC2
              //                                                     : index == 4
              //                                                         ? blue51C2
              //                                                         : index ==
              //                                                                 5
              //                                                             ? green500
              //                                                             : index == 6
              //                                                                 ? green71000
              //                                                                 : index == 7
              //                                                                     ? red70000
              //                                                                     : index == 8
              //                                                                         ? greenC5000
              //                                                                         : index == 9
              //                                                                             ? blue8ED0
              //                                                                             : index == 10
              //                                                                                 ? greenA500
              //                                                                                 : index == 11
              //                                                                                     ? violet13A2
              //                                                                                     : blue51C2),
              //                                 Text_Widget(
              //                                     text: "AED",
              //                                     fontSize: 16,
              //                                     fontweight: wt600,
              //                                     color: grey5454),
              //                               ],
              //                             ),
              //                             Text_Widget(
              //                               text: "Payments",
              //                               fontSize: 12,
              //                               fontweight: wt500,
              //                               color: grey5454,
              //                             ),
              //                           ],
              //                         ),
              //                       ],
              //                     ),
              //                   ],
              //                 )),
              //     );
              //   },
              // ),

              sizedBoxHT12,
            ],
          ),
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
