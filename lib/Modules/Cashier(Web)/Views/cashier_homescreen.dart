import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Cashier(Web)/Views/penalty_for_cashier.dart';
import 'package:riviere/Modules/Cashier(Web)/Views/sales_by_card_for_cashier.dart';
import 'package:riviere/Modules/Cashier(Web)/Views/sales_by_cash_for_cashier.dart';
import 'package:riviere/Modules/Cashier(Web)/Views/sales_by_credit_for_cashier.dart';
import 'package:riviere/Modules/Cashier(Web)/Views/sales_by_offline_coupon_cashier.dart';
import 'package:riviere/Modules/Cashier(Web)/Views/sales_by_online_coupon_cashier.dart';
import 'package:riviere/Modules/Cashier(Web)/Views/total_recieved_amount_for_cashier.dart';
import 'package:riviere/Modules/Cashier(Web)/Views/total_sales_amount_for_cashier.dart';
import 'package:riviere/Providers/MainProvider.dart';

import '../../../Constants/SizedBox.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../../Finance Manager(Web)/Controllers/dashboardScreenController.dart';
import '../Controllers/casher_controller.dart';
import 'company_ adjustment_for_cashier.dart';
import 'corporate_ customers_for_cashier.dart';
import 'coupon_book_sale_for_cashier.dart';
import 'coupon_details_for_cashier.dart';
import 'credit_settlement_screen.dart';

class CashierHomeScreen extends StatelessWidget {
  CashierHomeScreen({super.key});

  List<String> gridcount = [
    "Total Sales Amount",
    "Total Recieved Amount",
    "Total Recieved Amount",
    "Total Recieved Amount",
    "Total Recieved Amount",
    "Total Recieved Amount",
    "Total Recieved Amount",
    "Total Recieved Amount",
    "Total Recieved Amount",
    "Total Recieved Amount",
    "Total Recieved Amount",
    "Total Recieved Amount",
  ];
  List<String> gridname = [
    "13,360 AED",
    "10,460 AED",
    "10,460 AED",
    "10,460 AED",
    "10,460 AED",
    "10,460 AED",
    "10,460 AED",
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
    "assets/images/mobile_off_24dp_E8EAED_FILL0_wght300_GRAD0_opsz24 1.png",
    "assets/images/smartphone_24dp_E8EAED_FILL0_wght300_GRAD0_opsz24 1.png",
    "assets/images/credit_card_24dp_E8EAED_FILL0_wght300_GRAD0_opsz24 1.png",
    "assets/images/credit red.png",
    "assets/images/credit green.png",
    "assets/images/company-enterprise-icon 1.png",
    "assets/images/crop_rotate_24dp_E8EAED_FILL0_wght300_GRAD0_opsz24 1.png",
    "assets/images/lsicon_coupon-outline.png",
  ];
  List<String> headname = [
    "",
    "",
    "Sales By Cash",
    "Sales By Credit",
    "Sales By Offline Coupon",
    "Sales By Online Coupon",
    "Sales By Card",
    "Penalty",
    "Company Adjustment",
    "Corporate Customers",
    "Maintenance Charge",
    "Coupon Book Sale",
  ];

  @override
  Widget build(BuildContext context) {
    final provider =
        Provider.of<DashboardScreenController>(context, listen: false);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: SingleChildScrollView(
        child: Consumer<MainProvider>(builder: (context, value, child) {
          return Column(
            children: [
              Container(
                  padding: EdgeInsets.symmetric(
                      horizontal: width / 80, vertical: 12),
                  height: height / 10,
                  width: width,
                  decoration: const BoxDecoration(color: blue2C3F),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: width / 120, vertical: 5),
                              width: width / 6,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  color: whiteFFFF),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    height: 30,
                                    width: width / 50,
                                    decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: blue008E),
                                    child: Image.asset(
                                      "assets/icons/route.png",
                                      scale: 6,
                                    ),
                                  ),
                                  Text(
                                    "Ruote 115 - A",
                                    style: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w600,
                                      fontSize: width / 80,
                                      color: black1111,
                                    ),
                                  ),
                                  Container(
                                    height: 30,
                                    width: width / 50,
                                    decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: greyE8E8),
                                    child: Icon(
                                      Icons.close,
                                      color: grey5454,
                                      size: width / 80,
                                    ),
                                  ),
                                ],
                              )),
                          SizedBox(
                            width: width / 50,
                          ),
                          Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: width / 120, vertical: 5),
                              width: width / 6,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  color: whiteFFFF.withOpacity(0.5)),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    height: 30,
                                    width: width / 50,
                                    decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: blue008E),
                                    child: Image.asset(
                                      "assets/icons/route.png",
                                      scale: 6,
                                    ),
                                  ),
                                  Text(
                                    "Ruote 115 - A",
                                    style: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w600,
                                      fontSize: width / 80,
                                      color: black1111,
                                    ),
                                  ),
                                  Container(
                                    height: 30,
                                    width: width / 50,
                                    decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: greyE8E8),
                                    child: Icon(
                                      Icons.close,
                                      color: grey5454,
                                      size: width / 80,
                                    ),
                                  ),
                                ],
                              )),
                          SizedBox(
                            width: width / 50,
                          ),
                          Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: width / 120, vertical: 5),
                              width: width / 6,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  color: whiteFFFF.withOpacity(0.5)),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    height: 30,
                                    width: width / 50,
                                    decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: blue008E),
                                    child: Image.asset(
                                      "assets/icons/route.png",
                                      scale: 6,
                                    ),
                                  ),
                                  Text(
                                    "Ruote 115 - A",
                                    style: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w600,
                                      fontSize: width / 80,
                                      color: black1111,
                                    ),
                                  ),
                                  Container(
                                    height: 30,
                                    width: width / 50,
                                    decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: greyE8E8),
                                    child: Icon(
                                      Icons.close,
                                      color: grey5454,
                                      size: width / 80,
                                    ),
                                  ),
                                ],
                              )),
                          SizedBox(
                            width: width / 50,
                          ),
                          Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: width / 120, vertical: 5),
                              width: width / 6,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  color: whiteFFFF.withOpacity(0.5)),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    height: 30,
                                    width: width / 50,
                                    decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: blue008E),
                                    child: Image.asset(
                                      "assets/icons/route.png",
                                      scale: 6,
                                    ),
                                  ),
                                  Text(
                                    "Ruote 115 - A",
                                    style: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w600,
                                      fontSize: width / 80,
                                      color: black1111,
                                    ),
                                  ),
                                  Container(
                                    height: 30,
                                    width: width / 50,
                                    decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: greyE8E8),
                                    child: Icon(
                                      Icons.close,
                                      color: grey5454,
                                      size: width / 80,
                                    ),
                                  ),
                                ],
                              )),
                          SizedBox(
                            width: width / 40,
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          InkWell(
                            onTap: () {
                              callNext(CreditSettlementScreen(), context);
                            },
                            child: Container(
                                height: height / 20,
                                width: width / 8,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(9),
                                    image: const DecorationImage(
                                        image: AssetImage(
                                            "assets/images/settlebg.png"),
                                        fit: BoxFit.cover)),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.credit_card,
                                      color: whiteFFFF,
                                      size: width / 90,
                                    ),
                                    const SizedBox(
                                      width: 5,
                                    ),
                                    Text(
                                      "Credit Settlement",
                                      style: GoogleFonts.poppins(
                                        fontWeight: FontWeight.w500,
                                        fontSize: width / 100,
                                        color: whiteFFFF,
                                      ),
                                    ),
                                  ],
                                )),
                          ),
                          SizedBox(
                            width: width / 60,
                          ),
                          Container(
                            height: 30,
                            width: width / 40,
                            decoration: const BoxDecoration(
                                shape: BoxShape.circle, color: blueDBF3),
                            child: Icon(
                              Icons.remove,
                              color: black1111,
                              size: width / 80,
                            ),
                          ),
                          SizedBox(
                            width: width / 60,
                          ),
                          InkWell(
                            onTap: () {
                              Navigator.pop(context);
                              Navigator.pop(context);
                            },
                            child: Container(
                              height: 30,
                              width: width / 40,
                              decoration: const BoxDecoration(
                                  shape: BoxShape.circle, color: redDD100),
                              child: Icon(
                                Icons.close,
                                color: whiteFFFF,
                                size: width / 80,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  )),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Today's Sales Report",
                          style: GoogleFonts.poppins(
                            color: black1111,
                            fontWeight: FontWeight.w300,
                            fontSize: width / 40,
                          ),
                        ),
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              width: width / 7.5,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: green00B315.withOpacity(0.1)),
                              child: RichText(
                                textAlign: TextAlign.center,
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: 'Store Status : ',
                                      style: TextStyle(
                                        fontSize: width / 80,
                                        fontWeight: wt400,
                                        color: black1111,
                                      ),
                                    ),
                                    TextSpan(
                                      text: 'Closed',
                                      style: TextStyle(
                                        fontSize: width / 80,
                                        fontWeight: wt600,
                                        color: green00B315,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(
                              width: width / 30,
                            ),
                            const DatePicker(),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(
                      height: height / 20,
                    ),
                    GridView.builder(
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          // childAspectRatio: 3.5,
                          crossAxisSpacing: 14,
                          crossAxisCount: 3,
                          mainAxisSpacing: 14,
                          mainAxisExtent: 150),
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: headname.length,
                      shrinkWrap: true,
                      itemBuilder: (BuildContext context, int index) {
                        return InkWell(
                          onTap: () {
                            if (index == 0) {
                              // provider.showHeadCashierTotalSales();
                              callNext(
                                  const TotalReceivedAmountForCashier(), context);
                            } else if (index == 1) {
                              // provider.showTotalReceivedScreen();
                              callNext(const TotalSalesAmountForCashier(), context);
                            } else if (index == 2) {
                              callNext(const SalesByCashForCashier(), context);
                            } else if (index == 3) {
                              callNext(const SalesByCreditForCashier(), context);
                            } else if (index == 4) {
                              callNext(const SalesByOfflineCouponCashier(), context);
                            } else if (index == 5) {
                              callNext(const SalesByOnlineCouponCashier(), context);
                            } else if (index == 6) {
                              callNext(const SalesByCardForCashier(), context);
                            } else if (index == 7) {
                              callNext(const PenaltyForCashier(), context);
                            } else if (index == 8) {
                              callNext(const CompanyAdjustmentForCashier(), context);
                            } else if (index == 9) {
                              callNext(const CorporateCustomersForCashier(), context);
                            } else if (index == 10) {
                            } else if (index == 11) {
                              callNext(const CouponBookSaleForCashier(), context);
                            }
                            // gridcount[index]==0?callNext(const TotalSalesAmountForHeadCashiers(), context):null;
                            // print('dnfdkjdf'+gridcount[index]);
                          },
                          child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(18),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.2),
                                    spreadRadius: 2,
                                    blurRadius: 13.5,
                                    offset: const Offset(0, 3),
                                  ),
                                ],
                                image: const DecorationImage(
                                    image: AssetImage(
                                      "assets/images/bachgroundmain.png",
                                    ),
                                    fit: BoxFit.fill),
                              ),
                              child: index == 0 || index == 1
                                  ? Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Text_Widget(
                                            text: gridname[index],
                                            fontSize: 32,
                                            fontweight: wt800,
                                            color: index == 0
                                                ? blue3F9D
                                                : index == 1
                                                    ? greenC346
                                                    : Colors.black),
                                        sizedBoxHT8,
                                        Text_Widget(
                                            text: gridcount[index],
                                            fontSize: 12,
                                            fontweight: wt500,
                                            color: index == 2
                                                ? Colors.red
                                                : Colors.black),
                                      ],
                                    )
                                  : Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 10, vertical: 5),
                                          decoration: BoxDecoration(
                                            color: whiteEBEB,
                                            borderRadius:
                                                BorderRadius.circular(20),
                                          ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Image.asset(
                                                headimage[index],
                                                scale: 3.8,
                                              ),
                                              const SizedBox(
                                                  width: 5), // Adjust spacing
                                              Text_Widget(
                                                text: headname[index],
                                                fontSize: width / 80,
                                                fontweight: wt600,
                                              ),
                                            ],
                                          ),
                                        ),
                                        sizedBoxHT28,
                                        Row(
                                          children: [
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text_Widget(
                                                    text: "20",
                                                    fontSize: 24,
                                                    fontweight: wt600,
                                                    color: index == 0
                                                        ? orange770A
                                                        : index == 1
                                                            ? blueAFC2
                                                            : index == 2
                                                                ? orange770A
                                                                : index == 3
                                                                    ? blueAFC2
                                                                    : index == 4
                                                                        ? blue51C2
                                                                        : index ==
                                                                                5
                                                                            ? green500
                                                                            : index == 6
                                                                                ? green71000
                                                                                : index == 7
                                                                                    ? red70000
                                                                                    : index == 8
                                                                                        ? greenC5000
                                                                                        : index == 9
                                                                                            ? blue8ED0
                                                                                            : index == 10
                                                                                                ? greenA500
                                                                                                : index == 11
                                                                                                    ? violet13A2
                                                                                                    : blue51C2),
                                                Text_Widget(
                                                  text: "Count",
                                                  fontSize: 12,
                                                  fontweight: wt500,
                                                  color: grey5454,
                                                ),
                                              ],
                                            ),
                                            SizedBox(
                                              width: width / 16,
                                            ),
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Row(
                                                  children: [
                                                    Text_Widget(
                                                        text: "170",
                                                        fontSize: 24,
                                                        fontweight: wt600,
                                                        color: index == 0
                                                            ? orange770A
                                                            : index == 1
                                                                ? blueAFC2
                                                                : index == 2
                                                                    ? orange770A
                                                                    : index == 3
                                                                        ? blueAFC2
                                                                        : index ==
                                                                                4
                                                                            ? blue51C2
                                                                            : index == 5
                                                                                ? green500
                                                                                : index == 6
                                                                                    ? green71000
                                                                                    : index == 7
                                                                                        ? red70000
                                                                                        : index == 8
                                                                                            ? greenC5000
                                                                                            : index == 9
                                                                                                ? blue8ED0
                                                                                                : index == 10
                                                                                                    ? greenA500
                                                                                                    : index == 11
                                                                                                        ? violet13A2
                                                                                                        : blue51C2),
                                                    Text_Widget(
                                                        text: "AED",
                                                        fontSize: 16,
                                                        fontweight: wt600,
                                                        color: grey5454),
                                                    // SizedBox(),
                                                    // Consumer<CashierControllers>(
                                                    //   builder: (context, value, child) {
                                                    //     return GestureDetector(
                                                    //       onTap: () {
                                                    //         value.toggleCashier(index);
                                                    //       },
                                                    //       child: Transform.scale(
                                                    //         scale: 0.9,
                                                    //         child: value.isVisiblecashier(index)
                                                    //             ? Container(
                                                    //           width: 30,
                                                    //           height: width/50,
                                                    //           decoration: BoxDecoration(
                                                    //             color: redE3000,
                                                    //             shape: BoxShape.circle,
                                                    //           ),
                                                    //           child: Icon(
                                                    //             Icons.check,
                                                    //             color: Colors.white,
                                                    //             size: 20,
                                                    //           ),
                                                    //         )
                                                    //             : Checkbox(
                                                    //           value: value.isVisiblecashier(index),
                                                    //           onChanged: (bool? value1) {
                                                    //             value.toggleCashier(index);
                                                    //           },
                                                    //           shape: CircleBorder(),
                                                    //           activeColor: redE3000,
                                                    //           checkColor: Colors.white,
                                                    //           side: BorderSide(
                                                    //             color: grey9F9F,
                                                    //           ),
                                                    //         ),
                                                    //       ),
                                                    //     );
                                                    //   },
                                                    // ),
                                                  ],
                                                ),
                                                Text_Widget(
                                                  text: "Payments",
                                                  fontSize: 12,
                                                  fontweight: wt500,
                                                  color: grey5454,
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ],
                                    )),
                        );
                      },
                    ),
                    SizedBox(
                      height: height / 40,
                    ),
                    const Divider(
                      color: greyB2B2,
                    ),
                    SizedBox(
                      height: height / 40,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                              text: "200 AED",
                              fontSize: width / 50,
                              fontweight: wt800,
                              color: blue008E,
                            ),
                            Text_Widget(
                              text: "Total Credit Amount",
                              fontSize: width / 90,
                              fontweight: wt500,
                              color: grey5454,
                            ),
                          ],
                        ),
                        Container(
                          width: width / 2.3,
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(9),
                              color: blue008E),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text_Widget(
                                text: "Receivable Amount ",
                                fontSize: width / 90,
                                fontweight: wt400,
                                color: whiteFFFF,
                              ),
                              Text_Widget(
                                text: "1,360 AED",
                                fontSize: width / 90,
                                fontweight: wt600,
                                color: whiteFFFF,
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                    SizedBox(
                      height: height / 40,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: ListView.builder(
                              itemCount: 3,
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemBuilder: (BuildContext context, int index) {
                                return Container(
                                  margin: const EdgeInsets.only(bottom: 8),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 8),
                                  width: width / 10,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(11),
                                    color: whiteFFFF,
                                    boxShadow: [
                                      const BoxShadow(
                                        color: Color(
                                            0x1A000000), // Shadow color with 10% opacity (0x1A)
                                        offset: Offset(0,
                                            1), // 0px horizontal, 1px vertical offset
                                        blurRadius: 20, // 20px blur radius
                                        spreadRadius: 0, // 0px spread radius
                                      ),
                                    ],
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Container(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text_Widget(
                                                  text: index == 0
                                                      ? "Salesman 1"
                                                      : index == 1
                                                          ? "Salesman 2"
                                                          : "Driver",
                                                  fontSize: width / 100,
                                                  fontweight: wt500,
                                                  color: grey5454,
                                                ),
                                                SizedBox(
                                                  width: width / 8,
                                                  child: Text_Widget(
                                                    text: index == 0
                                                        ? "Sainul Abid"
                                                        : "Muhammed Noushad",
                                                    fontSize: width / 100,
                                                    fontweight: wt500,
                                                    color: black1111,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Container(
                                            width: width / 10,
                                            decoration: const BoxDecoration(
                                              color: whiteFFFF,
                                              border: Border(
                                                bottom: BorderSide(
                                                  color: blue008E,
                                                ),
                                              ),
                                            ),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text_Widget(
                                                  text: "Credit Due",
                                                  fontSize: width / 100,
                                                  fontweight: wt500,
                                                  color: grey5454,
                                                ),
                                                RichText(
                                                  text: TextSpan(
                                                    children: [
                                                      TextSpan(
                                                        text: "125 ",
                                                        style:
                                                            GoogleFonts.poppins(
                                                          fontSize: width / 80,
                                                          color: black1111,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                        ),
                                                      ),
                                                      TextSpan(
                                                        text: "AED",
                                                        style:
                                                            GoogleFonts.poppins(
                                                          fontSize: width / 90,
                                                          color: black1111,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Container(
                                            width: width / 8,
                                            decoration: BoxDecoration(
                                              color: whiteFFFF,
                                              border: Border(
                                                bottom: BorderSide(
                                                  color: index == 0
                                                      ? blue008E
                                                      : grey9B9B,
                                                ),
                                              ),
                                            ),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text_Widget(
                                                      text: "Credit Amount",
                                                      fontSize: width / 100,
                                                      fontweight: wt500,
                                                      color: grey5454,
                                                    ),
                                                    InkWell(
                                                        onTap: () {
                                                          showDialog(
                                                            context: context,
                                                            builder:
                                                                (context) =>
                                                                    AlertDialog(
                                                              contentPadding:
                                                                  const EdgeInsets
                                                                      .all(10),
                                                              backgroundColor:
                                                                  whiteFFFF,
                                                              content:
                                                                  Container(
                                                                width:
                                                                    width / 5,
                                                                child: Column(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .min,
                                                                  children: [
                                                                    Container(
                                                                      width: double
                                                                          .infinity,
                                                                      padding: const EdgeInsets.symmetric(
                                                                          vertical:
                                                                              12),
                                                                      decoration:
                                                                          const BoxDecoration(
                                                                        borderRadius:
                                                                            BorderRadius.only(
                                                                          bottomRight:
                                                                              Radius.circular(10),
                                                                          bottomLeft:
                                                                              Radius.circular(10),
                                                                          topRight:
                                                                              Radius.circular(22),
                                                                          topLeft:
                                                                              Radius.circular(22),
                                                                        ),
                                                                        color:
                                                                            whiteFFFF,
                                                                        boxShadow: [
                                                                          BoxShadow(
                                                                            color:
                                                                                Color(0x0D000000), // Shadow color with 5% opacity (#0000000D)
                                                                            offset:
                                                                                Offset(0, 4), // 0px horizontal and 4px vertical offset
                                                                            blurRadius:
                                                                                4, // 4px blur radius
                                                                            spreadRadius:
                                                                                0, // 0px spread radius (no spread)
                                                                          ),
                                                                        ],
                                                                      ),
                                                                      child:
                                                                          Text_Widget(
                                                                        textAlign:
                                                                            TextAlign.center,
                                                                        text:
                                                                            "Change Credit Limit",
                                                                        fontSize:
                                                                            width /
                                                                                100,
                                                                        fontweight:
                                                                            wt500,
                                                                        color:
                                                                            black1111,
                                                                      ),
                                                                    ),
                                                                    const SizedBox(
                                                                      height:
                                                                          30,
                                                                    ),
                                                                    Container(
                                                                      padding: const EdgeInsets.symmetric(
                                                                          horizontal:
                                                                              10),
                                                                      height:
                                                                          height /
                                                                              13,
                                                                      width:
                                                                          width /
                                                                              1.1,
                                                                      decoration:
                                                                          BoxDecoration(
                                                                        color:
                                                                            whiteFFFF,
                                                                        borderRadius:
                                                                            BorderRadius.circular(9),
                                                                        boxShadow: [
                                                                          const BoxShadow(
                                                                            color:
                                                                                Color(0x0D000000), // Shadow color with 5% opacity (#0000000D)
                                                                            offset:
                                                                                Offset(0, 4), // 0px horizontal and 4px vertical offset
                                                                            blurRadius:
                                                                                4, // 4px blur radius
                                                                            spreadRadius:
                                                                                0, // 0px spread radius (no spread)
                                                                          ),
                                                                        ],
                                                                      ),
                                                                      child:
                                                                          TextFormField(
                                                                        decoration:
                                                                            InputDecoration(
                                                                          border:
                                                                              InputBorder.none,
                                                                          labelText:
                                                                              "Salesman",
                                                                          labelStyle:
                                                                              GoogleFonts.poppins(
                                                                            fontSize:
                                                                                10,
                                                                            color:
                                                                                grey5454,
                                                                            fontWeight:
                                                                                FontWeight.w400,
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    const SizedBox(
                                                                      height:
                                                                          30,
                                                                    ),
                                                                    Container(
                                                                      padding: const EdgeInsets.symmetric(
                                                                          horizontal:
                                                                              10),
                                                                      height:
                                                                          height /
                                                                              10,
                                                                      width:
                                                                          width /
                                                                              1.1,
                                                                      decoration: BoxDecoration(
                                                                          color:
                                                                              whiteFFFF,
                                                                          borderRadius: BorderRadius.circular(
                                                                              9),
                                                                          border:
                                                                              Border.all(color: black1111)),
                                                                      child:
                                                                          TextFormField(
                                                                        decoration:
                                                                            InputDecoration(
                                                                          border:
                                                                              InputBorder.none,
                                                                          labelText:
                                                                              "Credit Limit",
                                                                          labelStyle:
                                                                              GoogleFonts.poppins(
                                                                            fontSize:
                                                                                10,
                                                                            color:
                                                                                grey5454,
                                                                            fontWeight:
                                                                                FontWeight.w400,
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    const SizedBox(
                                                                      height:
                                                                          30,
                                                                    ),
                                                                    Row(
                                                                      mainAxisAlignment:
                                                                          MainAxisAlignment
                                                                              .spaceEvenly,
                                                                      children: [
                                                                        InkWell(
                                                                          onTap:
                                                                              () {
                                                                            back(context);
                                                                          },
                                                                          child:
                                                                              Container(
                                                                            width:
                                                                                width / 10,
                                                                            padding:
                                                                                const EdgeInsets.symmetric(vertical: 12),
                                                                            decoration: BoxDecoration(
                                                                                borderRadius: BorderRadius.circular(42),
                                                                                color: whiteFFFF,
                                                                                border: Border.all(color: black1111)),
                                                                            child:
                                                                                Text_Widget(
                                                                              textAlign: TextAlign.center,
                                                                              text: "Cancel",
                                                                              fontSize: width / 100,
                                                                              fontweight: wt500,
                                                                              color: black1111,
                                                                            ),
                                                                          ),
                                                                        ),
                                                                        Container(
                                                                          width:
                                                                              width / 10,
                                                                          padding:
                                                                              const EdgeInsets.symmetric(vertical: 12),
                                                                          decoration:
                                                                              BoxDecoration(
                                                                            borderRadius:
                                                                                BorderRadius.circular(42),
                                                                            color:
                                                                                blue2C3F,
                                                                          ),
                                                                          child:
                                                                              Text_Widget(
                                                                            textAlign:
                                                                                TextAlign.center,
                                                                            text:
                                                                                "Submit",
                                                                            fontSize:
                                                                                width / 100,
                                                                            fontweight:
                                                                                wt500,
                                                                            color:
                                                                                whiteFFFF,
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                            ),
                                                          );
                                                        },
                                                        child: Image.asset(
                                                          "assets/icons/streamline_credit-card-2.png",
                                                          scale: 5,
                                                        ))
                                                  ],
                                                ),
                                                RichText(
                                                  text: TextSpan(
                                                    children: [
                                                      index == 0
                                                          ? TextSpan(
                                                              text: "200 ",
                                                              style: GoogleFonts
                                                                  .poppins(
                                                                fontSize:
                                                                    width / 80,
                                                                color:
                                                                    black1111,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                              ),
                                                            )
                                                          : TextSpan(
                                                              text:
                                                                  "Limit 400 ",
                                                              style: GoogleFonts
                                                                  .poppins(
                                                                fontSize:
                                                                    width / 80,
                                                                color: grey9B9B,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                              ),
                                                            ),
                                                      TextSpan(
                                                        text: "AED",
                                                        style:
                                                            GoogleFonts.poppins(
                                                          fontSize: width / 90,
                                                          color: index == 0
                                                              ? black1111
                                                              : grey9B9B,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                );
                              }),
                        ),
                        SizedBox(
                          width: width / 40,
                        ),
                        Column(
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: width / 8,
                                  padding: const EdgeInsets.symmetric(vertical: 15),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(9),
                                    color: whiteFFFF,
                                    boxShadow: [
                                      const BoxShadow(
                                        color: Color(
                                            0x21000000), // Shadow color with 12.5% opacity (#00000021)
                                        offset: Offset(0,
                                            0), // 0px horizontal and 0px vertical offset
                                        blurRadius: 5, // 5px blur radius
                                        spreadRadius:
                                            0, // 0px spread radius (no spread)
                                      ),
                                    ],
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text_Widget(
                                        text: "Receiving Amount",
                                        fontSize: width / 90,
                                        fontweight: wt500,
                                        color: grey5454,
                                      ),
                                      RichText(
                                        text: TextSpan(
                                          children: [
                                            TextSpan(
                                              text: "1,000 | ",
                                              style: GoogleFonts.poppins(
                                                fontSize: width / 90,
                                                color: black1111,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            TextSpan(
                                              text: "AED",
                                              style: GoogleFonts.poppins(
                                                fontSize: width / 100,
                                                color: grey5454,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  width: width / 40,
                                ),
                                Container(
                                  width: width / 8,
                                  padding: const EdgeInsets.symmetric(vertical: 15),
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(9),
                                      color: orangeFFDFBC,
                                      border: Border.all(color: orangeF67F00)),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text_Widget(
                                        text: "Pending Amount",
                                        fontSize: width / 90,
                                        fontweight: wt500,
                                        color: grey5454,
                                      ),
                                      RichText(
                                        text: TextSpan(
                                          children: [
                                            TextSpan(
                                              text: "360 ",
                                              style: GoogleFonts.poppins(
                                                fontSize: width / 90,
                                                color: black1111,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            TextSpan(
                                              text: "AED",
                                              style: GoogleFonts.poppins(
                                                fontSize: width / 100,
                                                color: grey5454,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  width: width / 40,
                                ),
                                Container(
                                  width: width / 8,
                                  padding: const EdgeInsets.symmetric(vertical: 15),
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(9),
                                      color: orangeFFDFBC,
                                      border: Border.all(color: orangeF67F00)),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text_Widget(
                                        text: "Total Credit",
                                        fontSize: width / 90,
                                        fontweight: wt500,
                                        color: grey5454,
                                      ),
                                      RichText(
                                        text: TextSpan(
                                          children: [
                                            TextSpan(
                                              text: "200 | ",
                                              style: GoogleFonts.poppins(
                                                fontSize: width / 90,
                                                color: black1111,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            TextSpan(
                                              text: "AED",
                                              style: GoogleFonts.poppins(
                                                fontSize: width / 100,
                                                color: grey5454,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(
                              height: height / 40,
                            ),
                            Container(
                              width: width / 2.3,
                              padding: const EdgeInsets.symmetric(vertical: 15),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(42),
                                color: blue2C3F,
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text_Widget(
                                    text: "Submit",
                                    fontSize: width / 90,
                                    fontweight: wt500,
                                    color: whiteFFFF,
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              height: height / 40,
                            ),
                            InkWell(
                              onTap: () {
                                callNext(CouponDetailsForCashier(), context);
                              },
                              child: Container(
                                width: width / 2.3,
                                padding: const EdgeInsets.symmetric(vertical: 15),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(42),
                                    color: blueDBF3,
                                    border: Border.all(color: blue2C3F)),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text_Widget(
                                      text: "Coupen Details",
                                      fontSize: width / 90,
                                      fontweight: wt500,
                                      color: blue2C3F,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}

class DatePicker extends StatelessWidget {
  const DatePicker();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
      child: Consumer<CashierControllers>(
        builder: (context, dateProvider, _) => Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            GestureDetector(
              onTap: () => _showDatePicker(context, dateProvider),
              child: Text(
                dateProvider.selectedCashierDate.isEmpty
                    ? 'Select Date'
                    : dateProvider.selectedCashierDate,
                style: const TextStyle(fontSize: 14),
              ),
            ),
            const SizedBox(width: 5),
            Container(color: Colors.grey, width: 1, height: 20),
            const SizedBox(width: 5),
            const Icon(Icons.calendar_month),
          ],
        ),
      ),
    );
  }

  Future<void> _showDatePicker(
      BuildContext context, CashierControllers dateProvider) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      final formattedDate =
          "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
      dateProvider.selectCashierDate(formattedDate);
    }
  }
}
