import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_web_controller.dart';
import 'package:riviere/Modules/Admin(web)/views/companyAdjustmentScreen/lostAdjustmentTabScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/companyAdjustmentScreen/tabBarForCompanyAdjustment.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../controllers/dashboardScreenControllerForAdmin.dart';
import 'missingAdjustmentTabScreen.dart';

class CompanyAdjustmentsForAdmin extends StatelessWidget {
  const CompanyAdjustmentsForAdmin({super.key});

  @override
  Widget build(BuildContext context) {
    final dateProvider = Provider.of<AdminControllerTwo>(context);
    final provider = Provider.of<DashboardScreenControllerForAdmin>(context);

    int pendingMissingAdjustment = 4;
    int approvedMissingAdjustment = 5;
    int rejectedMissingAdjustment = 6;
    int pendingLostAdjustment = 3;
    int approvedLostAdjustment = 3;
    int rejectedLostAdjustment = 10;
    int totalMissingAdjustment = pendingMissingAdjustment +
        approvedMissingAdjustment +
        rejectedMissingAdjustment;
    int totalLostAdjustment =
        pendingLostAdjustment + approvedLostAdjustment + rejectedLostAdjustment;
    switch (provider.selectedCompanyAdjustmentTab) {
      case 'Missing Adjustment':
        provider.totalCount = totalMissingAdjustment;
        break;
      case 'Lost Adjustment':
        provider.totalCount = totalLostAdjustment;
        break;

      default:
        provider.totalCount = 0; // Default case for handling unexpected values
        break;
    }
    switch (provider.selectedCompanyAdjustmentTabOne) {
      case 'Pending':
        provider.missingAdjustmentCount = pendingMissingAdjustment;
        break;
      case 'Approved':
        provider.missingAdjustmentCount = approvedMissingAdjustment;
        break;
      case 'Rejected':
        provider.missingAdjustmentCount = rejectedMissingAdjustment;
        break;

      default:
        provider.missingAdjustmentCount =
            0; // Default case for handling unexpected values
        break;
    }
    switch (provider.selectedCompanyAdjustmentTabTwo) {
      case 'Pending':
        provider.lostAdjustmentCount = pendingLostAdjustment;
        break;
      case 'Approved':
        provider.lostAdjustmentCount = approvedLostAdjustment;
        break;
      case 'Rejected':
        provider.lostAdjustmentCount = rejectedLostAdjustment;
        break;

      default:
        provider.lostAdjustmentCount =
            0; // Default case for handling unexpected values
        break;
    }

    var width = MediaQuery.of(context).size.width;
    AdminController mainPro = AdminController();
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: SingleChildScrollView(
        child: Column(
          children: [
            sizedBoxHT15,
            _buildHeader(context, width),
            sizedBoxHT20,
            Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.5),
                      spreadRadius: -2,
                      blurRadius: 2,
                      offset: const Offset(0, 4),
                    ),
                  ],
                  color: Colors.white,
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Tabbarforcompanyadjustment(),
                        sizedBoxWT15,
                        InkWell(
                          onTap: () {
                            dateProvider.selectFromDate(context);
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                vertical: 12, horizontal: 15),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              color: Colors
                                  .white, // Replace with your actual color
                              border: Border.all(
                                  color: Colors
                                      .grey), // Replace with your actual color
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  dateProvider.formattedSelectedFromDate,
                                  style: TextStyle(
                                    fontSize: 15,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                SizedBox(width: 5),
                                Icon(
                                  Icons.calendar_month,
                                  color: grey5454,
                                  size: 24,
                                ),
                              ],
                            ),
                          ),
                        ),
                        sizedBoxWT10,
                        InkWell(
                          onTap: () {
                            dateProvider.selectToDate(context);
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              vertical: 12,
                              horizontal: 15,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              color: Colors
                                  .white, // Replace with your actual color
                              border: Border.all(
                                  color: Colors
                                      .grey), // Replace with your actual color
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  dateProvider.formattedSelectedToDate,
                                  style: TextStyle(
                                    fontSize: 15,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                SizedBox(width: 5),
                                Icon(
                                  Icons.calendar_month,
                                  color: grey5454,
                                  size: 24,
                                ),
                              ],
                            ),
                          ),
                        ),
                        Spacer(),
                        Container(
                          padding: EdgeInsets.symmetric(
                              vertical: 12, horizontal: 30),
                          decoration: BoxDecoration(
                              color: blue3F9D,
                              borderRadius: BorderRadius.circular(27)),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                'assets/icons/excel.png',
                                scale: 4,
                                color: whiteFFFF,
                              ),
                              sizedBoxWT5,
                              Text_Widget(
                                text: 'Download',
                                fontSize: 15,
                                fontweight: FontWeight.w500,
                                color: whiteF4F4,
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                    sizedBoxHT15,
                    _getTabbarSection(
                        provider.selectedCompanyAdjustmentTab, context),
                  ],
                )),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: _getContentForSelectedCategoryForMissingOrExcess(
                  provider.selectedCompanyAdjustmentTab, context),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, double width) {
    return Row(
      children: [
        sizedBoxWT15,
        Text_Widget(
          text: 'Company Adjustments',
          fontSize: 22,
          fontweight: wt500,
          color: black1111,
        ),
      ],
    );
  }
}

Widget _getTabbarSection(String category, BuildContext context) {
  switch (category) {
    case "Missing Adjustment":
      return TabbarforcompanyadjustmentOne();
    case "Lost Adjustment":
      return TabbarforcompanyadjustmentTwo();
    default:
      return const Center(child: Text("No Data Available"));
  }
}

Widget _getContentForSelectedCategoryForMissingOrExcess(
    String category, BuildContext context) {
  switch (category) {
    case "Missing Adjustment":
      return Missingadjustmenttabscreen();
    case "Lost Adjustment":
      return Lostadjustmenttabscreen();
    default:
      return const Center(child: Text("No Data Available"));
  }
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
