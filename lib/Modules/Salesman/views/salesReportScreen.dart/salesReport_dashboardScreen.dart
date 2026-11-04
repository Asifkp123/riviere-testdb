import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Salesman/views/salesReportScreen.dart/penaltyScreen.dart';
import 'package:riviere/Modules/Salesman/views/salesReportScreen.dart/saleByOfflineCouponScreen.dart';
import 'package:riviere/Modules/Salesman/views/salesReportScreen.dart/saleByOnlineCouponScreen.dart';
import 'package:riviere/Modules/Salesman/views/salesReportScreen.dart/salesByCardScreen.dart';
import 'package:riviere/Modules/Salesman/views/salesReportScreen.dart/salesByCashScreen.dart';
import 'package:riviere/Modules/Salesman/views/salesReportScreen.dart/salesByCreditScreen.dart';
import 'package:riviere/Modules/Salesman/views/salesReportScreen.dart/focMfocReportScreen.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/calendarTextfield_Widget.dart';
import '../../../../Widgets/containerWidgets/container_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Sales Executive/models/salesReportModelForSe.dart';
import '../../controllers/saleReportScreenController.dart';
import '../../controllers/salesManProvider.dart';
import '../../controllers/salesmanHomeScreenController.dart';
import '../ModeOfSale/SalesmanItemsReportScreen.dart';
import '../homeScreen/widgets/DigitalCouponSaleDetailsScreen.dart';
import 'companyAdjustment.dart';
import 'corporateCustomersScreen.dart';
import 'coupon_book_sale_screen.dart';
import 'depositReturned_screen.dart';
import 'maintenance_charge_screen.dart';
import 'petBottleSalesScreen.dart';

class salesReport_dashboardScreen extends StatelessWidget {
  String route,userId,fromWhere;
   salesReport_dashboardScreen({super.key,required this.route,required this.userId,required this.fromWhere});

  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Column(
      children: [

        Container(
          height: height / 18.3,
          width: width / 1.1,
          color: Colors.red.withOpacity(0.18),
          alignment: Alignment.center,
          child: Consumer<SalesManProvider>(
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
                      style: GoogleFonts.poppins(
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
        fromWhere != "SALES_MANAGER" ?
        Padding(
          padding: const EdgeInsets.symmetric(horizontal:15),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
             Expanded(
                flex: 1,
                    child: Container(
                                  height:height/17.5,
                                  // width: width/2.2,
                                  padding: const EdgeInsets.symmetric(horizontal: 12),
                                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color:whiteFFFF,
                                  ),
                                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text_Widget(text: 'Route No :',
                          fontSize: font13,
                      fontweight: wt600,
                       color: blue3F9D,),
                      Text_Widget(text:route, fontSize: font12,
                        fontweight: wt600,
                      color: blue3F9D,)
                    ],
                                  ),
                                ),
                  ),
              const SizedBox(width: 10,),
              Consumer<SaleReportScreenProvider>(
                  builder: (context23,reportPro,child) {
                  return Expanded(
                    flex: 1,
                    child: InkWell(
                      onTap: (){
                        selectDateDialogue(
                          context: context,
                          lastDate: DateTime.now(),
                          firstDate: DateTime(2015),
                          initialDate:DateTime.now() ,
                          iconColor: blue3F9D,
                          onDateSelected: (DateTime selectedDate) async {

                            DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                            DateTime endDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day, 23, 59, 59, 999);
                            reportPro.setSelectedDashboardDate(selectedDate);
                            reportPro.setDashboardDate(selectedDate);
                            reportPro.fetchDashboardReportForSalesman(userId,firstDate,endDate);


                          },
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.only(left: 12,top: 3),
                        height:height/17.5,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color:whiteFFFF,
                        ),

                        child:Row(
                          mainAxisAlignment:MainAxisAlignment.center,
                          children: [
                            Text_Widget(text:reportPro.dashboardDateCt.text.isNotEmpty?reportPro.dashboardDateCt.text:"From Date", fontSize: font13),
                            const SizedBox(width: 7,),
                            const Icon(Icons.calendar_month_outlined,color: violet3F9D,)
                          ],
                        ),

                      ),
                    ),
                  );
                }
              ),

            ],
          ),
        ):
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Consumer<SaleReportScreenProvider>(
                builder: (context23,reportPro,child) {
                return Expanded(
                  flex: 1,
                  child: InkWell(
                    onTap: (){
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
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 15),
                      padding: const EdgeInsets.only(left: 15,top: 3,right: 10),
                      height:height/17.5,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color:whiteFFFF,
                      ),

                      child:Row(
                        mainAxisAlignment:MainAxisAlignment.spaceBetween,
                        children: [
                          Text_Widget(text:reportPro.dashboardDateCt.text.isNotEmpty?reportPro.dashboardDateCt.text:"From Date", fontSize: font13),
                          const SizedBox(width: 7,),
                          const Icon(Icons.calendar_month_outlined,color: violet3F9D,)
                        ],
                      ),

                    ),
                  ),
                );
              }
            ),

          ],
        ),


        Row(
          children: [
            Expanded(
              child: InkWell(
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
                  // width: width/1.1,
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
                          double finalAmount = reportPro.totalSalesAmount;
                          // double finalAmount = reportPro.totalSalesAmount - reportPro.totalPenalty;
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
            ),

          ],
        ),
        Consumer<SaleReportScreenProvider>(
            builder: (context22,reportPro,child) {
              return InkWell(
                onTap: (){
                  DateTime day = reportPro.selectedDashboardDate ?? DateTime.now();
                  DateTime firstDate = DateTime(day.year, day.month, day.day);
                  DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                  reportPro.setDepositReturnDateDefault(day);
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
            builder: (context22,reportPro,child) {
              return InkWell(
                onTap: (){
                  DateTime day = reportPro.selectedDashboardDate ?? DateTime.now();
                  DateTime firstDate = DateTime(day.year, day.month, day.day);
                  DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                  reportPro.setSalesByFocDefault(day);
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
                  DateTime firstDate = DateTime(day.year, day.month, day.day);
                  DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));

                  // DateTime day = DateTime.now();
                  // DateTime firstDate = DateTime(day.year, day.month, day.day);
                  // DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                  reportPro.showSalesByCashProductList = false;
                  reportPro.setSalesByCashDefault(day);
                  reportPro.paymentByCashListCollapse();
                  reportPro.fetchSalesByCashForSalesman(userId,firstDate,endDate);
                  callNext(SalesByCashScreen(userId: userId,), context);
                },
                child: Container_Widget(
                    backgroundColor:orangeE6D2,
                    title: 'Sales By Cash',
                    paymentData: "${reportPro.amountFormat(reportPro.totalSalesByCashAmount)}AED",
                    countData: reportPro.totalSalesByCashAmountCount.toString(),
                    textColor: orange770A),
              );
            }
        ),
        Consumer<SaleReportScreenProvider>(
            builder: (context22,reportPro,child) {
            return InkWell(
              onTap: (){
                // DateTime day = DateTime.now();
                // DateTime firstDate = DateTime(day.year, day.month, day.day);
                // DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                DateTime day = reportPro.selectedDashboardDate ?? DateTime.now();
                DateTime firstDate = DateTime(day.year, day.month, day.day);
                DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                reportPro.showSalesByCashProductList = false;
                reportPro.setSalesByCardDefault(day);
                reportPro.paymentByCardListCollapse();
               reportPro.fetchSalesByCardForSalesman(userId,firstDate,endDate);
                callNext(SalesByCardScreenForSalesman(userId: userId,), context);
              },
              child: Container_Widget(
                backgroundColor:greenF0CC,
                title: 'Sales By Card',
                paymentData: "${reportPro.amountFormat(reportPro.totalSalesByCardAmount)}AED",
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
          builder: (context,reportPro,child) {
            return InkWell(
              onTap:(){
                DateTime day = reportPro.selectedDashboardDate ?? DateTime.now();
                DateTime firstDate = DateTime(day.year, day.month, day.day);
                DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                reportPro.fetchCreditCustomerReportForSalesman(userId,firstDate,endDate);
                reportPro.setReportDate(day);
                  Navigator.push(
                   context,
                 MaterialPageRoute(builder: (context) =>SalesByCreditScreen(userId: userId,)),);},
              child:  Container_Widget(
                  backgroundColor: blueF1F5,
                  title: 'Sales By Credit',
                  paymentData: "${reportPro.amountFormat(reportPro.creditAmount  )}AED",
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
                DateTime firstDate = DateTime(day.year, day.month, day.day);
                DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                // sa.setSalesByCardDefault(day);
                // sa.paymentByCardListCollapse();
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
          builder: (context22, reportPro, child) {
            // Fetch coupon book sale data if list is empty and we have a date selected
            if (reportPro.couponBookSaleReportList.isEmpty && reportPro.totalCouponBookSaleCount > 0) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                DateTime day = reportPro.selectedDashboardDate ?? DateTime.now();
                DateTime firstDate = DateTime(day.year, day.month, day.day);
                DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                reportPro.setCouponBookSaleDefault(day);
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
                DateTime firstDate = DateTime(day.year, day.month, day.day);
                DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                reportPro.setCouponBookSaleDefault(day);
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
                  // DateTime day = DateTime.now();
                  // DateTime firstDate = DateTime(day.year, day.month, day.day);
                  // DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                  DateTime day = reportPro.selectedDashboardDate ?? DateTime.now();
                  DateTime firstDate = DateTime(day.year, day.month, day.day);
                  DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                  reportPro.setSalesCorporateDateDefault(day);
                  reportPro.paymentCorporateCollapse();
                  reportPro.fetchCorporateReportForSalesman(userId,firstDate,endDate);
             callNext(CorporateCustomersScreenSM(userId: userId,), context);
                },
              child: Consumer<SaleReportScreenProvider>(
                  builder: (context22,reportPro,child) {
                    return Container_Widget(
                      backgroundColor:violetCCF0,
                      title: 'Corporate Customers',
                      paymentData:"${reportPro.amountFormat(reportPro.totalSalesByCorporateCustomers)}AED",
                      countData: reportPro.totalSalesByCorporateCustomersCount.toString(),
                      textColor: violet2E9E);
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
        // const SizedBox(height: 10,),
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
        //     // Navigator.push(
        //     //   context,
        //     //   MaterialPageRoute(builder: (context) =>SalesByCashScreen()),);
        //     },
        //   child: const Container_Widget(
        //       backgroundColor:orangeE6D2,
        //       title: 'Sales By Credit',
        //       paymentData: '1,360',
        //       countData: '160',
        //       textColor: orange770A),
        // ),
        Consumer<SaleReportScreenProvider>(
            builder: (context22,reportPro,child) {
            return InkWell(
              onTap:(){
                // DateTime day = DateTime.now();
                // DateTime firstDate = DateTime(day.year, day.month, day.day);
                // DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                DateTime day = reportPro.selectedDashboardDate ?? DateTime.now();
                DateTime firstDate = DateTime(day.year, day.month, day.day);
                DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                reportPro.paymentPenaltyCollapse();
                reportPro.setSalesPenaltyDateDefault(day);
                reportPro.fetchPenaltyReportForSalesman(userId,firstDate,endDate);
              callNext(PenaltyScreen(userId:userId,), context);
                },
              child: Consumer<SaleReportScreenProvider>(
                  builder: (context22,reportPro,child) {
                    return Container_Widget(
                      backgroundColor:redFCFCF,
                      title: 'Penalty',
                      // paymentData: '+85 AED',
                      paymentData:  "${reportPro.amountFormat(reportPro.totalPenalty)}AED",
                      countData: reportPro.totalPenaltyCount.toString(),
                      textColor: redF0000);
                }
              ),
            );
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

        Container(
          height:height/18.3,
          width: width/1.1,
          color: blueF3FF,
          margin: const EdgeInsets.all(17),
          alignment: Alignment.center,
          child: Consumer<SaleReportScreenProvider>(
              builder: (context22,reportPro,child) {
                /// bottle loss card or cash
                return Text_Widget(
                  text: 'Total Cash Payable '
                  '${reportPro.amountFormat(reportPro.totalSalesByCashAmount
                    // + reportPro.totalPenalty
                    - (reportPro.depositReturnedAmount.abs())
                    // - (reportPro.depositReturnedAmount)
                  )
                  } AED ',
                fontSize:font14,
                fontweight: wt700,
                color: blue3F9D,
              );
            }
          ),

        ),
        const SizedBox(height: 22,),

      ],

    );
  }}

