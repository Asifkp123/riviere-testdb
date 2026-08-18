import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../Branch Controller/branchProvider.dart';
import '../../Branch Controller/creditSettlementProviderBM.dart';

class CreditsettlementBranch extends StatelessWidget {
  CreditsettlementBranch({super.key});

  ScrollController verticalScrollCT = ScrollController();

  @override
  Widget build(BuildContext context) {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
      final provider =
          Provider.of<CreditSettlementProviderBM>(context, listen: false);
      if (provider.creditSettlements.isEmpty &&
          !provider.isLoadingSettlements) {
        SharedPreferences prefs = await SharedPreferences.getInstance();
        String userRegion = prefs.getString('regionId') ?? '';
        provider.setToRouteList(regionId: userRegion);
        provider.getCreditSettlementReport(userRegion, role: 'BM');
      }
    });
    
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
      child: Column(
        children: [
          Flexible(
            fit: FlexFit.loose,
            child: Consumer<CreditSettlementProviderBM>(builder: (context58, provider, _) {
              return Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                width: width,
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(
                    color: CupertinoColors.inactiveGray.withOpacity(0.30),
                    width: 1,
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        // Container(
                        //     height: 44,
                        //     width: width / 4,
                        //     decoration: BoxDecoration(
                        //         color: whiteFFFF,
                        //         borderRadius: BorderRadius.circular(30),
                        //         border:
                        //             Border.all(color: grey9B9B.withOpacity(0.5))),
                        //     child: TextField(
                        //       decoration: InputDecoration(
                        //         border: InputBorder.none,
                        //         prefixIcon: Icon(
                        //           Icons.search_rounded,
                        //           size: 20,
                        //           color: black1111,
                        //         ),
                        //         hintText: "Search ",
                        //         hintStyle: GoogleFonts.poppins(
                        //           color: grey5454,
                        //           fontWeight: FontWeight.w400,
                        //           fontSize: 14,
                        //         ),
                        //       ),
                        //     )),

                        Container(
                          height: 40,
                          width: width / 6,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(color: grey9B9B),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: TextField(
                            controller: provider.creditSearchController,
                            onChanged: (_) => provider.filterSettlements(),
                            decoration: InputDecoration(
                              hintText: "Search by Name, Route or ID",
                              hintStyle: const TextStyle(
                                  color: grey9B9B, fontSize: 14),
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(30),
                                borderSide: BorderSide.none,
                              ),
                              prefixIcon: Icon(Icons.search, color: grey9B9B),
                            ),
                          ),
                        ),
                        Spacer(),
                        Consumer<CreditSettlementProviderBM>(
                            builder: (context, creditPro, _) {
                          return Container(
                              height: 40,
                              width: width / 7,
                              child: DropDownButton_Widget(
                                  items: creditPro.routeByRegionList));
                        }),
                        sizedBoxWT8,
                        // DatePickersettlementBranch(),
                        Row(
                          children: [
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                elevation: 0,
                                backgroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30),
                                  side: const BorderSide(color: grey9B9B),
                                ),
                              ),
                              onPressed: () async {
                                PickerDateRange? pickedRange;
                                await showDialog(
                                  barrierDismissible: false,
                                  context: context,
                                  builder: (context) {
                                    return StatefulBuilder(
                                      builder: (context, setState) {
                                        return AlertDialog(
                                          title:
                                              const Text("Select Date Range"),
                                          content: SizedBox(
                                            width: 300,
                                            height: 350,
                                            child: SfDateRangePicker(
                                              headerStyle:
                                                  DateRangePickerHeaderStyle(
                                                textStyle: GoogleFonts.poppins(
                                                    fontWeight:
                                                        FontWeight.w500),
                                              ),
                                              monthCellStyle:
                                                  DateRangePickerMonthCellStyle(
                                                blackoutDateTextStyle:
                                                    GoogleFonts.poppins(
                                                        fontWeight:
                                                            FontWeight.w500),
                                                disabledDatesTextStyle:
                                                    GoogleFonts.poppins(
                                                        fontWeight:
                                                            FontWeight.w500),
                                                leadingDatesTextStyle:
                                                    GoogleFonts.poppins(
                                                        fontWeight:
                                                            FontWeight.w500),
                                                textStyle: GoogleFonts.poppins(
                                                    fontWeight:
                                                        FontWeight.w500),
                                                weekendTextStyle:
                                                    GoogleFonts.poppins(
                                                        fontWeight:
                                                            FontWeight.w500),
                                                todayTextStyle:
                                                    GoogleFonts.poppins(
                                                        fontWeight:
                                                            FontWeight.w500),
                                                trailingDatesTextStyle:
                                                    GoogleFonts.poppins(
                                                        fontWeight:
                                                            FontWeight.w500),
                                                specialDatesTextStyle:
                                                    GoogleFonts.poppins(
                                                        fontWeight:
                                                            FontWeight.w500),
                                              ),

                                              rangeSelectionColor:
                                                  blue3F9D.withOpacity(0.1),
                                              todayHighlightColor: blue3F9D,
                                              selectionColor: blue3F9D,
                                              startRangeSelectionColor:
                                                  blue3F9D,
                                              endRangeSelectionColor: blue3F9D,
                                              rangeTextStyle:
                                                  GoogleFonts.poppins(
                                                      // color: Colors.white,
                                                      fontWeight:
                                                          FontWeight.w500),
                                              // backgroundColor: blue3F9D.withOpacity(0.1),
                                              selectionMode:
                                                  DateRangePickerSelectionMode
                                                      .range,
                                              initialSelectedRange: provider
                                                              .filterStartDate !=
                                                          null &&
                                                      provider.filterEndDate !=
                                                          null
                                                  ? PickerDateRange(
                                                      provider.filterStartDate!,
                                                      provider.filterEndDate!,
                                                    )
                                                  : null,
                                              minDate: DateTime(2020),
                                              maxDate: DateTime.now(),
                                              onSelectionChanged:
                                                  (DateRangePickerSelectionChangedArgs
                                                      args) {
                                                setState(() {
                                                  pickedRange = args.value;
                                                });
                                              },
                                            ),
                                          ),
                                          actions: [
                                            TextButton(
                                              onPressed: () =>
                                                  Navigator.pop(context),
                                              child: Text(
                                                "Cancel",
                                                style: GoogleFonts.poppins(
                                                    color: blue3F9D),
                                              ),
                                            ),
                                            ElevatedButton(
                                              onPressed: (pickedRange != null &&
                                                      pickedRange!.startDate !=
                                                          null &&
                                                      pickedRange!.endDate !=
                                                          null)
                                                  ? () {
                                                      if (pickedRange != null) {
                                                        provider
                                                            .setDateFilterBM(
                                                                pickedRange!
                                                                    .startDate!,
                                                                pickedRange!
                                                                    .endDate);
                                                      }

                                                      provider
                                                          .notifyListeners();
                                                      Navigator.pop(context);
                                                    }
                                                  : null, // Disable button
                                              child: Text(
                                                "OK",
                                                style: GoogleFonts.poppins(
                                                    color: blue3F9D),
                                              ),
                                            ),
                                          ],
                                        );
                                      },
                                    );
                                  },
                                );
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 8),
                                child: Row(
                                  children: [
                                    const Icon(Icons.calendar_today,
                                        color: grey5454, size: 18),
                                    SizedBox(width: 8),
                                    Text(
                                      provider.filterStartDate != null
                                          ? "${DateFormat('dd/MM/yyyy').format(provider.filterStartDate!)} - ${DateFormat('dd/MM/yyyy').format(provider.filterEndDate!)}"
                                          : "Select Date Range",
                                      style: GoogleFonts.poppins(
                                        color: grey5454,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(width: 8),
                            if (provider.filterStartDate != null ||
                                provider.creditSearchController.text.isNotEmpty)
                              IconButton(
                                onPressed: () async {
                                  
                                  SharedPreferences prefs =
                                      await SharedPreferences.getInstance();
                                  String? savedRegionId =
                                      prefs.getString('regionId');
                                  print('regionId: $savedRegionId');
                                  provider.clearFiltersBM(savedRegionId ?? '');
                                },
                                icon: Icon(Icons.clear, color: grey5454),
                                tooltip: "Clear Filters",
                              ),
                          ],
                        ),
                        SizedBox(
                          width: width / 80,
                        ),
                        Consumer<CreditSettlementProviderBM>(
                            builder: (context, creditPro, _) {
                          return InkWell(
                            onTap: () async {
                              SharedPreferences prefs =
                                  await SharedPreferences.getInstance();
                              String? savedRegionId =
                                  prefs.getString('regionId');
                              print('regionId: $savedRegionId');
                              creditPro
                                  .clearFiltersForCreditBM(savedRegionId ?? '');
                            },
                            child: Container(
                              // margin: EdgeInsets.only(top: 10),
                              width: 35,
                              height: 35,
                              // padding: EdgeInsets.all(5),
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: blue3F9D,
                              ),
                              alignment: Alignment.center,
                              child: const Icon(
                                Icons.refresh,
                                color: Colors.white,
                              ),
                            ),
                          );
                        }),
                        SizedBox(
                          width: width / 80,
                        ),
                        InkWell(
                          onTap: () {
                            provider.downloadFilteredSettlementsAsPDF();
                          },
                          child: Container(
                            height: 40,
                            width: 40,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: whiteFFFF,
                              boxShadow: [
                                BoxShadow(
                                  color: Color(0xFF000000).withOpacity(
                                      0.2), // Equivalent to var(--sds-color-black-200)
                                  offset: Offset(0, 4),
                                  blurRadius: 4,
                                  spreadRadius: -1,
                                ),
                              ],
                            ),
                            child: Image.asset(
                              "assets/icons/pdf.png",
                              scale: 5,
                            ),
                          ),
                        ),
                        SizedBox(
                          width: width / 80,
                        ),
                        InkWell(
                          onTap: () {
                            provider.downloadFilteredSettlementsAsExcel();
                          },
                          child: Container(
                            height: 40,
                            width: 40,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: whiteFFFF,
                              boxShadow: [
                                BoxShadow(
                                  color: Color(0xFF000000).withOpacity(
                                      0.2), // Equivalent to var(--sds-color-black-200)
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
                        ),
                      ],
                    ),
                    sizedBoxHT15,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          height: 60,
                          width: width / 7.8,
                          decoration: BoxDecoration(
                              color: blueF3FF,
                              borderRadius: BorderRadius.circular(4)),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text_Widget(
                                text: "Total Credit Amount (AED)",
                                fontSize: 10,
                                fontweight: wt400,
                                color: grey5454,
                              ),
                              sizedBoxHT8,
                              Text_Widget(
                                text: NumberFormat("#,##0.00").format(
                                    provider.todayCreditAmountOneDayBack),
                                fontSize: 14,
                                fontweight: wt700,
                                color: blue3F9D,
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(width: 8), // spacing between cards
                        // === New Card: Today Credit ===
                        Container(
                          height: 60,
                          width: width / 7.8,
                          decoration: BoxDecoration(
                              color: blueF3FF,
                              borderRadius: BorderRadius.circular(4)),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text_Widget(
                                text: "Today Credit (AED)",
                                fontSize: 10,
                                fontweight: wt400,
                                color: grey5454,
                              ),
                              sizedBoxHT8,
                              Text_Widget(
                                text: NumberFormat("#,##0.00").format(
                                    provider.totalCreditAmount ??
                                        0), // ← Change to your actual variable
                                fontSize: 14,
                                fontweight: wt700,
                                color: blue3F9D,
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(width: 8),
                        Container(
                          height: 60,
                          width: width / 7.8,
                          decoration: BoxDecoration(
                              color: blueF3FF,
                              borderRadius: BorderRadius.circular(4)),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text_Widget(
                                text: "Amount Paid (AED)",
                                fontSize: 10,
                                fontweight: wt400,
                                color: grey5454,
                              ),
                              sizedBoxHT8,
                              Text_Widget(
                                text: NumberFormat("#,##0.00")
                                    .format(provider.totalReceivedAmount),
                                fontSize: 14,
                                fontweight: wt700,
                                color: blue3F9D,
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(width: 8),

                        Container(
                          height: 60,
                          width: width / 7.8,
                          decoration: BoxDecoration(
                              color: blueF3FF,
                              borderRadius: BorderRadius.circular(4)),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text_Widget(
                                text: "Total Credit Balance",
                                fontSize: 10,
                                fontweight: wt400,
                                color: grey5454,
                              ),
                              sizedBoxHT8,
                              Text_Widget(
                                text: NumberFormat("#,##0.00")
                                    .format(provider.totalPendingAmount),
                                fontSize: 14,
                                fontweight: wt700,
                                color: blue3F9D,
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(width: 8),
                      ],
                    ),
                    sizedBoxHT15,
                    Flexible(
                      fit: FlexFit.tight,
                      child: Column(
                        children: [
                          Flexible(
                            fit: FlexFit.tight,
                            child: Consumer<MainProvider>(
                                builder: (context, val, child) {
                              return SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Container(
                                      decoration: BoxDecoration(
                                          color: tableblue,
                                          borderRadius:
                                              BorderRadius.circular(8)),
                                      height: 54,
                                      // width: width,
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          Container(
                                            alignment: Alignment.center,
                                            width: width / 18,
                                            child: Text(
                                              "Sl No",
                                              style: GoogleFonts.poppins(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w500,
                                                fontSize: 12,
                                              ),
                                            ),
                                          ),
                                          Container(
                                            alignment: Alignment.centerLeft,
                                            padding: EdgeInsets.only(left: 18),
                                            width: width / 9,
                                            child: Text(
                                              "Date",
                                              style: GoogleFonts.poppins(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w500,
                                                fontSize: 12,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            width: width / 10,
                                            child: Text(
                                              "Time",
                                              style: GoogleFonts.poppins(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w500,
                                                fontSize: 12,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            width: width / 7,
                                            child: Text(
                                              "Cashier",
                                              style: GoogleFonts.poppins(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w500,
                                                fontSize: 12,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            width: width / 9,
                                            child: Text(
                                                style: GoogleFonts.poppins(
                                                    color: Colors.black,
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: 12),
                                                "Route"),
                                          ),
                                          SizedBox(
                                            width: width / 7,
                                            child: Text(
                                                style: GoogleFonts.poppins(
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 12,
                                                ),
                                                "Staff Name"),
                                          ),
                                          SizedBox(
                                            width: width / 7,
                                            child: Text(
                                                style: GoogleFonts.poppins(
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 12,
                                                ),
                                                "Staff Type"),
                                          ),
                                          SizedBox(
                                            width: width / 7,
                                            child: Text(
                                              "Credit Amount",
                                              style: GoogleFonts.poppins(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w500,
                                                fontSize: 12,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            width: width / 9,
                                            child: Text(
                                              "Amount Paid",
                                              style: GoogleFonts.poppins(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w500,
                                                fontSize: 12,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            width: width / 8,
                                            child: Text(
                                              "Credit Balance",
                                              style: GoogleFonts.poppins(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w500,
                                                fontSize: 12,
                                              ),
                                            ),
                                          ),
                                          Scrollbar(
                                            controller: verticalScrollCT,
                                            scrollbarOrientation:
                                                ScrollbarOrientation.right,
                                            thumbVisibility: true,
                                            thickness: 8,
                                            child: SingleChildScrollView(
                                              controller: verticalScrollCT,
                                              physics:
                                                  const BouncingScrollPhysics(),
                                              padding: const EdgeInsets.only(
                                                  left: 8),
                                              scrollDirection: Axis.vertical,
                                              child: child,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Flexible(
                                      fit: FlexFit.tight,
                                      child: SingleChildScrollView(
                                          scrollDirection: Axis.vertical,
                                          child: Consumer<CreditSettlementProviderBM>(
                                            builder: (context, provider, _) {
                                              if (provider
                                                  .isLoadingSettlements) {
                                                return const Padding(
                                                  padding:
                                                      EdgeInsets.only(top: 80),
                                                  child: Center(
                                                      child:
                                                          CircularProgressIndicator(
                                                    color: blue3F9D,
                                                  )),
                                                );
                                              }

                                              if (provider.filteredSettlements
                                                  .isEmpty) {
                                                return Center(
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                            top: 80),
                                                    child: Text(
                                                      "No settlements found",
                                                      style:
                                                          GoogleFonts.poppins(
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                      ),
                                                    ),
                                                  ),
                                                );
                                              }

                                              return Table(
                                                columnWidths: {
                                                  0: FixedColumnWidth(
                                                      width / 18),
                                                  1: FixedColumnWidth(
                                                      width / 9),
                                                  2: FixedColumnWidth(
                                                      width / 10),
                                                  3: FixedColumnWidth(
                                                      width / 7),
                                                  4: FixedColumnWidth(
                                                      width / 9),
                                                  5: FixedColumnWidth(
                                                      width / 7),
                                                  6: FixedColumnWidth(
                                                      width / 7),
                                                  7: FixedColumnWidth(
                                                      width / 7),
                                                  8: FixedColumnWidth(
                                                      width / 9),
                                                  9: FixedColumnWidth(
                                                      width / 8),
                                                },
                                                children: provider
                                                    .paginatedSettlements
                                                    .asMap()
                                                    .map((index, settlement) {
                                                      final actualIndex =
                                                          ((provider.currentPage -
                                                                      1) *
                                                                  provider
                                                                      .itemsPerPage) +
                                                              index +
                                                              1;
                                                      bool isEven =
                                                          index.isEven;
                                                      return MapEntry(
                                                        index,
                                                        TableRow(
                                                          decoration:
                                                              BoxDecoration(
                                                            color: isEven
                                                                ? Colors.white
                                                                : whiteF4F4,
                                                          ),
                                                          children: [
                                                            TableCell(
                                                              child: Container(
                                                                alignment:
                                                                    Alignment
                                                                        .center,
                                                                height:
                                                                    height / 15,
                                                                child: Text(
                                                                  "$actualIndex",
                                                                  style: GoogleFonts
                                                                      .poppins(
                                                                    color: Colors
                                                                        .black,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500,
                                                                    fontSize:
                                                                        12,
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                            TableCell(
                                                              child: Container(
                                                                alignment: Alignment
                                                                    .centerLeft,
                                                                height:
                                                                    height / 15,
                                                                padding:
                                                                    const EdgeInsets
                                                                        .only(
                                                                        left:
                                                                            18),
                                                                child: Text(
                                                                  DateFormat(
                                                                          'dd/MM/yyyy')
                                                                      .format(settlement
                                                                          .settlementDate),
                                                                  style: GoogleFonts
                                                                      .poppins(
                                                                    color: Colors
                                                                        .black,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500,
                                                                    fontSize:
                                                                        12,
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                            TableCell(
                                                              child: Container(
                                                                alignment: Alignment
                                                                    .centerLeft,
                                                                height:
                                                                    height / 15,
                                                                child: Text(
                                                                  DateFormat(
                                                                          'hh:mm a')
                                                                      .format(settlement
                                                                          .settlementDate),
                                                                  style: GoogleFonts
                                                                      .poppins(
                                                                    color: Colors
                                                                        .black,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500,
                                                                    fontSize:
                                                                        12,
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                            TableCell(
                                                              child: Container(
                                                                alignment: Alignment
                                                                    .centerLeft,
                                                                height:
                                                                    height / 15,
                                                                child: Text(
                                                                  settlement
                                                                      .addedByName,
                                                                  style: GoogleFonts
                                                                      .poppins(
                                                                    color: Colors
                                                                        .black,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500,
                                                                    fontSize:
                                                                        12,
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                            TableCell(
                                                              child: Container(
                                                                alignment: Alignment
                                                                    .centerLeft,
                                                                height:
                                                                    height / 15,
                                                                child: Text(
                                                                  settlement
                                                                      .salesmanRoute,
                                                                  style: GoogleFonts
                                                                      .poppins(
                                                                    color: Colors
                                                                        .black,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500,
                                                                    fontSize:
                                                                        12,
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                            TableCell(
                                                              child: Container(
                                                                alignment: Alignment
                                                                    .centerLeft,
                                                                height:
                                                                    height / 15,
                                                                child: Text(
                                                                  settlement
                                                                      .salesmanName,
                                                                  style: GoogleFonts
                                                                      .poppins(
                                                                    color: Colors
                                                                        .black,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500,
                                                                    fontSize:
                                                                        12,
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                            TableCell(
                                                              child: Container(
                                                                alignment: Alignment
                                                                    .centerLeft,
                                                                height:
                                                                    height / 15,
                                                                child: Text(
                                                                  settlement
                                                                      .staffType,
                                                                  style: GoogleFonts
                                                                      .poppins(
                                                                    color: Colors
                                                                        .black,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500,
                                                                    fontSize:
                                                                        12,
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                            TableCell(
                                                              child: Container(
                                                                alignment: Alignment
                                                                    .centerLeft,
                                                                height:
                                                                    height / 15,
                                                                child: Text(
                                                                  "${settlement.totalCredit.toStringAsFixed(2)} AED",
                                                                  style: GoogleFonts
                                                                      .poppins(
                                                                    color: Colors
                                                                        .black,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500,
                                                                    fontSize:
                                                                        12,
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                            TableCell(
                                                              child: Container(
                                                                alignment: Alignment
                                                                    .centerLeft,
                                                                height:
                                                                    height / 15,
                                                                child: Text(
                                                                  "${settlement.receivedAmount.toStringAsFixed(2)} AED",
                                                                  style: GoogleFonts
                                                                      .poppins(
                                                                    color: Colors
                                                                        .black,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500,
                                                                    fontSize:
                                                                        12,
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                            TableCell(
                                                              child: Container(
                                                                alignment: Alignment
                                                                    .centerLeft,
                                                                height:
                                                                    height / 15,
                                                                child: Text(
                                                                  "${settlement.pendingAmount.toStringAsFixed(2)} AED",
                                                                  style: GoogleFonts
                                                                      .poppins(
                                                                    color: Colors
                                                                        .black,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500,
                                                                    fontSize:
                                                                        12,
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      );
                                                    })
                                                    .values
                                                    .toList(),
                                              );
                                            },
                                          )),
                                    ),
                                    Consumer<CreditSettlementProviderBM>(
                                        builder: (context, provider, child) {
                                      return PaginationWidget(
                                        currentPage: provider.currentPage,
                                        totalPages: provider.totalPages,
                                        onPageChanged: (page) =>
                                            provider.setPage(page),
                                      );
                                    }),
                                  ],
                                ),
                              );
                            }),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }),
          )
        ],
      ),
    );
  }
}

class PaginationWidget extends StatelessWidget {
  final int currentPage;
  final int totalPages;
  final Function(int) onPageChanged;

  const PaginationWidget({
    Key? key,
    required this.currentPage,
    required this.totalPages,
    required this.onPageChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (totalPages <= 1) {
      return SizedBox();
    }

    List<int> pageNumbers = [];
    pageNumbers.add(1);

    for (int i = currentPage - 1; i <= currentPage + 1; i++) {
      if (i > 1 && i < totalPages) {
        pageNumbers.add(i);
      }
    }

    if (totalPages > 1) {
      pageNumbers.add(totalPages);
    }
    pageNumbers = pageNumbers.toSet().toList()..sort();

    List<Widget> paginationItems = [];

    paginationItems.add(
      IconButton(
        icon: Icon(Icons.chevron_left),
        onPressed:
            currentPage > 1 ? () => onPageChanged(currentPage - 1) : null,
        color: currentPage > 1 ? blue3F9D : grey9B9B,
      ),
    );

    int? lastPage;
    for (int pageNum in pageNumbers) {
      if (lastPage != null && pageNum > lastPage + 1) {
        paginationItems.add(
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Text('...', style: TextStyle(color: grey5454)),
          ),
        );
      }

      paginationItems.add(
        InkWell(
          onTap: () => onPageChanged(pageNum),
          child: Container(
            width: 32,
            height: 32,
            alignment: Alignment.center,
            // decoration: BoxDecoration(
            //   color: pageNum == currentPage ? blue3F9D : Colors.transparent,
            //   borderRadius: BorderRadius.circular(4),
            // ),
            child: Text(
              pageNum.toString(),
              style: TextStyle(
                color: pageNum == currentPage ? Colors.red : grey5454,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      );

      lastPage = pageNum;
    }

    // Next button
    paginationItems.add(
      IconButton(
        icon: Icon(
          Icons.chevron_right,
          color: Colors.black.withOpacity(0.23),
        ),
        onPressed: currentPage < totalPages
            ? () => onPageChanged(currentPage + 1)
            : null,
        // color: currentPage < totalPages ? blue3F9D : grey9B9B,
      ),
    );

    return Container(
      padding: EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: paginationItems,
      ),
    );
  }
}

class DatePickersettlementBranch extends StatelessWidget {
  const DatePickersettlementBranch();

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
      child: Consumer<BranchProvider>(
        builder: (context, dateProvider, _) => Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            GestureDetector(
              onTap: () => _showDatePicker(context, dateProvider),
              child: Text(
                dateProvider.selectedcreditsettlementdate.isEmpty
                    ? 'Today'
                    : dateProvider.selectedcreditsettlementdate,
                style: const TextStyle(fontSize: 14),
              ),
            ),
            const SizedBox(width: 15),
            Container(
              height: 18,
              width: 1,
              color: Colors.grey,
            ),
            sizedBoxWT5,
            const Icon(Icons.calendar_month),
          ],
        ),
      ),
    );
  }

  Future<void> _showDatePicker(
      BuildContext context, BranchProvider dateProvider) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      final formattedDate =
          "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
      dateProvider.selectCreditSettlementDate(formattedDate);
    }
  }
}

class DropDownButton_Widget extends StatelessWidget {
  final List<String> items;
  const DropDownButton_Widget({
    super.key,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<CreditSettlementProviderBM>(
      builder: (context, provider, child) {
        return DropdownButtonFormField<String>(
            value: items.contains(provider.selectedRouteNo)
                ? provider.selectedRouteNo
                : null,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(25),
                borderSide:
                    const BorderSide(color: Colors.grey), // constant border
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(25),
                borderSide:
                    const BorderSide(color: Colors.grey), // constant border
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(25),
                borderSide: const BorderSide(color: Colors.grey), // SAME border
              ),
              disabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(25),
                borderSide: const BorderSide(color: Colors.grey), // SAME border
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 12),
            ),
            hint: const Text("Select Route"),
            items: items
                .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                .toList(),
            onChanged: (value) {
              provider.setSelectedRouteNo(value);
            });
      },
    );
  }
}
