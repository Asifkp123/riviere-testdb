import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/generalcontroller.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Accounts/settlementrep_gen.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../Branch Manager (web)/views/Accounts/salesbycard_accounts.dart';

class CreditsettlementGen extends StatelessWidget {
  CreditsettlementGen({super.key});

  ScrollController verticalScrollCT = ScrollController();

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        child: Consumer<GeneralController>(
          builder: (context,val,child) {
            return Column(
              children: [
                Flexible(
                  fit: FlexFit.loose,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                    width: width,
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(
                        color: CupertinoColors.inactiveGray.withOpacity(0.30),
                        width: 1,
                      ),
                    ),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                                width: width / 4,
                                decoration: BoxDecoration(
                                    color: whiteFFFF,
                                    borderRadius: BorderRadius.circular(30),
                                    border:
                                    Border.all(color: grey9B9B.withOpacity(0.5))),
                                child: Center(
                                  child: TextField(
                                    decoration: InputDecoration(
                                      // contentPadding: EdgeInsets.only(left: width/80,bottom: width/80),
                                      border: InputBorder.none,
                                      prefixIcon: Icon(
                                        Icons.search_rounded,
                                        size: 18,
                                      ),
                                      hintText: "Search ",
                                      hintStyle: GoogleFonts.poppins(
                                        color: grey5454,
                                        fontWeight: FontWeight.w400,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                )),
                            Spacer(),
                            DatePickersettlementGen(),
                            SizedBox(
                              width: width / 80,
                            ),
                            Container(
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
                            SizedBox(
                              width: width / 80,
                            ),
                            Container(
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
                          ],
                        ),
                        sizedBoxHT15,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Container(
                                height: 60,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(4),
                                    color: blueDBF3),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      "Credit Amount (AED)",
                                      style: GoogleFonts.poppins(
                                        color: grey5454,
                                        fontWeight: FontWeight.w400,
                                        fontSize: 15,
                                      ),
                                    ),
                                    Text(
                                      "15,000",
                                      style: GoogleFonts.poppins(
                                        color: blue2C3F,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            sizedBoxWT8,
                            Expanded(
                              child: Container(
                                height: 60,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(4),
                                    color: blueDBF3),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      "Amount Paid (AED)",
                                      style: GoogleFonts.poppins(
                                        color: grey5454,
                                        fontWeight: FontWeight.w400,
                                        fontSize: 15,
                                      ),
                                    ),
                                    Text(
                                      "15,000",
                                      style: GoogleFonts.poppins(
                                        color: blue2C3F,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            sizedBoxWT8,
                            Expanded(
                              child: Container(
                                height: 60,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(4),
                                    color: blueDBF3),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      "Credit Balance",
                                      style: GoogleFonts.poppins(
                                        color: grey5454,
                                        fontWeight: FontWeight.w400,
                                        fontSize: 15,
                                      ),
                                    ),
                                    Text(
                                      "15,000",
                                      style: GoogleFonts.poppins(
                                        color: blue2C3F,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        sizedBoxHT15,
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                              FilterButton(
                                label: "All",
                                isSelected: val.selectedcustfilt == "ALL",
                                onTap: () => val.updateCustfilt("ALL"),
                              ),
                              sizedBoxWT5,
                              FilterButton(
                                label: "Abu Dhabi",
                                isSelected: val.selectedcustfilt == "Abu Dhabi",
                                onTap: () => val.updateCustfilt("Abu Dhabi"),
                              ),
                              sizedBoxWT5,
                              FilterButton(
                                label: "Dubai",
                                isSelected: val.selectedcustfilt == "Dubai",
                                onTap: () => val.updateCustfilt("Dubai"),
                              ),
                              sizedBoxWT5,
                              FilterButton(
                                label: "Sharjah",
                                isSelected: val.selectedcustfilt == "Sharjah",
                                onTap: () => val.updateCustfilt("Sharjah"),
                              ),
                              sizedBoxWT5,
                              FilterButton(
                                label: "Umm Al Qaiwain",
                                isSelected: val.selectedcustfilt == "Umm Al Qaiwain",
                                onTap: () => val.updateCustfilt("Umm Al Qaiwain"),
                              ),
                              sizedBoxWT5,
                              FilterButton(
                                label: "Fujairah",
                                isSelected: val.selectedcustfilt == "Fujairah",
                                onTap: () => val.updateCustfilt("Fujairah"),
                              ),
                              sizedBoxWT5,
                              FilterButton(
                                label: "Ajman",
                                isSelected: val.selectedcustfilt == "Ajman",
                                onTap: () => val.updateCustfilt("Ajman"),
                              ),
                              sizedBoxWT5,
                              FilterButton(
                                label: "Ras Al Khaimah",
                                isSelected: val.selectedcustfilt == "Ras Al Khaimah",
                                onTap: () => val.updateCustfilt("Ras Al Khaimah"),
                              ),



                            ],
                          ),
                        ),
                        sizedBoxHT15,
                        Flexible(
                          fit: FlexFit.tight,
                          child: Container(
                            height: height / 1.2,
                            // width: width,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: Colors.white,
                            ),
                            child: Column(
                              children: [
                                Flexible(
                                  fit: FlexFit.tight,
                                  child: Consumer<MainProvider>(
                                      builder: (context, val, child) {
                                        return SingleChildScrollView(
                                          scrollDirection: Axis.horizontal,
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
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
                                                    SizedBox(
                                                      width: width / 30,
                                                      child: Padding(
                                                        padding: const EdgeInsets.only(
                                                            left: 12),
                                                        child: Text(
                                                          "SL",
                                                          style: GoogleFonts.poppins(
                                                            color: Colors.black,
                                                            fontWeight: FontWeight.w500,
                                                            fontSize: 12,
                                                          ),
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
                                                      width: width / 10,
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
                                                            fontSize: 12,
                                                          ),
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
                                                          "Requested By"),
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
                                                      width: width / 9,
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
                                                    child: Consumer<MainProvider>(
                                                        builder: (context, val, _) {
                                                          return Table(
                                                            columnWidths: {
                                                              0: FixedColumnWidth(width / 30),
                                                              1: FixedColumnWidth(width / 9),
                                                              2: FixedColumnWidth(width / 10),
                                                              3: FixedColumnWidth(width / 10),
                                                              4: FixedColumnWidth(width / 9),
                                                              5: FixedColumnWidth(width / 7),
                                                              6: FixedColumnWidth(width / 7),
                                                              7: FixedColumnWidth(width / 9),
                                                              8: FixedColumnWidth(width / 9),
                                                            },
                                                            children:
                                                            List.generate(10, (index) {
                                                              Color colorRow = index.isEven
                                                                  ? Colors.white
                                                                  : whiteF4F4;
                                                              return TableRow(
                                                                decoration: BoxDecoration(
                                                                  color: colorRow,
                                                                ),
                                                                children: [
                                                                  TableCell(
                                                                    child: Container(
                                                                      alignment: Alignment
                                                                          .centerLeft,
                                                                      height: height / 15,
                                                                      child: Padding(
                                                                        padding:
                                                                        const EdgeInsets
                                                                            .only(
                                                                            left: 15),
                                                                        child: Text(
                                                                          (index + 1).toString(),
                                                                          style: GoogleFonts
                                                                              .poppins(
                                                                            color:
                                                                            Colors.black,
                                                                            fontWeight:
                                                                            FontWeight
                                                                                .w500,
                                                                            fontSize: 12,
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  TableCell(
                                                                    child: Container(
                                                                      alignment: Alignment
                                                                          .centerLeft,
                                                                      height: height / 15,
                                                                      child: Padding(
                                                                        padding:
                                                                        const EdgeInsets
                                                                            .only(
                                                                            left: 18),
                                                                        child: Text(
                                                                          "12/04/2024",
                                                                          style: GoogleFonts
                                                                              .poppins(
                                                                            color:
                                                                            Colors.black,
                                                                            fontWeight:
                                                                            FontWeight
                                                                                .w500,
                                                                            fontSize: 12,
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  TableCell(
                                                                    child: Container(
                                                                      alignment: Alignment
                                                                          .centerLeft,
                                                                      height: height / 15,
                                                                      child: Text(
                                                                        "12:00PM",
                                                                        style: GoogleFonts
                                                                            .poppins(
                                                                          color: Colors.black,
                                                                          fontWeight:
                                                                          FontWeight.w500,
                                                                          fontSize: 12,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  TableCell(
                                                                    child: Container(
                                                                      alignment: Alignment
                                                                          .centerLeft,
                                                                      height: height / 15,
                                                                      child: Text(
                                                                        "Sainul Abid",
                                                                        style: GoogleFonts
                                                                            .poppins(
                                                                          color: Colors.black,
                                                                          fontWeight:
                                                                          FontWeight.w500,
                                                                          fontSize: 12,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  TableCell(
                                                                    child: Container(
                                                                      alignment: Alignment
                                                                          .centerLeft,
                                                                      height: height / 15,
                                                                      child: Text(
                                                                        "Rout 105",
                                                                        style: GoogleFonts
                                                                            .poppins(
                                                                          color: Colors.black,
                                                                          fontWeight:
                                                                          FontWeight.w500,
                                                                          fontSize: 12,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  TableCell(
                                                                    child: Container(
                                                                      alignment: Alignment
                                                                          .centerLeft,
                                                                      height: height / 15,
                                                                      child: Text(
                                                                        "Ameen Yasar",
                                                                        // DateFormat('dd-MM-yyyy hh:mm a').format("f"),
                                                                        style: GoogleFonts
                                                                            .poppins(
                                                                          color: Colors.black,
                                                                          fontWeight:
                                                                          FontWeight.w500,
                                                                          fontSize: 12,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  TableCell(
                                                                    child: Container(
                                                                      alignment: Alignment
                                                                          .centerLeft,
                                                                      height: height / 15,
                                                                      child: Text(
                                                                        "1500 AED",
                                                                        style: GoogleFonts
                                                                            .poppins(
                                                                          color: Colors.black,
                                                                          fontWeight:
                                                                          FontWeight.w500,
                                                                          fontSize: 12,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  TableCell(
                                                                    child: Container(
                                                                      alignment: Alignment
                                                                          .centerLeft,
                                                                      height: height / 15,
                                                                      child: Text(
                                                                        "1000 AED",
                                                                        style: GoogleFonts
                                                                            .poppins(
                                                                          color: Colors.black,
                                                                          fontWeight:
                                                                          FontWeight.w500,
                                                                          fontSize: 12,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  TableCell(
                                                                    child: Container(
                                                                      alignment:
                                                                      Alignment.center,
                                                                      height: height / 15,
                                                                      child: Align(
                                                                        alignment: Alignment
                                                                            .centerLeft,
                                                                        child: Padding(
                                                                          padding:
                                                                          const EdgeInsets
                                                                              .only(
                                                                              right: 10),
                                                                          child: Text(
                                                                            "500 AED",
                                                                            style: GoogleFonts
                                                                                .poppins(
                                                                              color: Colors
                                                                                  .black,
                                                                              fontWeight:
                                                                              FontWeight
                                                                                  .w500,
                                                                              fontSize: 12,
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ],
                                                              );
                                                            }),
                                                          );
                                                        })),
                                              ),
                                            ],
                                          ),
                                        );
                                      }),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              ],
            );
          }
        ),
      ),
    );
  }
}

class DatePickersettlementGen extends StatelessWidget {
  const DatePickersettlementGen();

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
      child: Consumer<GeneralController>(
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
            Icon(Icons.calendar_month),
          ],
        ),
      ),
    );
  }

  Future<void> _showDatePicker(
      BuildContext context, GeneralController dateProvider) async {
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
