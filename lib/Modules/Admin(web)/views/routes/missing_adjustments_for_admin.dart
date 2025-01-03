import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../SalesManager/Widgets/CustomTabBar_ForRoute.dart';
import '../../../SalesManager/controllers/salesmanager_Home_Screen_Controller.dart';
import '../../controllers/dashboardScreenControllerForAdmin.dart';

class MissingAdjustmentsForAdmin extends StatelessWidget {
  const MissingAdjustmentsForAdmin({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    AdminController mainPro = AdminController();
    return Scaffold(
        backgroundColor: whiteFFFF,
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Consumer<AdminController>(builder: (context, value, child) {
            String selectedCategory =
                value.selectedRouteCategoryForMissingOrExcessAdjust;

            double dateContainerWidth =
                selectedCategory == 'Excess' ? width / 4 : width / 10.14;

            return SingleChildScrollView(
              child: Column(
                children: [
                  _buildHeader(context, width),
                  sizedBoxHT20,
                  Container(
                    padding: EdgeInsets.all(width / 80),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: whiteFFFF,
                      border: Border.all(color: whiteEBEB),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Flexible(
                              child: SizedBox(
                                width: width / 2.31,
                                child: CustomToggleSwitchForRoute(
                                  selectedContainerColor: blue8ED0,
                                  categories: const ['Missing', 'Excess'],
                                  selectedCategory: selectedCategory,
                                  onCategorySelected: (category) {
                                    value
                                        .setRouteCategoryForMissingOrExcessAdjust(
                                            category);
                                  },
                                  onToggleIndexChanged: (index) {
                                    value.setPageIndex;
                                  },
                                ),
                              ),
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                InkWell(
                                  onTap: () => mainPro.selectFromDate(context),
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 300),
                                    width: dateContainerWidth,
                                    padding: EdgeInsets.all(width / 160),
                                    decoration: BoxDecoration(
                                        color: whiteFFFF,
                                        borderRadius: BorderRadius.circular(
                                            width / 106.66),
                                        border: Border.all(color: whiteEBEB)),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          Icons.calendar_month,
                                          color: grey5454,
                                          size: width / 53.33,
                                         ),
                                        sizedBoxWT8,
                                        Flexible(
                                          child: mainPro.selectedFromDateMA !=
                                                  null
                                              ? Text(
                                                  DateFormat('dd/MM/yyyy')
                                                      .format(mainPro
                                                          .selectedFromDateMA!),
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: GoogleFonts.poppins(
                                                    fontSize: width / 91.42,
                                                  ),
                                                )
                                              : Text("From Date",
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: GoogleFonts.poppins(
                                                    color: grey5454,
                                                    fontWeight: wt400,
                                                    fontSize: width / 91.42,
                                                  )),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                sizedBoxWT10,
                                InkWell(
                                  onTap: () => mainPro.selectToDate(context),
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 300),
                                    width: dateContainerWidth,
                                    padding: EdgeInsets.all(width / 160),
                                    decoration: BoxDecoration(
                                        color: whiteFFFF,
                                        borderRadius: BorderRadius.circular(
                                            width / 106.66),
                                        border: Border.all(color: whiteEBEB)),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          Icons.calendar_month,
                                          color: grey5454,
                                          size: width / 53.33,
                                        ),
                                        sizedBoxWT8,
                                        Flexible(
                                          child: mainPro.selectedToDateMA !=
                                                  null
                                              ? Text(
                                                  DateFormat('dd/MM/yyyy')
                                                      .format(mainPro
                                                          .selectedToDateMA!),
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: GoogleFonts.poppins(
                                                    fontSize: width / 91.42,
                                                  ),
                                                )
                                              : Text("To Date",
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: GoogleFonts.poppins(
                                                    color: grey5454,
                                                    fontWeight: FontWeight.w400,
                                                    fontSize: width / 91.42,
                                                  )),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        sizedBoxHT20,
                        _getContentForSelectedCategoryForMissingOrExcess(
                            value.selectedRouteCategoryForMissingOrExcessAdjust,
                            context),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }),
        ));
  }

  Widget _buildHeader(BuildContext context, double width) {
    final provider = Provider.of<DashboardScreenControllerForAdmin>(context);
    return Row(
      children: [
        InkWell(
          onTap: () => provider.backToRoutScreen(),
          child: Icon(Icons.arrow_back_ios_new, size: width / 53.33),
        ),
        sizedBoxWT5,
        Text_Widget(
          text: 'Missing Adjustments',
          fontSize: width / 71.11,
          fontweight: wt500,
          color: black1111,
        ),
      ],
    );
  }
}

Widget _getContentForSelectedCategoryForMissingOrExcess(
    String category, BuildContext context) {
  switch (category) {
    case "Missing":
      return missingViewScreen(context);
    case "Excess":
      return excessViewScreen(context);
    default:
      return const Center(child: Text("No Data Available"));
  }
}

Widget missingViewScreen(BuildContext context) {
  final provider = Provider.of<SalesManagerHomeScreenController>(context);
  var width = MediaQuery.of(context).size.width;

  return Column(
    children: [
      Align(
        alignment: Alignment.centerLeft,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              width: width / 4.95,
              padding: EdgeInsets.all(width / 91.42),
              decoration: BoxDecoration(
                  color: blueDAEE,
                  borderRadius: BorderRadius.circular(width / 128)),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    "assets/icons/user-group.png",
                    width: width / 38.78,
                    height: width / 38.78,
                    color: blue008E,
                  ),
                  sizedBoxWT10,
                  Flexible(
                    // Added Flexible
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("4",
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.inter(
                              color: black1111,
                              fontWeight: FontWeight.w600,
                              fontSize: width / 80,
                            )),
                        Text("Customers",
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.inter(
                              color: grey5454,
                              fontWeight: FontWeight.w500,
                              fontSize: width / 142.22,
                            )),
                      ],
                    ),
                  )
                ],
              ),
            ),
            sizedBoxWT10,
            Container(
              width: width / 4.95,
              padding: EdgeInsets.all(width / 91.42),
              decoration: BoxDecoration(
                  color: blueDAEE,
                  borderRadius: BorderRadius.circular(width / 128)),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    "assets/icons/emptyGallonBottleNew.png",
                    width: width / 38.78,
                    height: width / 38.78,
                    color: blue008E,
                  ),
                  sizedBoxWT10,
                  Flexible(
                    // Added Flexible
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("8",
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.inter(
                              color: black1111,
                              fontWeight: FontWeight.w600,
                              fontSize: width / 80,
                            )),
                        Text("5 Gallon Bottles",
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.inter(
                              color: grey5454,
                              fontWeight: FontWeight.w500,
                              fontSize: width / 142.22,
                            )),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
      sizedBoxHT10,
      Consumer<AdminController>(builder: (context, adPro, child) {
        return ListView.builder(
          itemCount: 4,
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Container(
                padding: EdgeInsets.all(width / 80),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(width / 106.66),
                  border: Border.all(color: whiteEBEB),
                  color: whiteFFFF,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      flex: 1,
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Flexible(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Image.asset(
                                          'assets/images/location.png',
                                          width: width / 53.33,
                                          height: width / 53.33,
                                          color: black1111,
                                        ),
                                        sizedBoxWT5,
                                        Flexible(
                                          child: Text_Widget(
                                            text: 'Dubai',
                                            fontSize: width / 91.42,
                                            fontweight: wt600,
                                            color: black1111,
                                          ),
                                        )
                                      ],
                                    ),
                                    sizedBoxHT20,
                                    Text_Widget(
                                      text: 'Arif Khan',
                                      fontSize: width / 91.42,
                                      fontweight: wt500,
                                      color: grey5454,
                                    )
                                  ],
                                ),
                              ),
                              Flexible(
                                child: Column(
                                  children: [
                                    Row(
                                      children: [
                                        Image.asset(
                                          'assets/icons/routeIcon.png',
                                          width: width / 53.33,
                                          height: width / 53.33,
                                          color: black1111,
                                        ),
                                        sizedBoxWT5,
                                        Flexible(
                                          // Added Flexible
                                          child: Text_Widget(
                                            text: 'Route 109',
                                            fontSize: width / 91.42,
                                            fontweight: wt600,
                                            color: black1111,
                                          ),
                                        )
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text_Widget(
                                    text: '40 AED',
                                    fontSize: width / 91.42,
                                    fontweight: wt500,
                                    color: red3B30,
                                  ),
                                  sizedBoxHT20,
                                  Text_Widget(
                                    text: '23/08/2025',
                                    fontSize: width / 91.42,
                                    color: grey5454,
                                    fontweight: wt500,
                                  )
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    sizedBoxWT20,
                    Expanded(
                      flex: 1,
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Flexible(
                                child: Text_Widget(
                                  text: 'Filled Five Gallon Bottle',
                                  fontSize: width / 91.42,
                                  fontweight: wt600,
                                  color: black1111,
                                ),
                              ),
                              Row(
                                children: [
                                  GestureDetector(
                                    onTap: () => adPro.decrementCount(index),
                                    child: Container(
                                      height: width / 42.66,
                                      width: width / 42.66,
                                      decoration: const BoxDecoration(
                                        color: blueF3FF,
                                        shape: BoxShape.circle,
                                      ),
                                      child: Icon(
                                        CupertinoIcons.minus,
                                        size: width / 87.07,
                                      ),
                                    ),
                                  ),
                                  sizedBoxWT10,
                                  Text_Widget(
                                    text: adPro.counts[index].toString(),
                                    fontSize: width / 80,
                                    fontweight: wt500,
                                    color: black1111,
                                  ),
                                  sizedBoxWT10,
                                  GestureDetector(
                                    onTap: () => adPro.incrementCount(index),
                                    child: Container(
                                      height: width / 42.66,
                                      width: width / 42.66,
                                      decoration: const BoxDecoration(
                                        color: blueF3FF,
                                        shape: BoxShape.circle,
                                      ),
                                      child: Icon(
                                        CupertinoIcons.add,
                                        size: width / 87.07,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                    vertical: width / 256,
                                    horizontal: width / 67.36,
                                  ),
                                  decoration: BoxDecoration(
                                      borderRadius:
                                          BorderRadius.circular(45.71),
                                      border: Border.all(
                                          color: grey5454, width: 0.6)),
                                  child: Center(
                                      child: Text_Widget(
                                    text: 'Reject',
                                    fontSize: width / 91.42,
                                    fontweight: wt600,
                                    color: red3B30,
                                  )),
                                ),
                              ),
                              SizedBox(width: width / 128),
                              Expanded(
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                    vertical: width / 256,
                                    horizontal: width / 67.36,
                                  ),
                                  decoration: BoxDecoration(
                                      borderRadius:
                                          BorderRadius.circular(45.71),
                                      border: Border.all(
                                          color: grey5454, width: 0.6)),
                                  child: Center(
                                      child: Text_Widget(
                                    text: 'Approve',
                                    fontSize: width / 91.42,
                                    fontweight: wt600,
                                    color: greenC759,
                                  )),
                                ),
                              )
                            ],
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      })
    ],
  );
}

Widget excessViewScreen(BuildContext context) {
  var width = MediaQuery.of(context).size.width;
  List<String> routeHeads = [
    "Route 105",
    "Route 106",
    "Route 107",
  ];
  return Column(
    children: [
      Align(
        alignment: Alignment.centerLeft,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              width: width / 4.95,
              padding: EdgeInsets.all(width / 91.42),
              decoration: BoxDecoration(
                  color: blueDAEE,
                  borderRadius: BorderRadius.circular(width / 128)),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    "assets/icons/user-group.png",
                    width: width / 38.78,
                    height: width / 38.78,
                    color: blue008E,
                  ),
                  sizedBoxWT10,
                  Flexible(
                    // Added Flexible
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("4",
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.inter(
                              color: black1111,
                              fontWeight: FontWeight.w600,
                              fontSize: width / 80,
                            )),
                        Text("Customers",
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.inter(
                              color: grey5454,
                              fontWeight: FontWeight.w500,
                              fontSize: width / 142.22,
                            )),
                      ],
                    ),
                  )
                ],
              ),
            ),
            sizedBoxWT10,
            Container(
              width: width / 4.95,
              padding: EdgeInsets.all(width / 91.42),
              decoration: BoxDecoration(
                  color: blueDAEE,
                  borderRadius: BorderRadius.circular(width / 128)),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    "assets/icons/emptyGallonBottleNew.png",
                    width: width / 38.78,
                    height: width / 38.78,
                    color: blue008E,
                  ),
                  sizedBoxWT10,
                  Flexible(
                    // Added Flexible
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("8",
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.inter(
                              color: black1111,
                              fontWeight: FontWeight.w600,
                              fontSize: width / 80,
                            )),
                        Text("5 Gallon Bottles",
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.inter(
                              color: grey5454,
                              fontWeight: FontWeight.w500,
                              fontSize: width / 142.22,
                            )),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
      sizedBoxHT10,
      ListView.builder(
        itemCount: routeHeads.length,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: whiteEBEB),
                color: whiteFFFF,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Image.asset(
                        "assets/images/routeimg.png",
                        scale: 3.3,
                        color: black0000,
                      ),
                      SizedBox(
                        width: 4,
                      ),
                      Text(
                        routeHeads[index],
                        style: GoogleFonts.poppins(
                          color: black1111,
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                      )
                    ],
                  ),
                  SizedBox(
                    height: 8,
                  ),
                  Text("23/08/2025",
                      style: GoogleFonts.poppins(
                        color: grey5454,
                        fontWeight: FontWeight.w400,
                        fontSize: 13,
                      )),
                  SizedBox(
                    height: 8,
                  ),
                  Divider(
                    height: 0.04,
                    color: grey9B9B.withOpacity(0.4),
                  ),
                  SizedBox(
                    height: 8,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Filled Five Gallon Bottle",
                          style: GoogleFonts.poppins(
                            color: black1111,
                            fontWeight: FontWeight.w500,
                            fontSize: 13,
                          )),
                      Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: Text("2",
                            style: GoogleFonts.poppins(
                              color: black1111,
                              fontWeight: FontWeight.w500,
                              fontSize: 13,
                            )),
                      )
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      )
    ],
  );
}
