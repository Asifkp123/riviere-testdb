import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Store/storeOperator/showAddStoreOperatorDialog.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/serviceAgreementControllerForSE.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/AddEnquiryScreen/AgreementRecieptScreen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/navBar/bottomNavigation_Widget.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:share_plus/share_plus.dart';

class InvoiceScreenSE extends StatelessWidget {
  const InvoiceScreenSE({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ServiceAgreementProviderForSE>(context);
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: "Tax Invoice",
        fontSize: 16,
        fontWeight: wt500,
        onBackPressed: () {
          Navigator.pop(context);
        },
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Container(
              //   height: 50,
              //   decoration: BoxDecoration(
              //       shape: BoxShape.circle,
              //       image:
              //           DecorationImage(image: AssetImage("assets/tickgif.gif"))),
              // ),
              // sizedBoxHT10,
              // Text_Widget(
              //   text: "Successfully Delivered",
              //   fontSize: 13,
              //   fontweight: wt500,
              // ),
              // sizedBoxHT10,
              // Text_Widget(
              //   text: "Please Confirm Payment Received",
              //   fontSize: 11,
              //   fontweight: wt400,
              //   color: grey5454,
              // ),
              // sizedBoxHT10,
              provider.selectedIndexforinvoice == 1
                  ? AspectRatio(
                      aspectRatio: 1 / 1.41,
                      child: Container(
                        width: double.infinity,
                        padding:
                            EdgeInsets.symmetric(horizontal: 15, vertical: 20),
                        decoration: BoxDecoration(
                          color:
                              Colors.white, // Background color of the container
                          boxShadow: [
                            BoxShadow(
                              color:
                                  const Color(0x1A000000), // Matches #0000001A
                              offset: Offset(
                                  0, 0), // No horizontal or vertical offset
                              blurRadius: 6, // Creates a 6px blur
                              spreadRadius: 0, // No spread
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Tax Invoice",
                                      style: GoogleFonts.inter(
                                        fontSize: 14,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                    Text(
                                      "Ref.No. 1311774",
                                      style: GoogleFonts.inter(
                                        fontSize: 11,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    Text(
                                      "New Agreement ",
                                      style: GoogleFonts.inter(
                                        fontSize: 8,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ],
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Image.asset(
                                      "assets/images/Logo.png",
                                      scale: 4,
                                    ),
                                    SizedBox(
                                      height: 2,
                                    ),
                                    Text(
                                      "Riviere-Mineral-Water",
                                      style: GoogleFonts.inter(
                                        fontSize: 8,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    Text(
                                      "Tel: +97 125500280 ",
                                      style: GoogleFonts.inter(
                                        fontSize: 8,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    Text(
                                      "Temail: accounts@rivierewatyer.com",
                                      style: GoogleFonts.inter(
                                        fontSize: 8,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    )
                                  ],
                                ),
                              ],
                            ),
                            sizedBoxHT10,
                            Divider(
                              color: grey9B9B.withOpacity(0.5),
                            ),
                            sizedBoxHT10,
                            Row(
                              children: [
                                Expanded(
                                  child: RichText(
                                    text: TextSpan(
                                      style: GoogleFonts.inter(
                                        fontSize: 7,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w400,
                                      ),
                                      children: [
                                        const TextSpan(
                                          text:
                                              "This agreed between both parties mentioned here under on the ",
                                        ),
                                        TextSpan(
                                          text: "Date of 01/01/2025",
                                          style: GoogleFonts.inter(
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black,
                                            fontSize: 8,
                                          ),
                                        ),
                                        const TextSpan(
                                          text:
                                              " Riviere Mineral Water desalination & filling factory shall be called first party and",
                                        ),
                                      ],
                                    ),
                                    softWrap: true,
                                    overflow: TextOverflow.visible,
                                  ),
                                ),
                              ],
                            ),
                            sizedBoxHT5,
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Mr",
                                        style: GoogleFonts.inter(
                                          fontSize: 7,
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      Text(
                                        "Muhammed Faris KK",
                                        style: GoogleFonts.inter(
                                          fontSize: 10,
                                          color: Colors.black,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      Text(
                                        "Dubai,Route 60, Shamkha 21, Al Nasar Building",
                                        style: GoogleFonts.inter(
                                          fontSize: 8,
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                        ),
                                        maxLines: 1,
                                      ),
                                      Text(
                                        "005 7483347",
                                        style: GoogleFonts.inter(
                                          fontSize: 8,
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      Text(
                                        "Faris@gmail.com",
                                        style: GoogleFonts.inter(
                                          fontSize: 8,
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  width: 40,
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Text(
                                      "Amount",
                                      style: GoogleFonts.inter(
                                        fontSize: 8,
                                        color: Colors.grey,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    Text(
                                      "AED 0.00",
                                      style: GoogleFonts.inter(
                                        fontSize: 9,
                                        color: Colors.red,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                    Text(
                                      "Issued on: Dec 2, 2024 at 10:00 AM",
                                      style: GoogleFonts.inter(
                                        fontSize: 8,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ],
                                )
                              ],
                            ),
                            sizedBoxHT10,
                            Column(
                              children: [
                                SizedBox(
                                  width: double.infinity,
                                  child: DataTable(
                                    columnSpacing: 29,
                                    horizontalMargin: 0,
                                    dataRowMinHeight: 5,
                                    dataRowMaxHeight: 15,
                                    headingRowColor:
                                        MaterialStateColor.resolveWith(
                                      (states) => whiteFFFF,
                                    ),
                                    dividerThickness: 1.01,
                                    showBottomBorder: true,
                                    border: TableBorder.symmetric(
                                        // inside: BorderSide(color: Colors.transparent),
                                        //outside: BorderSide(color: Colors.transparent),
                                        ),
                                    headingRowHeight: 20,
                                    columns: <DataColumn>[
                                      DataColumn(
                                        label: Text(
                                          "NEW ITEM",
                                          style: GoogleFonts.inter(
                                            fontSize: 8,
                                            color: Colors.black,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                      DataColumn(
                                        label: Text(
                                          "Sale Type",
                                          style: GoogleFonts.inter(
                                            fontSize: 8,
                                            color: Colors.black,
                                            fontWeight: FontWeight.w600,
                                          ),
                                          maxLines: 1,
                                        ),
                                      ),
                                      DataColumn(
                                        label: Text(
                                          "RATE",
                                          style: GoogleFonts.inter(
                                            fontSize: 8,
                                            color: Colors.black,
                                            fontWeight: FontWeight.w600,
                                          ),
                                          maxLines: 1,
                                        ),
                                      ),
                                      DataColumn(
                                        label: Text(
                                          "AMOUNT",
                                          style: GoogleFonts.inter(
                                            fontSize: 8,
                                            color: Colors.black,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ],
                                    rows: [
                                      DataRow(
                                        cells: [
                                          DataCell(
                                            Text(
                                              "Hot & Cool Dispenser",
                                              style: GoogleFonts.inter(
                                                fontSize: 7.45,
                                                color: Colors.black,
                                                fontWeight: FontWeight.w600,
                                              ),
                                              maxLines: 1,
                                            ),
                                          ),
                                          DataCell(
                                            Text(
                                              "Facility",
                                              style: GoogleFonts.inter(
                                                fontSize: 7,
                                                color: Colors.black,
                                                fontWeight: FontWeight.w500,
                                              ),
                                              maxLines: 1,
                                            ),
                                          ),
                                          DataCell(
                                            Text(
                                              "AED 0.00",
                                              style: GoogleFonts.inter(
                                                fontSize: 7,
                                                color: Colors.black,
                                                fontWeight: FontWeight.w500,
                                              ),
                                              maxLines: 1,
                                            ),
                                          ),
                                          DataCell(
                                            Text(
                                              "AED 0.00",
                                              style: GoogleFonts.inter(
                                                fontSize: 7,
                                                color: Colors.black,
                                                fontWeight: FontWeight.w800,
                                              ),
                                              maxLines: 1,
                                            ),
                                          ),
                                        ],
                                      ),
                                      DataRow(
                                        cells: [
                                          DataCell(
                                            Text(
                                              "Mini Water Dispenser",
                                              style: GoogleFonts.inter(
                                                fontSize: 7.45,
                                                color: Colors.black,
                                                fontWeight: FontWeight.w600,
                                              ),
                                              maxLines: 1,
                                            ),
                                          ),
                                          DataCell(
                                            Text(
                                              "Facility",
                                              style: GoogleFonts.inter(
                                                fontSize: 7,
                                                color: Colors.black,
                                                fontWeight: FontWeight.w500,
                                              ),
                                              maxLines: 1,
                                            ),
                                          ),
                                          DataCell(
                                            Text(
                                              "AED 0.00",
                                              style: GoogleFonts.inter(
                                                fontSize: 7,
                                                color: Colors.black,
                                                fontWeight: FontWeight.w500,
                                              ),
                                              maxLines: 1,
                                            ),
                                          ),
                                          DataCell(
                                            Text(
                                              "AED 0.00",
                                              style: GoogleFonts.inter(
                                                fontSize: 7,
                                                color: Colors.black,
                                                fontWeight: FontWeight.w800,
                                              ),
                                              maxLines: 1,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            sizedBoxHT16,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: "Total Amount",
                                        style: GoogleFonts.inter(
                                          fontSize: 9,
                                          color: Colors.black,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      TextSpan(
                                        text: ":     ",
                                        style: GoogleFonts.inter(
                                          fontSize: 9,
                                          color: Colors.black,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      TextSpan(
                                        text: "AED 20.00",
                                        style: GoogleFonts.inter(
                                          fontSize: 9,
                                          color: Colors.black,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                            Spacer(),
                            Container(
                              width: double.infinity,
                              padding: EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 6),
                              decoration: BoxDecoration(
                                  color: Colors
                                      .white, // Background color of the container
                                  border: Border.all(
                                      color: grey9B9B.withOpacity(0.3))),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "PAYMENT DETAILS\nPayment Mode : Cash",
                                    style: GoogleFonts.inter(
                                      fontSize: 7,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            sizedBoxHT15,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Sales Executive Name   : Rahman\nArea Salesman Mob No : 055 8745216  ",
                                  style: GoogleFonts.inter(
                                    fontSize: 6.69,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      "Service Day : Monday ",
                                      style: GoogleFonts.inter(
                                        fontSize: 6,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    Text(
                                      "Thank You!",
                                      style: GoogleFonts.inter(
                                        fontSize: 8,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    )
                  : AgreementBackContainer(),

              Padding(
                padding: const EdgeInsets.symmetric(vertical: 15.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomIconButton(
                      index: 1,
                      onTap: () {
                        provider.updateIndexforinvoice(1);
                      },
                      icon: Icons.keyboard_arrow_left,
                    ),
                    sizedBoxWT15,
                    CustomIconButton(
                      index: 0,
                      onTap: () {
                        provider.updateIndexforinvoice(0);
                      },
                      icon: Icons.keyboard_arrow_right,
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Row(
          children: [
            Expanded(
              child: SecondaryButton_Widget(
                text: "Share Invoice",
                onPressed: () {
                  print("sharebutton pressed");
                  Share.share('Here is your invoice');
                  // Navigator.pop(context);
                },
              ),
            ),
            sizedBoxWT10,
            Expanded(
              child: PrimaryButton_Widget(
                text: "Submit",
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (context) => BottomNavigation(userId: '', userName: '', userPhone: '', region: '', regionId: '',),
                    ),
                    (Route<dynamic> route) => false,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CustomIconButton extends StatelessWidget {
  final double? size;
  final int index;
  final IconData icon;
  final VoidCallback onTap;
  const CustomIconButton(
      {super.key,
      this.size,
      required this.icon,
      required this.onTap,
      required this.index});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ServiceAgreementProviderForSE>(context);
    final selectedIndex = provider.selectedIndexforinvoice;
    final isSelected = selectedIndex == index;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: size ?? 50,
        width: size ?? 50,
        decoration: BoxDecoration(
          border: Border.all(
              color: !isSelected
                  ? grey
                  : const Color.fromARGB(122, 158, 158, 158)),
          borderRadius: BorderRadius.circular(100),
          color: !isSelected ? whiteFFFF : whiteF4F4,
          boxShadow: [
            !isSelected
                ? const BoxShadow(
                    color: Colors.grey,
                    offset: Offset(0, 0),
                    blurRadius: 4,
                    spreadRadius: 0,
                  )
                : const BoxShadow(
                    color: whiteF4F4,
                    offset: Offset(0, 0),
                    blurRadius: 4,
                    spreadRadius: 0,
                  ),
          ],
        ),
        child: Icon(
          icon,
          color: !isSelected ? black0000 : const Color.fromARGB(104, 0, 0, 0),
        ),
      ),
    );
  }
}
