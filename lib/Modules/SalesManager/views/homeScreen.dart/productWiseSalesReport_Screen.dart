import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Providers/MainProvider.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';

class ProductWiseSalesReportScreen extends StatelessWidget {
  ProductWiseSalesReportScreen({super.key});

  List<String> petbottlesName = [
    '220 ml x 1 Carton',
    '330 ml x 24 Pcs',
    '500 ml x 24 Pcs',
    '1.5 Ltr x 12 Pcs',
  ];
  List<double> petbottlesScale = [4.8, 4.6, 4.4, 4];
  List<String> petbottlesImg = [
    'assets/petBottles/220ml.png',
    'assets/petBottles/220ml.png',
    'assets/petBottles/220ml.png',
    'assets/petBottles/220ml.png',
  ];
  List<String> accessoriesName = [
    'Hot&Cool Dispenser',
    'Mini Water Dispenser',
    'Manual Pump',
    'Tissue 1x5 150 Doubly ply',
    'Bottle Rak',
  ];
  List<String> accessoriesImg = [
    'assets/hot&Cool Dispenser.png',
    'assets/dispenser_Img.png',
    'assets/manual pump.png',
    'assets/Tissue.png',
    'assets/bottleRak.png'
  ];
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: "Product wise sales Report",
        fontSize: 16,
        fontWeight: wt500,
        onBackPressed: () {
          Navigator.pop(context);
        },
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Consumer<MainProvider>(builder: (context, mainPro, _) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: () => mainPro.selectFromDate(context),
                      child: Container(
                        width: width / 2.25,
                        padding: const EdgeInsets.symmetric(
                            vertical: 13, horizontal: 16),
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const Icon(
                              Icons.calendar_month_outlined,
                              color: black1111,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            mainPro.selectedFromDateSalesManager != null
                                ? Text(DateFormat('dd/MM/yyyy').format(
                                    mainPro.selectedFromDateSalesManager!))
                                : Text("From Date",
                                    style: GoogleFonts.poppins(
                                      color: grey5454,
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14,
                                    )),
                          ],
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () => mainPro.selectToDate(context),
                      child: Container(
                        width: width / 2.25,
                        padding: const EdgeInsets.symmetric(
                            vertical: 13, horizontal: 16),
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const Icon(
                              Icons.calendar_month_outlined,
                              color: black1111,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            mainPro.selectedToDateSalesManager != null
                                ? Text(DateFormat('dd/MM/yyyy').format(
                                    mainPro.selectedToDateSalesManager!))
                                : Text("To Date",
                                    style: GoogleFonts.poppins(
                                      color: grey5454,
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14,
                                    )),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              }),
              SizedBox(
                height: 24,
              ),
              Text("Five Gallon Bottle",
                  style: GoogleFonts.poppins(
                    color: black1111,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  )),
              SizedBox(
                height: 13,
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 5, vertical: 7),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      flex: 6,
                      child: SizedBox(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Container(
                                height: 45,
                                width: width / 7.4,
                                padding: EdgeInsets.symmetric(
                                    vertical: 2, horizontal: 9),
                                decoration: BoxDecoration(
                                    color: whiteFFFF,
                                    borderRadius: BorderRadius.circular(9),
                                    boxShadow: [
                                      BoxShadow(
                                          blurRadius: 3.64,
                                          spreadRadius: 0,
                                          offset: Offset(0, 0),
                                          color: black0000.withOpacity(0.08)),
                                    ]),
                                child: Image.asset(
                                  "assets/Bottle.png",
                                  fit: BoxFit.cover,
                                )),
                            SizedBox(
                              width: 8,
                            ),
                            Text("Five Gallon Bottle",
                                style: GoogleFonts.poppins(
                                  color: black1111,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 12,
                                ))
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Center(
                        child: Text("500",
                            style: GoogleFonts.poppins(
                              color: black1111,
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                            )),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text("10,000 AED",
                          style: GoogleFonts.poppins(
                            color: black1111,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          )),
                    ),
                  ],
                ),
              ),
              sizedBoxHT15,
              Text("Pet Bottles",
                  style: GoogleFonts.poppins(
                    color: black1111,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  )),
              SizedBox(
                height: 12,
              ),
              ListView.separated(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  separatorBuilder: (BuildContext context, int index) {
                    return SizedBox(
                      height: 13,
                    );
                  },
                  itemCount: petbottlesName.length,
                  itemBuilder: (BuildContext context, int index) {
                    var item = petbottlesName[index];
                    return Container(
                      padding: EdgeInsets.symmetric(horizontal: 5, vertical: 7),
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            flex: 6,
                            child: SizedBox(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Container(
                                      height: 45,
                                      width: width / 7.4,
                                      padding: EdgeInsets.symmetric(
                                          vertical: 2, horizontal: 9),
                                      decoration: BoxDecoration(
                                          color: whiteFFFF,
                                          borderRadius:
                                              BorderRadius.circular(9),
                                          boxShadow: [
                                            BoxShadow(
                                                blurRadius: 3.64,
                                                spreadRadius: 0,
                                                offset: Offset(0, 0),
                                                color: black0000
                                                    .withOpacity(0.08)),
                                          ]),
                                      child: Image.asset(
                                        petbottlesImg[index],
                                        scale: petbottlesScale[index],
                                      )),
                                  SizedBox(
                                    width: 8,
                                  ),
                                  Text(item,
                                      style: GoogleFonts.poppins(
                                        color: black1111,
                                        fontWeight: FontWeight.w400,
                                        fontSize: 12,
                                      ))
                                ],
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Center(
                              child: Text("500",
                                  style: GoogleFonts.poppins(
                                    color: black1111,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13,
                                  )),
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Text("10,000 AED",
                                style: GoogleFonts.poppins(
                                  color: black1111,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13,
                                )),
                          ),
                        ],
                      ),
                    );
                  }),
              sizedBoxHT15,
              Text("Accessories",
                  style: GoogleFonts.poppins(
                    color: black1111,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  )),
              SizedBox(
                height: 12,
              ),
              ListView.separated(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  separatorBuilder: (BuildContext context, int index) {
                    return SizedBox(
                      height: 13,
                    );
                  },
                  itemCount: accessoriesName.length,
                  itemBuilder: (BuildContext context, int index) {
                    var item = accessoriesName[index];
                    return Container(
                      padding: EdgeInsets.symmetric(horizontal: 5, vertical: 7),
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            flex: 6,
                            child: SizedBox(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Container(
                                      height: 45,
                                      width: width / 7.4,
                                      padding: EdgeInsets.symmetric(
                                          vertical: 2, horizontal: 9),
                                      decoration: BoxDecoration(
                                          color: whiteFFFF,
                                          borderRadius:
                                              BorderRadius.circular(9),
                                          boxShadow: [
                                            BoxShadow(
                                                blurRadius: 3.64,
                                                spreadRadius: 0,
                                                offset: Offset(0, 0),
                                                color: black0000
                                                    .withOpacity(0.08)),
                                          ]),
                                      child: Image.asset(
                                        accessoriesImg[index],
                                      )),
                                  SizedBox(
                                    width: 8,
                                  ),
                                  Text(item,
                                      style: GoogleFonts.poppins(
                                        color: black1111,
                                        fontWeight: FontWeight.w400,
                                        fontSize: 12,
                                      ))
                                ],
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Center(
                              child: Text("500",
                                  style: GoogleFonts.poppins(
                                    color: black1111,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13,
                                  )),
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Text("10,000 AED",
                                style: GoogleFonts.poppins(
                                  color: black1111,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13,
                                )),
                          ),
                        ],
                      ),
                    );
                  }),
            ],
          ),
        ),
      ),
    );
  }
}
