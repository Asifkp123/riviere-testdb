import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/my_functions.dart';
import '../../../Providers/MainProvider.dart';
import '../Controllers/casher_controller.dart';
import '../Controllers/cashierSettlementProvider.dart';
import '../widgets/PaginationForSettlementWidget.dart';

// Assuming the CashierSettlement model and CashierSettlementProvider are in the same directory


class CashierSettlementreport extends StatelessWidget {
  CashierSettlementreport({super.key});

  final ScrollController verticalScrollCT = ScrollController();
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return WillPopScope(
        onWillPop: () async => false,
    child:  Scaffold(
      appBar: AppBar(
        backgroundColor: whiteFFFF,
        leading: InkWell(
          onTap: () {
            back(context);
          },
          child: const Icon(Icons.keyboard_arrow_left_sharp),
        ),
        title: Text(
          "Settlement Report",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w500,
            fontSize: 18,
            color: black1111,
          ),
        ),
      ),
      backgroundColor: whiteF4F4,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 15, vertical: 12),
              height: height / 10,
              width: width,
              decoration: BoxDecoration(color: whiteFFFF),
              child: Row(
                children: [
                  Spacer(),
                  Container(
                    height: 40,
                    width: width / 4,
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: grey9B9B.withOpacity(0.5)),
                    ),
                    child: TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.only(left: 10, bottom: 8),
                        border: InputBorder.none,
                        hintText: "Search Name",
                        hintStyle: GoogleFonts.poppins(
                          color: grey5454,
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                        ),
                      ),
                      onChanged: (value) {
                        Provider.of<CashierSettlementProvider>(context, listen: false)
                            .setSearchQuery(value);
                      },
                    ),
                  ),
                  SizedBox(width: width / 80),
                  Consumer<CashierSettlementProvider>(
                    builder: (context, provider, child) => GestureDetector(
                      onTap: () {
                        provider.setSearchQuery(_searchController.text);
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 15),
                        height: 40,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          color: blue2C3F,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Search",
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w500,
                                fontSize: 14,
                                color: whiteFFFF,
                              ),
                            ),
                            SizedBox(width: 5),
                            Icon(
                              Icons.search_rounded,
                              color: whiteFFFF,
                              size: 18,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: width / 80),
                  DatePickersettlement(),
                  SizedBox(width: width / 80),
                  Consumer<CashierSettlementProvider>(
                    builder: (context,value10200,child) {
                      return InkWell(
                        onTap: () {
                          value10200.generateExcel();
                        },
                        child: Container(
                          height: 40,
                          width: 40,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: whiteFFFF,
                            boxShadow: [
                              BoxShadow(
                                color: Color(0xFF000000).withOpacity(0.2),
                                offset: Offset(0, 4),
                                blurRadius: 4,
                                spreadRadius: -1,
                              ),
                            ],
                          ),
                          child: Image.asset(
                            "assets/icons/excel.png",
                            scale: 5,
                          ),
                        ),
                      );
                    }
                  ),
                ],
              ),
            ),
            SizedBox(height: height / 30),
            Flexible(
              fit: FlexFit.tight,
              child: Container(
                height: height / 1.2,
                width: width,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.white,
                ),
                child: Consumer<CashierSettlementProvider>(
                  builder: (context, provider, child) {
                    if (provider.isLoading && provider.settlements.isEmpty) {
                      return Center(child: CircularProgressIndicator());
                    }

                    // Calculate totals
                    double totalSalesByCard = provider.settlements.fold(0.0, (sum, item) => sum + item.salesByCard);
                    double totalSalesByCredit = provider.settlements.fold(0.0, (sum, item) => sum + item.salesByCredit);
                    double totalSalesByOfflineCoupon = provider.settlements.fold(0.0, (sum, item) => sum + item.salesByOfflineCoupon);
                    double totalSalesByOnlineCoupon = provider.settlements.fold(0.0, (sum, item) => sum + item.salesByOnlineCoupon);
                    double totalSalesByCash = provider.settlements.fold(0.0, (sum, item) => sum + item.salesByCash);
                    double totalPenalty = provider.settlements.fold(0.0, (sum, item) => sum + item.penalty);
                    double totalCompanyAdjustment = provider.settlements.fold(0.0, (sum, item) => sum + item.companyAdjustment);
                    double totalCashReceived = provider.settlements.fold(0.0, (sum, item) => sum + item.cashReceived);
                    double totalCredit = provider.settlements.fold(0.0, (sum, item) => sum + item.credit);

                    return NotificationListener<ScrollNotification>(
                      onNotification: (ScrollNotification scrollInfo) {
                        if (!provider.isLoading &&
                            provider.hasMoreData &&
                            scrollInfo.metrics.pixels == scrollInfo.metrics.maxScrollExtent) {
                          provider.fetchSettlements();
                        }
                        return false;
                      },
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 10),
                              decoration: BoxDecoration(
                                color: tableblue,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              height: 54,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: width / 10,
                                    child: Text(
                                      "Date",
                                      style: GoogleFonts.poppins(
                                        color: black1111,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: width / 8,
                                    child: Text(
                                      "Time",
                                      style: GoogleFonts.poppins(
                                        color: black1111,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: width / 9,
                                    child: Text(
                                      "Route",
                                      style: GoogleFonts.poppins(
                                        color: black1111,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: width / 9,
                                    child: Text(
                                      "Cashier",
                                      style: GoogleFonts.poppins(
                                        color: black1111,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: width / 6,
                                    child: Text(
                                      "Salesman",
                                      style: GoogleFonts.poppins(
                                        color: black1111,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: width / 6,
                                    child: Text(
                                      "Sales by Card",
                                      style: GoogleFonts.poppins(
                                        color: black1111,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: width / 6.5,
                                    child: Text(
                                      "Sales by Credit",
                                      style: GoogleFonts.poppins(
                                        color: black1111,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: width / 6,
                                    child: Text(
                                      "Sales by offline Coupon",
                                      style: GoogleFonts.poppins(
                                        color: black1111,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: width / 6,
                                    child: Text(
                                      "Sales by online Coupon",
                                      style: GoogleFonts.poppins(
                                        color: black1111,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: width / 6,
                                    child: Text(
                                      "Sales by Cash",
                                      style: GoogleFonts.poppins(
                                        color: black1111,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: width / 6,
                                    child: Text(
                                      "Penalty",
                                      style: GoogleFonts.poppins(
                                        color: black1111,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: width / 6,
                                    child: Text(
                                      "Company Adjustment",
                                      style: GoogleFonts.poppins(
                                        color: black1111,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: width / 6,
                                    child: Text(
                                      "Cash Received",
                                      style: GoogleFonts.poppins(
                                        color: black1111,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: width / 6,
                                    child: Text(
                                      "Credit",
                                      style: GoogleFonts.poppins(
                                        color: black1111,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: width / 5.5,
                                    child: Text(
                                      "Credit Party",
                                      style: GoogleFonts.poppins(
                                        color: black1111,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Flexible(
                              fit: FlexFit.tight,
                              child: SingleChildScrollView(
                                controller: verticalScrollCT,
                                scrollDirection: Axis.vertical,
                                child: Column(
                                  children: [
                                    Table(
                                      columnWidths: {
                                        0: FixedColumnWidth(width / 10),
                                        1: FixedColumnWidth(width / 8),
                                        2: FixedColumnWidth(width / 9),
                                        3: FixedColumnWidth(width / 9),
                                        4: FixedColumnWidth(width / 5.8),
                                        5: FixedColumnWidth(width / 6),
                                        6: FixedColumnWidth(width / 6),
                                        7: FixedColumnWidth(width / 6),
                                        8: FixedColumnWidth(width / 7),
                                        9: FixedColumnWidth(width / 6),
                                        10: FixedColumnWidth(width / 6),
                                        11: FixedColumnWidth(width / 6),
                                        12: FixedColumnWidth(width / 6),
                                        13: FixedColumnWidth(width / 6),
                                        14: FixedColumnWidth(width / 5),
                                      },
                                      children: List.generate(provider.settlements.length, (index) {
                                        Color colorRow = index.isEven ? Colors.white : whiteF4F4;
                                        final settlement = provider.settlements[index];
                                        return TableRow(
                                          decoration: BoxDecoration(color: colorRow),
                                          children: [
                                            TableCell(
                                              child: Container(
                                                alignment: Alignment.centerLeft,
                                                height: height / 15,
                                                child: Padding(
                                                  padding: const EdgeInsets.only(left: 5),
                                                  child: Consumer<CashierSettlementProvider>(
                                                    builder: (context,value100,child) {
                                                      return Text(
                                                        value100.outputDateFormat.format(settlement.addedDate),

                                                        style: GoogleFonts.poppins(
                                                          color: black1111,
                                                          fontWeight: FontWeight.w500,
                                                          fontSize: 12,
                                                        ),
                                                      );
                                                    }
                                                  ),
                                                ),
                                              ),
                                            ),
                                            TableCell(
                                              child: Container(
                                                alignment: Alignment.centerLeft,
                                                height: height / 15,
                                                child: Text(
                                                  settlement.addedTime,
                                                  style: GoogleFonts.poppins(
                                                    color: black1111,
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: 12,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            TableCell(
                                              child: Container(
                                                alignment: Alignment.centerLeft,
                                                height: height / 15,
                                                child: Text(
                                                  settlement.routeNumber.join(", "),
                                                  style: GoogleFonts.poppins(
                                                    color: black1111,
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: 12,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            TableCell(
                                              child: Container(
                                                alignment: Alignment.centerLeft,
                                                height: height / 15,
                                                child: Text(
                                                  settlement.cashier,
                                                  style: GoogleFonts.poppins(
                                                    color: black1111,
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: 12,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            TableCell(
                                              child: Container(
                                                alignment: Alignment.centerLeft,
                                                height: height / 15,
                                                child: Text(
                                                  settlement.salesman,
                                                  style: GoogleFonts.poppins(
                                                    color: black1111,
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: 12,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            TableCell(
                                              child: Container(
                                                alignment: Alignment.centerLeft,
                                                height: height / 15,
                                                child: Row(
                                                  children: [
                                                    RichText(
                                                      text: TextSpan(
                                                        children: [
                                                          TextSpan(
                                                            text: settlement.salesByCard.toString(),
                                                            style: TextStyle(
                                                              fontSize: 12,
                                                              fontWeight: wt500,
                                                              color: black1111,
                                                            ),
                                                          ),
                                                          TextSpan(
                                                            text: ' AED',
                                                            style: TextStyle(
                                                              fontSize: 9,
                                                              fontWeight: wt500,
                                                              color: grey5454,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    SizedBox(width: 5),
                                                    Container(
                                                      width: width / 30,
                                                      height: height / 40,
                                                      decoration: BoxDecoration(
                                                        borderRadius: BorderRadius.circular(5),
                                                        color: blueDBF3,
                                                      ),
                                                      child: Center(
                                                        child: Text(
                                                          "23", // You might want to replace this with a dynamic value if available
                                                          style: GoogleFonts.poppins(
                                                            color: blue2C3F,
                                                            fontWeight: FontWeight.w600,
                                                            fontSize: 12,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            TableCell(
                                              child: Container(
                                                alignment: Alignment.centerLeft,
                                                height: height / 15,
                                                child: Row(
                                                  children: [
                                                    RichText(
                                                      text: TextSpan(
                                                        children: [
                                                          TextSpan(
                                                            text: settlement.salesByCredit.toString(),
                                                            style: TextStyle(
                                                              fontSize: 12,
                                                              fontWeight: wt500,
                                                              color: black1111,
                                                            ),
                                                          ),
                                                          TextSpan(
                                                            text: ' AED',
                                                            style: TextStyle(
                                                              fontSize: 9,
                                                              fontWeight: wt500,
                                                              color: grey5454,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    SizedBox(width: 5),
                                                    Container(
                                                      width: width / 30,
                                                      height: height / 40,
                                                      decoration: BoxDecoration(
                                                        borderRadius: BorderRadius.circular(5),
                                                        color: blueDBF3,
                                                      ),
                                                      child: Center(
                                                        child: Text(
                                                          "23",
                                                          style: GoogleFonts.poppins(
                                                            color: blue2C3F,
                                                            fontWeight: FontWeight.w600,
                                                            fontSize: 12,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            TableCell(
                                              child: Container(
                                                alignment: Alignment.centerLeft,
                                                height: height / 15,
                                                child: Row(
                                                  children: [
                                                    RichText(
                                                      text: TextSpan(
                                                        children: [
                                                          TextSpan(
                                                            text: settlement.salesByOfflineCoupon.toString(),
                                                            style: TextStyle(
                                                              fontSize: 12,
                                                              fontWeight: wt500,
                                                              color: black1111,
                                                            ),
                                                          ),
                                                          TextSpan(
                                                            text: ' AED',
                                                            style: TextStyle(
                                                              fontSize: 9,
                                                              fontWeight: wt500,
                                                              color: grey5454,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    SizedBox(width: 5),
                                                    Container(
                                                      width: width / 30,
                                                      height: height / 40,
                                                      decoration: BoxDecoration(
                                                        borderRadius: BorderRadius.circular(5),
                                                        color: blueDBF3,
                                                      ),
                                                      child: Center(
                                                        child: Text(
                                                          "23",
                                                          style: GoogleFonts.poppins(
                                                            color: blue2C3F,
                                                            fontWeight: FontWeight.w600,
                                                            fontSize: 12,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            TableCell(
                                              child: Container(
                                                alignment: Alignment.centerLeft,
                                                height: height / 15,
                                                child: Row(
                                                  children: [
                                                    RichText(
                                                      text: TextSpan(
                                                        children: [
                                                          TextSpan(
                                                            text: settlement.salesByOnlineCoupon.toString(),
                                                            style: TextStyle(
                                                              fontSize: 12,
                                                              fontWeight: wt500,
                                                              color: black1111,
                                                            ),
                                                          ),
                                                          TextSpan(
                                                            text: ' AED',
                                                            style: TextStyle(
                                                              fontSize: 9,
                                                              fontWeight: wt500,
                                                              color: grey5454,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    SizedBox(width: 5),
                                                    Container(
                                                      width: width / 30,
                                                      height: height / 40,
                                                      decoration: BoxDecoration(
                                                        borderRadius: BorderRadius.circular(5),
                                                        color: blueDBF3,
                                                      ),
                                                      child: Center(
                                                        child: Text(
                                                          "23",
                                                          style: GoogleFonts.poppins(
                                                            color: blue2C3F,
                                                            fontWeight: FontWeight.w600,
                                                            fontSize: 12,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            TableCell(
                                              child: Container(
                                                alignment: Alignment.centerLeft,
                                                height: height / 15,
                                                child: Padding(
                                                  padding: const EdgeInsets.only(left: 20),
                                                  child: Row(
                                                    children: [
                                                      RichText(
                                                        text: TextSpan(
                                                          children: [
                                                            TextSpan(
                                                              text: settlement.salesByCash.toString(),
                                                              style: TextStyle(
                                                                fontSize: 12,
                                                                fontWeight: wt500,
                                                                color: black1111,
                                                              ),
                                                            ),
                                                            TextSpan(
                                                              text: ' AED',
                                                              style: TextStyle(
                                                                fontSize: 9,
                                                                fontWeight: wt500,
                                                                color: grey5454,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      SizedBox(width: 5),
                                                      Container(
                                                        width: width / 30,
                                                        height: height / 40,
                                                        decoration: BoxDecoration(
                                                          borderRadius: BorderRadius.circular(5),
                                                          color: blueDBF3,
                                                        ),
                                                        child: Center(
                                                          child: Text(
                                                            "23",
                                                            style: GoogleFonts.poppins(
                                                              color: blue2C3F,
                                                              fontWeight: FontWeight.w600,
                                                              fontSize: 12,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                            TableCell(
                                              child: Container(
                                                alignment: Alignment.centerLeft,
                                                height: height / 15,
                                                child: Row(
                                                  children: [
                                                    RichText(
                                                      text: TextSpan(
                                                        children: [
                                                          TextSpan(
                                                            text: settlement.penalty.toString(),
                                                            style: TextStyle(
                                                              fontSize: 12,
                                                              fontWeight: wt500,
                                                              color: black1111,
                                                            ),
                                                          ),
                                                          TextSpan(
                                                            text: ' AED',
                                                            style: TextStyle(
                                                              fontSize: 9,
                                                              fontWeight: wt500,
                                                              color: grey5454,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    SizedBox(width: 5),
                                                    Container(
                                                      width: width / 30,
                                                      height: height / 40,
                                                      decoration: BoxDecoration(
                                                        borderRadius: BorderRadius.circular(5),
                                                        color: blueDBF3,
                                                      ),
                                                      child: Center(
                                                        child: Text(
                                                          "23",
                                                          style: GoogleFonts.poppins(
                                                            color: blue2C3F,
                                                            fontWeight: FontWeight.w600,
                                                            fontSize: 12,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            TableCell(
                                              child: Container(
                                                alignment: Alignment.centerLeft,
                                                height: height / 15,
                                                child: Padding(
                                                  padding: const EdgeInsets.only(left: 20),
                                                  child: Row(
                                                    children: [
                                                      RichText(
                                                        text: TextSpan(
                                                          children: [
                                                            TextSpan(
                                                              text: settlement.companyAdjustment.toString(),
                                                              style: TextStyle(
                                                                fontSize: 12,
                                                                fontWeight: wt500,
                                                                color: black1111,
                                                              ),
                                                            ),
                                                            TextSpan(
                                                              text: ' AED',
                                                              style: TextStyle(
                                                                fontSize: 9,
                                                                fontWeight: wt500,
                                                                color: grey5454,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      SizedBox(width: 5),
                                                      Container(
                                                        width: width / 30,
                                                        height: height / 40,
                                                        decoration: BoxDecoration(
                                                          borderRadius: BorderRadius.circular(5),
                                                          color: blueDBF3,
                                                        ),
                                                        child: Center(
                                                          child: Text(
                                                            "23",
                                                            style: GoogleFonts.poppins(
                                                              color: blue2C3F,
                                                              fontWeight: FontWeight.w600,
                                                              fontSize: 12,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                            TableCell(
                                              child: Container(
                                                alignment: Alignment.centerLeft,
                                                height: height / 15,
                                                child: Padding(
                                                  padding: const EdgeInsets.only(left: 20),
                                                  child: Row(
                                                    children: [
                                                      RichText(
                                                        text: TextSpan(
                                                          children: [
                                                            TextSpan(
                                                              text: settlement.cashReceived.toString(),
                                                              style: TextStyle(
                                                                fontSize: 12,
                                                                fontWeight: wt500,
                                                                color: black1111,
                                                              ),
                                                            ),
                                                            TextSpan(
                                                              text: ' AED',
                                                              style: TextStyle(
                                                                fontSize: 9,
                                                                fontWeight: wt500,
                                                                color: grey5454,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      SizedBox(width: 5),
                                                      Container(
                                                        width: width / 30,
                                                        height: height / 40,
                                                        decoration: BoxDecoration(
                                                          borderRadius: BorderRadius.circular(5),
                                                          color: blueDBF3,
                                                        ),
                                                        child: Center(
                                                          child: Text(
                                                            "23",
                                                            style: GoogleFonts.poppins(
                                                              color: blue2C3F,
                                                              fontWeight: FontWeight.w600,
                                                              fontSize: 12,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                            TableCell(
                                              child: Container(
                                                alignment: Alignment.centerLeft,
                                                height: height / 15,
                                                child: Row(
                                                  children: [
                                                    RichText(
                                                      text: TextSpan(
                                                        children: [
                                                          TextSpan(
                                                            text: settlement.credit.toString(),
                                                            style: TextStyle(
                                                              fontSize: 12,
                                                              fontWeight: wt500,
                                                              color: black1111,
                                                            ),
                                                          ),
                                                          TextSpan(
                                                            text: ' AED',
                                                            style: TextStyle(
                                                              fontSize: 9,
                                                              fontWeight: wt500,
                                                              color: grey5454,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    SizedBox(width: 5),
                                                    Container(
                                                      width: width / 30,
                                                      height: height / 40,
                                                      decoration: BoxDecoration(
                                                        borderRadius: BorderRadius.circular(5),
                                                        color: blueDBF3,
                                                      ),
                                                      child: Center(
                                                        child: Text(
                                                          "23",
                                                          style: GoogleFonts.poppins(
                                                            color: blue2C3F,
                                                            fontWeight: FontWeight.w600,
                                                            fontSize: 12,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            TableCell(
                                              child: Container(
                                                alignment: Alignment.centerLeft,
                                                height: height / 15,
                                                child: Padding(
                                                  padding: const EdgeInsets.only(left: 20),
                                                  child: Text(
                                                    settlement.cashier, // Assuming Credit Party is the same as Cashier for now
                                                    style: GoogleFonts.poppins(
                                                      color: black1111,
                                                      fontWeight: FontWeight.w500,
                                                      fontSize: 12,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        );
                                      }),
                                    ),
                                    if (provider.isLoading)
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Center(child: CircularProgressIndicator()),
                                      ),
                                    Row(
                                      children: [
                                        Container(
                                          width: width / 8,
                                          alignment: Alignment.centerLeft,
                                          height: height / 20,
                                          color: blueDBF3,
                                          child: Text(
                                            "",
                                            style: GoogleFonts.poppins(
                                              color: black1111,
                                              fontWeight: FontWeight.w500,
                                              fontSize: 12,
                                            ),
                                          ),
                                        ),
                                        Container(
                                          width: width / 8,
                                          alignment: Alignment.centerLeft,
                                          height: height / 20,
                                          color: blueDBF3,
                                          child: Text(
                                            "",
                                            style: GoogleFonts.poppins(
                                              color: black1111,
                                              fontWeight: FontWeight.w500,
                                              fontSize: 12,
                                            ),
                                          ),
                                        ),
                                        Container(
                                          width: width / 9,
                                          alignment: Alignment.centerLeft,
                                          height: height / 20,
                                          color: blueDBF3,
                                          child: Text(
                                            "",
                                            style: GoogleFonts.poppins(
                                              color: black1111,
                                              fontWeight: FontWeight.w500,
                                              fontSize: 12,
                                            ),
                                          ),
                                        ),
                                        Container(
                                          width: width / 9,
                                          alignment: Alignment.centerLeft,
                                          height: height / 20,
                                          color: blueDBF3,
                                          child: Text(
                                            "",
                                            style: GoogleFonts.poppins(
                                              color: black1111,
                                              fontWeight: FontWeight.w500,
                                              fontSize: 12,
                                            ),
                                          ),
                                        ),
                                        Container(
                                          width: width / 6,
                                          alignment: Alignment.centerLeft,
                                          height: height / 20,
                                          color: blueDBF3,
                                          child: Text(
                                            "",
                                            style: GoogleFonts.poppins(
                                              color: black1111,
                                              fontWeight: FontWeight.w500,
                                              fontSize: 12,
                                            ),
                                          ),
                                        ),
                                        Container(
                                          width: width / 6,
                                          alignment: Alignment.centerLeft,
                                          height: height / 20,
                                          color: blueDBF3,
                                          child: RichText(
                                            text: TextSpan(
                                              children: [
                                                TextSpan(
                                                  text: totalSalesByCard.toString(),
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: wt700,
                                                    color: blue2C3F,
                                                  ),
                                                ),
                                                TextSpan(
                                                  text: ' AED',
                                                  style: TextStyle(
                                                    fontSize: 9,
                                                    fontWeight: wt700,
                                                    color: blue2C3F,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        Container(
                                          width: width / 6,
                                          alignment: Alignment.centerLeft,
                                          height: height / 20,
                                          color: blueDBF3,
                                          child: RichText(
                                            text: TextSpan(
                                              children: [
                                                TextSpan(
                                                  text: totalSalesByCredit.toString(),
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: wt700,
                                                    color: blue2C3F,
                                                  ),
                                                ),
                                                TextSpan(
                                                  text: ' AED',
                                                  style: TextStyle(
                                                    fontSize: 9,
                                                    fontWeight: wt700,
                                                    color: blue2C3F,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        Container(
                                          width: width / 6,
                                          alignment: Alignment.centerLeft,
                                          height: height / 20,
                                          color: blueDBF3,
                                          child: RichText(
                                            text: TextSpan(
                                              children: [
                                                TextSpan(
                                                  text: totalSalesByOfflineCoupon.toString(),
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: wt700,
                                                    color: blue2C3F,
                                                  ),
                                                ),
                                                TextSpan(
                                                  text: ' AED',
                                                  style: TextStyle(
                                                    fontSize: 9,
                                                    fontWeight: wt700,
                                                    color: blue2C3F,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        Container(
                                          width: width / 7,
                                          alignment: Alignment.centerLeft,
                                          height: height / 20,
                                          color: blueDBF3,
                                          child: RichText(
                                            text: TextSpan(
                                              children: [
                                                TextSpan(
                                                  text: totalSalesByOnlineCoupon.toString(),
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: wt700,
                                                    color: blue2C3F,
                                                  ),
                                                ),
                                                TextSpan(
                                                  text: ' AED',
                                                  style: TextStyle(
                                                    fontSize: 9,
                                                    fontWeight: wt700,
                                                    color: blue2C3F,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        Container(
                                          width: width / 6,
                                          alignment: Alignment.centerLeft,
                                          height: height / 20,
                                          color: blueDBF3,
                                          child: RichText(
                                            text: TextSpan(
                                              children: [
                                                TextSpan(
                                                  text: totalSalesByCash.toString(),
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: wt700,
                                                    color: blue2C3F,
                                                  ),
                                                ),
                                                TextSpan(
                                                  text: ' AED',
                                                  style: TextStyle(
                                                    fontSize: 9,
                                                    fontWeight: wt700,
                                                    color: blue2C3F,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        Container(
                                          width: width / 6,
                                          alignment: Alignment.centerLeft,
                                          height: height / 20,
                                          color: blueDBF3,
                                          child: RichText(
                                            text: TextSpan(
                                              children: [
                                                TextSpan(
                                                  text: totalPenalty.toString(),
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: wt700,
                                                    color: blue2C3F,
                                                  ),
                                                ),
                                                TextSpan(
                                                  text: ' AED',
                                                  style: TextStyle(
                                                    fontSize: 9,
                                                    fontWeight: wt700,
                                                    color: blue2C3F,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        Container(
                                          width: width / 6,
                                          alignment: Alignment.centerLeft,
                                          height: height / 20,
                                          color: blueDBF3,
                                          child: RichText(
                                            text: TextSpan(
                                              children: [
                                                TextSpan(
                                                  text: totalCompanyAdjustment.toString(),
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: wt700,
                                                    color: blue2C3F,
                                                  ),
                                                ),
                                                TextSpan(
                                                  text: ' AED',
                                                  style: TextStyle(
                                                    fontSize: 9,
                                                    fontWeight: wt700,
                                                    color: blue2C3F,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        Container(
                                          width: width / 6,
                                          alignment: Alignment.centerLeft,
                                          height: height / 20,
                                          color: blueDBF3,
                                          child: RichText(
                                            text: TextSpan(
                                              children: [
                                                TextSpan(
                                                  text: totalCashReceived.toString(),
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: wt700,
                                                    color: blue2C3F,
                                                  ),
                                                ),
                                                TextSpan(
                                                  text: ' AED',
                                                  style: TextStyle(
                                                    fontSize: 9,
                                                    fontWeight: wt700,
                                                    color: blue2C3F,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        Container(
                                          width: width / 6,
                                          alignment: Alignment.centerLeft,
                                          height: height / 20,
                                          color: blueDBF3,
                                          child: RichText(
                                            text: TextSpan(
                                              children: [
                                                TextSpan(
                                                  text: totalCredit.toString(),
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: wt700,
                                                    color: blue2C3F,
                                                  ),
                                                ),
                                                TextSpan(
                                                  text: ' AED',
                                                  style: TextStyle(
                                                    fontSize: 9,
                                                    fontWeight: wt700,
                                                    color: blue2C3F,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        Container(
                                          width: width / 5.5,
                                          alignment: Alignment.centerLeft,
                                          height: height / 20,
                                          color: blueDBF3,
                                          child: Text(
                                            "",
                                            style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: 12,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    // PaginationForSettlementWidget(),

                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    ));
  }
}

class DatePickersettlement extends StatelessWidget {
  const DatePickersettlement();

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
      child: Consumer<CashierProvider>(
        builder: (context, dateProvider, _) => Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            GestureDetector(
              onTap: () => _showDatePicker(context, dateProvider),
              child: Text(
                dateProvider.selectedsettlementdate.isEmpty
                    ? 'Today'
                    : dateProvider.selectedsettlementdate,
                style: const TextStyle(fontSize: 14),
              ),
            ),
            const SizedBox(width: 25),
            const Icon(Icons.calendar_month),
          ],
        ),
      ),
    );
  }

  Future<void> _showDatePicker(
      BuildContext context, CashierProvider dateProvider) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      final formattedDate =
          "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
      dateProvider.selectSettlementDate(formattedDate);
      // Update the CashierSettlementProvider with the selected date
      Provider.of<CashierSettlementProvider>(context, listen: false)
          .setDateFilter(formattedDate);
    }
  }
}