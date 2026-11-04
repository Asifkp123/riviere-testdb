import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/views/salesReportScreen/corporateCustomersScreen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/salesReportScreen/saleByOfflineCouponScreen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/salesReportScreen/saleByOnlineCouponScreen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/salesReportScreen/salesByCardScreen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/salesReportScreen/salesByCashScreen%20copy.dart';
import 'package:riviere/Modules/Sales%20Executive/views/salesReportScreen/petBottleSalesScreen_ForSe.dart';

import 'package:riviere/Widgets/containerWidgets/container_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/containerWidgets/dashBoardDatePicker.dart';
import '../../../Salesman/controllers/saleReportScreenController.dart';
import '../../../Salesman/views/ModeOfSale/SalesmanItemsReportScreen.dart';
import '../../../Salesman/views/salesReportScreen.dart/corporateCustomersScreen.dart';
import '../../../Salesman/views/salesReportScreen.dart/coupon_book_sale_screen.dart';
import '../../../Salesman/views/salesReportScreen.dart/creditCustomerDetailed_screen.dart';
import '../../../Salesman/views/salesReportScreen.dart/focMfocReportScreen.dart';
import '../../../Salesman/views/salesReportScreen.dart/penaltyScreen.dart';
import '../../../Sales Executive/models/salesReportModelForSe.dart';
import '../../../Salesman/views/salesReportScreen.dart/salesByCardScreen.dart';
import '../../controller/salesExecutiveHomeScreenProvider.dart';
import '../../coupon_book_for_executive.dart';

class ReportDashboard_Screen extends StatelessWidget {
  String userId, regionId;
  ReportDashboard_Screen(
      {super.key, required this.userId, required this.regionId});

  @override
  Widget build(BuildContext context) {
    print('userId in dashbosdsdsdsdard: ${userId}');
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Column(
      children: [
        Container(
          height: height / 18.3,
          width: width / 1.1,
          color: Colors.red.withOpacity(0.18),
          alignment: Alignment.center,
          child: Consumer<SalesExecutiveHomeScreenProvider>(
            builder: (context22, reportPro, child) {
              return reportPro.isLoadingCreditAmount
                  ? const Text(
                      'Credit amount loading...',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        color: Colors.black,
                      ),
                    )
                  : RichText(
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
                            text:
                                '${amountFormat(reportPro.totalCreditAmount - reportPro.totalCreditPaidAmount)} AED',
                            style: GoogleFonts.poppins(
                                fontSize: font16,
                                fontWeight: wt700,
                                color: Colors.red),
                          ),
                        ],
                      ),
                    );
            },
          ),
        ),

        sizedBoxHT10,
        Consumer<SalesExecutiveHomeScreenProvider>(
            builder: (context45, saleExHomePro, child) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: Container(
                    width: width / 1.3,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: whiteFFFF,
                    ),
                    child: TextFormField(
                      controller: saleExHomePro.datePickerDashBoardController,
                      keyboardType: const TextInputType.numberWithOptions(),
                      style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                          fontSize: font14,
                          color: black0000,
                        ),
                      ),
                      readOnly: true,
                      decoration: InputDecoration(
                        hintText:
                            DateFormat('dd-MM-yyyy').format(DateTime.now()),
                        contentPadding: const EdgeInsets.only(left: 10),
                        focusedBorder: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        errorBorder: InputBorder.none,
                        disabledBorder: InputBorder.none,
                      ),
                    ),
                  ),
                ),
                sizedBoxWT10,
                Consumer2<SalesExecutiveHomeScreenProvider,
                        SalesExecutiveProvider>(
                    builder: (context58, salesEXHomePro, salesExPro, child) {
                  return Container(
                    height: 50,
                    width: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: whiteFFFF,
                    ),
                    child: IconButton(
                      color: black0000,
                      icon: const Icon(Icons.calendar_month_outlined,
                          color: Colors.black),
                      onPressed: () async {
                        // saleExHomePro.toggleDashBoardContainerVisibility(true);
                        DateTime? pickedDate = await showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime(2000),
                          lastDate: DateTime.now(),
                          builder: (context, child) {
                            return Theme(
                              data: Theme.of(context).copyWith(
                                  colorScheme:
                                      ColorScheme.light(primary: blue3F9D)),
                              child: child!,
                            );
                          },
                        );
                        if (pickedDate != null) {
                          salesEXHomePro.updateDate(pickedDate);
                          salesEXHomePro.datePickerDashBoardController.text =
                              DateFormat('dd-MM-yyyy').format(pickedDate);
                          DateTime firstDate = DateTime(pickedDate.year,
                              pickedDate.month, pickedDate.day);
                          DateTime endDate = firstDate.add(const Duration(
                              hours: 23, seconds: 59, minutes: 59));
                          salesExPro.fetchSalesReportForSalesExecutive(
                              userId, firstDate, endDate);
                          salesExPro.checkAccountStatus(
                              userId, firstDate, endDate);
                          salesExPro.fetchDailyClosingStatus(
                            regionID: regionId,
                            id: userId,
                            startOfDay: firstDate,
                            endOfDay: endDate,
                          );
                          Provider.of<SaleReportScreenProvider>(context, listen: false)
                              .fetchPetBottleSalesForSalesman(userId, firstDate, endDate);
                          Provider.of<SaleReportScreenProvider>(context, listen: false)
                              .fetchSalesByFocForSalesman(userId, firstDate, endDate);
                        }
                      },
                    ),
                  );
                }),
              ],
            ),
          );
        }),
        // sizedBoxHT5,
        // Consumer<SalesExecutiveHomeScreenProvider>(
        //     builder: (context45, saleExHomePro, child) {
        //   return saleExHomePro.isDashBoardContainerVisible
        //       ? DashBoardContainerDatePicker(
        //           userId: userId,
        //         )
        //       : const SizedBox.shrink();
        // }),
        sizedBoxHT5,
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 7),
                  height: 30,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: greenF1E9,
                  ),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Row(
                      children: [
                        const Text_Widget(
                          text: 'Store Status : ',
                          fontSize: 12,
                        ),
                        Consumer<SalesExecutiveProvider>(
                          builder: (context33, salesEx, child) {
                            return Text_Widget(
                              text: salesEx.dailyClosingStatus,
                              color: Colors.black,
                              fontSize: 13,
                              fontweight: wt600,
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 7),
              Flexible(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  height: 30,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: greenF1E9,
                  ),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Row(
                      children: [
                        const Text_Widget(
                          text: 'Account Status : ',
                          fontSize: 12,
                        ),
                        Consumer<SalesExecutiveProvider>(
                          builder: (context33, salesEx, child) {
                            return Text_Widget(
                              text: salesEx.accountStatus,
                              fontSize: 13,
                              fontweight: wt600,
                              color: salesEx.accountStatus == "Closed"
                                  ? greenB315
                                  : Colors.black,
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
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
            // height: 100,
            width: width,
            margin: const EdgeInsets.only(top: 10, left: 15, right: 15),
            padding: const EdgeInsets.symmetric(vertical: 14),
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
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Consumer<SalesExecutiveProvider>(
                    builder: (context58, salesExPro, child) {
                  return Text_Widget(
                    text:
                        '${salesExPro.amountFormat(salesExPro.totalSalesAmount)} AED',
                    fontSize: font32,
                    fontweight: wt800,
                    color: blue3F9D,
                  );
                }),
                Text_Widget(
                  text: 'Total Sales Amount',
                  fontSize: font14,
                  fontweight: wt500,
                  color: blue3F9D,
                ),
              ],
            ),
          ),
        ),
        Consumer2<SalesExecutiveProvider,SalesExecutiveHomeScreenProvider>(
            builder: (context23, saleExPro,salesEXHomePro, child) {
          return InkWell(
            onTap: () {
              DateTime day = DateTime.now();
              DateTime parsedDate = DateFormat('dd-MM-yyyy').parse(salesEXHomePro.datePickerDashBoardController.text);
              DateTime firstDate = DateTime(parsedDate.year, parsedDate.month, parsedDate.day);
              DateTime endDate = firstDate
                  .add(const Duration(hours: 23, seconds: 59, minutes: 59));
              saleExPro.showSalesByCashOrCardProductList = false;
              saleExPro.fetchSalesByCashOrCard(
                  userId, "CARD", firstDate, endDate);
              callNext(
                  salesByCardScreen(
                    userId: userId,
                  ),
                  context);
            },
            child: Consumer<SalesExecutiveProvider>(
                builder: (context58, salesExPro, child) {
              return Container_Widget(
                  backgroundColor: greenF0CC,
                  title: 'Sales By Card',
                  paymentData:
                      '${salesExPro.amountFormat(salesExPro.totalSalesByCardAmount)} AED',
                  countData: salesExPro.totalCountByCard.toString(),
                  textColor: green7100);
            }),
          );
        }),
        Consumer2<SalesExecutiveProvider,SalesExecutiveHomeScreenProvider>(
          builder: (context23, saleExPro,salesEXHomePro, child) {
            return InkWell(
              onTap: () {
                print('Online Payments tapped');
                DateTime day = DateTime.now();
                DateTime parsedDate = DateFormat('dd-MM-yyyy').parse(salesEXHomePro.datePickerDashBoardController.text);
                DateTime firstDate = DateTime(parsedDate.year, parsedDate.month, parsedDate.day);
                DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                saleExPro.salesByOnlineDateCt.text = DateFormat('dd-MM-yyyy').format(parsedDate);
                print('Online Payments tapped1222222222222');
                saleExPro.fetchSalesByOnlineForSalesman(userId, firstDate, endDate);
                print('Online Payments tapped1222222222222');
                callNext(SalesByOnlineScreenForExecutive(userId: userId), context);
              },
              child: Container_Widget(
                backgroundColor: yellowF395,
                title: 'Online Payments',
                paymentData: "${saleExPro.amountFormat(saleExPro.totalSalesByOnlineAmount)}AED",
                countData: saleExPro.totalCountByOnline.toString(),
                textColor: pink1fFA0,
              ),
            );
          },
        ),
        Consumer2<SaleReportScreenProvider, SalesExecutiveHomeScreenProvider>(
            builder: (context22, reportPro, salesEXHomePro, child) {
              return InkWell(
                onTap: () {
                  DateTime day;
                  if (salesEXHomePro.datePickerDashBoardController.text.isNotEmpty) {
                    try {
                      day = DateFormat('dd-MM-yyyy')
                          .parse(salesEXHomePro.datePickerDashBoardController.text);
                    } catch (e) {
                      day = reportPro.selectedDashboardDate ?? DateTime.now();
                    }
                  } else {
                    day = reportPro.selectedDashboardDate ?? DateTime.now();
                  }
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
        InkWell(
          onTap: () {
            SalesExecutiveProvider saleExPro =
                Provider.of<SalesExecutiveProvider>(context, listen: false);
            SalesExecutiveHomeScreenProvider salesEXHomePro =
                Provider.of<SalesExecutiveHomeScreenProvider>(context, listen: false);
            DateTime day = DateTime.now();
            DateTime parsedDate = DateFormat('dd-MM-yyyy').parse(salesEXHomePro.datePickerDashBoardController.text);
            DateTime firstDate = DateTime(parsedDate.year, parsedDate.month, parsedDate.day);
            DateTime endDate = firstDate
                .add(const Duration(hours: 23, seconds: 59, minutes: 59));
            saleExPro.showCouponsList = false;
            saleExPro.fetchSalesByCoupon(userId, firstDate, endDate);
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => saleByOfflineCouponScreen(
                        userId: userId,
                      )),
            );
          },
          child: Consumer<SalesExecutiveProvider>(
              builder: (context23, saleExPro, child) {
            return Container_Widget(
                backgroundColor: blueE0F4,
                title: 'Sales By Coupon',
                paymentData:
                    '${saleExPro.amountFormat(saleExPro.totalSalesByCouponAmount)} AED',
                countData: saleExPro.totalCountByCouponCount.toString(),
                textColor: blue51C2);
          }),
        ),

        Consumer2<SalesExecutiveProvider, SalesExecutiveHomeScreenProvider>(
            builder: (context58, salesExPro, homePro, child) {
          return InkWell(
            onTap: () {
              // String dateText = homePro.datePickerDashBoardController.text;
              // DateTime day = DateFormat('dd-MM-yyyy').parse(dateText);
              DateTime day = DateTime.now();
              print('${day}Ffffffffffffffffffffffff');
              DateTime parsedDate = DateFormat('dd-MM-yyyy').parse(homePro.datePickerDashBoardController.text);

              DateTime firstDate = DateTime(parsedDate.year, parsedDate.month, parsedDate.day);
              DateTime endDate = firstDate
                  .add(const Duration(hours: 23, seconds: 59, minutes: 59));
              salesExPro.showSalesByCashOrCardProductList = false;
              salesExPro.fetchSalesByCashOrCard(
                  userId, "CASH", firstDate, endDate);
              // homePro.datePickerDashBoardController.text =
              //     DateFormat('dd-MM-yyyy').format(parsedDate);
              callNext(
                  SalesByCashScreen(
                    userId: userId,
                    from: 'SE',
                  ),
                  context);
            },
            child: Container_Widget(
                backgroundColor: orangeE6D2,
                title: 'Sales By Cash',
                paymentData:
                    '${salesExPro.amountFormat(salesExPro.totalSalesByCashAmount)} AED',
                countData: salesExPro.totalCountByCash.toString(),
                textColor: orange770A),
          );
        }),
        Consumer2<SaleReportScreenProvider, SalesExecutiveHomeScreenProvider>(
          builder: (context22, reportPro, homePro, child) {
            // Fetch coupon book sale data if list is empty
            if (reportPro.couponBookSaleReportList.isEmpty) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                // Get date from SalesExecutiveHomeScreenProvider or use today
                DateTime day;
                if (homePro.datePickerDashBoardController.text.isNotEmpty) {
                  try {
                    day = DateFormat('dd-MM-yyyy')
                        .parse(homePro.datePickerDashBoardController.text);
                  } catch (e) {
                    day = DateTime.now();
                  }
                } else {
                  day = DateTime.now();
                }
                DateTime firstDate = DateTime(day.year, day.month, day.day);
                DateTime endDate = firstDate
                    .add(const Duration(hours: 23, seconds: 59, minutes: 59));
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
                  final couponMap =
                      Map<String, dynamic>.from(report.couponData);
                  double couponSubtotal = 0;
                  for (final entry in couponMap.entries) {
                    final couponData = Map<String, dynamic>.from(entry.value);
                    final quantity = (couponData['QUANTITY'] ?? 0).toDouble();
                    final price = (couponData['PRICE'] ?? 0).toDouble();
                    couponSubtotal += quantity * price;
                  }
                  itemAmount = couponSubtotal;
                }

                final String taxCategory = (report.taxCategory.isEmpty
                        ? 'INCLUDING'
                        : report.taxCategory)
                    .toUpperCase();
                final bool isExcluding = taxCategory == 'EXCLUDING';
                final double vatAmount = report.vatAmount;
                print(isExcluding);
                print("isExcludin");
                if (isExcluding && itemAmount > 0 && vatAmount > 0) {
                  totalAmountWithVat += itemAmount + vatAmount;
                } else {
                  totalAmountWithVat += itemAmount;
                }
              }
            }

            // Use VAT-inclusive total if list has data (includes VAT calculation), otherwise use the aggregate
            final double displayAmount =
                reportPro.couponBookSaleReportList.isNotEmpty
                    ? totalAmountWithVat
                    : reportPro.totalCouponBookSaleDetails.toDouble();

            return InkWell(
              onTap: () {
                // Get date from SalesExecutiveHomeScreenProvider or use today
                DateTime day;
                if (homePro.datePickerDashBoardController.text.isNotEmpty) {
                  try {
                    day = DateFormat('dd-MM-yyyy')
                        .parse(homePro.datePickerDashBoardController.text);
                  } catch (e) {
                    day = DateTime.now();
                  }
                } else {
                  day = DateTime.now();
                }
                DateTime parsedDate = DateFormat('dd-MM-yyyy').parse(homePro.datePickerDashBoardController.text);
                DateTime firstDate = DateTime(parsedDate.year, parsedDate.month, parsedDate.day);
                DateTime endDate = firstDate
                    .add(const Duration(hours: 23, seconds: 59, minutes: 59));
                reportPro.setCouponBookSaleDefault(parsedDate);
                reportPro.fetchCouponBookSalesData(userId, firstDate, endDate);
                callNext(CouponBookSaleScreen(userId: userId), context);
              },
              child: Container_Widget(
                  backgroundColor: Colors.blue[100]!,
                  title: 'Coupon Book Sale',
                  paymentData: "${reportPro.amountFormat(displayAmount)}AED",
                  countData:
                      reportPro.totalCouponBookSaleCountDetails.toString(),
                  textColor: Colors.blue[900]!),
            );
          },
        ),
        Consumer2<SalesExecutiveProvider,SalesExecutiveHomeScreenProvider>(
            builder: (context58, salesExPro,homePro, child) {
          return InkWell(
            onTap: () {
              DateTime day = DateTime.now();
              DateTime parsedDate = DateFormat('dd-MM-yyyy').parse(homePro.datePickerDashBoardController.text);
              DateTime firstDate = DateTime(parsedDate.year, parsedDate.month, parsedDate.day);
              DateTime endDate = firstDate
                  .add(const Duration(hours: 23, seconds: 59, minutes: 59));
              salesExPro.setReportDate(parsedDate);
              callNext(
                  CreditCustomerDetailedScreen(
                    userId: userId,
                  ),
                  context);
              salesExPro.fetchCreditCustomerReportForSe(
                  userId, firstDate, endDate);
            },
            child: Container_Widget(
                backgroundColor: violetC9F8,
                title: 'Sales by Credit',
                paymentData:
                    '${salesExPro.amountFormat(salesExPro.totalCreditCustomerAmount)} AED',
                countData: salesExPro.totalCreditCustomerCount.toString(),
                textColor: violet13A2),
          );
        }),

        Consumer2<SaleReportScreenProvider,SalesExecutiveHomeScreenProvider>(
            builder: (context22, reportPro,homePro, child) {
          return InkWell(
            onTap: () {
              DateTime day = DateTime.now();
              DateTime parsedDate = DateFormat('dd-MM-yyyy').parse(homePro.datePickerDashBoardController.text);
              DateTime firstDate = DateTime(parsedDate.year, parsedDate.month, parsedDate.day);
              DateTime endDate = firstDate
                  .add(const Duration(hours: 23, seconds: 59, minutes: 59));
              reportPro.setSalesCorporateDateDefault(parsedDate);
              reportPro.paymentCorporateCollapse();
              reportPro.fetchCorporateReportForSalesman(
                  userId, firstDate, endDate);
              callNext(
                  CorporateCustomersScreenSM(
                    userId: userId,
                  ),
                  context);
            },
            child: Consumer<SalesExecutiveProvider>(
                builder: (context22, saleExPro, child) {
              return Container_Widget(
                  backgroundColor: violetCCF0,
                  title: 'Corporate Customers',
                  paymentData:
                      "${reportPro.amountFormat(saleExPro.totalSalesByCorporateAmount)}AED",
                  countData: saleExPro.totalCountByCorporate.toString(),
                  textColor: violet2E9E);
            }),
          );
        }),
        Consumer2<SalesExecutiveProvider,SalesExecutiveHomeScreenProvider>(
            builder: (context22, saleExPro,homePro, child) {
          return InkWell(
            onTap: () {
              DateTime day;
              final homePro = Provider.of<SalesExecutiveHomeScreenProvider>(
                  context,
                  listen: false);
              if (homePro.datePickerDashBoardController.text.isNotEmpty) {
                try {
                  day = DateFormat('dd-MM-yyyy')
                      .parse(homePro.datePickerDashBoardController.text);
                } catch (e) {
                  day = DateTime.now();
                }
              } else {
                day = DateTime.now();
              }
              final reportPro = Provider.of<SaleReportScreenProvider>(context, listen: false);
              DateTime parsedDate = DateFormat('dd-MM-yyyy').parse(homePro.datePickerDashBoardController.text);
              reportPro.salesByCardDateCt.text = homePro.datePickerDashBoardController.text;
              DateTime firstDate = DateTime(parsedDate.year, parsedDate.month, parsedDate.day);
              DateTime endDate = firstDate
                  .add(const Duration(hours: 23, seconds: 59, minutes: 59));
              
              // Still trigger the detail fetch for the next screen
              reportPro.paymentByPetBottleListCollapse();
              reportPro.fetchPetBottleSalesForSalesman(
                  userId, firstDate, endDate);
              
              callNext(
                  PetBottleSalesScreen_ForSe(
                    userId: userId,
                  ),
                  context);
            },
            child: Container_Widget(
                backgroundColor: const Color(0xffE0F2F1), // Light teal
                title: 'Pet Bottle Sale',
                paymentData:
                    "${saleExPro.amountFormat(saleExPro.totalPetBottleAmount)}AED",
                countData: saleExPro.totalPetBottleCount.toString(),
                textColor: const Color(0xff004D40)), // Dark teal
          );
        }),


        Consumer<SaleReportScreenProvider>(
            builder: (context22, reportPro, child) {
          return InkWell(
            onTap: () {
              DateTime day = DateTime.now();
              DateTime firstDate = DateTime(day.year, day.month, day.day);
              DateTime endDate = firstDate
                  .add(const Duration(hours: 23, seconds: 59, minutes: 59));
              reportPro.paymentPenaltyCollapse();
              reportPro.setSalesPenaltyDateDefault(day);
              reportPro.fetchPenaltyReportForSalesman(
                  userId, firstDate, endDate);
              callNext(
                  PenaltyScreen(
                    userId: userId,
                  ),
                  context);
            },
            child: Consumer<SalesExecutiveProvider>(
                builder: (context22, saleExPro, child) {
              return Container_Widget(
                  backgroundColor: yellowFBFF,
                  title: 'Penalty',
                  paymentData:
                      "${reportPro.amountFormat(saleExPro.bottleLossAmount)}AED",
                  countData: saleExPro.bottleLostCount.toString(),
                  textColor: yellowB500);
            }),
          );
        }),

        // InkWell(
        //   onTap: () {
        //     Navigator.push(
        //       context,
        //       MaterialPageRoute(
        //           builder: (context) => CorporateCustomersScreen()),
        //     );
        //   },
        //   child: const Container_Widget(
        //       backgroundColor: violetCCF0,
        //       title: 'Penalty',
        //       paymentData: '170 AED',
        //       countData: '20',
        //       textColor: violet2E9E),
        // ),

        // SizedBox(
        //   width: width / 1.11,
        //   child: Row(
        //     children: [
        //       Expanded(
        //         child: Container(
        //           margin: const EdgeInsets.only(right: 10),
        //           height: 1,
        //           color: greyB2B2,
        //         ),
        //       ),
        //       Text_Widget(
        //         text: 'Cash Payments',
        //         fontSize: font14,
        //         fontweight: wt600,
        //         color: black0000,
        //       ),
        //       Expanded(
        //         child: Container(
        //           margin: const EdgeInsets.only(left: 10),
        //           height: 1,
        //           color: greyB2B2,
        //         ),
        //       ),
        //     ],
        //   ),
        // ),

        sizedBoxHT10,
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Consumer<SalesExecutiveProvider>(
              builder: (context2, executive, child) {
            return Column(
              children: [
                executive.shortageItemsForReport.isEmpty
                    ? SizedBox.shrink()
                    : Container(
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
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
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
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12, vertical: 6),
                                    decoration: BoxDecoration(
                                      color:
                                          executive.shortageStatus == 'APPROVED'
                                              ? Colors.green
                                              : Colors.orange,
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                    child: Text(
                                      executive.shortageStatus,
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
                            if (executive.shortageItemsForReport.isNotEmpty)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 12),
                                decoration: BoxDecoration(
                                  color: Colors.grey[100],
                                  border: Border(
                                    bottom: BorderSide(
                                        color: Colors.grey[300]!, width: 1),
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
                            if (executive.shortageItemsForReport.isEmpty)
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
                                itemCount:
                                    executive.shortageItemsForReport.length,
                                itemBuilder: (context, index) {
                                  final item =
                                      executive.shortageItemsForReport[index];
                                  final amount = (item['price'] ?? 0.0) *
                                      (item['count'] ?? 0);
                                  final isLastItem = index ==
                                      executive.shortageItemsForReport.length -
                                          1;

                                  return Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 16, vertical: 12),
                                    decoration: BoxDecoration(
                                      border: !isLastItem
                                          ? Border(
                                              bottom: BorderSide(
                                                  color: Colors.grey[200]!,
                                                  width: 1))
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
                          ],
                        ),
                      ),
                const SizedBox(height: 16),
                // executive.excessItemsForReport.isEmpty?
                // SizedBox.shrink():
                // Container(
                //   margin: const EdgeInsets.symmetric(vertical: 8),
                //   decoration: BoxDecoration(
                //     color: Colors.white,
                //     borderRadius: BorderRadius.circular(12),
                //     boxShadow: [
                //       BoxShadow(
                //         color: Colors.grey.withOpacity(0.1),
                //         spreadRadius: 1,
                //         blurRadius: 4,
                //         offset: const Offset(0, 2),
                //       ),
                //     ],
                //   ),
                //   child: Column(
                //     children: [
                //       // Header Section
                //       Container(
                //         padding: const EdgeInsets.all(16),
                //         decoration: BoxDecoration(
                //           color: Colors.green.withOpacity(0.17),
                //           borderRadius: const BorderRadius.only(
                //             topLeft: Radius.circular(12),
                //             topRight: Radius.circular(12),
                //           ),
                //         ),
                //         child: Row(
                //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //           children: [
                //             const Text(
                //               "Excess",
                //               style: TextStyle(
                //                 fontSize: 17,
                //                 fontWeight: FontWeight.bold,
                //                 color: Colors.black87,
                //               ),
                //             ),
                //           ],
                //         ),
                //       ),
                //
                //       // Table Header
                //       if (executive.excessItemsForReport.isNotEmpty)
                //         Container(
                //           padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                //           decoration: BoxDecoration(
                //             color: Colors.grey[100],
                //             border: Border(
                //               bottom: BorderSide(color: Colors.grey[300]!, width: 1),
                //             ),
                //           ),
                //           child: const Row(
                //             children: [
                //               Expanded(
                //                 flex: 3,
                //                 child: Text(
                //                   "Product",
                //                   style: TextStyle(
                //                     fontWeight: FontWeight.w600,
                //                     color: Colors.black87,
                //                   ),
                //                 ),
                //               ),
                //               Expanded(
                //                 flex: 2,
                //                 child: Text(
                //                   "Quantity",
                //                   textAlign: TextAlign.center,
                //                   style: TextStyle(
                //                     fontWeight: FontWeight.w600,
                //                     color: Colors.black87,
                //                   ),
                //                 ),
                //               ),
                //               Expanded(
                //                 flex: 2,
                //                 child: Text(
                //                   "Amount",
                //                   textAlign: TextAlign.end,
                //                   style: TextStyle(
                //                     fontWeight: FontWeight.w600,
                //                     color: Colors.black87,
                //                   ),
                //                 ),
                //               ),
                //             ],
                //           ),
                //         ),
                //
                //       // Data Rows
                //       if (executive.excessItemsForReport.isEmpty)
                //         Container(
                //           padding: const EdgeInsets.all(20),
                //           child: const Text(
                //             "No excess items",
                //             style: TextStyle(
                //               color: Colors.grey,
                //               fontStyle: FontStyle.italic,
                //             ),
                //           ),
                //         )
                //       else
                //         ListView.builder(
                //           shrinkWrap: true,
                //           physics: const NeverScrollableScrollPhysics(),
                //           itemCount: executive.excessItemsForReport.length,
                //           itemBuilder: (context, index) {
                //             final item = executive.excessItemsForReport[index];
                //             final amount = (item['price'] ?? 0.0) * (item['count'] ?? 0);
                //             final isLastItem = index == executive.excessItemsForReport.length - 1;
                //
                //             return Container(
                //               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                //               decoration: BoxDecoration(
                //                 border: !isLastItem
                //                     ? Border(bottom: BorderSide(color: Colors.grey[200]!, width: 1))
                //                     : null,
                //               ),
                //               child: Row(
                //                 children: [
                //                   Expanded(
                //                     flex: 3,
                //                     child: Text(
                //                       item['name'] ?? "",
                //                       style: const TextStyle(
                //                         color: Colors.green,
                //                         fontWeight: FontWeight.w600,
                //                         fontSize: 14,
                //                       ),
                //                     ),
                //                   ),
                //                   Expanded(
                //                     flex: 2,
                //                     child: Text(
                //                       "${item['count'] ?? 0}",
                //                       textAlign: TextAlign.center,
                //                       style: const TextStyle(
                //                         color: Colors.green,
                //                         fontWeight: FontWeight.w600,
                //                         fontSize: 14,
                //                       ),
                //                     ),
                //                   ),
                //                   Expanded(
                //                     flex: 2,
                //                     child: Text(
                //                       "${amount.toString()}",
                //                       textAlign: TextAlign.end,
                //                       style: const TextStyle(
                //                         color: Colors.green,
                //                         fontWeight: FontWeight.w600,
                //                         fontSize: 14,
                //                       ),
                //                     ),
                //                   ),
                //                 ],
                //               ),
                //             );
                //           },
                //         ),
                //     ],
                //   ),
                // ),
              ],
            );
          }),
        ),

        Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          width: width / 1.1,
          color: blueF3FF,
          margin: const EdgeInsets.all(17),
          child: Center(
            child: Consumer<SalesExecutiveProvider>(
                builder: (context58, salesExPro, child) {
              return Text_Widget(
                text:
                    'Total Cash Payable ${salesExPro.adjustedPayableAmount} AED ',
                fontSize: font14,
                fontweight: wt700,
                color: blue3F9D,
              );
            }),
          ),
        ),
        const SizedBox(
          height: 22,
        ),
      ],
    );
  }
}
