import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';

import '../../../Constants/SizedBox.dart';
import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Providers/MainProvider.dart';
import '../../../Widgets/TextFormField_Widget.dart';
import '../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../Widgets/customizedFormField2.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';

class CreditSettlementScreen extends StatelessWidget {
  CreditSettlementScreen({super.key});
  final selectedRouteNotifier = ValueNotifier<String?>(null);
  ScrollController verticalScrollCT = ScrollController();

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: whiteFFFF,
        leading: InkWell(
            onTap: () {
              Navigator.pop(context);
            },
            child: Icon(Icons.keyboard_arrow_left_sharp)),
        title: Text(
          "Credit Settlement",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w500,
            fontSize: width / 80,
            color: black1111,
          ),
        ),
        toolbarHeight: 75,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: PrimaryButton_Widget(
              text: "New Settlement",
              onPressed: () {
                showShiftLocationDialog(context);
              },
            ),
          )
        ],
      ),
      backgroundColor: whiteF4F4,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              height: 92,
              decoration: BoxDecoration(
                  color: whiteFFFF, borderRadius: BorderRadius.circular(15)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: width / 7,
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
                    child: TextField(
                      decoration: InputDecoration(
                        prefixIcon: Icon(
                          Icons.search,
                          color: grey9B9B,
                          size: width / 70,
                        ),
                        hintText: "Search Name",
                        hintStyle:
                            TextStyle(color: grey9B9B, fontSize: width / 125),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: width / 98,
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      padding: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () {},
                    child: Container(
                      width: width / 9,
                      height: height / 17,
                      decoration: BoxDecoration(
                        color: blue3F9D,
                        borderRadius: BorderRadius.circular(28),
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
                            text: "Search",
                            fontSize: width / 118,
                            fontweight: wt500,
                            color: Colors.white,
                          ),
                          sizedBoxWT5,
                          Icon(
                            Icons.search,
                            color: whiteFFFF,
                            size: width / 50,
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    width: width / 98,
                  ),
                  Consumer<MainProvider>(builder: (context, value, child) {
                    return ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        elevation: 0,
                        padding: EdgeInsets.zero,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      onPressed: () {
                        value.selectCusFromDate(context);
                      },
                      child: Container(
                        width: width / 8.5,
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
                              text: "Today  |",
                              fontSize: width / 118,
                              fontweight: FontWeight.w500,
                            ),
                            SizedBox(width: 8),
                            Icon(Icons.calendar_month_outlined,
                                color: Colors.black, size: width / 70),
                          ],
                        ),
                      ),
                    );
                  }),
                  SizedBox(
                    width: width / 98,
                  ),
                  Center(
                    child: InkWell(
                      onTap: () {},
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
                      onTap: () {},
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
                  SizedBox(
                    width: width / 98,
                  ),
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
                          text: "Credit Amount (AED)",
                          fontSize: 10,
                          fontweight: wt400,
                          color: grey5454,
                        ),
                        sizedBoxHT8,
                        Text_Widget(
                          text: "15,000",
                          fontSize: 14,
                          fontweight: wt700,
                          color: blue3F9D,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    width: width / 98,
                  ),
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
                          text: "15,000",
                          fontSize: 14,
                          fontweight: wt700,
                          color: blue3F9D,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    width: width / 98,
                  ),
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
                          text: "Credit Balance",
                          fontSize: 10,
                          fontweight: wt400,
                          color: grey5454,
                        ),
                        sizedBoxHT8,
                        Text_Widget(
                          text: "15,000",
                          fontSize: 14,
                          fontweight: wt700,
                          color: blue3F9D,
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
            SizedBox(
              height: 25,
            ),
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
                                    borderRadius: BorderRadius.circular(8)),
                                height: 54,
                                // width: width,
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Container(
                                      alignment: Alignment.centerLeft,
                                      padding: EdgeInsets.only(left: 18),
                                      width: width / 9,
                                      child: Text(
                                        "Date",
                                        style: GoogleFonts.poppins(
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                          fontSize: width / 120,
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
                                          fontSize: width / 120,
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
                                          fontSize: width / 120,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: width / 9,
                                      child: Text(
                                          style: GoogleFonts.poppins(
                                            color: Colors.black,
                                            fontWeight: FontWeight.w500,
                                            fontSize: width / 120,
                                          ),
                                          "Route"),
                                    ),
                                    SizedBox(
                                      width: width / 7,
                                      child: Text(
                                          style: GoogleFonts.poppins(
                                            color: Colors.black,
                                            fontWeight: FontWeight.w500,
                                            fontSize: width / 120,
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
                                          fontSize: width / 120,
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
                                          fontSize: width / 120,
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
                                          fontSize: width / 120,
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
                                        physics: const BouncingScrollPhysics(),
                                        padding: const EdgeInsets.only(left: 8),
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
                                          0: FixedColumnWidth(width / 9),
                                          1: FixedColumnWidth(width / 10),
                                          2: FixedColumnWidth(width / 10),
                                          3: FixedColumnWidth(width / 9),
                                          4: FixedColumnWidth(width / 7),
                                          5: FixedColumnWidth(width / 7),
                                          6: FixedColumnWidth(width / 9),
                                          7: FixedColumnWidth(width / 9),
                                        },
                                        children: List.generate(10, (index) {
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
                                                  alignment:
                                                      Alignment.centerLeft,
                                                  height: height / 15,
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                            left: 18),
                                                    child: Text(
                                                      "12/04/2024",
                                                      style:
                                                          GoogleFonts.poppins(
                                                        color: Colors.black,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontSize: width / 135,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              TableCell(
                                                child: Container(
                                                  alignment:
                                                      Alignment.centerLeft,
                                                  height: height / 15,
                                                  child: Text(
                                                    "12:00PM",
                                                    style: GoogleFonts.poppins(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: width / 135,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              TableCell(
                                                child: Container(
                                                  alignment:
                                                      Alignment.centerLeft,
                                                  height: height / 15,
                                                  child: Text(
                                                    "Sainul Abid",
                                                    style: GoogleFonts.poppins(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: width / 135,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              TableCell(
                                                child: Container(
                                                  alignment:
                                                      Alignment.centerLeft,
                                                  height: height / 15,
                                                  child: Text(
                                                    "Rout 105",
                                                    style: GoogleFonts.poppins(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: width / 135,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              TableCell(
                                                child: Container(
                                                  alignment:
                                                      Alignment.centerLeft,
                                                  height: height / 15,
                                                  child: Text(
                                                    "Ameen Yasar",
                                                    // DateFormat('dd-MM-yyyy hh:mm a').format("f"),
                                                    style: GoogleFonts.poppins(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: width / 135,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              TableCell(
                                                child: Container(
                                                  alignment:
                                                      Alignment.centerLeft,
                                                  height: height / 15,
                                                  child: Text(
                                                    "1500 AED",
                                                    style: GoogleFonts.poppins(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: width / 135,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              TableCell(
                                                child: Container(
                                                  alignment:
                                                      Alignment.centerLeft,
                                                  height: height / 15,
                                                  child: Text(
                                                    "1000 AED",
                                                    style: GoogleFonts.poppins(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: width / 135,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              TableCell(
                                                child: Container(
                                                  alignment: Alignment.center,
                                                  height: height / 15,
                                                  child: Align(
                                                    alignment:
                                                        Alignment.centerLeft,
                                                    child: Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              right: 10),
                                                      child: Text(
                                                        "500 AED",
                                                        style:
                                                            GoogleFonts.poppins(
                                                          color: Colors.black,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontSize: width / 135,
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
    );
  }

  void showShiftLocationDialog(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return Dialog(
            insetPadding: EdgeInsets.symmetric(horizontal: 15),
            backgroundColor: whiteF7F7,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Container(
              width: width / 2.8,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              decoration: BoxDecoration(
                color: whiteF7F7,
                borderRadius: BorderRadius.circular(20.0),
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      height: 83,
                      width: width / 3,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(18),
                          color: greyEBEB),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text_Widget(
                                text: "Salesman",
                                fontSize: 12,
                                fontweight: wt400,
                              ),
                              sizedBoxHT8,
                              Text_Widget(
                                text: "Salman Faris",
                                fontSize: 16,
                                fontweight: wt500,
                              )
                            ],
                          ),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              elevation: 0,
                              padding: EdgeInsets.zero,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                            onPressed: () {},
                            child: Container(
                              width: width / 12,
                              height: 40,
                              decoration: BoxDecoration(
                                color: blue3F9D,
                                borderRadius: BorderRadius.circular(28),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text_Widget(
                                    text: "Search",
                                    fontSize: width / 118,
                                    fontweight: wt500,
                                    color: Colors.white,
                                  ),
                                  sizedBoxWT5,
                                  Icon(
                                    Icons.search,
                                    color: whiteFFFF,
                                    size: width / 50,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    sizedBoxHT20,
                    Container(
                      height: 58,
                      width: width / 3,
                      decoration: BoxDecoration(
                          color: blue8ED0,
                          borderRadius: BorderRadius.circular(9)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text_Widget(
                            text: "Credit Amount",
                            fontSize: 14,
                            fontweight: wt400,
                            color: Colors.white,
                          ),
                          Text_Widget(
                            text: "1,436 AED",
                            fontSize: 20,
                            fontweight: wt600,
                            color: Colors.white,
                          ),
                        ],
                      ),
                    ),
                    sizedBoxHT12,
                    Text_Widget(
                      text: "Credit Payment",
                      fontSize: 20,
                      fontweight: FontWeight.w500,
                    ),
                    sizedBoxHT12,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 13, vertical: 10),
                            height: 74,
                            width: width / 6.2,
                            decoration: BoxDecoration(
                                color: whiteF4F4,
                                borderRadius: BorderRadius.circular(10)),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text_Widget(
                                    text: "Receiving Amount",
                                    fontSize: 14,
                                    fontweight: wt500,
                                    color: grey5454),
                                RichText(
                                    text: TextSpan(
                                        text: "200",
                                        style: GoogleFonts.poppins(
                                            color: Colors.black,
                                            fontSize: 20,
                                            fontWeight: wt600),
                                        children: <TextSpan>[
                                      TextSpan(
                                          text: "AED",
                                          style: GoogleFonts.poppins(
                                              color: grey5454,
                                              fontSize: 13,
                                              fontWeight: wt600))
                                    ]))
                              ],
                            )),
                        Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 13, vertical: 10),
                            height: 74,
                            width: width / 6.2,
                            decoration: BoxDecoration(
                                color: whiteF4F4,
                                borderRadius: BorderRadius.circular(10)),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text_Widget(
                                    text: "Pending Amount",
                                    fontSize: 14,
                                    fontweight: wt500,
                                    color: grey5454),
                                RichText(
                                    text: TextSpan(
                                        text: "125",
                                        style: GoogleFonts.poppins(
                                            color: Colors.black,
                                            fontSize: 20,
                                            fontWeight: wt600),
                                        children: <TextSpan>[
                                      TextSpan(
                                          text: "AED",
                                          style: GoogleFonts.poppins(
                                              color: grey5454,
                                              fontSize: 13,
                                              fontWeight: wt600))
                                    ]))
                              ],
                            )),
                      ],
                    ),
                    sizedBoxHT20,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Expanded(
                          child: SecondaryButton_Widget(
                            text: 'Cancel',
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            height: 45,
                            width: width / 3.1,
                          ),
                        ),
                        SizedBox(
                          width: 10,
                        ),
                        Expanded(
                          child: PrimaryButton_Widget(
                            text: 'Submit',
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            height: 45,
                            width: width / 3.1,
                          ),
                        )
                      ],
                    )
                  ],
                ),
              ),
            ),
          );
        });
  }
}
