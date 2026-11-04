import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Driver/views/salesmanAssigned/views/reportScreen/widgets/companyAdjustment.dart';
import 'package:riviere/Modules/Driver/views/salesmanAssigned/views/reportScreen/widgets/penaltyScreen.dart';
// import 'package:riviere/Modules/Driver/views/salesmanAssigned/views/reportScreen/widgets/saleByOfflineCouponScreen.dart';
import 'package:riviere/Modules/Salesman/views/salesReportScreen.dart/saleByOfflineCouponScreen.dart';
import 'package:riviere/Modules/Driver/views/salesmanAssigned/views/reportScreen/widgets/saleByOnlineCouponScreen.dart';
import 'package:riviere/Modules/Driver/views/salesmanAssigned/views/reportScreen/widgets/salesByCardScreen.dart';
import 'package:riviere/Modules/Driver/views/salesmanAssigned/views/reportScreen/widgets/salesByCashScreen.dart';
import 'package:riviere/Modules/Driver/views/salesmanAssigned/views/reportScreen/widgets/salesByCreditScreen.dart';
import 'package:riviere/Modules/Salesman/views/salesReportScreen.dart/companyAdjustment.dart';
import 'package:riviere/Modules/Salesman/views/salesReportScreen.dart/salesByCashScreen.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Constants/my_functions.dart';
import '../../../../../../Widgets/calendarTextfield_Widget.dart';
import '../../../../../../Widgets/containerWidgets/container_Widget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../Sales Executive/views/salesReportScreen/salesByCardScreen.dart';
// import '../../../../../Sales Executive/views/salesReportScreen/salesByCashScreen copy.dart';
import '../../../../../Salesman/controllers/saleReportScreenController.dart';
import '../../../../../Salesman/views/ModeOfSale/SalesmanItemsReportScreen.dart';
import '../../../../../Salesman/views/salesReportScreen.dart/corporateCustomersScreen.dart';
import '../../../../../Salesman/views/salesReportScreen.dart/coupon_book_sale_screen.dart';
import '../../../../../Salesman/views/salesReportScreen.dart/depositReturned_screen.dart';
import '../../../../../Salesman/views/salesReportScreen.dart/focMfocReportScreen.dart';
import '../../../../../Salesman/views/salesReportScreen.dart/penaltyScreen.dart';
import '../../../../../Salesman/views/salesReportScreen.dart/petBottleSalesScreen.dart';
import '../../../../../Salesman/views/salesReportScreen.dart/salesByCardScreen.dart';
import '../../../../../Salesman/views/salesReportScreen.dart/salesByCreditScreen.dart';
import '../../../../../Sales Executive/models/salesReportModelForSe.dart';
import '../../../../Provider/Driver_provider.dart';
import '../../../../Provider/saleReportScreenController_Driver.dart';

class ReportDashboardScreenForDriver extends StatelessWidget {
  String userId;
   ReportDashboardScreenForDriver({super.key,required this.userId});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<DriverProvider>(
      builder: (context55,driverPro55,child) {
        return Column(
          children: [
            Container(
              height: height / 18.3,
              width: width / 1.1,
              color: Colors.red.withOpacity(0.18),
              alignment: Alignment.center,
              child: Consumer<DriverProvider>(
                builder: (context22, reportPro, child) {
                  return  reportPro.isLoadingCreditAmount
                      ? const Text(
                    'Credit amount loading...',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w400,
                      color: Colors.black,
                    ),
                  )
                      :RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: 'Total Credit Payable: ',
                          style:GoogleFonts.poppins(
                            fontSize: font15,
                            fontWeight: wt400,
                            color: Colors.black,
                          ),
                        ),
                        TextSpan(
                          text: '${amountFormat(reportPro.totalCreditAmount)} AED',
                          style:GoogleFonts.poppins(
                              fontSize: font16,
                              fontWeight: wt700,
                              color: Colors.red
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            sizedBoxHT10,
            Consumer<SaleReportScreenProvider>(
                builder: (context22,reportPro,child) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(
                      height: height / 18.7,
                      width: width / 1.3,
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: whiteFFFF,
                      ),
                      child: TextField(
                        readOnly: true,
                        style: GoogleFonts.poppins(
                          textStyle: TextStyle(
                            fontSize: font14,
                            color: black0000,
                          ),
                        ),
                        controller: reportPro.dashboardDateCt,
                        //readOnly: true,
                        decoration: const InputDecoration(
                          focusedBorder: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          errorBorder: InputBorder.none,
                          disabledBorder: InputBorder.none,
                        ),
                      ),
                    ),
                    Container(
                      height: height / 18.7,
                      width: width / 7.7,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: whiteFFFF,
                      ),
                      child: IconButton(
                        color: black0000,
                        icon: const Icon(
                          Icons.calendar_month_outlined,
                        ),
                        onPressed: () {
                          selectDateDialogue(
                            context: context,
                            lastDate: DateTime.now(),
                            firstDate: DateTime(2015),
                            initialDate:DateTime.now() ,
                            iconColor: blue3F9D,
                            onDateSelected: (DateTime selectedDate) async {
                              DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                              DateTime endDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day, 23, 59, 59, 999);
                              reportPro.setDashboardDate(selectedDate);
                              reportPro.fetchDashboardReportForSalesman(userId,firstDate,endDate);
                            },
                          );
                        },
                      ),
                    ),
                  ],
                );
              }
            ),
            const SizedBox(
              height: 20,
            ),
            Consumer<DriverProvider>(
                builder: (context222,driverPro,child) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(
                      height: height / 28.1,
                      width: width / 2.29,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: greenF1E9,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text_Widget(text: 'Store Status : ', fontSize: font12),
                          Text_Widget(
                            text: driverPro.dailyClosingStatus,
                            fontSize: font14,
                            fontweight: wt600,
                            color: greenB315,
                          ),
                        ],
                      ),
                    ),
                    Container(
                      height: height / 28.1,
                      width: width / 2.1,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: greenF1E9,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text_Widget(text: 'Account Status : ', fontSize: font12),
                          Text_Widget(
                            text: driverPro.accountClosingStatus,
                            fontSize: font14,
                            fontweight: wt600,
                            color: greenB315,
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              }
            ),


            InkWell(
              onTap: () async {
                final pro = Provider.of<SaleReportScreenProvider>(context, listen: false);


                final now = DateTime.now();
                final startOfDay = DateTime(now.year, now.month, now.day);
                final endOfDay = startOfDay.add(const Duration(days: 1));

                showDialog(
                  context: context,
                  barrierDismissible: false,
                  builder: (_) => Center(
                    child: Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 4.5,),
                  ),
                );

                await pro.fetchSalesmanItemRows(userId, startOfDay, endOfDay);

                if (!context.mounted) return;
                Navigator.pop(context); // close loader
                callNext(SalesmanItemsReportScreen(userId: userId), context);
              },
              child: Container(
                // height:height/8.3,
                width: width/1.1,
                margin:  const EdgeInsets.only(top: 16,left: 16,right: 16,),
                padding:  const EdgeInsets.symmetric(vertical: 14,),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color:whiteFFFF,
                    boxShadow: [BoxShadow(
                      color: grey.withOpacity(0.3),
                      spreadRadius: 0.6,
                      blurRadius: 2,
                      offset: const Offset(0, 1),
                    ),]
                ),
                child:
                Column(
                  mainAxisAlignment:MainAxisAlignment.center,
                  children: [
                    Consumer<SaleReportScreenProvider>(
                        builder: (context22,reportPro,child) {
                          double finalAmount = reportPro.totalSalesAmount - reportPro.totalPenalty;
                          return Text_Widget(
                            text: "${amountFormat(finalAmount)} AED",
                            fontSize:font32,
                            fontweight: wt800,
                            color: blue3F9D,
                          );
                        }
                    ),
                    Text_Widget(text: 'Total Sales Amount',
                      fontSize:font14,
                      fontweight: wt500,
                      color: blue3F9D,
                    ),

                  ],
                ),
              ),
            ),
            Consumer<SaleReportScreenProvider>(
                builder: (context22,reportPro,child) {
                  return InkWell(
                    onTap: (){
                      DateTime day = DateTime.now();
                      DateTime parsedDate = DateFormat('dd-MM-yyyy').parse(reportPro.dashboardDateCt.text);
                      DateTime firstDate = DateTime(parsedDate.year, parsedDate.month, parsedDate.day);
                      DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                      reportPro.salesByCardDateCt.text = reportPro.dashboardDateCt.text;
                      reportPro.setSalesByCashDefault(parsedDate);
                      reportPro.paymentByCashListCollapse();
                      reportPro.fetchSalesByCashForSalesman(userId,firstDate,endDate);
                      callNext(SalesByCashScreen(userId: userId,), context);
                    },
                    child: Container_Widget(
                        backgroundColor:orangeE6D2,
                        title: 'Sales By Cash',
                        paymentData: "${amountFormat(reportPro.totalSalesByCashAmount)}AED",
                        countData: reportPro.totalSalesByCashAmountCount.toString(),
                        textColor: orange770A),
                  );
                }
            ),
            Consumer<SaleReportScreenProvider>(
                builder: (context22,reportPro,child) {
                  return InkWell(
                    onTap: (){
                      DateTime parsedDate = DateFormat('dd-MM-yyyy').parse(reportPro.dashboardDateCt.text);
                      DateTime firstDate = DateTime(parsedDate.year, parsedDate.month, parsedDate.day);
                      DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                      reportPro.setSalesByFocDefault(parsedDate);
                      reportPro.paymentByFocListCollapse();
                      reportPro.fetchSalesByFocForSalesman(userId, firstDate, endDate);
                      callNext(FocMfocReportScreen(userId: userId,), context);
                    },
                    child: Container(
                      height: 115,
                      width: width,
                      margin: const EdgeInsets.only(top: 16, left: 15, right: 15),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: whiteFFFF,
                          boxShadow: [
                            BoxShadow(
                              color: grey.withOpacity(0.3),
                              spreadRadius: 0.6,
                              blurRadius: 2,
                              offset: const Offset(0, 1),
                            ),
                          ]),
                      child: Column(
                        children: [
                          Container(
                            height: 45,
                            width: width,
                            decoration: BoxDecoration(
                              borderRadius: const BorderRadius.only(
                                  topRight: Radius.circular(15), topLeft: Radius.circular(15)),
                              color: Colors.cyan.withValues(alpha: 0.1),
                            ),
                            child: Center(
                              child: Text_Widget(
                                text: 'FOC / MFOC / PET FOC',
                                fontSize: font14,
                                fontweight: wt600,
                                color: grey5454,
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 12,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Column(
                                children: [
                                  Text_Widget(
                                    text: 'FOC',
                                    fontSize: font14,
                                    color: grey5454,
                                  ),
                                  Text_Widget(
                                    text: reportPro.totalFocBottlesCount.toString(),
                                    fontSize: font14,
                                    fontweight: wt800,
                                    color: Colors.cyan,
                                  ),
                                ],
                              ),
                              Container(
                                margin: const EdgeInsets.only(top: 10, bottom: 10),
                                width: 1,
                                height: 25,
                                color: greyB2B2,
                              ),
                              Column(
                                children: [
                                  Text_Widget(
                                    text: 'M-FOC',
                                    fontSize: font14,
                                    color: grey5454,
                                  ),
                                  Text_Widget(
                                    text: reportPro.totalMFocBottlesCount.toString(),
                                    fontSize: font14,
                                    fontweight: wt800,
                                    color: Colors.cyan,
                                  ),
                                ],
                              ),
                              Container(
                                margin: const EdgeInsets.only(top: 10, bottom: 10),
                                width: 1,
                                height: 25,
                                color: greyB2B2,
                              ),
                              Column(
                                children: [
                                  Text_Widget(
                                    text: 'PET FOC',
                                    fontSize: font14,
                                    color: grey5454,
                                  ),
                                  Text_Widget(
                                    text: reportPro.totalPetBottleFocCount.toString(),
                                    fontSize: font14,
                                    fontweight: wt800,
                                    color: Colors.cyan,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                }
            ),
            Consumer<SaleReportScreenProvider>(
                builder: (context22,reportPro,child) {
                  return InkWell(
                    onTap: (){
                      DateTime day = reportPro.selectedDashboardDate ?? DateTime.now();
                      DateTime parsedDate = DateFormat('dd-MM-yyyy').parse(reportPro.dashboardDateCt.text);
                      DateTime firstDate = DateTime(parsedDate.year, parsedDate.month, parsedDate.day);
                      DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                      reportPro.setDepositReturnDateDefault(parsedDate);
                      reportPro.paymentByDepositCollapse();
                      reportPro.fetchDepositCustomers(userId,firstDate,endDate);
                      callNext(DepositReturnedScreen(userId: userId,), context);
                    },
                    child: Container_Widget(
                        backgroundColor:greyDEDEDE,
                        title: 'Deposit Returned',
                        paymentData: "${reportPro.amountFormat(reportPro.depositReturnedAmount)}AED",
                        countData: reportPro.depositReturnedCount.toString(),
                        textColor:grey4F4F),
                  );
                }
            ),
            Consumer<SaleReportScreenProvider>(
                builder: (context,reportPro,child) {
                  return InkWell(
                    onTap:(){
                      DateTime day = reportPro.selectedDashboardDate ?? DateTime.now();
                      DateTime parsedDate = DateFormat('dd-MM-yyyy').parse(reportPro.dashboardDateCt.text);
                      DateTime firstDate = DateTime(parsedDate.year, parsedDate.month, parsedDate.day);
                      DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                      reportPro.fetchCreditCustomerReportForSalesman(userId,firstDate,endDate);
                      reportPro.setReportDate(parsedDate);
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) =>SalesByCreditScreen(userId: userId,)),);},
                    child:  Container_Widget(
                        backgroundColor: blueF1F5,
                        title: 'Sales By Credit',
                        paymentData: "${reportPro.amountFormat(reportPro.creditAmount)}AED",
                        countData: reportPro.creditCustomerCountNew.toString(),

                        textColor: blueAFC2),
                  );
                }
            ),
            Consumer<SaleReportScreenProvider>(
                builder: (context,sa,_) {
                  return InkWell(
                    onTap:(){
                      // DateTime day = DateTime.now();
                      // DateTime firstDate = DateTime(day.year, day.month, day.day);
                      // DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                      DateTime day = sa.selectedDashboardDate ?? DateTime.now();
                      sa.salesByCardDateCt.text = sa.dashboardDateCt.text;
                      DateTime parsedDate = DateFormat('dd-MM-yyyy').parse(sa.dashboardDateCt.text);
                      DateTime firstDate = DateTime(parsedDate.year, parsedDate.month, parsedDate.day);
                      DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                      // sa.setSalesByCardDefault(day);
                      // sa.paymentByCardListCollapse();
                      sa.showCouponsList = false;
                      sa.fetchCouponsData(userId,firstDate,endDate);
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => saleByOfflineCouponScreen(userId: userId,)),);},

                    child: Container_Widget(
                        backgroundColor:blueE0F4,
                        title: 'Sales By Coupon',
                        paymentData:"${sa.amountFormat(sa.totalSalesCoupon.toDouble())}AED",
                        countData: sa.totalSalesCouponCount.toString(),
                        textColor: blue51C2),
                  );
                }
            ),
            Consumer<SaleReportScreenProvider>(
                builder: (context22,reportPro,child) {
                  return InkWell(
                    onTap: (){
                      DateTime day = DateTime.now();
                      DateTime parsedDate = DateFormat('dd-MM-yyyy').parse(reportPro.dashboardDateCt.text);
                      DateTime firstDate = DateTime(parsedDate.year, parsedDate.month, parsedDate.day);
                      DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                      reportPro.setSalesByCardDefault(parsedDate);
                      reportPro.paymentByCardListCollapse();
                      reportPro.showSalesByCashProductList = false;
                      reportPro.fetchSalesByCardForSalesman(userId,firstDate,endDate);

                      callNext(SalesByCardScreenForSalesman(userId: userId,), context);
                    },
                    child: Container_Widget(
                        backgroundColor:greenF0CC,
                        title: 'Sales By Card',
                        paymentData: "${amountFormat(reportPro.totalSalesByCardAmount)}AED",
                        countData: reportPro.totalCountByCard.toString(),
                        textColor: green7100),
                  );
                }
            ),
            Consumer<SaleReportScreenProvider>(
              builder: (context23, reportPro, child) {
                return InkWell(
                  onTap: () {
                    DateTime day = reportPro.selectedDashboardDate ?? DateTime.now();
                    DateTime firstDate = DateTime(day.year, day.month, day.day);
                    DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                    reportPro.setSalesByOnlineDefault(day);
                    reportPro.paymentByOnlineListCollapse();
                    reportPro.fetchSalesByOnlineForSalesman(userId, firstDate, endDate);
                    callNext(SalesByOnlineScreenForSalesman(userId: userId), context);
                  },
                  child: Container_Widget(
                    backgroundColor: yellowF395,
                    title: 'Online Payments',
                    paymentData: "${reportPro.amountFormat(reportPro.totalSalesByOnlineAmount)}AED",
                    countData: reportPro.totalCountByOnline.toString(),
                    textColor: pink1fFA0,
                  ),
                );
              },
            ),
            Consumer<SaleReportScreenProvider>(
              builder: (context22, reportPro, child) {
                // Fetch coupon book sale data if list is empty and we have a date selected
                if (reportPro.couponBookSaleReportList.isEmpty && reportPro.totalCouponBookSaleCount > 0) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    DateTime day = reportPro.selectedDashboardDate ?? DateTime.now();
                    DateTime parsedDate = DateFormat('dd-MM-yyyy').parse(reportPro.dashboardDateCt.text);
                    DateTime firstDate = DateTime(parsedDate.year, parsedDate.month, parsedDate.day);
                    DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                    reportPro.setCouponBookSaleDefault(parsedDate);
                    reportPro.fetchCouponBookSalesData(userId, firstDate, endDate);
                  });
                }
                
                // Calculate VAT-inclusive total from coupon reports
                double totalAmountWithVat = 0.0;
                if (reportPro.couponBookSaleReportList.isNotEmpty) {
                  for (final report in reportPro.couponBookSaleReportList) {
                    // Use couponAmountBook directly if available, otherwise calculate from couponData
                    double itemAmount = report.couponAmountBook;
                    
                    if (itemAmount == 0 && report.couponData.isNotEmpty) {
                      // Fallback: calculate from couponData
                      final couponMap = Map<String, dynamic>.from(report.couponData);
                      double couponSubtotal = 0;
                      for (final entry in couponMap.entries) {
                        final couponData = Map<String, dynamic>.from(entry.value);
                        final quantity = (couponData['QUANTITY'] ?? 0).toDouble();
                        final price = (couponData['PRICE'] ?? 0).toDouble();
                        couponSubtotal += quantity * price;
                      }
                      itemAmount = couponSubtotal;
                    }
                    
                    final String taxCategory = (report.taxCategory.isEmpty ? 'INCLUDING' : report.taxCategory).toUpperCase();
                    final bool isExcluding = taxCategory == 'EXCLUDING';
                    final double vatAmount = report.vatAmount;
                    
                    if (isExcluding && itemAmount > 0 && vatAmount > 0) {
                      totalAmountWithVat += itemAmount + vatAmount;
                    } else {
                      totalAmountWithVat += itemAmount;
                    }
                  }
                }
                
                return InkWell(
                  onTap: () {
                    DateTime day = reportPro.selectedDashboardDate ?? DateTime.now();
                    DateTime parsedDate = DateFormat('dd-MM-yyyy').parse(reportPro.dashboardDateCt.text);
                    DateTime firstDate = DateTime(parsedDate.year, parsedDate.month, parsedDate.day);
                    DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                    reportPro.setCouponBookSaleDefault(parsedDate);
                    reportPro.fetchCouponBookSalesData(userId, firstDate, endDate);
                    callNext(CouponBookSaleScreen(userId: userId), context);
                  },
                  child: Container_Widget(
                      backgroundColor: Colors.blue[100]!,
                      title: 'Coupon Book Sale',
                      paymentData: "${reportPro.amountFormat(totalAmountWithVat > 0 ? totalAmountWithVat : reportPro.totalCouponBookSaleAmount)}AED",
                      countData: reportPro.totalCouponBookSaleCount.toString(),
                      textColor: Colors.blue[900]!
                  ),
                );
              },
            ),


            // InkWell(
            //   onTap:(){
            //       Navigator.push(
            //        context,
            //      MaterialPageRoute(builder: (context) =>salesByCreditScreen()),);},
            //   child: const Container_Widget(
            //       backgroundColor: blueF1F5,
            //       title: 'Sales By Credit',
            //       paymentData: '245',
            //       countData: '30',
            //       textColor: blueAFC2),
            // ),
            // InkWell(
            //   onTap:(){
            //     Navigator.push(
            //       context,
            //       MaterialPageRoute(builder: (context) =>saleByOfflineCouponScreen()),);},
            //
            //   child: const Container_Widget(
            //       backgroundColor:blueE0F4,
            //       title: 'Sale By Offline Coupon',
            //       paymentData: '170',
            //       countData: '20',
            //       textColor: blue51C2),
            // ),
            // InkWell(
            //   onTap:(){
            //     Navigator.push(
            //       context,
            //       MaterialPageRoute(builder: (context) =>saleByOnlineCouponScreen()),);},
            //   child: const Container_Widget(
            //       backgroundColor:yellowFFC1,
            //       title: 'Sale by Online coupon',
            //       paymentData: '340',
            //       countData: '40',
            //       textColor: yellowB500),
            // ),
            Consumer<SaleReportScreenProvider>(
                builder: (context22,reportPro,child) {
                  return InkWell(
                    onTap:(){
                      DateTime day = DateTime.now();
                      DateTime parsedDate = DateFormat('dd-MM-yyyy').parse(reportPro.dashboardDateCt.text);
                      DateTime firstDate = DateTime(parsedDate.year, parsedDate.month, parsedDate.day);
                      DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                      reportPro.setSalesCorporateDateDefault(parsedDate);
                      reportPro.paymentCorporateCollapse();
                      reportPro.fetchCorporateReportForSalesman(userId,firstDate,endDate);
                      callNext(CorporateCustomersScreenSM(userId: userId,), context);
                    },
                    child: Consumer<SaleReportScreenProvider>(
                        builder: (context22,reportPro,child) {
                          return Container_Widget(
                              backgroundColor:violetCCF0,
                              title: 'Corporate Customers',
                              paymentData:"${amountFormat(reportPro.totalSalesByCorporateCustomers)}AED",
                              countData: reportPro.totalSalesByCorporateCustomersCount.toString(),
                              textColor: violet2E9E);
                        }
                    ),
                  );
                }
            ),
            // InkWell(
            //   onTap:(){
            //     Navigator.push(
            //       context,
            //       MaterialPageRoute(builder: (context) =>const MaintenanceChargeScreen()),);},
            //   child: const Container_Widget(
            //       backgroundColor:greenf8c9,
            //       title: 'Maintenance Charge',
            //       paymentData: '170 AED',
            //       countData: '20',
            //       textColor: greenA500),
            // ),
            // InkWell(
            //   onTap:(){
            //     Navigator.push(
            //       context,
            //       MaterialPageRoute(builder: (context) => const CouponBookSaleScreen()),);},
            //   child: const Container_Widget(
            //       backgroundColor:violetC9F8,
            //       title: 'Coupon Book Sale',
            //       paymentData: '200 AED',
            //       countData: '3',
            //       textColor: violet13A2),
            // ),
            // InkWell(
            //   onTap:(){
            //     Navigator.push(
            //       context,
            //       MaterialPageRoute(builder: (context) =>DigitalCouponSaleDetailsScreen()),);},
            //   child: const Container_Widget(
            //       backgroundColor:Color(0xffC9E9F8),
            //       title: 'Digital Coupon Sale',
            //       paymentData: '200 AED',
            //       countData: '40',
            //       textColor: Color(0xff0078B1)),
            // ),
            // const SizedBox(height: 16,),
            // SizedBox(
            //   width: width/1.11,
            //   child: Row(
            //     children: [
            //       Expanded(
            //         child: Container(
            //           margin: const EdgeInsets.only(right: 10),
            //           height: 1,
            //           color: greyB2B2,
            //         ),
            //       ),
            //       Text_Widget(text: 'Cash Payments',
            //         fontSize: font14,
            //         fontweight: wt600,
            //         color: black0000,),
            //       Expanded(
            //         child: Container(
            //           margin: const EdgeInsets.only(left: 10),
            //           height: 1,
            //           color: greyB2B2,
            //         ),
            //       ),
            //
            //     ],
            //   ),
            // ),
            // InkWell(
            //   onTap:(){
            //     Navigator.push(
            //       context,
            //       MaterialPageRoute(builder: (context) =>SalesByCashScreen()),);},
            //   child: const Container_Widget(
            //       backgroundColor:orangeE6D2,
            //       title: 'Sales By Cash',
            //       paymentData: '1,360',
            //       countData: '160',
            //       textColor: orange770A),
            // ),
            Consumer<SaleReportScreenProvider>(
                builder: (context22,reportPro,child) {
                  return InkWell(
                    onTap:(){
                      DateTime day = DateTime.now();
                      DateTime parsedDate = DateFormat('dd-MM-yyyy').parse(reportPro.dashboardDateCt.text);
                      DateTime firstDate = DateTime(parsedDate.year, parsedDate.month, parsedDate.day);
                      DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                      reportPro.paymentPenaltyCollapse();
                      reportPro.setSalesPenaltyDateDefault(parsedDate);
                      reportPro.fetchPenaltyReportForSalesman(userId,firstDate,endDate);
                      callNext(PenaltyScreen(userId:userId,), context);
                    },
                    child: Consumer<SaleReportScreenProvider>(
                        builder: (context22,reportPro,child) {
                          return Container_Widget(
                              backgroundColor:redFCFCF,
                              title: 'Bottle Loss',
                              // paymentData: '+85 AED',
                              paymentData: "${amountFormat(reportPro.totalPenalty)}AED",
                              countData: reportPro.totalPenaltyCount.toString(),
                              textColor: redF0000);
                        }
                    ),
                  );
                }
            ),
            Consumer<SaleReportScreenProvider>(
                builder: (context22,reportPro,child) {
                  return InkWell(
                      onTap:(){
                        DateTime day = reportPro.selectedDashboardDate ?? DateTime.now();
                        DateTime firstDate = DateTime(day.year, day.month, day.day);
                        DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                        reportPro.paymentByPetBottleListCollapse();
                        reportPro.fetchPetBottleSalesForSalesman(userId,firstDate,endDate);
                        callNext(PetBottleSalesScreen(userId: userId,), context);
                      },
                      child: Container_Widget(
                          backgroundColor: const Color(0xffE0F2F1), // Light teal
                          title: 'Pet Bottle Sale',
                          paymentData:"${reportPro.amountFormat(reportPro.totalPetBottleAmount)}AED",
                          countData: reportPro.totalPetBottleCount.toString(),
                          textColor: const Color(0xff004D40))); // Dark teal
                }
            ),
            // InkWell(
            //   onTap:(){
            //     Navigator.push(
            //       context,
            //       MaterialPageRoute(builder: (context) => CompanyAdjustmentScreen()),);},
            //   child: const Container_Widget(
            //       backgroundColor:greenFF95,
            //       title: 'Company Adjustment',
            //       paymentData: '-85 AED',
            //       countData: '10',
            //       textColor: greenC500),
            // ),

            /// shortage and excess
          sizedBoxHT10,
            driverPro55.shortageItemsForReport.isEmpty?
            SizedBox.shrink():
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      spreadRadius: 1,
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // Header Section
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.red.withOpacity(0.17),
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(12),
                          topRight: Radius.circular(12),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Shortage",
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: driverPro55.shortageStatus == 'APPROVED' ? Colors.green : Colors.orange,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Text(
                              driverPro55.shortageStatus,
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.white,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Table Header
                    if (driverPro55.shortageItemsForReport.isNotEmpty)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          border: Border(
                            bottom: BorderSide(color: Colors.grey[300]!, width: 1),
                          ),
                        ),
                        child: const Row(
                          children: [
                            Expanded(
                              flex: 3,
                              child: Text(
                                "Product",
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 2,
                              child: Text(
                                "Quantity",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 2,
                              child: Text(
                                "Amount",
                                textAlign: TextAlign.end,
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                    // Data Rows
                    if (driverPro55.shortageItemsForReport.isEmpty)
                      Container(
                        padding: const EdgeInsets.all(20),
                        child: const Text(
                          "No shortage items",
                          style: TextStyle(
                            color: Colors.grey,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      )
                    else
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: driverPro55.shortageItemsForReport.length,
                        itemBuilder: (context, index) {
                          final item = driverPro55.shortageItemsForReport[index];
                          final amount = (item['price'] ?? 0.0) * (item['count'] ?? 0);
                          final isLastItem = index == driverPro55.shortageItemsForReport.length - 1;

                          return Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            decoration: BoxDecoration(
                              border: !isLastItem
                                  ? Border(bottom: BorderSide(color: Colors.grey[200]!, width: 1))
                                  : null,
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: Text(
                                    item['name'] ?? "",
                                    style: const TextStyle(
                                      color: Colors.red,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  flex: 2,
                                  child: Text(
                                    "${item['count'] ?? 0}",
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      color: Colors.red,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  flex: 2,
                                  child: Text(
                                    "${amount.toString()}",
                                    textAlign: TextAlign.end,
                                    style: const TextStyle(
                                      color: Colors.red,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    if (driverPro55.shortageRemarks.isNotEmpty)
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border(
                            top: BorderSide(color: Colors.grey[300]!, width: 1),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Reason",
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 8),
                            ...driverPro55.shortageRemarks.map((remark) => Padding(
                              padding: const EdgeInsets.only(bottom: 6),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "• ",
                                    style: TextStyle(
                                      color: Colors.black54,
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      remark,
                                      style: const TextStyle(
                                        color: Colors.black,
                                        fontSize: 15,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            )).toList(),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            driverPro55.excessItemsForReport.isEmpty?
            SizedBox.shrink():
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      spreadRadius: 1,
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // Header Section
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.green.withOpacity(0.17),
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(12),
                          topRight: Radius.circular(12),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Excess",
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Table Header
                    if (driverPro55.excessItemsForReport.isNotEmpty)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          border: Border(
                            bottom: BorderSide(color: Colors.grey[300]!, width: 1),
                          ),
                        ),
                        child: const Row(
                          children: [
                            Expanded(
                              flex: 3,
                              child: Text(
                                "Product",
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 2,
                              child: Text(
                                "Quantity",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 2,
                              child: Text(
                                "Amount",
                                textAlign: TextAlign.end,
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                    // Data Rows
                    if (driverPro55.excessItemsForReport.isEmpty)
                      Container(
                        padding: const EdgeInsets.all(20),
                        child: const Text(
                          "No excess items",
                          style: TextStyle(
                            color: Colors.grey,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      )
                    else
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: driverPro55.excessItemsForReport.length,
                        itemBuilder: (context, index) {
                          final item = driverPro55.excessItemsForReport[index];
                          final amount = (item['price'] ?? 0.0) * (item['count'] ?? 0);
                          final isLastItem = index == driverPro55.excessItemsForReport.length - 1;

                          return Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            decoration: BoxDecoration(
                              border: !isLastItem
                                  ? Border(bottom: BorderSide(color: Colors.grey[200]!, width: 1))
                                  : null,
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: Text(
                                    item['name'] ?? "",
                                    style: const TextStyle(
                                      color: Colors.green,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  flex: 2,
                                  child: Text(
                                    "${item['count'] ?? 0}",
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      color: Colors.green,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  flex: 2,
                                  child: Text(
                                    "${amount.toString()}",
                                    textAlign: TextAlign.end,
                                    style: const TextStyle(
                                      color: Colors.green,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    if (driverPro55.excessRemarks.isNotEmpty)
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border(
                            top: BorderSide(color: Colors.grey[300]!, width: 1),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Reason",
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 8),
                            ...driverPro55.excessRemarks.map((remark) => Padding(
                              padding: const EdgeInsets.only(bottom: 6),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "• ",
                                    style: TextStyle(
                                      color: Colors.black54,
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      remark,
                                      style: const TextStyle(
                                        color: Colors.black,
                                        fontSize: 15,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            )).toList(),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),



            Container(
              height:height/18.3,
              width: width/1.1,
              color: blueF3FF,
              margin: const EdgeInsets.all(17),
              alignment: Alignment.center,
              child: Consumer<SaleReportScreenProvider>(
                  builder: (context22,reportPro,child) {
                    return Text_Widget(
                      // text: 'Total Cash Payable ${reportPro.adjustedPayableAmount -(reportPro.depositReturnedAmount.abs())} AED ',
                      text: 'Total Cash Payable ${amountFormat(
                          (reportPro.adjustedPayableAmount.toDouble() -
                              reportPro.depositReturnedAmount.abs().toDouble())
                      )} AED',

                      fontSize:font14,
                      fontweight: wt700,
                      color: blue3F9D,
                    );
                  }
              ),

            ),
            const SizedBox(
              height: 22,
            ),
          ],
        );
      }
    );
  }
}
