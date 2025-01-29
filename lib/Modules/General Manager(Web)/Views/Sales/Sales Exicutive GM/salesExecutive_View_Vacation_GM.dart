import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/dashboardScreenControllerForGM.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Branch Manager (web)/views/sales/Sales Executives/Widgets/cards.dart';
import '../../../Controllers/generalcontroller.dart';
import 'Widget/salesExicutiveEnquiriesList.dart';

class SalesExecutiveviewVacation_GM extends StatelessWidget {
  SalesExecutiveviewVacation_GM({super.key});

  List<String> listImages = [
    "assets/icons/buildingblackicon.png",
    "assets/icons/floor.png",
    "assets/icons/newgreenList.png",
    "assets/icons/dnd list.png",
  ];

  List<String> listNames = [
    "Building",
    "Floor",
    "New",
    "DND",
  ];

  int selectedIndex = 1;

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenControllerForGM>(context);
    String selectedCategory = "Inventory Out";
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<GeneralController>(builder: (context, generalValue, child) {
      return Consumer<GeneralController>(
          builder: (context, branchValue, child) {
        return Scaffold(
            backgroundColor: Colors.white,
            body: SingleChildScrollView(
              child: Column(
                children: [
                  sizedBoxHT16,
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 17),
                    child: Container(
                      height: 65,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                          color: Colors.transparent,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                              color: CupertinoColors.inactiveGray
                                  .withOpacity(0.34))),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(3.0),
                            child: InkWell(
                              onTap: () {
                                provider.backToPreviousScreen();
                              },
                              child: Container(
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      border: Border.all(
                                          color: CupertinoColors.inactiveGray
                                              .withOpacity(0.34)),
                                      shape: BoxShape.circle),
                                  child: IconButton(
                                    icon: Center(
                                      child: Icon(
                                        Icons.arrow_back_ios_new,
                                        color: grey4F4F,
                                        size: 16,
                                      ),
                                    ),
                                    onPressed: () {
                                      provider.backToPreviousScreen();
                                    },
                                  )),
                            ),
                          ),
                          sizedBoxWT15,
                          Text_Widget(
                            text: "Sale Executive",
                            fontSize: 18,
                            fontweight: FontWeight.w600,
                            color: black1111,
                          ),
                        ],
                      ),
                    ),
                  ),
                  sizedBoxHT13,
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 4,
                    ),
                    child: Container(
                      width: width,
                      height: height,
                      decoration: BoxDecoration(
                          color: Colors.transparent,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                              color: CupertinoColors.inactiveGray
                                  .withOpacity(0.34))),
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12),
                        child: SingleChildScrollView(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // view container...............
                              sizedBoxHT16,
                              SizedBox(
                                height: 180,
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // Left Profile Container
                                    Expanded(
                                      flex: 2,
                                      child: Container(
                                        width: 650,
                                        decoration: BoxDecoration(
                                          color: Colors.transparent,
                                          borderRadius:
                                              BorderRadius.circular(10),
                                          border: Border.all(
                                              color: CupertinoColors
                                                  .inactiveGray
                                                  .withOpacity(0.34)),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 10, vertical: 15),
                                          child: Column(
                                            children: [
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Container(
                                                    height: 85,
                                                    width: 85,
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              20),
                                                      image: DecorationImage(
                                                        image: AssetImage(
                                                            "assets/images/personimg.png"),
                                                        fit: BoxFit.fill,
                                                      ),
                                                    ),
                                                  ),
                                                  sizedBoxWT5,
                                                  Expanded(
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .spaceBetween,
                                                          children: [
                                                            Text_Widget(
                                                              text:
                                                                  "Rehnman Ali",
                                                              fontSize: 14,
                                                              fontweight:
                                                                  FontWeight
                                                                      .w500,
                                                              color: black1111,
                                                            ),
                                                            InkWell(
                                                              onTap: () {},
                                                              child:
                                                                  Image.asset(
                                                                "assets/images/edits.png",
                                                                scale: 4,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                        RichText(
                                                          text: TextSpan(
                                                            children: [
                                                              TextSpan(
                                                                text: "EMP ID ",
                                                                style:
                                                                    GoogleFonts
                                                                        .poppins(
                                                                  fontSize: 10,
                                                                  color:
                                                                      grey5454,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w400,
                                                                ),
                                                              ),
                                                              TextSpan(
                                                                text: "1030",
                                                                style:
                                                                    GoogleFonts
                                                                        .poppins(
                                                                  fontSize: 12,
                                                                  color:
                                                                      blue008E,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                        sizedBoxHT3,
                                                        Text_Widget(
                                                          text: "055 7483347",
                                                          fontSize: 10,
                                                          fontweight:
                                                              FontWeight.w400,
                                                          color: grey5454,
                                                        ),
                                                        sizedBoxHT3,
                                                        Text_Widget(
                                                          text:
                                                              "EID 784 9876 1234567 1",
                                                          fontSize: 10,
                                                          fontweight:
                                                              FontWeight.w400,
                                                          color: grey5454,
                                                        ),
                                                        sizedBoxHT3,
                                                        RichText(
                                                          text: TextSpan(
                                                            style: TextStyle(
                                                              fontSize: 10,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w400,
                                                              color:
                                                                  Colors.grey,
                                                            ),
                                                            children: [
                                                              TextSpan(
                                                                text:
                                                                    "Start : ",
                                                                style:
                                                                    TextStyle(
                                                                  fontSize: 11,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w400,
                                                                  color: Colors
                                                                      .grey,
                                                                ),
                                                              ),
                                                              TextSpan(
                                                                text:
                                                                    "01-2-2014",
                                                                style:
                                                                    TextStyle(
                                                                  fontSize: 13,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w400,
                                                                  color: Colors
                                                                      .black,
                                                                ),
                                                              ),
                                                              TextSpan(
                                                                text: " End : ",
                                                                style:
                                                                    TextStyle(
                                                                  fontSize: 11,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w400,
                                                                  color: Colors
                                                                      .grey,
                                                                ),
                                                              ),
                                                              TextSpan(
                                                                text:
                                                                    "04-12-2024",
                                                                style:
                                                                    TextStyle(
                                                                  fontSize: 13,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w400,
                                                                  color: Colors
                                                                      .black,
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
                                              Row(
                                                children: [
                                                  Container(
                                                    height: 20,
                                                    width: 100,
                                                    decoration: BoxDecoration(
                                                      color: Colors.yellow
                                                          .withOpacity(0.30),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              17),
                                                    ),
                                                    child: Center(
                                                      child: Text(
                                                        'On Vacation',
                                                        style: TextStyle(
                                                          color: Color(0xF49E01)
                                                              .withOpacity(1),
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          fontSize: 11,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  Expanded(
                                                    child: Row(
                                                      children: [
                                                        const Spacer(),
                                                        Image.asset(
                                                          'assets/whatsAppButton.png',
                                                          scale: 2.8,
                                                        ),
                                                        const SizedBox(
                                                            width: 5),
                                                        Image.asset(
                                                          'assets/callButton.png',
                                                          scale: 2.8,
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 40),
                                    // Right Side Containers
                                    Expanded(
                                        flex: 1,
                                        child: GridView(
                                          shrinkWrap: true,
                                          gridDelegate:
                                              SliverGridDelegateWithFixedCrossAxisCount(
                                                  crossAxisCount: 2,
                                                  mainAxisExtent: 80,
                                                  crossAxisSpacing: 10,
                                                  mainAxisSpacing: 10),
                                          children: [
                                            buildColumn(
                                                "Sales Report",
                                                "assets/icons/report.png",
                                                double.infinity,
                                                context,
                                                () {}),
                                            buildColumn(
                                                "Customers",
                                                "assets/icons/report.png",
                                                double.infinity,
                                                context,
                                                () {}),
                                            buildColumn(
                                                "Phone Orders",
                                                "assets/icons/phoneorder.png",
                                                double.infinity,
                                                context,
                                                () {}),
                                          ],
                                        )),
                                  ],
                                ),
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    flex: 1,
                                    child: Column(
                                      children: [
                                        InkWell(
                                          onTap: () => generalValue
                                              .fromDatePickerSalesExicutiveGM(
                                                  context),
                                          child: Container(
                                            // width: 170,
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 13, horizontal: 16),
                                            decoration: BoxDecoration(
                                                color: Colors.transparent,
                                                borderRadius:
                                                    BorderRadius.circular(14),
                                                border: Border.all(
                                                    color: CupertinoColors
                                                        .inactiveGray
                                                        .withOpacity(0.34),
                                                    width: 1)),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                generalValue.selectedFromDateSalesExicutiveGM !=
                                                        null
                                                    ? Text(DateFormat(
                                                            'dd/MM/yyyy')
                                                        .format(generalValue
                                                            .selectedFromDateSalesExicutiveGM!))
                                                    : Text("From Date",
                                                        style:
                                                            GoogleFonts.poppins(
                                                          color: grey5454,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          fontSize: 14,
                                                        )),
                                                const Icon(
                                                  Icons.calendar_month,
                                                  color: grey5454,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        sizedBoxHT15,
                                        InkWell(
                                          onTap: () => generalValue
                                              .toDatePickerSalesExicutiveGM(
                                                  context),
                                          child: Container(
                                            // width: 170,
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 13, horizontal: 16),
                                            decoration: BoxDecoration(
                                                color: Colors.transparent,
                                                borderRadius:
                                                    BorderRadius.circular(14),
                                                border: Border.all(
                                                    color: CupertinoColors
                                                        .inactiveGray
                                                        .withOpacity(0.34),
                                                    width: 1)),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                generalValue.selectedToDateSalesExicutiveGM !=
                                                        null
                                                    ? Text(DateFormat(
                                                            'dd/MM/yyyy')
                                                        .format(generalValue
                                                            .selectedToDateSalesExicutiveGM!))
                                                    : Text("To Date",
                                                        style:
                                                            GoogleFonts.poppins(
                                                          color: grey5454,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          fontSize: 14,
                                                        )),
                                                const Icon(
                                                  Icons.calendar_month,
                                                  color: grey5454,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    width: 23,
                                  ),
                                  Expanded(
                                    flex: 1,
                                    child: Column(
                                      children: [
                                        InkWell(
                                          onTap: () => branchValue
                                              .fromeDatepickerForBranchHome(
                                                  context),
                                          child: Container(
                                            // width: 170,
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 13, horizontal: 16),
                                            decoration: BoxDecoration(
                                                color: Colors.transparent,
                                                borderRadius:
                                                    BorderRadius.circular(14),
                                                border: Border.all(
                                                    color: CupertinoColors
                                                        .inactiveGray
                                                        .withOpacity(0.34),
                                                    width: 1)),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                branchValue.selectedFromDateBranchHome !=
                                                        null
                                                    ? Text(DateFormat(
                                                            'dd/MM/yyyy')
                                                        .format(branchValue
                                                            .selectedFromDateBranchHome!))
                                                    : Text("From Date",
                                                        style:
                                                            GoogleFonts.poppins(
                                                          color: grey5454,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          fontSize: 14,
                                                        )),
                                                const Icon(
                                                  Icons.calendar_month,
                                                  color: grey5454,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        sizedBoxHT15,
                                        InkWell(
                                          onTap: () => branchValue
                                              .ToDatepickerForBranchHome(
                                                  context),
                                          child: Container(
                                            // width: 170,
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 13, horizontal: 16),
                                            decoration: BoxDecoration(
                                                color: Colors.transparent,
                                                borderRadius:
                                                    BorderRadius.circular(14),
                                                border: Border.all(
                                                    color: CupertinoColors
                                                        .inactiveGray
                                                        .withOpacity(0.34),
                                                    width: 1)),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                branchValue.selectedToDateBranchHome !=
                                                        null
                                                    ? Text(DateFormat(
                                                            'dd/MM/yyyy')
                                                        .format(branchValue
                                                            .selectedToDateBranchHome!))
                                                    : Text("To Date",
                                                        style:
                                                            GoogleFonts.poppins(
                                                          color: grey5454,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          fontSize: 14,
                                                        )),
                                                const Icon(
                                                  Icons.calendar_month,
                                                  color: grey5454,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Container(
                                    width: 420,
                                    height: 60,
                                    decoration: BoxDecoration(
                                        color: Colors.transparent,
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(
                                            color: CupertinoColors.inactiveGray
                                                .withOpacity(0.34))),
                                    child: Center(
                                      child: Row(
                                        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          const SizedBox(width: 13),
                                          _buildToggleButton(
                                              context, 0, 'Enquiries',
                                              count: 50),
                                          const SizedBox(width: 25),
                                          _buildToggleButton(
                                              context, 1, 'Sales',
                                              count: 50),
                                          const SizedBox(width: 25),
                                          _buildToggleButton(
                                              context, 2, 'Follow-Up',
                                              count: 50),
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: 20,
                                  ),
                                  Container(
                                    height: 37,
                                    child: ListView.builder(
                                      shrinkWrap: true,
                                      scrollDirection: Axis.horizontal,
                                      // Set scroll direction to horizontal
                                      itemCount: listImages.length,
                                      itemBuilder: (context, index) {
                                        return Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal:
                                                  8.0), // Adds space between items
                                          child: Row(
                                            children: [
                                              Image.asset(
                                                listImages[index],
                                                width: 15,
                                                height: 15,
                                              ),
                                              SizedBox(width: 10),
                                              Text(
                                                listNames[index],
                                                style: TextStyle(fontSize: 12),
                                              ),
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              ),
                              sizedBoxHT18,
                              // Conditional Rendering of Widgets
                              if (generalValue.selectedToggleIndex == 0)
                                SalesExecutiveEnquiriesListGM(), // Enquiry Page Widget
                              if (generalValue.selectedToggleIndex == 1)
                                SalesExecutiveEnquiriesListGM(), // Sales Page Widget
                              if (generalValue.selectedToggleIndex == 2)
                                SalesExecutiveEnquiriesListGM(), // Follow-Up Page Widget

                              const SizedBox(height: 20),
                            ],
                          ),
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ));
      });
    });
  }

  Widget _buildToggleButton(BuildContext context, int index, String text,
      {int? count}) {
    final generalController = Provider.of<GeneralController>(context);
    final isSelected = generalController.selectedToggleIndex == index;

    return GestureDetector(
      onTap: () {
        generalController.updateToggleIndex(index);
      },
      child: Container(
        height: 45,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF3F51B5) : Colors.grey[100],
          borderRadius: BorderRadius.circular(9),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              text,
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: isSelected ? Colors.white : Colors.black,
                fontWeight: FontWeight.w400,
              ),
            ),
            // Display count only if it's selected
            if (isSelected && count != null) ...[
              const SizedBox(width: 8),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  count.toString(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
